/// G-13.1 回归：`GroupMemberRepo.save()` 命中已存在行时走 `update()`，
/// account 列曾用 `json['account'].toString()` —— null 被序列化成字符串
/// `"null"` 落库（脏数据，后续按 account 查询/合并会错配）。
///
/// 修复后契约（`parseModelNullableString`，null→null 语义）：
///   - json 含 account=null → 落库值必须是 SQL NULL，不是字符串 "null"
///   - json 含 account='非空' → 落库值等于原值（有值时不变）
///   - json 不含 account key → 旧值原样保留（containsKey 语义不回归）
///
/// 夹具：sqflite_common_ffi 内存库 + `SqliteService.setDbForTest` 注入，
/// 走真实 `GroupMemberRepo.save()`（repo 方法均经 `SqliteService.to` 单例）。
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

/// 与客户端 upgrade.sql v19 等价的最小 group_member schema
///（同族测试 group_member_mute_persistence_test.dart 的夹具）。
const String _groupMemberDDL = '''
  CREATE TABLE group_member (
    id INTEGER,
    group_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    nickname TEXT DEFAULT '',
    avatar TEXT DEFAULT '',
    sign TEXT DEFAULT '',
    account TEXT DEFAULT '',
    invite_code TEXT DEFAULT '',
    alias TEXT DEFAULT '',
    description TEXT DEFAULT '',
    role INTEGER DEFAULT 1,
    is_join INTEGER DEFAULT 1,
    join_mode TEXT DEFAULT '',
    status INTEGER DEFAULT 1,
    updated_at INTEGER DEFAULT 0,
    created_at INTEGER DEFAULT 0,
    mute_until INTEGER DEFAULT NULL,
    PRIMARY KEY (group_id, user_id)
  )
''';

Future<Database> _openMemoryDb() async {
  sqfliteFfiInit();
  final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
  await db.execute(_groupMemberDDL);
  return db;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('GroupMemberRepo.save/update account null 持久化契约 (G-13.1)', () {
    late Database db;

    setUp(() async {
      SharedPreferences.setMockInitialValues({Keys.currentUid: '100'});
      await StorageService.init();
      db = await _openMemoryDb();
      SqliteService.setDbForTest(db);
    });

    tearDown(() async {
      SqliteService.setDbForTest(null);
      await db.close();
    });

    Future<String?> accountOfRow() async {
      final rows = await db.query(
        GroupMemberRepo.tableName,
        columns: [GroupMemberRepo.account],
        where:
            '${GroupMemberRepo.groupId} = ? AND ${GroupMemberRepo.userId} = ?',
        whereArgs: ['10', '100'],
      );
      expect(rows, hasLength(1), reason: '前置：该 (group_id,user_id) 行已存在');
      return rows.single[GroupMemberRepo.account] as String?;
    }

    test('QR persists exact tenure and refuses older cards', () async {
      const newest = {
        'id': 1,
        'group_id': '10',
        'user_id': '100',
        'account': 'latest',
        'journal_member_epoch': '3',
        'journal_member_version': '9007199254740995',
      };
      final repo = GroupMemberRepo();
      Future<bool> save(Map<String, dynamic> member) =>
          repo.saveOwnQrMembership(
            member,
            group: '10',
            owner: '100',
            isCurrent: () => true,
          );

      expect(await save(newest), isTrue);
      expect(
        await db.transaction(
          (txn) => GroupJournalTenureStore.read(txn, '100', '10'),
        ),
        (epoch: BigInt.from(3), version: BigInt.parse('9007199254740995')),
      );
      expect(
        await save({
          ...newest,
          'account': 'stale',
          'journal_member_version': '9007199254740994',
        }),
        isFalse,
      );
      expect(
        await save({
          'id': 1,
          'group_id': '10',
          'user_id': '100',
          'account': 'legacy',
        }),
        isFalse,
      );
      expect(await accountOfRow(), 'latest');
    });

    test('QR account change rolls back both tenure and member row', () async {
      var checks = 0;
      await expectLater(
        GroupMemberRepo().saveOwnQrMembership(
          {
            'id': 1,
            'group_id': '10',
            'user_id': '100',
            'journal_member_epoch': '3',
            'journal_member_version': '5',
          },
          group: '10',
          owner: '100',
          isCurrent: () => checks++ == 0,
        ),
        throwsStateError,
      );
      expect(await db.query(GroupMemberRepo.tableName), isEmpty);
      expect(
        await db.transaction(
          (txn) => GroupJournalTenureStore.read(txn, '100', '10'),
        ),
        isNull,
      );
    });

    test('account=null（key 存在）→ 落库为 SQL NULL，而非字符串 "null"', () async {
      // 前置：先落一行带 account 的成员（save → insert 分支）
      await GroupMemberRepo().save({
        'id': 1,
        'group_id': 10,
        'user_id': 100,
        'nickname': 'tester',
        'account': 'acct-100',
        'created_at': 1700000000000,
        'updated_at': 1700000000000,
      });
      expect(await accountOfRow(), 'acct-100');

      // 服务端推了个 account=null 的成员更新（save → update 分支）
      await GroupMemberRepo().save({
        'group_id': 10,
        'user_id': 100,
        'account': null,
      });

      final account = await accountOfRow();
      expect(
        account,
        isNull,
        reason:
            'account=null 必须落库为 NULL；'
            '旧实现 null.toString() 会写入字符串 "null"（G-13.1 脏数据）',
      );
      expect(account, isNot('null'), reason: '字符串 "null" 是本次修复的目标缺陷，必须消除');
    });

    test('account=非空 → 落库为原值（有值时不变）', () async {
      await GroupMemberRepo().save({
        'group_id': 10,
        'user_id': 100,
        'nickname': 'tester',
        'account': 'acct-old',
        'created_at': 1700000000000,
      });
      await GroupMemberRepo().save({
        'group_id': 10,
        'user_id': 100,
        'account': 'acct-new',
      });

      expect(await accountOfRow(), 'acct-new');
    });

    test('json 不含 account key → 旧值原样保留', () async {
      await GroupMemberRepo().save({
        'group_id': 10,
        'user_id': 100,
        'nickname': 'tester',
        'account': 'acct-keep',
        'created_at': 1700000000000,
      });
      await GroupMemberRepo().save({
        'group_id': 10,
        'user_id': 100,
        'nickname': 'renamed',
      });

      expect(await accountOfRow(), 'acct-keep');
    });
  });
}
