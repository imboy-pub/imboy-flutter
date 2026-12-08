import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/group/group_list/group_list_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// FL-G01 / G-13.4 毒丸防线：memberLeave 的本地健壮性合同。
///
/// 后台：他人退群 S2C（group_member_leave）经离线批次事务处理
/// （propagateErrors: true），memberLeave 在本地无群行时 `g!` 抛
/// Null check error，会卡死整批消息 ACK 并触发服务端重推循环。
/// 这三个用例钉住期望行为：
/// 1. 本地无群行 → 不抛异常、不产生幽灵群行；
/// 2. member_count 下限 0（对齐领域层负计数规整惯例）；
/// 3. 正常路径 member_count-1 回归保护。
///
/// G-13.2 补充：memberLeave 全函数兜底——任何异常（含 **Error**，
/// 如底层驱动抛的 StateError）都不得逃逸到离线批次事务，否则整批
/// 普通消息不 ACK，服务端重推形成毒丸循环。

/// isOpen=true 但任何查询都抛 Error 的测试哨兵（模拟驱动层故障：
/// sqflite 在句柄关闭/损坏时抛的是 StateError 这类 Error 而非 Exception）。
class _ThrowingErrorDb implements Database {
  @override
  bool get isOpen => true;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('injected driver error');
}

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
  });

  tearDown(() async {
    SqliteService.setDbForTest(null);
    await db.close();
  });

  test('G-13.2: memberLeave 抛 Error 时就地兜底，不向离线批次逃逸', () async {
    // 注入「任何查询都抛 StateError（Error）」的驱动故障。
    // 修复前：StateError 穿透 memberLeave 一路逃到离线批次事务
    // （propagateErrors: true）→ 整批普通消息不 ACK → 毒丸重推循环。
    SqliteService.setDbForTest(_ThrowingErrorDb());
    final leaveEvents = <GroupMemberUpdateEvent>[];
    final sub = AppEventBus.on<GroupMemberUpdateEvent>().listen(
      leaveEvents.add,
    );
    try {
      // 期望：memberLeave 自己吞掉 Error 并完成（离线事务不感知），
      // 退群头像缓存失效事件仍按既有语义 fire（服务器已裁决退群）。
      await GroupListService().memberLeave(
        groupId: '9007199254741010',
        userId: '9007199254740993',
      );
      await Future<void>.delayed(Duration.zero);
      expect(
        leaveEvents.where((e) => e.changeType == 'leave'),
        isNotEmpty,
        reason: '本地兜底后仍须 fire 群头像缓存失效事件',
      );
    } finally {
      await sub.cancel();
      SqliteService.setDbForTest(null);
    }
  });

  test('FL-G01: 本地无群行时 memberLeave 不崩溃且不产生幽灵群行', () async {
    // 群行不存在（新装账号 / 已解散清理 / 群未同步），他人退群通知到达。
    // 修复前：g! 抛 "Null check operator used on a null value"。
    await GroupListService().memberLeave(
      groupId: '9007199254741001',
      userId: '9007199254740993',
    );

    final rows = await db.query('group');
    expect(rows, isEmpty, reason: '不得凭空写出幽灵群行');
  });

  test('FL-G13.4: member_count 为 0 时他人退群不得减成负数', () async {
    await db.insert('group', {'id': '9007199254741002', 'member_count': 0});

    await GroupListService().memberLeave(
      groupId: '9007199254741002',
      userId: '9007199254740993',
    );

    final rows = await db.query(
      'group',
      where: 'id = ?',
      whereArgs: ['9007199254741002'],
    );
    expect(rows, hasLength(1));
    expect(rows.first['member_count'], 0, reason: 'member_count 不得为负');
  });

  test('回归: 正常路径他人退群 member_count-1 且成员行删除', () async {
    await db.insert('group', {'id': '9007199254741003', 'member_count': 5});
    await db.insert('group_member', {
      'group_id': '9007199254741003',
      'user_id': '9007199254740993',
      'role': 1,
    });

    await GroupListService().memberLeave(
      groupId: '9007199254741003',
      userId: '9007199254740993',
    );

    final rows = await db.query(
      'group',
      where: 'id = ?',
      whereArgs: ['9007199254741003'],
    );
    expect(rows.first['member_count'], 4);

    final members = await db.query(
      'group_member',
      where: 'group_id = ? and user_id = ?',
      whereArgs: ['9007199254741003', '9007199254740993'],
    );
    expect(members, isEmpty);
  });
}
