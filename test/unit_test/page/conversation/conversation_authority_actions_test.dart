import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';
import 'conversation_authority_actions_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database db;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, authorityTestUid);
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    db = await openFixtureDatabaseAtVersion(version: 32);
    SqliteService.setDbForTest(db);
  });

  tearDownAll(() async {
    SqliteService.setDbForTest(null);
    await db.close();
  });

  setUp(() async {
    await SqliteService.to.delete(
      ConversationRepo.tableName,
      where: '${ConversationRepo.userId} = ?',
      whereArgs: <Object?>[authorityTestUid],
    );
  });

  group('Conversation authority actions', () {
    test('免打扰等待数据库事务期间切号，不写入旧账号偏好', () async {
      final visible = await insertConversationFixture(
        peerId: 8007,
        type: 'C2C',
        lastTime: 1000,
      );
      final entered = Completer<void>();
      final release = Completer<void>();
      final held = db.transaction((_) async {
        entered.complete();
        await release.future;
      });
      await entered.future;
      final pending = ConversationRepo().setMutedForPeer('C2C', '8006', true);
      final rejected = expectLater(pending, throwsStateError);
      final hidden = ConversationRepo().hideForAccount(
        account: authorityTestUid,
        kind: 'C2C',
        peer: visible.peerId,
      );
      await Future<void>.delayed(Duration.zero);
      await StorageService.to.setString(Keys.currentUid, 'another-account');
      release.complete();
      try {
        await held;
        await rejected;
        expect(await hidden, isFalse);
        final original = await db.query(
          'conversation',
          where: 'id = ?',
          whereArgs: [visible.id],
        );
        expect(original.single['is_show'], 1);
        expect(
          await db.query(
            'conversation',
            where: 'peer_id = ?',
            whereArgs: [8006],
          ),
          isEmpty,
        );
      } finally {
        await StorageService.to.setString(Keys.currentUid, authorityTestUid);
      }
    });

    test('先保存免打扰再收首消息，补齐身份且保留静音', () async {
      final repo = ConversationRepo();
      await repo.setMutedForPeer('C2C', '8004', true);
      final incoming = ConversationModel(
        id: 0,
        peerId: 8004,
        type: 'C2C',
        title: 'First sender',
        avatar: 'authorized-avatar-reference',
        subtitle: 'First message',
        msgType: 'text',
        lastTime: 1000,
        lastMsgId: 'first-message',
        unreadNum: 1,
        payload: const {},
      );
      final stored = await repo.save(incoming);
      expect(stored.title, incoming.title);
      expect(stored.avatar, incoming.avatar);
      expect(stored.subtitle, incoming.subtitle);
      expect(stored.isMuted, 1);
      expect(stored.isShow, 1);
      expect(stored.unreadNum, 1);
    });

    test('隐藏写入按账号和对象寻址，不使用另一账号的本地行号', () async {
      final row = await insertConversationFixture(
        peerId: 8005,
        type: 'C2C',
        lastTime: 1000,
      );
      await db.update(
        'conversation',
        {'user_id': 'another-account'},
        where: 'id = ?',
        whereArgs: [row.id],
      );
      expect(
        await ConversationRepo().hideForAccount(
          account: authorityTestUid,
          kind: 'C2C',
          peer: '8005',
        ),
        isFalse,
      );
      final rows = await db.query(
        'conversation',
        where: 'id = ?',
        whereArgs: [row.id],
      );
      expect(rows.single['is_show'], 1);
      await db.delete('conversation', where: 'id = ?', whereArgs: [row.id]);
    });

    test('首条消息之前保存免打扰，不新增可见空会话', () async {
      final repo = ConversationRepo();
      await repo.setMutedForPeer('C2C', '8001', true);
      final stored = await repo.findByPeerId('C2C', '8001');
      expect(stored, isNotNull);
      expect(stored!.isMuted, 1);
      expect(stored.isShow, 0);
      expect(stored.unreadNum, 0);
      await repo.setMutedForPeer('C2C', '8001', false);
      expect((await repo.findByPeerId('C2C', '8001'))!.isMuted, 0);
    });

    test('免打扰保留消息、未读和会话可见性', () async {
      final row = await insertConversationFixture(
        peerId: 8002,
        type: 'C2G',
        lastTime: 1000,
      );
      final repo = ConversationRepo();
      await repo.setMutedForPeer('C2G', '8002', true);
      final stored = (await repo.findById(row.id))!;
      expect(stored.isMuted, 1);
      expect(stored.lastTime, row.lastTime);
      expect(stored.subtitle, row.subtitle);
      expect(stored.isShow, row.isShow);
      expect(stored.payload, row.payload);
    });

    test('免打扰写入失败抛出错误且原状态不变', () async {
      final repo = ConversationRepo();
      await repo.setMutedForPeer('C2C', '8003', false);
      await db.execute(
        '''CREATE TRIGGER reject_mute BEFORE UPDATE OF is_muted
        ON conversation BEGIN SELECT RAISE(ABORT, 'test write failure'); END''',
      );
      try {
        await expectLater(
          repo.setMutedForPeer('C2C', '8003', true),
          throwsA(isA<DatabaseException>()),
        );
        expect((await repo.findByPeerId('C2C', '8003'))!.isMuted, 0);
      } finally {
        await db.execute('DROP TRIGGER reject_mute');
      }
    });

    test('移除忙态防重且失败后可以重试', () async {
      final gate = Completer<bool>();
      final api = FakeConversationApi()..deleteGate = gate;
      final conversation = await insertConversationFixture(
        peerId: 7001,
        type: 'C2G',
        lastTime: 1000,
      );
      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );
      addTearDown(container.dispose);
      container.listen(conversationProvider, (_, _) {});
      final notifier = container.read(conversationProvider.notifier);
      final first = notifier.deleteConversationRemote(conversation);
      final second = notifier.deleteConversationRemote(conversation);
      expect(identical(first, second), isTrue);
      expect(api.deleteCalls, hasLength(1));
      gate.complete(false);
      expect(await first, isFalse);
      expect((await ConversationRepo().findById(conversation.id))!.isShow, 1);
      api.deleteGate = null;
      expect(await notifier.deleteConversationRemote(conversation), isTrue);
      expect(api.deleteCalls, hasLength(2));
      expect((await ConversationRepo().findById(conversation.id))!.isShow, 0);
    });

    test('移除请求抛错时保留本地会话并释放忙态', () async {
      final api = FakeConversationApi()..deleteThrows = true;
      final conversation = await insertConversationFixture(
        peerId: 7002,
        type: 'C2C',
        lastTime: 1000,
      );
      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );
      addTearDown(container.dispose);
      container.listen(conversationProvider, (_, _) {});
      final notifier = container.read(conversationProvider.notifier);
      expect(await notifier.deleteConversationRemote(conversation), isFalse);
      expect((await ConversationRepo().findById(conversation.id))!.isShow, 1);
      api.deleteThrows = false;
      expect(await notifier.deleteConversationRemote(conversation), isTrue);
    });

    test('ConversationState 应将置顶会话排在更晚时间的未置顶会话前', () {
      final pinned = ConversationModel(
        id: 1,
        peerId: 2001,
        avatar: '',
        title: 'pinned-peer',
        subtitle: 'pinned',
        type: 'C2C',
        msgType: 'text',
        lastTime: 1000,
        lastMsgId: 'msg-1',
        unreadNum: 0,
        payload: {
          'authoritative': {'is_pinned': true},
        },
      );
      final recent = ConversationModel(
        id: 2,
        peerId: 2002,
        avatar: '',
        title: 'recent-peer',
        subtitle: 'recent',
        type: 'C2C',
        msgType: 'text',
        lastTime: 3000,
        lastMsgId: 'msg-2',
        unreadNum: 0,
        payload: {
          'authoritative': {'is_pinned': false},
        },
      );

      final state = ConversationState(
        conversationMap: <String, ConversationModel>{
          pinned.uk3: pinned,
          recent.uk3: recent,
        },
      );

      expect(state.conversations.first.peerId, '2001');
      expect(state.conversations.last.peerId, '2002');
    });

    test('authoritative pull 缺少本地会话时不得推断为删除', () async {
      final api = FakeConversationApi()
        ..entries = const <Map<String, dynamic>>[];
      await insertConversationFixture(
        peerId: 3001,
        type: 'C2C',
        lastTime: 1000,
      );

      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );
      final keepAlive = container.listen(conversationProvider, (_, prev) {});

      await container
          .read(conversationProvider.notifier)
          .syncAuthoritativeConversationList(trigger: 'test_pull');

      final stored = await ConversationRepo().findByPeerId('C2C', '3001');
      final visible = await ConversationRepo().list();

      expect(stored, isNotNull);
      expect(stored!.isShow, 1);
      expect(visible.where((c) => c.peerId == '3001'), hasLength(1));
      expect(
        container.read(conversationProvider).conversationMap[stored.uk3],
        isNotNull,
      );

      keepAlive.close();
      container.dispose();
    });

    test('authoritative pull 应恢复隐藏会话并刷新置顶排序', () async {
      final api = FakeConversationApi()
        ..entries = <Map<String, dynamic>>[
          {
            'conversation_id': '4001',
            'conversation_type': 'c2c',
            'server_ts': 2000,
            'last_msg_id': 14001,
            'last_msg': {'text': 'hello hidden'},
            'is_pinned': 1,
          },
          {
            'conversation_id': '4002',
            'conversation_type': 'c2c',
            'server_ts': 5000,
            'last_msg_id': 14002,
            'last_msg': {'text': 'hello recent'},
            'is_pinned': 0,
          },
        ];

      await insertConversationFixture(
        peerId: 4001,
        type: 'C2C',
        lastTime: 1000,
        isShow: false,
      );
      await insertConversationFixture(
        peerId: 4002,
        type: 'C2C',
        lastTime: 1000,
      );

      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );
      final keepAlive = container.listen(conversationProvider, (_, prev) {});

      await container
          .read(conversationProvider.notifier)
          .syncAuthoritativeConversationList(trigger: 'test_restore');

      final restored = await ConversationRepo().findByPeerId('C2C', '4001');
      final conversations = container.read(conversationProvider).conversations;

      expect(restored, isNotNull);
      expect(restored!.isShow, 1);
      expect(restored.isPinned, isTrue);
      expect(conversations, hasLength(2));
      expect(conversations.first.peerId, '4001');
      expect(conversations.first.isPinned, isTrue);

      keepAlive.close();
      container.dispose();
    });

    test('服务端删除失败时不应修改本地会话可见性', () async {
      final api = FakeConversationApi()..deleteResult = false;
      final conversation = await insertConversationFixture(
        peerId: 5001,
        type: 'C2C',
        lastTime: 1000,
      );

      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );

      final ok = await container
          .read(conversationProvider.notifier)
          .deleteConversationRemote(conversation);
      final stored = await ConversationRepo().findByPeerId('C2C', '5001');

      expect(ok, isFalse);
      expect(api.deleteCalls.single, {
        'conversation_id': '5001',
        'type': 'C2C',
      });
      expect(stored, isNotNull);
      expect(stored!.isShow, 1);

      container.dispose();
    });

    test('服务端置顶失败时不应提前改本地 payload', () async {
      final api = FakeConversationApi()..pinResult = false;
      final conversation = await insertConversationFixture(
        peerId: 6001,
        type: 'C2C',
        lastTime: 1000,
        isPinned: false,
      );

      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );

      final ok = await container
          .read(conversationProvider.notifier)
          .setConversationPinned(conversation, true);
      final stored = await ConversationRepo().findByPeerId('C2C', '6001');

      expect(ok, isFalse);
      expect(api.pinCalls.single, {'conversation_id': '6001', 'type': 'C2C'});
      expect(stored, isNotNull);
      expect(stored!.isPinned, isFalse);

      container.dispose();
    });

    test('J17.a: 明确 pin=true/false 分别落服务端真源并可回读排序', () async {
      final api = FakeConversationApi();
      final conversation = await insertConversationFixture(
        peerId: 6101,
        type: 'C2C',
        lastTime: 1000,
        isPinned: false,
      );

      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );
      final keepAlive = container.listen(conversationProvider, (_, prev) {});

      // 明确目标 true（非 toggle）：成功后本地 authoritative 真源回读
      // is_pinned=true，且会话排序进位（置顶优先于更晚的未置顶）。
      final pinned = await container
          .read(conversationProvider.notifier)
          .setConversationPinned(conversation, true);
      expect(pinned, isTrue);
      expect(api.pinCalls.single, {'conversation_id': '6101', 'type': 'C2C'});
      final afterPin = await ConversationRepo().findByPeerId('C2C', '6101');
      expect(afterPin, isNotNull);
      expect(afterPin!.isPinned, isTrue);
      expect(
        (afterPin.payload?['authoritative'] as Map?)?['is_pinned'],
        isTrue,
      );
      container
          .read(conversationProvider.notifier)
          .applyConversationSnapshot(afterPin.copyWith(lastTime: 900));
      // replaceConversation 走 100ms 批量 Timer，等 flush 后再断言排序。
      await Future<void>.delayed(const Duration(milliseconds: 200));
      expect(
        container.read(conversationProvider).conversations.first.peerId,
        '6101',
      );

      // 明确目标 false：unpin 调用明确，真源回读翻回。
      final unpinned = await container
          .read(conversationProvider.notifier)
          .setConversationPinned(afterPin, false);
      expect(unpinned, isTrue);
      expect(api.unpinCalls.single, {'conversation_id': '6101', 'type': 'C2C'});
      final afterUnpin = await ConversationRepo().findByPeerId('C2C', '6101');
      expect(afterUnpin, isNotNull);
      expect(afterUnpin!.isPinned, isFalse);

      // 工作区成员向量：C2G 会话同 API 通道，type 明确 c2g。
      final groupConversation = await insertConversationFixture(
        peerId: 6102,
        type: 'C2G',
        lastTime: 800,
      );
      final groupPinned = await container
          .read(conversationProvider.notifier)
          .setConversationPinned(groupConversation, true);
      expect(groupPinned, isTrue);
      expect(api.pinCalls.last, {'conversation_id': '6102', 'type': 'C2G'});
      final groupRow = await ConversationRepo().findByPeerId('C2G', '6102');
      expect(groupRow, isNotNull);
      expect(groupRow!.isPinned, isTrue);

      keepAlive.close();
      container.dispose();
    });

    for (final hardDelete in [false, true]) {
      test(
        'late pull respects ${hardDelete ? 'local deletion' : 'remote hide'}',
        () async {
          final api = _DelayedConversationApi();
          final conversation = await insertConversationFixture(
            peerId: hardDelete ? 6213 : 6211,
            type: 'C2C',
            lastTime: 1000,
          );
          await seedMessageFixture(
            db,
            type: conversation.type,
            uk3: conversation.uk3,
            autoId: hardDelete ? 16213 : 16211,
            msgId: hardDelete ? 16213 : 16211,
            status: 11,
            own: false,
          );
          final container = ProviderContainer(
            overrides: [
              conversationProvider.overrideWith(
                () => _DelayedPullNotifier(api),
              ),
            ],
          );
          final keepAlive = container.listen(conversationProvider, (_, _) {});
          addTearDown(() {
            keepAlive.close();
            container.dispose();
          });
          final notifier = container.read(conversationProvider.notifier);
          final pull = notifier.syncAuthoritativeConversationList();
          await api.requested.future;
          try {
            if (hardDelete) {
              expect(
                await ConversationRepo().deleteConversation(conversation),
                1,
              );
            } else {
              expect(
                await notifier.deleteConversationRemote(conversation),
                isTrue,
              );
            }
          } finally {
            api.response.complete([
              {
                'conversation_id': conversation.peerId,
                'conversation_type': 'c2c',
                'server_ts': 1000,
                'last_msg_id': hardDelete ? '16213' : '16211',
                'last_msg': {'text': 'discarded preview'},
              },
              {
                'conversation_id': '6212',
                'conversation_type': 'c2c',
                'server_ts': 2000,
                'last_msg_id': '16212',
              },
            ]);
            await pull;
          }
          final repo = ConversationRepo();
          final stored = await repo.findByPeerId('C2C', conversation.peerId);
          if (hardDelete) {
            expect(stored, isNull);
          } else {
            expect(stored?.isShow, 0);
            expect(stored?.subtitle, conversation.subtitle);
            expect(stored?.payload, conversation.payload);
          }
          final messages = await db.query(
            'msg_c2c',
            where: 'conversation_uk3 = ?',
            whereArgs: [conversation.uk3],
          );
          expect(messages, hasLength(hardDelete ? 0 : 1));
          expect((await repo.list()).map((entry) => entry.peerId), ['6212']);
          expect(
            container
                .read(conversationProvider)
                .conversations
                .map((entry) => entry.peerId),
            ['6212'],
          );
        },
      );
    }

    test(
      'local list read does not reapply a row deleted during title lookup',
      () async {
        final conversation = await insertConversationFixture(
          peerId: 6214,
          type: 'C2C',
          lastTime: 1000,
        );
        await ConversationRepo().updateById(conversation.id, {
          ConversationRepo.title: '',
        });
        final notifier = _DelayedTitleNotifier();
        final container = ProviderContainer(
          overrides: [conversationProvider.overrideWith(() => notifier)],
        );
        final keepAlive = container.listen(conversationProvider, (_, _) {});
        addTearDown(() {
          keepAlive.close();
          container.dispose();
        });
        final refresh = notifier.conversationsList(recalculateRemind: false);
        await notifier.requested.future.timeout(const Duration(seconds: 5));
        try {
          await ConversationRepo().deleteConversation(conversation);
        } finally {
          notifier.release.complete('discarded title');
        }
        expect(await refresh, isEmpty);
        expect(container.read(conversationProvider).conversations, isEmpty);
      },
    );

    test('J17.b: hidden=true/false 明确目标本地与远端一致，失败可重试', () async {
      final api = FakeConversationApi();
      final conversation = await insertConversationFixture(
        peerId: 6201,
        type: 'C2C',
        lastTime: 1000,
      );

      final container = ProviderContainer(
        overrides: [
          conversationProvider.overrideWith(
            () => TestConversationNotifier(api: api),
          ),
        ],
      );
      final keepAlive = container.listen(conversationProvider, (_, prev) {});
      final notifier = container.read(conversationProvider.notifier);

      // hidden=true：远端 200 → 本地 is_show=0（本地与远端一致）。
      final hidden = await notifier.deleteConversationRemote(conversation);
      expect(hidden, isTrue);
      expect(api.deleteCalls.single, {
        'conversation_id': '6201',
        'type': 'C2C',
      });
      final afterHide = await ConversationRepo().findByPeerId('C2C', '6201');
      expect(afterHide, isNotNull);
      expect(afterHide!.isShow, 0);

      // 防重/失败可重试：先一次失败（本地可见性不动），随后成功同语义。
      api.deleteResult = false;
      final retryFailed = await notifier.deleteConversationRemote(afterHide);
      expect(retryFailed, isFalse);
      final stillHidden = await ConversationRepo().findByPeerId('C2C', '6201');
      expect(stillHidden!.isShow, 0);
      api.deleteResult = true;
      final retryOk = await notifier.deleteConversationRemote(stillHidden);
      expect(retryOk, isTrue);

      // hidden=false：restore 走权威 pull 恢复本地可见性（真源一致）。
      api.entries = <Map<String, dynamic>>[
        {
          'conversation_id': '6201',
          'conversation_type': 'c2c',
          'server_ts': 3000,
          'last_msg_id': 16201,
          'last_msg': {'text': 'restored'},
          'is_pinned': 0,
        },
      ];
      final restored = await notifier.restoreConversationRemote(
        peerId: '6201',
        type: 'C2C',
      );
      expect(restored, isTrue);
      expect(api.restoreCalls.single, {
        'conversation_id': '6201',
        'type': 'C2C',
      });
      final afterRestore = await ConversationRepo().findByPeerId('C2C', '6201');
      expect(afterRestore, isNotNull);
      expect(afterRestore!.isShow, 1);

      keepAlive.close();
      container.dispose();
    });
  });
}

class _DelayedConversationApi extends FakeConversationApi {
  final requested = Completer<void>();
  final response = Completer<List<Map<String, dynamic>>>();

  @override
  Future<List<Map<String, dynamic>>> listMine({int? lastServerTs}) {
    requested.complete();
    return response.future;
  }
}

class _DelayedPullNotifier extends TestConversationNotifier {
  _DelayedPullNotifier(FakeConversationApi api) : super(api: api);

  @override
  Future<String> computeTitle(ConversationModel obj) async => obj.peerId;
}

class _DelayedTitleNotifier extends TestConversationNotifier {
  _DelayedTitleNotifier() : super(api: FakeConversationApi());

  final requested = Completer<void>();
  final release = Completer<String>();

  @override
  Future<String> computeTitle(ConversationModel obj) {
    if (!requested.isCompleted) requested.complete();
    return release.future;
  }
}
