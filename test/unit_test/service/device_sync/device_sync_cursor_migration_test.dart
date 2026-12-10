import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_machine.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_store.dart';
import 'package:imboy/service/migrations/downgrade_edges_v42.dart';
import 'package:imboy/service/migrations/manifest_all.dart';
import 'package:imboy/service/migrations/upgrade_edges_v42.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../../fixtures/sqlite_migration/migration_inventory.dart';

/// M08A v42 迁移注册：device_sync_cursor 进入迁移清单（单一真源生成器
/// 已由迁移门 --check 守护），本测试钉住边声明、升级执行效果与配对降级。
void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('v42 upgrade edge', () {
    test('manifest carries the edge and pairs it with a downgrade', () {
      final upgrade = kMigrationManifest.edge(41, 42);
      expect(upgrade, isNotNull);
      expect(upgrade!.id, 'upgrade_v42_device_sync_cursor');
      expect(upgrade.reversible, isTrue);
      expect(kMigrationManifest.edge(42, 41), isNotNull);
      // 契约测试守护：清单最新版本 == SqliteService._dbVersion。
      expect(kMigrationManifest.latestVersion, kInventoryCurrentDbVersion);
    });

    test('upgrade SQL is the canonical store DDL verbatim', () {
      final edge = kUpgradeEdgesV42.single;
      expect(edge.sql, contains(deviceSyncCursorDdl));
      expect(edge.sql.endsWith('PRAGMA user_version = 42;\n'), isTrue);
      expect(edge.sqlStatements.length, 2);
    });

    test(
      'applying the edge at v41 creates the table and bumps user_version',
      () async {
        final db = await databaseFactory.openDatabase(
          inMemoryDatabasePath,
          options: OpenDatabaseOptions(singleInstance: false),
        );
        addTearDown(db.close);
        // 最小 v41 站位：本测试只关心 v42 边的执行效果，不重建整条迁移链
        //（全链构建由 schema golden 与迁移门覆盖）。
        await db.execute('PRAGMA user_version = 41');
        for (final sql in kUpgradeEdgesV42.single.sqlStatements) {
          await db.execute(sql);
        }
        expect(await db.getVersion(), 42);

        final info = await db.rawQuery('PRAGMA table_info(device_sync_cursor)');
        final columns = info.map((row) => row['name'] as String).toSet();
        expect(
          columns,
          containsAll([
            'env',
            'uid',
            'did',
            'partition_key',
            'committed_seq',
            'applied_seq',
            'acked_seq',
            'phase',
            'last_event_id',
            'history_window',
            'updated_at',
          ]),
        );
        final key = info.where((row) => (row['pk'] as int) > 0).toList()
          ..sort((a, b) => (a['pk'] as int).compareTo(b['pk'] as int));
        expect(
          key.map((row) => row['name']).join(','),
          'env,uid,did,partition_key',
        );

        // 行级写入回读：机器 toRow 形态可直接落库（与 store 持久化同构）。
        final machine = DeviceSyncCursorMachine.fromRow(<String, Object?>{
          'env': 'dev',
          'uid': '100',
          'did': 'device-A',
          'partition_key': 'c2c:100:200',
          'committed_seq': 0,
          'applied_seq': 0,
          'acked_seq': 0,
          'phase': 'bootstrap',
          'last_event_id': '',
          'history_window': 0,
        });
        await db.insert(
          DeviceSyncCursorStore.tableName,
          machine.toRow(1),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        final rows = await db.query(DeviceSyncCursorStore.tableName);
        expect(rows, hasLength(1));
      },
    );

    test(
      'paired downgrade drops the table and restores user_version 41',
      () async {
        final db = await databaseFactory.openDatabase(
          inMemoryDatabasePath,
          options: OpenDatabaseOptions(singleInstance: false),
        );
        addTearDown(db.close);
        await db.execute('PRAGMA user_version = 41');
        for (final sql in kUpgradeEdgesV42.single.sqlStatements) {
          await db.execute(sql);
        }
        for (final sql in kDowngradeEdgesV42.single.sqlStatements) {
          await db.execute(sql);
        }
        expect(await db.getVersion(), 41);
        final tables = await db.rawQuery(
          "SELECT name FROM sqlite_master WHERE type='table' "
          "AND name='device_sync_cursor'",
        );
        expect(tables, isEmpty);
      },
    );
  });

  group('v42 invariants via SchemaContract', () {
    test('v42 golden carries the device_sync_cursor structure', () async {
      final db = await databaseFactory.openDatabase(
        inMemoryDatabasePath,
        options: OpenDatabaseOptions(singleInstance: false),
      );
      addTearDown(db.close);
      await db.execute('PRAGMA user_version = 41');
      for (final sql in kUpgradeEdgesV42.single.sqlStatements) {
        await db.execute(sql);
      }
      // golden 由 schema_contract_test 生成守护；此处断言其登记事实。
      final golden = File('test/fixtures/sqlite_migration/schema/v42.json');
      expect(golden.existsSync(), isTrue);
      expect(golden.readAsStringSync(), contains('device_sync_cursor'));
    });
  });
}
