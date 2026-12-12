import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/group/group_list/group_list_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// G-02：memberLeave self 分支的清理合同。
///
/// 自己退群（S2C group_member_leave 的 leave_uid == 当前账号）此前只删
/// group_member + group 两行——会话与 C2G 消息残留，会话列表仍显示该
/// 群、残留消息仍可被引用/发送。期望：复用 GroupDetailService.cleanData
/// 的既有清理语义（会话+消息事务清理、refresh_conversations 广播），
/// 不重写清理逻辑。
void main() {
  late Database db;
  const gid = '9007199254741015';
  const uid = '9007199254740995';

  setUp(() async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: uid});
    await StorageService.init();
    sqfliteFfiInit();
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    SqliteService.setDbForTest(db);
    await db.execute('''
      CREATE TABLE "group" (
        id TEXT NOT NULL, type INTEGER, join_limit INTEGER,
        content_limit INTEGER, owner_uid TEXT, creator_uid TEXT,
        member_max INTEGER, member_count INTEGER, introduction TEXT,
        avatar TEXT, title TEXT, status INTEGER,
        updated_at INTEGER, created_at INTEGER
      )
    ''');
    await db.execute(
      'CREATE TABLE group_notice (id INTEGER PRIMARY KEY, group_id INTEGER NOT NULL)',
    );
    await db.execute('''
      CREATE TABLE group_member (
        id INTEGER, group_id TEXT, user_id TEXT, nickname TEXT,
        avatar TEXT, sign TEXT, account TEXT, invite_code TEXT,
        alias TEXT, description TEXT, role INTEGER, is_join INTEGER,
        join_mode TEXT, status INTEGER, mute_until INTEGER,
        updated_at INTEGER, created_at INTEGER
      )
    ''');
    await db.execute('''
      CREATE TABLE conversation (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        user_id INTEGER,
        peer_id INTEGER,
        avatar TEXT,
        title TEXT,
        subtitle TEXT,
        region TEXT,
        sign TEXT,
        unread_num INTEGER,
        mention_unread INTEGER DEFAULT 0,
        is_muted INTEGER DEFAULT 0,
        "type" TEXT,
        msg_type TEXT,
        is_show INTEGER,
        last_time INTEGER,
        last_msg_id INTEGER,
        last_msg_status INTEGER,
        payload TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE msg_c2g (
        auto_id INTEGER PRIMARY KEY,
        id INTEGER NOT NULL,
        msg_type TEXT,
        from_id INTEGER,
        to_id INTEGER,
        conversation_uk3 TEXT,
        e2ee TEXT,
        payload TEXT,
        created_at INTEGER,
        topic_id INTEGER,
        status INTEGER,
        is_author INTEGER,
        type TEXT DEFAULT 'C2G',
        action TEXT DEFAULT '',
        conv_seq INTEGER,
        accepted_at INTEGER,
        CONSTRAINT uk_MsgId UNIQUE (id)
      )
    ''');
  });

  tearDown(() async {
    SqliteService.setDbForTest(null);
    await db.close();
  });

  test(
    'WAL leave preserves a newer tenure and atomically clears its own tenure',
    () async {
      FlutterSecureStorage.setMockInitialValues({});
      MessageS2CService.resetS2CDedupForTest();
      await db.insert('group', {'id': gid, 'member_count': 1});
      await db.insert('group_member', {'group_id': gid, 'user_id': uid});
      await db.insert('msg_c2g', {
        'id': 3001,
        'conversation_uk3': 'C2G_${uid}_$gid',
        'payload': '{}',
      });
      Map<String, dynamic> frame(String version) => {
        'id': 's2cnotice:wal-leave-$version',
        'type': 'S2C',
        'action': 'group_member_leave',
        'from': uid,
        'to': uid,
        'payload': {
          'gid': gid,
          'leave_uid': uid,
          'leave_epoch': '3',
          'leave_version': version,
        },
      };
      await expectLater(
        MessageS2CService.switchS2C(frame('4'), propagateErrors: true),
        throwsA(isA<UnsupportedError>()),
      );
      Map<String, dynamic> tenure(String version, String actor) => {
        'id': 's2cnotice:tenure-$version-$actor',
        'type': 'S2C',
        'action': 'group_member_tenure',
        'from': uid,
        'to': uid,
        'payload': {
          'gid': gid,
          'user_id': actor,
          'journal_member_epoch': '3',
          'journal_member_version': version,
        },
      };
      await expectLater(
        MessageS2CService.switchS2C(tenure('3', '7'), propagateErrors: true),
        throwsFormatException,
      );
      await MessageS2CService.switchS2C(
        tenure('5', uid),
        propagateErrors: true,
      );
      await MessageS2CService.switchS2C(
        tenure('3', uid),
        propagateErrors: true,
      );
      await MessageS2CService.switchS2C(frame('4'), propagateErrors: true);
      expect(await db.query('group_member'), hasLength(1));
      expect(await db.query('msg_c2g'), hasLength(1));
      await MessageS2CService.switchS2C(frame('6'), propagateErrors: true);
      expect(await db.query('group_member'), isEmpty);
      expect(await db.query('msg_c2g'), isEmpty);
      expect(
        await db.transaction(
          (txn) => GroupJournalTenureStore.read(txn, uid, gid),
        ),
        GroupJournalTenureStore.parse('3', '6'),
      );
    },
  );

  test('G-02: 自己退群清理会话与消息并广播 refresh_conversations', () async {
    // 种子：群 + 自己的成员行 + 会话 + 两条 C2G 消息
    await db.insert('group', {'id': gid, 'member_count': 5});
    await db.insert('group_member', {'group_id': gid, 'user_id': uid});
    await db.insert('conversation', {
      'user_id': int.parse(uid),
      'peer_id': int.parse(gid),
      'type': 'C2G',
      'title': '残留群会话',
      'is_show': 1,
    });
    const uk3 = 'C2G_${uid}_$gid';
    await db.insert('msg_c2g', {
      'id': 1001,
      'conversation_uk3': uk3,
      'from_id': int.parse(gid),
      'to_id': int.parse(uid),
      'payload': '{"text":"旧消息"}',
    });
    await db.insert('msg_c2g', {
      'id': 1002,
      'conversation_uk3': uk3,
      'from_id': int.parse(uid),
      'to_id': int.parse(gid),
      'payload': '{"text":"旧消息2"}',
    });

    final chatEvents = <ChatExtendEvent>[];
    final sub = AppEventBus.on<ChatExtendEvent>().listen(chatEvents.add);
    try {
      await GroupListService().memberLeave(groupId: gid, userId: uid);
      // broadcast 流异步分发，让出一轮微任务再断言
      await Future<void>.delayed(Duration.zero);
    } finally {
      await sub.cancel();
    }

    final conversations = await db.query('conversation');
    expect(conversations, isEmpty, reason: '自己退群后会话不得残留（否则会话列表仍显示该群）');
    final messages = await db.query('msg_c2g');
    expect(messages, isEmpty, reason: '自己退群后 C2G 消息不得残留');
    final groups = await db.query('group');
    expect(groups, isEmpty);
    final members = await db.query('group_member');
    expect(members, isEmpty);

    expect(
      chatEvents,
      contains(
        isA<ChatExtendEvent>()
            .having((e) => e.type, 'type', 'refresh_conversations')
            .having((e) => e.payload['uk3'], 'uk3', uk3),
      ),
      reason: '须广播 refresh_conversations 让会话列表立即移除该群',
    );
  });

  test('G-02: 自己退群但会话不存在时仍兜底删消息且不抛异常', () async {
    await db.insert('group', {'id': gid, 'member_count': 1});
    await db.insert('group_member', {'group_id': gid, 'user_id': uid});
    // 会话行缺失（对齐 cleanData 的兜底分支）：消息仍须按 uk3 删除
    const uk3 = 'C2G_${uid}_$gid';
    await db.insert('msg_c2g', {
      'id': 2001,
      'conversation_uk3': uk3,
      'payload': '{}',
    });

    await GroupListService().memberLeave(groupId: gid, userId: uid);

    expect(await db.query('msg_c2g'), isEmpty);
    expect(await db.query('group'), isEmpty);
    expect(await db.query('group_member'), isEmpty);
  });
}
