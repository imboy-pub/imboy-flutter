import 'dart:async';
import 'dart:convert';
import 'dart:io' as io;

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';
import 'package:imboy/page/chat/chat/services/chat_archive_service.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/message_actions.dart';
import 'package:imboy/service/message_offline.dart';
import 'package:imboy/service/notification_provider.dart';
import 'package:imboy/service/migrations/upgrade_edges_v40.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/api/msg_api.dart';
import 'package:imboy/store/repository/group_revoke_facts.dart';
import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../unit_test/page/chat/history_backfill_persist_support.dart';

part 'group_offline_http_fixture.dart';
part 'group_realtime_revoke_cases.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;
  late Database observer;
  late io.Directory directory;
  late ProviderContainer container;
  setUpAll(sqfliteFfiInit);
  setUp(() async {
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: backfillCurrentUid,
    });
    await StorageService.init();
    directory = await io.Directory.systemTemp.createTemp(
      'imboy-group-offline-',
    );
    final sqliteFile = '${directory.path}/offline.sqlite';
    db = await databaseFactoryFfi.openDatabase(sqliteFile);
    final journal = await db.rawQuery('PRAGMA journal_mode=WAL');
    expect(journal.single['journal_mode'], 'wal');
    for (final ddl in [
      backfillMsgC2gDDL,
      backfillConversationDDL,
      backfillGroupDDL,
      backfillContactDDL,
    ]) {
      await db.execute(ddl);
    }
    await db.execute(
      'ALTER TABLE contact ADD COLUMN account_type INTEGER NOT NULL DEFAULT 0',
    );
    await db.insert('contact', {
      'user_id': int.parse(backfillCurrentUid),
      'peer_id': int.parse(backfillPeerUid),
      'nickname': 'Fixture sender',
    });
    await db.insert('group', {
      'id': int.parse(backfillGroupId),
      'owner_uid': int.parse(backfillPeerUid),
      'creator_uid': int.parse(backfillPeerUid),
      'member_count': 2,
      'title': 'Group revoke fixture',
      'created_at': _createdAt,
    });
    await db.execute(messageFtsCreateTableSql(MessageRepo.c2gTable));
    await db.setVersion(40);
    observer = await databaseFactoryFfi.openDatabase(
      sqliteFile,
      options: OpenDatabaseOptions(singleInstance: false),
    );
    SqliteService.setDbForTest(db);
    container = ProviderContainer();
    MessageRepo.setProviderContainer(container);
    MessageService.setProviderContainer(container);
  });
  tearDown(() async {
    container.dispose();
    SqliteService.setDbForTest(null);
    await observer.close();
    await db.close();
    await directory.delete(recursive: true);
  });

  Future<void> reopenAccountDatabase() async {
    SqliteService.setDbForTest(null);
    await observer.close();
    await db.close();
    final file = '${directory.path}/offline.sqlite';
    db = await databaseFactoryFfi.openDatabase(file);
    observer = await databaseFactoryFfi.openDatabase(
      file,
      options: OpenDatabaseOptions(singleInstance: false),
    );
    SqliteService.setDbForTest(db);
  }

  Future<void> persistActionWithoutOriginal({
    required bool verifyRealtime,
  }) async {
    await _exercise(observer, [
      _Round(
        next: _actionSeq,
        rows: [_actionRow()],
        ackIds: const [_action],
        revoked: true,
        deleted: true,
      ),
    ]);
    await reopenAccountDatabase();
    await _observeCommitted(observer, revoked: true, deleted: true);

    final archive = ChatArchiveService(
      api: _PlainGroupArchiveApi(),
      repository: MessageRepo(tableName: MessageRepo.c2gTable),
    );
    final page = await archive.fetchAndPersistHistoryPage(
      chatType: 'c2g',
      peerId: backfillGroupId,
      afterSeq: 0,
    );
    expect(page.nextSeq, _originalSeq);
    await _observeCommitted(observer, revoked: true, deleted: true);
    if (verifyRealtime) {
      final original = _originalRow();
      expect(
        await MessageService.to.persistInboundMessage({
          ...original,
          'id': _original,
          'type': 'C2G',
        }),
        isTrue,
      );
      await _observeCommitted(observer, revoked: true, deleted: true);
      expect(await observer.query('conversation'), isEmpty);

      const replyId = '1817128709888509002';
      expect(
        await MessageService.to.persistInboundMessage({
          ...original,
          'id': replyId,
          'msg_id': replyId,
          'type': 'C2G',
          'msg_type': 'quote',
          'conv_seq': _actionSeq + 1,
          'payload': {
            'quote_text': '已记录更新',
            'quote_msg': {'id': _original, 'text': _term},
          },
        }),
        isTrue,
      );
      final visible = (await observer.query(MessageRepo.c2gTable)).single;
      expect(visible['id'].toString(), replyId);
      final reply = jsonDecode(visible['payload'] as String) as Map;
      expect(reply['quote_text'], '已记录更新');
      expect(reply['quote_msg'], isNull);
      expect(
        (await observer.query('conversation')).single['last_msg_id'].toString(),
        replyId,
      );
    }
  }

  _registerRealtimeRevokeCases(() => db, () => observer);

  test('独立撤回在冷库提交并跨重启阻止归档和实时原文恢复', () async {
    await persistActionWithoutOriginal(verifyRealtime: true);
  });

  test('旧仅为我删除记录无需补造原行即可确认独立撤回', () async {
    await db.transaction(
      (txn) => LocalMessageHide.record(
        txn,
        AccountLocalTaskOwner.capture().storageDigest,
        MessageRepo.c2gTable,
        _original,
        requiresPfv3: false,
      ),
    );
    await persistActionWithoutOriginal(verifyRealtime: false);
  });

  test('旧库群聊撤回隐藏历史和新引用中的原文，保留回复正文', () async {
    final messages = MessageService.to;
    final original = {..._originalRow(), 'id': _original, 'type': 'C2G'};
    Map<String, dynamic> quote(
      String id,
      int sourceSequence,
      String sourceId,
    ) => {
      ...original,
      'id': id,
      'msg_id': id,
      'conv_seq': sourceSequence,
      'msg_type': 'quote',
      'payload': {
        'quote_text': '回复正文',
        'quote_msg': {'id': int.parse(sourceId), 'text': _term},
        'quote_msg_author_name': 'Fixture sender',
      },
    };

    const oldReply = '1817128709888509003';
    expect(await messages.persistInboundMessage(original), isTrue);
    expect(
      await messages.persistInboundMessage(quote(oldReply, 43, _original)),
      isTrue,
    );
    await db.update(
      MessageRepo.c2gTable,
      {
        'status': IMBoyMessageStatus.peerRevoked,
        'payload': jsonEncode({'text': '', 'revoke_time': _revokedAt}),
      },
      where: 'id = ?',
      whereArgs: [_original],
    );
    await reopenAccountDatabase();

    Future<Map<String, Object?>> stored(String id) async =>
        (await observer.query(
          MessageRepo.c2gTable,
          where: 'id = ?',
          whereArgs: [id],
        )).single;
    final cached = await stored(oldReply);
    expect(cached['payload'], contains(_term));
    final row = MessageModel.fromJson(cached, fromLocalStore: true);
    final rendered = await row.toTypeMessage();
    expect(rendered.metadata?['quote_text'], '回复正文');
    expect(rendered.metadata?['quote_msg'], isNull);
    expect(rendered.metadata?['quote_msg_author_name'], isNull);

    const newReply = '1817128709888509004';
    expect(
      await messages.persistInboundMessage(quote(newReply, 44, _original)),
      isTrue,
    );
    final payload = jsonDecode((await stored(newReply))['payload'] as String);
    expect(payload['quote_text'], '回复正文');
    expect(payload['quote_msg'], isNull);
    expect(payload['quote_msg_author_name'], isNull);

    const liveReply = '1817128709888509005';
    final legacyLive = quote(liveReply, 45, oldReply);
    legacyLive['payload'] = jsonEncode(legacyLive['payload']);
    expect(await messages.persistInboundMessage(legacyLive), isTrue);
    final active = jsonDecode((await stored(liveReply))['payload'] as String);
    expect(active['quote_msg']['id'], oldReply);
  });

  test('群聊按服务端受理序应用编辑，重启后旧编辑和重试不覆盖', () async {
    final messages = MessageService.to;
    final original = {..._originalRow(), 'id': _original, 'type': 'C2G'};
    expect(await messages.persistInboundMessage(original), isTrue);

    Future<bool> edit(String id, String text, int clock, int? sequence) =>
        messages.persistInboundMessage({
          ...original,
          'id': id,
          'msg_id': id,
          'action': 'message_edit_ack',
          'conv_seq': sequence,
          'server_ts': clock,
          'payload': {
            'original_msg_id': _original,
            'content': text,
            'edited_at': clock,
          },
        });

    Future<void> verify(String text) async {
      final single = (await observer.query(MessageRepo.c2gTable)).single;
      expect(single['id'].toString(), _original);
      expect(single['conv_seq'], _originalSeq);
      final body = jsonDecode(single['payload'] as String) as Map;
      expect(body['text'], text);
      expect((await observer.query('conversation')).single['subtitle'], text);
    }

    const older = '1817128709888509012';
    const newer = '1817128709888509013';
    const latest = '1817128709888509014';
    const legacy = '1817128709888509015';
    expect(await edit(newer, '第二次编辑', _revokedAt, 43), isTrue);
    await verify('第二次编辑');
    await reopenAccountDatabase();

    expect(await edit(older, '第一次编辑', _revokedAt + 1, 42), isTrue);
    expect(await edit(newer, '第二次编辑', _revokedAt, 43), isTrue);
    expect(await edit(legacy, '旧协议编辑', _revokedAt + 2, null), isTrue);
    await verify('第二次编辑');

    expect(await edit(latest, '第三次编辑', _revokedAt, 44), isTrue);
    await verify('第三次编辑');
    await reopenAccountDatabase();
    expect(await edit(newer, '第二次编辑', _revokedAt, 43), isTrue);
    await verify('第三次编辑');
  });

  test('群聊离线编辑先持久化再确认，冷库重启后仍应用最高受理序', () async {
    const early = '1817128709888509016';
    const later = '1817128709888509017';
    const latest = '1817128709888509018';
    await db.execute(
      'CREATE TABLE local_group_edit_version (owner TEXT NOT NULL, '
      'group_id TEXT NOT NULL, sender_id TEXT NOT NULL, source_id TEXT NOT NULL, '
      'edit_seq INTEGER NOT NULL, PRIMARY KEY (owner, group_id, sender_id, source_id))',
    );
    await db.insert('local_group_edit_version', {
      'owner': AccountLocalTaskOwner.capture().storageDigest,
      'group_id': backfillGroupId,
      'sender_id': backfillPeerUid,
      'source_id': _original,
      'edit_seq': 41,
    });
    Map<String, dynamic> edit(String id, int seq, String body, int stamp) => {
      ..._row(id: id, sequence: seq, createdAt: stamp, acceptedAt: stamp),
      'action': 'message_edit_ack',
      'offline_edit': true,
      'payload': {
        'original_msg_id': _original,
        'content': body,
        'edited_at': stamp,
      },
    };
    Future<void> verifyApplied(String text) async {
      final original = (await observer.query(MessageRepo.c2gTable)).single;
      expect(original['id'].toString(), _original);
      expect(original['conv_seq'], _originalSeq);
      expect(jsonDecode(original['payload'] as String)['text'], text);
      expect((await observer.query('conversation')).single['subtitle'], text);
    }

    await _exercise(
      observer,
      [
        _Round(
          next: 43,
          rows: [
            edit(later, 43, '离线较新编辑', _revokedAt),
            edit(early, 42, '离线较早编辑', _revokedAt + 1),
          ],
          ackIds: const [later, early],
          revoked: false,
          observe: () async {
            expect(await observer.query(MessageRepo.c2gTable), isEmpty);
            expect(await observer.query('conversation'), isEmpty);
            final edit = (await observer.query('local_group_edit_version'))
                .single;
            expect(edit['edit_seq'], 43);
            expect(edit['pending_text'], '离线较新编辑');
          },
        ),
        _Round(
          since: 43,
          next: 44,
          rows: [edit(latest, 44, '离线最新编辑', _revokedAt)],
          ackIds: const [latest],
          revoked: false,
          observe: () async {
            await verifyApplied('离线最新编辑');
            expect(
              await observer.rawQuery(
                'SELECT rowid FROM msg_c2g_fts WHERE text_content MATCH ?',
                ['离线较新编辑'],
              ),
              isEmpty,
            );
            expect(
              await observer.rawQuery(
                'SELECT rowid FROM msg_c2g_fts WHERE text_content MATCH ?',
                ['离线最新编辑'],
              ),
              hasLength(1),
            );
            final edit = (await observer.query('local_group_edit_version'))
                .single;
            expect(edit['edit_seq'], 44);
            expect(edit['pending_text'], isNull);
          },
        ),
      ],
      beforeRound: (index) async {
        if (index != 1) return;
        await reopenAccountDatabase();
        expect(
          await MessageService.to.persistInboundMessage({
            ..._originalRow(),
            'id': _original,
            'type': 'C2G',
          }),
          isTrue,
        );
        await verifyApplied('离线较新编辑');
        await observer.update(
          MessageRepo.c2gTable,
          {
            'e2ee': jsonEncode({
              MessageModel.localSenderDidKey: 'synthetic-sender-device',
            }),
          },
          where: 'id = ?',
          whereArgs: [_original],
        );
        await MessageService.to
            .getMessageRepo('C2G')
            .waitForFtsReindexForTest();
        expect(
          await observer.rawQuery(
            'SELECT rowid FROM msg_c2g_fts WHERE text_content MATCH ?',
            ['离线较新编辑'],
          ),
          hasLength(1),
        );
      },
    );
    await reopenAccountDatabase();
    await verifyApplied('离线最新编辑');
  });

  test('已撤回的离线编辑无正文并优先阻止本页旧编辑恢复', () async {
    const older = '1817128709888509019';
    const withdrawn = '1817128709888509020';
    Map<String, dynamic> edit(
      String id,
      int sequence,
      Object marker,
      Map<String, dynamic> payload,
    ) => {
      ..._row(
        id: id,
        sequence: sequence,
        createdAt: _revokedAt,
        acceptedAt: _revokedAt,
      ),
      'action': 'message_edit_ack',
      'offline_edit': marker,
      'payload': {'original_msg_id': _original, ...payload},
    };
    await _exercise(observer, [
      _Round(
        next: 43,
        rows: [
          edit(older, 42, true, {'content': '较早编辑', 'edited_at': _acceptedAt}),
          edit(withdrawn, 43, 'revoked', {'revoked_at': _revokedAt}),
        ],
        ackIds: const [older, withdrawn],
        revoked: true,
        deleted: true,
      ),
    ]);
    await reopenAccountDatabase();
    expect(
      await MessageService.to.persistInboundMessage({
        ..._originalRow(),
        'id': _original,
        'type': 'C2G',
      }),
      isTrue,
    );
    await _observeCommitted(observer, revoked: true, deleted: true);
    expect(await observer.query('conversation'), isEmpty);
  });

  test('尚未核实的离线编辑不显示、不确认，也不推进游标', () async {
    const pending = '1817128709888509021';
    final edit = {
      ..._row(
        id: pending,
        sequence: 43,
        createdAt: _revokedAt,
        acceptedAt: _revokedAt,
      ),
      'action': 'message_edit_ack',
      'offline_edit': 'pending',
      'payload': <String, dynamic>{},
    };
    await _exercise(observer, [
      _Round(
        next: 43,
        rows: [_originalRow(), edit],
        ackIds: const [_original],
        revoked: false,
        complete: false,
      ),
      _Round(
        next: _originalSeq,
        rows: [_originalRow()],
        ackIds: const [_original],
        revoked: false,
      ),
    ]);
  });

  test('群归档补页恢复冷库编辑，只提交同一授权页的可见控制', () async {
    Map<String, dynamic> action(
      String id,
      int seq,
      String classification,
      Map<String, dynamic> payload,
    ) => {
      ..._row(
        id: id,
        sequence: seq,
        createdAt: _revokedAt,
        acceptedAt: _revokedAt,
      ),
      'chat_type': 'c2g',
      'group_id': backfillGroupId,
      'action': 'message_edit_ack',
      'history_action': classification,
      'payload': payload,
    };
    final pages = <int, List<Map<String, dynamic>>>{
      _originalSeq: [
        action('1817128709888509022', 43, 'group_edit', {
          'original_msg_id': _original,
          'content': '归档较新编辑',
          'edited_at': _revokedAt,
        }),
        action('1817128709888509023', 42, 'group_edit', {
          'original_msg_id': _original,
          'content': '归档较早编辑',
          'edited_at': _revokedAt + 1,
        }),
        action('1817128709888509024', 44, 'group_edit_skipped', {}),
      ],
      0: [
        {..._originalRow(), 'chat_type': 'c2g', 'group_id': backfillGroupId},
      ],
      44: [
        action('1817128709888509025', 45, 'group_edit_revoked', {
          'original_msg_id': _original,
          'revoked_at': _revokedAt + 2,
        }),
      ],
    };
    final archive = ChatArchiveService(
      api: _GroupEditionArchiveApi(pages),
      repository: MessageRepo(tableName: MessageRepo.c2gTable),
    );
    Future<void> pull(int after, int next) async {
      final page = await archive.fetchAndPersistHistoryPage(
        chatType: 'c2g',
        peerId: backfillGroupId,
        afterSeq: after,
      );
      expect(page.nextSeq, next);
    }

    await pull(_originalSeq, 44);
    expect(await observer.query(MessageRepo.c2gTable), isEmpty);
    await reopenAccountDatabase();
    await pull(0, _originalSeq);
    await pull(_originalSeq, 44);
    final rendered = (await observer.query(MessageRepo.c2gTable)).single;
    expect(rendered['id'].toString(), _original);
    expect(rendered['conv_seq'], _originalSeq);
    expect(jsonDecode(rendered['payload'] as String)['text'], '归档较新编辑');
    await pull(44, 45);
    await pull(_originalSeq, 44);
    final terminal = (await observer.query(MessageRepo.c2gTable)).single;
    expect(terminal['id'].toString(), _original);
    expect(terminal['status'], IMBoyMessageStatus.peerRevoked);
    expect(jsonDecode(terminal['payload'] as String)['text'], isEmpty);
  });

  test('通知排队期间群消息已撤回时不向平台提交原文', () async {
    const channel = MethodChannel('dexterous.com/flutter/local_notifications');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    final initialization = Completer<void>();
    final resume = Completer<void>();
    final displayed = <String>[];
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'initialize':
          if (!initialization.isCompleted) initialization.complete();
          await resume.future;
          return true;
        case 'getActiveNotifications':
          return [];
        case 'show':
          displayed.add((call.arguments as Map)['body'] as String);
          return null;
      }
      return null;
    });
    final notificationLease = container.listen(
      notificationServiceProvider,
      (_, _) {},
    );
    addTearDown(() {
      notificationLease.close();
      messenger.setMockMethodCallHandler(channel, null);
      debugDefaultTargetPlatformOverride = null;
    });

    final incoming = {..._originalRow(), 'id': _original, 'type': 'C2G'};
    try {
      expect(await MessageService.to.persistInboundMessage(incoming), isTrue);
      await initialization.future.timeout(const Duration(seconds: 5));
      await db.update(
        MessageRepo.c2gTable,
        {'status': IMBoyMessageStatus.peerRevoked, 'payload': '{}'},
        where: 'id = ?',
        whereArgs: [_original],
      );
      final row = (await observer.query(MessageRepo.c2gTable)).single;
      expect(row['status'], IMBoyMessageStatus.peerRevoked);
      resume.complete();

      const next = '1817128709888509011';
      expect(
        await MessageService.to.persistInboundMessage({
          ...incoming,
          'id': next,
          'msg_id': next,
          'conv_seq': 43,
          'payload': {'text': '后续有效消息'},
        }),
        isTrue,
      );
      await container
          .read(notificationServiceProvider)
          .show(title: 'Fixture barrier', body: '队列验证结束');
      expect(displayed, ['后续有效消息', '队列验证结束']);
    } finally {
      if (!resume.isCompleted) resume.complete();
    }
  });

  test('正常离线拉取先写原消息撤回状态再确认同批两个投递 ID', () async {
    await _exercise(observer, [
      _Round(
        next: _actionSeq,
        rows: [_originalRow(terminal: true), _actionRow()],
        ackIds: const [_original, _action],
        revoked: true,
      ),
    ]);
  });

  test('游标越过原消息后先更新缓存原行再确认独立撤回动作', () async {
    await _exercise(observer, [
      _Round(
        next: _originalSeq,
        rows: [_originalRow()],
        ackIds: const [_original],
        revoked: false,
      ),
      _Round(
        since: _originalSeq,
        next: _actionSeq,
        rows: [_actionRow()],
        ackIds: const [_action],
        revoked: true,
      ),
    ]);
  });

  test('仅为我删除后仍确认正常撤回动作且不重建原行', () async {
    await _exercise(
      observer,
      [
        _Round(
          next: _originalSeq,
          rows: [_originalRow()],
          ackIds: const [_original],
          revoked: false,
        ),
        _Round(
          since: _originalSeq,
          next: _actionSeq,
          rows: [_actionRow()],
          ackIds: const [_action],
          revoked: true,
          deleted: true,
        ),
      ],
      beforeRound: (round) async {
        if (round == 1) {
          final repo = MessageRepo(tableName: MessageRepo.c2gTable);
          expect(await repo.deleteForMe(_original), 1);
        }
      },
    );
  });
}
