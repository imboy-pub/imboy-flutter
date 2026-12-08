import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/group/group_list/group_list_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
