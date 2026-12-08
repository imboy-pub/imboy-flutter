import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/group/group_list/group_list_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// G-04 / G-05：memberJoin 的本地落库与事件合同。
///
/// G-04：WS group_member_join payload 自带 joiner 的 nickname/avatar/
/// account，memberJoin 此前只用 contact（好友表）——非好友成员落库
/// 名/头像全空。期望：**WS payload 优先，contact 仅兜底**；payload
/// 齐全时根本不该再发起 contact enrichment 请求（陌生人 join 每次都
/// 白打一发 user/show）。
///
/// G-05：memberJoin 首次落库成功后必须 fire
/// `GroupMemberUpdateEvent(changeType: 'join')`——消费方
/// GroupAvatarMemberCache 据此按 gid 失效群头像拼图缓存，否则会话
/// 列表头像缺新成员格子（memberLeave 侧已有同款 fire，join 侧缺失）。
void main() {
  late Database db;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: '9007199254740995',
    });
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
      CREATE TABLE contact (
        auto_id INTEGER PRIMARY KEY,
        user_id INTEGER NOT NULL,
        peer_id INTEGER NOT NULL,
        nickname TEXT NOT NULL DEFAULT '',
        avatar TEXT NOT NULL DEFAULT '',
        gender INTEGER NOT NULL DEFAULT 0,
        account TEXT NOT NULL DEFAULT '',
        status TEXT NOT NULL DEFAULT '',
        remark TEXT DEFAULT '',
        tag TEXT DEFAULT '',
        region TEXT DEFAULT '',
        sign TEXT NOT NULL DEFAULT '',
        source TEXT NOT NULL DEFAULT '',
        updated_at INTEGER NOT NULL DEFAULT 0,
        is_friend INTEGER NOT NULL DEFAULT 0,
        is_from INTEGER NOT NULL DEFAULT 0,
        category_id INTEGER NOT NULL DEFAULT 0,
        account_type INTEGER NOT NULL DEFAULT 0,
        last_seen_at INTEGER
      )
    ''');
    // 兜底哨兵：任何漏出的 HTTP 请求都立刻被拒（防真实 socket/超时），
    // 并计数以便断言「payload 齐全时不打 contact enrichment」。
    HttpClient.adapterForTest = _RejectingAdapter();
  });

  tearDown(() async {
    HttpClient.adapterForTest = null;
    SqliteService.setDbForTest(null);
    await db.close();
  });

  test('G-04: join payload 自带昵称头像且本地无该 contact 时落库非空', () async {
    // 非好友成员入群：本地无 contact 行（payload 齐全 → 修后不再发起
    // contact enrichment）。修复前：memberJoin 只读 contact，落库
    // nickname/avatar 全空，会话/成员列表显示空白。
    await db.insert('group', {'id': '9007199254741001', 'member_count': 2});

    final res = await GroupListService().memberJoin(
      groupId: '9007199254741001',
      userId: '9007199254740993',
      nickname: '新来的群友',
      avatar: 'https://cdn.example.com/avatar/newcomer.jpg',
      account: 'acc_newcomer',
    );

    expect(res?['isFirst'], isTrue, reason: '首次落库应返回 isFirst=true');
    final members = await db.query(
      'group_member',
      where: 'group_id = ? and user_id = ?',
      whereArgs: ['9007199254741001', '9007199254740993'],
    );
    expect(members, hasLength(1));
    expect(members.first['nickname'], '新来的群友');
    expect(
      members.first['avatar'],
      'https://cdn.example.com/avatar/newcomer.jpg',
    );
    expect(members.first['alias'], '新来的群友');
    final groups = await db.query(
      'group',
      where: 'id = ?',
      whereArgs: ['9007199254741001'],
    );
    expect(groups.first['member_count'], 3);
    final adapter = HttpClient.adapterForTest! as _RejectingAdapter;
    expect(adapter.requests, 0, reason: 'payload 齐全时不应发起 contact 补拉');
  });

  test('G-04: payload 缺失时回退 contact（好友备注/头像既有语义不回退）', () async {
    await db.insert('group', {'id': '9007199254741002', 'member_count': 1});
    await db.insert('contact', {
      'user_id': 9007199254740995,
      'peer_id': 9007199254740993,
      'nickname': '好友昵称',
      'avatar': 'https://cdn.example.com/avatar/friend.jpg',
      'account': 'acc_friend',
      'sign': '好友签名',
    });

    await GroupListService().memberJoin(
      groupId: '9007199254741002',
      userId: '9007199254740993',
    );

    final members = await db.query(
      'group_member',
      where: 'group_id = ? and user_id = ?',
      whereArgs: ['9007199254741002', '9007199254740993'],
    );
    expect(members, hasLength(1));
    expect(members.first['nickname'], '好友昵称');
    expect(
      members.first['avatar'],
      'https://cdn.example.com/avatar/friend.jpg',
    );
  });

  test('G-05: memberJoin 首次落库成功后 fire join 缓存失效事件', () async {
    await db.insert('group', {'id': '9007199254741003', 'member_count': 2});

    // 消费方合同（group_avatar_cache.dart）：GroupMemberUpdateEvent
    // (changeType: 'join') fire → 按 gid invalidate。这里验证事件源。
    final events = <GroupMemberUpdateEvent>[];
    final sub = AppEventBus.on<GroupMemberUpdateEvent>().listen(events.add);
    try {
      final res = await GroupListService().memberJoin(
        groupId: '9007199254741003',
        userId: '9007199254740993',
        nickname: '事件验证',
      );
      expect(res?['isFirst'], isTrue);
      // broadcast 流异步分发，让出一轮微任务再断言
      await Future<void>.delayed(Duration.zero);
      expect(
        events,
        contains(
          isA<GroupMemberUpdateEvent>()
              .having((e) => e.groupId, 'groupId', '9007199254741003')
              .having((e) => e.userId, 'userId', '9007199254740993')
              .having((e) => e.changeType, 'changeType', 'join'),
        ),
        reason: 'join 落库后必须发 GroupMemberUpdateEvent(join) 失效头像缓存',
      );
    } finally {
      await sub.cancel();
    }
  });

  test('G-05: 重复 join（成员已存在）不重复发 join 事件', () async {
    await db.insert('group', {'id': '9007199254741004', 'member_count': 2});
    await db.insert('group_member', {
      'group_id': '9007199254741004',
      'user_id': '9007199254740993',
      'role': 1,
    });

    final events = <GroupMemberUpdateEvent>[];
    final sub = AppEventBus.on<GroupMemberUpdateEvent>().listen(events.add);
    try {
      final res = await GroupListService().memberJoin(
        groupId: '9007199254741004',
        userId: '9007199254740993',
      );
      expect(res?['isFirst'], isFalse);
      await Future<void>.delayed(Duration.zero);
      expect(
        events.where((e) => e.changeType == 'join'),
        isEmpty,
        reason: '成员集合未变化（重复 join）不应触发缓存失效',
      );
    } finally {
      await sub.cancel();
    }
  });
}

/// 计数并拒绝一切请求的适配器（任何触发都意味着实现走了不该走的路）。
class _RejectingAdapter implements HttpClientAdapter {
  int requests = 0;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? body,
    Future<void>? cancelFuture,
  ) async {
    requests++;
    throw DioException(
      requestOptions: options,
      type: DioExceptionType.cancel,
      message: 'test forbids network',
    );
  }
}
