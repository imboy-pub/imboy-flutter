import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/group/group_detail/group_detail_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:imboy/store/api/group_api.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/store/api/contact_api.dart';
import 'package:imboy/store/api/denylist_api.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/store/model/group_member_model.dart';
import 'package:imboy/store/model/contact_model.dart';
import 'package:imboy/store/model/denylist_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:imboy/page/group/face_to_face/face_to_face_provider.dart';
import 'package:imboy/store/model/people_model.dart';

class _Adapter implements HttpClientAdapter {
  _Adapter({this.onAlias});
  final ResponseBody Function(RequestOptions)? onAlias;

  @override
  void close({bool force = false}) {}
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancelFuture,
  ) async {
    if (options.path.endsWith('/group_member/alias') && onAlias != null) {
      return onAlias!(options);
    }
    final payload = options.path.contains('denylist')
        ? '{"list":[{"id":9007199254740992},{"id":9007199254740993}]}'
        : options.path.contains('face2face')
        ? '{"gid":9007199254740993,"group":{"id":9007199254740993},"member_list":[{"id":9007199254740997,"group_id":9007199254740993,"user_id":9007199254740995}]}'
        : options.path.contains('friend')
        ? '{"friend":[{"id":9007199254740993},{"id":9007199254740995}]}'
        : options.path.contains('member')
        ? '{"list":[{"id":9007199254740997,"group_id":9007199254740993,"user_id":9007199254740995}]}'
        : '{"list":[{"id":9007199254740993,"owner_uid":9007199254740995,"creator_uid":9007199254740997}]}';
    return ResponseBody.fromString(
      '{"code":0,"msg":"success","payload":$payload}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (_) async => null,
        );
    HttpClient.adapterForTest = _Adapter();
  });
  tearDown(() {
    HttpClient.adapterForTest = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          null,
        );
  });
  test('actual group, member and contact APIs decode raw 64-bit IDs', () async {
    final groups = (await GroupApi().page())!['list'] as List;
    final group = GroupModel.fromJson(
      Map<String, dynamic>.from(groups.single as Map),
    );
    expect(group.groupId, '9007199254740993');
    expect(group.ownerUid, '9007199254740995');
    final members =
        (await GroupMemberApi().page(gid: group.groupId))!['list'] as List;
    final member = GroupMemberModel.fromJson(
      Map<String, dynamic>.from(members.single as Map),
    );
    expect(member.groupId, '9007199254740993');
    expect(member.userId, '9007199254740995');
    final friends = await ContactApi().listFriend();
    final contacts = friends
        .map((e) => ContactModel.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
    expect(contacts.map((e) => e.peerId), [
      '9007199254740993',
      '9007199254740995',
    ]);
  });

  test('group alias reuses durable PUT identity and applies committed receipt', () async {
    await StorageService.to.setString(Keys.currentUid, '101');
    final expiry = DateTime.now().millisecondsSinceEpoch ~/ 1000 + 3600;
    final payload = base64Url.encode(
      utf8.encode(jsonEncode({'exp': expiry, 'uid': 101})),
    );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (call) async =>
              call.method == 'read' ? 'fixture.$payload.signature' : null,
        );
    sqfliteFfiInit();
    final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    SqliteService.setDbForTest(db);
    addTearDown(() async {
      SqliteService.setDbForTest(null);
      await db.close();
    });
    await db.execute(
      'CREATE TABLE group_member (group_id TEXT,user_id TEXT,status INTEGER,alias TEXT,description TEXT)',
    );
    await db.insert('group_member', {
      'group_id': '42',
      'user_id': '101',
      'status': 1,
      'alias': 'before',
    });
    final sent = <Map<String, dynamic>>[];
    var contextReads = 0;
    HttpClient.adapterForTest = _Adapter(
      onAlias: (options) {
        if (options.method == 'GET') {
          contextReads++;
          expect(options.queryParameters['gid'], '42');
          return ResponseBody.fromString(
            '{"code":0,"payload":{"gid":"42","journal_owned":true,'
            '"journal_member_epoch":"3","journal_member_version":"5"}}',
            200,
            headers: {
              Headers.contentTypeHeader: ['application/json'],
            },
          );
        }
        expect(options.method, 'PUT');
        final data = Map<String, dynamic>.from(options.data as Map);
        sent.add(data);
        return ResponseBody.fromString(
          sent.length == 1
              ? '{"code":503,"msg":"service_unavailable"}'
              : '{"code":0,"payload":{"gid":"42","journal_event_id":"group-alias:${'A' * 64}",'
                    '"journal_control_seq":"17"}}',
          sent.length == 1 ? 503 : 200,
          headers: {
            Headers.contentTypeHeader: ['application/json'],
          },
        );
      },
    );
    expect(
      await GroupDetailService().updateMyGroupAlias('42', 'after'),
      isFalse,
    );
    final pending = await db.query('local_group_journal_alias_request');
    expect(pending.single['request_id'], sent.single['request_id']);
    expect((await db.query('group_member')).single['alias'], 'before');
    expect(
      await GroupDetailService().updateMyGroupAlias('42', 'other'),
      isFalse,
    );
    expect(sent, hasLength(1));
    expect(
      await GroupDetailService().updateMyGroupAlias('42', 'after'),
      isTrue,
    );
    expect(sent.last, sent.first);
    expect(contextReads, 1);
    expect(sent.last['journal_member_epoch'], '3');
    expect(sent.last['journal_member_version'], '5');
    expect((await db.query('group_member')).single['alias'], 'after');
    expect(await db.query('local_group_journal_alias_request'), isEmpty);
  });

  test('face-to-face save exposes exact group and member IDs', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    final output = await container
        .read(faceToFaceProvider.notifier)
        .faceToFaceSave('9007199254740993', '1234');
    expect((output['group'] as Map)['id'], '9007199254740993');
    expect(
      (output['memberList'] as List<PeopleModel>).single.id,
      '9007199254740995',
    );
  });

  test('denylist API retains adjacent blocked identities', () async {
    final rows = (await DenylistApi().page())!['list'] as List;
    final ids = rows.map(
      (row) =>
          DenylistModel.fromJson(Map<String, dynamic>.from(row as Map))
              .deniedUid,
    );
    expect(ids, ['9007199254740992', '9007199254740993']);
  });
}
