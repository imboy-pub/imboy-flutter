import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';
import 'conversation_authority_actions_support.dart';

const _peerId = 8000;
const _headId = 94601;
const _headTime = 1700000000100;
const _summary = 'local decrypted summary';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, authorityTestUid);
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    db = await openFixtureDatabaseAtVersion(version: 32);
    SqliteService.setDbForTest(db);
  });

  tearDown(() async {
    SqliteService.setDbForTest(null);
    await db.close();
  });

  Future<void> seedHead({
    String subtitle = _summary,
    int? messageStatus,
    String? storedPeer,
    bool hiddenMessage = false,
    Map<String, dynamic>? storedPayload,
  }) async {
    final conversation = await insertConversationFixture(
      peerId: _peerId,
      type: 'C2C',
      lastTime: _headTime,
    );
    await ConversationRepo().updateById(conversation.id, {
      ConversationRepo.lastMsgId: '$_headId',
      ConversationRepo.subtitle: subtitle,
    });
    if (messageStatus != null) {
      await seedMessageFixture(
        db,
        type: 'C2C',
        uk3: conversation.uk3,
        autoId: _headId,
        msgId: _headId,
        status: messageStatus,
        own: true,
      );
    }
    if (storedPayload != null) {
      await db.update(
        MessageRepo.c2cTable,
        {MessageRepo.payload: jsonEncode(storedPayload)},
        where: '${MessageRepo.id} = ?',
        whereArgs: [_headId],
      );
    }
    if (storedPeer != null) {
      await db.update(
        MessageRepo.c2cTable,
        {MessageRepo.to: storedPeer},
        where: '${MessageRepo.id} = ?',
        whereArgs: [_headId],
      );
    }
    if (hiddenMessage) {
      await db.transaction(
        (txn) => LocalMessageHide.record(
          txn,
          AccountLocalTaskOwner.capture(uid: authorityTestUid).storageDigest,
          MessageRepo.c2cTable,
          '$_headId',
          requiresPfv3: true,
        ),
      );
    }
  }

  Future<void> syncHead({
    int headId = _headId,
    int serverTime = _headTime,
    Map<String, dynamic> lastMessage = const {},
  }) async {
    final api = FakeConversationApi()
      ..entries = [
        {
          'conversation_id': '$_peerId',
          'conversation_type': 'c2c',
          'server_ts': serverTime,
          'last_msg_id': '$headId',
          'last_msg': lastMessage,
        },
      ];
    final container = containerWithFixture(api);
    await container
        .read(conversationProvider.notifier)
        .syncAuthoritativeConversations(trigger: 'test_cold_pull');
  }

  Future<void> expectHead(
    String summary, {
    int headId = _headId,
    int time = _headTime,
    bool withoutRawPreview = false,
  }) async {
    final stored = await ConversationRepo().findByPeerId('C2C', '$_peerId');
    expect(stored, isNotNull);
    expect(stored!.lastMsgId, '$headId');
    expect(stored.lastTime, time);
    expect(stored.subtitle, summary);
    expect(stored.content, summary);
    if (withoutRawPreview) {
      expect(stored.payload?['authoritative']['last_msg'], isEmpty);
    }
  }

  test(
    'opaque authority keeps the already decrypted summary of the same head',
    () async {
      await seedHead(messageStatus: IMBoyMessageStatus.sent);
      await syncHead();
      await expectHead(_summary);
    },
  );

  test(
    'opaque authority repairs a blank summary from the local same head',
    () async {
      await seedHead(subtitle: '', messageStatus: IMBoyMessageStatus.sent);
      await syncHead();
      await expectHead('m-$_headId');
    },
  );

  test('opaque authority does not repair from another peer', () async {
    await seedHead(
      subtitle: '',
      messageStatus: IMBoyMessageStatus.sent,
      storedPeer: '8009',
    );
    await syncHead();
    await expectHead('');
  });

  test(
    'opaque authority does not retain content without a local message',
    () async {
      await seedHead();
      await syncHead();
      await expectHead('');
    },
  );

  test('authoritative text cannot restore a revoked head', () async {
    await seedHead(messageStatus: IMBoyMessageStatus.myRevoked);
    await syncHead(lastMessage: {'text': 'stale text'});
    await expectHead('', withoutRawPreview: true);
  });

  test('authoritative text cannot restore a locally deleted head', () async {
    await seedHead(messageStatus: IMBoyMessageStatus.sent, hiddenMessage: true);
    await syncHead(lastMessage: {'text': 'stale text'});
    await expectHead('', withoutRawPreview: true);
  });

  test(
    'authority cannot restore an expired burn head without a tombstone',
    () async {
      await seedHead(
        messageStatus: IMBoyMessageStatus.sent,
        storedPayload: {'text': _summary, 'burn': true, 'burn_after_ms': 5000},
      );
      await syncHead(lastMessage: {'text': 'stale text'});
      await expectHead('', withoutRawPreview: true);
    },
  );

  test(
    'authoritative text can update or clear the summary of the same head',
    () async {
      await seedHead(messageStatus: IMBoyMessageStatus.sent);
      await syncHead(lastMessage: {'text': 'updated text'});
      await expectHead('updated text');
      await syncHead(lastMessage: {'text': ''});
      await expectHead('');
      await syncHead(lastMessage: {'text': 'updated again'});
      await expectHead('updated again');
    },
  );

  test(
    'authoritative terminal head survives stale preview and pin updates',
    () async {
      await seedHead(messageStatus: IMBoyMessageStatus.sent);
      final repo = ConversationRepo();
      final beforeTerminal = (await repo.findByPeerId('C2C', '$_peerId'))!;
      await syncHead(
        lastMessage: {
          'status': IMBoyMessageStatus.myRevoked,
          'text': 'stale text',
        },
      );
      await expectHead('');

      await syncHead();
      await expectHead('');
      await syncHead(lastMessage: {'text': 'stale text'});
      await expectHead('');

      final pin = containerWithFixture(FakeConversationApi())
          .read(conversationProvider.notifier);
      expect(await pin.setConversationPinned(beforeTerminal, true), isTrue);
      var current = (await repo.findByPeerId('C2C', '$_peerId'))!;
      expect(current.isPinned, isTrue);
      expect(current.payload?['authoritative']['last_msg'], isEmpty);
      await syncHead();
      await expectHead('');
      await syncHead(lastMessage: {'text': 'stale text'});
      await expectHead('');
      current = (await repo.findByPeerId('C2C', '$_peerId'))!;
      expect(current.payload?['authoritative']['last_msg'], isEmpty);

      await syncHead(
        headId: _headId + 1,
        serverTime: _headTime + 1000,
        lastMessage: {'text': 'new head'},
      );
      await expectHead('new head', headId: _headId + 1, time: _headTime + 1000);
      current = (await repo.findByPeerId('C2C', '$_peerId'))!;
      expect(
        current.payload?['authoritative'],
        isNot(contains('terminal_head_id')),
      );
    },
  );

  test(
    'an authoritative empty new head never stores accompanying text',
    () async {
      await syncHead(lastMessage: {'msg_type': 'empty', 'text': 'stale text'});
      await expectHead('');
      await syncHead(lastMessage: {'text': 'stale text'});
      await expectHead('');
    },
  );

  for (final matchesCurrent in [true, false]) {
    test(
      'legacy terminal applies only to its known head ($matchesCurrent)',
      () async {
        await seedHead(messageStatus: IMBoyMessageStatus.sent);
        final repo = ConversationRepo();
        final current = (await repo.findByPeerId('C2C', '$_peerId'))!;
        await repo.updateById(current.id, {
          ConversationRepo.subtitle: '',
          ConversationRepo.payload: {
            'authoritative': {
              'last_msg': {
                'id': '${matchesCurrent ? _headId : _headId - 1}',
                'status': IMBoyMessageStatus.myRevoked,
                'text': 'stale text',
              },
            },
          },
        });
        await syncHead();
        await expectHead(matchesCurrent ? '' : 'm-$_headId');
      },
    );
  }

  test('a newer opaque head does not reuse another message summary', () async {
    await seedHead(messageStatus: IMBoyMessageStatus.sent);
    await syncHead(headId: _headId + 1, serverTime: _headTime + 1000);
    await expectHead('', headId: _headId + 1, time: _headTime + 1000);
  });

  test(
    'an older different head cannot replace the current preview or time',
    () async {
      await seedHead(messageStatus: IMBoyMessageStatus.sent);
      await syncHead(
        headId: _headId - 1,
        serverTime: _headTime - 1000,
        lastMessage: {
          'text': 'stale text',
          'status': IMBoyMessageStatus.myRevoked,
        },
      );
      await expectHead(_summary);
      await syncHead();
      await expectHead(_summary);
    },
  );

  test(
    'an older terminal report clears the same head without moving its time',
    () async {
      await seedHead(messageStatus: IMBoyMessageStatus.sent);
      await syncHead(
        serverTime: _headTime - 1000,
        lastMessage: {
          'text': 'stale text',
          'status': IMBoyMessageStatus.myRevoked,
        },
      );
      await expectHead('', withoutRawPreview: true);
      await syncHead();
      await expectHead('', withoutRawPreview: true);
      await syncHead(lastMessage: {'text': 'stale text'});
      await expectHead('', withoutRawPreview: true);
    },
  );
}
