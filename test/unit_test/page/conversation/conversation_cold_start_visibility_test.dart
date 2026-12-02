import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/api/conversation_api.dart';
import 'package:imboy/store/model/message_model.dart' show IMBoyMessageStatus;
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart'
    show MessageRepo;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';
import 'conversation_authority_actions_support.dart';

// Substitute only transport; production API decoding and SQLite merging
// run below.
class _ConversationListAdapter implements HttpClientAdapter {
  _ConversationListAdapter(List<Map<String, dynamic>> entries)
    : body = jsonEncode({
        'code': 0,
        'msg': 'success',
        'payload': {'list': entries},
      });

  final String body;
  int requests = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.method, 'GET');
    expect(options.uri.host, '127.0.0.1');
    expect(options.uri.path, API.conversationList);
    requests++;
    return ResponseBody.fromString(
      body,
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory directory;
  late String databasePath;
  late Database db;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.init();
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    await StorageService.to.setString(Keys.currentUid, authorityTestUid);
    directory = await Directory.systemTemp.createTemp('conversation_restart_');
    databasePath = '${directory.path}/history.sqlite';
    db = await openFixtureDatabaseAtVersion(version: 32, path: databasePath);
    SqliteService.setDbForTest(db);
    SqliteService.to.clearQueryCache(ConversationRepo.tableName);
  });

  tearDown(() async {
    SqliteService.setDbForTest(null);
    await db.close();
    await directory.delete(recursive: true);
  });

  Future<void> reopenDatabase() async {
    SqliteService.setDbForTest(null);
    await db.close();
    db = await databaseFactory.openDatabase(
      databasePath,
      options: OpenDatabaseOptions(singleInstance: false),
    );
    SqliteService.setDbForTest(db);
    SqliteService.to.clearQueryCache(ConversationRepo.tableName);
  }

  ProviderContainer newContainer(ConversationApi api) {
    final container = ProviderContainer(
      overrides: [
        conversationProvider.overrideWith(
          () => TestConversationNotifier(api: api),
        ),
      ],
    );
    container.listen(conversationProvider, (_, _) {});
    return container;
  }

  for (final messageType in ['text', 'image']) {
    test(
      '$messageType history survives database reopen and an empty server list',
      () async {
        final conversation = await insertConversationFixture(
          peerId: 9101,
          type: 'C2C',
          lastTime: 1750000001000,
        );
        final messageId = 'cold-start-$messageType';
        final payload = jsonEncode(
          messageType == 'image'
              ? {'uri': '/synthetic/image.png', 'name': 'image.png'}
              : {'text': 'retained message'},
        );
        await db.insert(MessageRepo.c2cTable, {
          MessageRepo.id: messageId,
          MessageRepo.from: authorityTestUid,
          MessageRepo.to: conversation.peerId,
          MessageRepo.conversationUk3: conversation.uk3,
          MessageRepo.payload: payload,
          MessageRepo.createdAt: 1750000001000,
          MessageRepo.status: IMBoyMessageStatus.delivered,
          MessageRepo.isAuthor: 1,
          MessageRepo.type: 'C2C',
          'msg_type': messageType,
          'e2ee': '',
          'topic_id': 0,
          'action': '',
        });
        await ConversationRepo().updateById(conversation.id, {
          ConversationRepo.title: 'Synthetic contact',
          ConversationRepo.msgType: messageType,
          ConversationRepo.lastMsgId: messageId,
          ConversationRepo.subtitle: messageType == 'image'
              ? ''
              : 'retained message',
        });

        // Drop the database handle and provider state between both launches.
        // Retained SQLite history is the only source of this conversation.
        for (var launch = 0; launch < 2; launch++) {
          await reopenDatabase();
          final container = newContainer(FakeConversationApi());
          try {
            await container
                .read(conversationProvider.notifier)
                .syncAuthoritativeConversationList(trigger: 'page_init');
            final row = container
                .read(conversationProvider)
                .conversationMap[conversation.uk3];
            expect(row, isNotNull);
            expect(row!.isShow, 1);
            expect(row.title, 'Synthetic contact');
            expect(row.msgType, messageType);
            expect(row.lastMsgId, messageId);
            expect(row.lastTime, 1750000001000);
            expect(
              row.unreadNum,
              0,
              reason: 'an own message must not become unread',
            );
            final stored = await ConversationRepo().findById(conversation.id);
            expect(stored!.isShow, 1);
            final messages = await db.query(
              MessageRepo.c2cTable,
              where: '${MessageRepo.id} = ?',
              whereArgs: [messageId],
            );
            expect(messages, hasLength(1));
            expect(messages.single[MessageRepo.payload], payload);
            expect(
              messages.single[MessageRepo.status],
              IMBoyMessageStatus.delivered,
            );
          } finally {
            container.dispose();
          }
        }
      },
    );
  }

  test(
    'a partial response merges returned rows and keeps an omitted peer',
    () async {
      final retained = await insertConversationFixture(
        peerId: 9201,
        type: 'C2C',
        lastTime: 1750000001000,
      );
      await insertConversationFixture(
        peerId: 9202,
        type: 'C2C',
        lastTime: 1750000001000,
      );
      final api = FakeConversationApi()
        ..entries = [
          {
            'conversation_id': '9202',
            'conversation_type': 'c2c',
            'server_ts': 1750000002000,
            'last_msg_id': 'new-head',
            'last_msg': {'text': 'updated preview'},
            'is_pinned': 0,
          },
        ];
      await reopenDatabase();
      final container = newContainer(api);
      try {
        await container
            .read(conversationProvider.notifier)
            .syncAuthoritativeConversationList(trigger: 'page_init');
        expect(
          container.read(conversationProvider).conversations,
          hasLength(2),
        );
        expect(
          container.read(conversationProvider).conversationMap[retained.uk3],
          isNotNull,
        );
        final updated = await ConversationRepo().findByPeerId('C2C', '9202');
        expect(updated!.subtitle, 'updated preview');
        expect(updated.lastMsgId, 'new-head');
      } finally {
        container.dispose();
      }
    },
  );

  test(
    'production API merges full, partial and empty envelopes after DB reopen',
    () async {
      String tokenPart(Object value) =>
          base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
      FlutterSecureStorage.setMockInitialValues({
        'secure_token':
            '${tokenPart({'alg': 'none'})}.'
            '${tokenPart({'exp': 4102444800})}.${tokenPart('synthetic')}',
      });
      addTearDown(() => FlutterSecureStorage.setMockInitialValues({}));
      final retained = await insertConversationFixture(
        peerId: 9401,
        type: 'C2C',
        lastTime: 1750000001000,
      );
      final updated = await insertConversationFixture(
        peerId: 9402,
        type: 'C2C',
        lastTime: 1750000001000,
      );
      Map<String, dynamic> entry(int peer, String label, int timestamp) => {
        'conversation_id': peer,
        'conversation_type': 'c2c',
        'server_ts': timestamp,
        'last_msg_id': label,
        'last_msg': {'text': label},
        'is_pinned': false,
      };
      final responses = <List<Map<String, dynamic>>>[
        [
          entry(9401, 'retained full', 1750000002000),
          entry(9402, 'updated full', 1750000002000),
        ],
        [entry(9402, 'updated partial', 1750000003000)],
        [],
      ];
      for (var launch = 0; launch < responses.length; launch++) {
        await reopenDatabase();
        final adapter = _ConversationListAdapter(responses[launch]);
        final api = ConversationApi()..dio.httpClientAdapter = adapter;
        final container = newContainer(api);
        try {
          await container
              .read(conversationProvider.notifier)
              .syncAuthoritativeConversationList(trigger: 'page_init');
          expect(adapter.requests, 1);
          final state = container.read(conversationProvider);
          expect(state.loadError, isEmpty);
          expect(state.conversations, hasLength(2));
          final kept = state.conversationMap[retained.uk3]!;
          final changed = state.conversationMap[updated.uk3]!;
          expect(kept.peerId, '9401');
          expect(kept.subtitle, 'retained full');
          expect(kept.lastMsgId, 'retained full');
          expect(kept.lastTime, 1750000002000);
          final expectedLabel = launch == 0
              ? 'updated full'
              : 'updated partial';
          expect(changed.peerId, '9402');
          expect(changed.subtitle, expectedLabel);
          expect(changed.lastMsgId, expectedLabel);
          expect(changed.lastTime, launch == 0 ? 1750000002000 : 1750000003000);
          for (final id in [retained.id, updated.id]) {
            expect((await ConversationRepo().findById(id))!.isShow, 1);
          }
        } finally {
          container.dispose();
          api.dio.close(force: true);
        }
      }
    },
  );

  test(
    'explicitly hidden and removed groups stay absent after restart',
    () async {
      final hidden = await insertConversationFixture(
        peerId: 9301,
        type: 'C2C',
        lastTime: 1750000001000,
      );
      final group = await insertConversationFixture(
        peerId: 9302,
        type: 'C2G',
        lastTime: 1750000001000,
        avatar: 'synthetic-group-avatar',
      );
      final container = newContainer(FakeConversationApi());
      try {
        final notifier = container.read(conversationProvider.notifier);
        expect(await notifier.deleteConversationRemote(hidden), isTrue);
        // Group permission removal deletes its local conversation row.
        await ConversationRepo().delete('C2G', group.peerId);
      } finally {
        container.dispose();
      }
      await reopenDatabase();
      final restarted = newContainer(FakeConversationApi());
      try {
        await restarted
            .read(conversationProvider.notifier)
            .syncAuthoritativeConversationList(trigger: 'page_init');
        expect(restarted.read(conversationProvider).conversationMap, isEmpty);
        expect((await ConversationRepo().findById(hidden.id))!.isShow, 0);
        expect(await ConversationRepo().findById(group.id), isNull);
      } finally {
        restarted.dispose();
      }
    },
  );
}
