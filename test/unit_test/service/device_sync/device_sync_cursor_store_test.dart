import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/device_sync/device_cursor_key.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_machine.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_store.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _key = DeviceCursorKey(
  environment: 'dev',
  uid: '100',
  did: 'device-A',
  partitionKey: 'c2c:100:200',
);

const _otherDidKey = DeviceCursorKey(
  environment: 'dev',
  uid: '100',
  did: 'device-B',
  partitionKey: 'c2c:100:200',
);

DeviceSyncCursorMachine bootstrappedMachine() =>
    DeviceSyncCursorMachine(key: _key)
      ..beginBootstrap(committedSeq: 40, bootstrapFrom: 20);

/// M08 GAP-1 / T08 G2: the applied_seq write shares the SQLite transaction
/// with the message inserts — commit promotes both, failure rolls back both.
void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  late Database db;
  late DeviceSyncCursorStore store;

  setUp(() async {
    db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    await db.execute('''
      CREATE TABLE sync_g2_probe_message (
        msg_id TEXT PRIMARY KEY,
        body TEXT
      )
    ''');
    store = DeviceSyncCursorStore(db);
    await store.ensureTable();
  });

  tearDown(() async {
    await db.close();
  });

  test(
    'canonical DDL is idempotent and row-keyed by the full cursor_key',
    () async {
      await store.ensureTable(); // second run must not fail
      await db.transaction((txn) async {
        await store.persistInTransaction(
          txn,
          bootstrappedMachine(),
          updatedAtMs: 1,
        );
      });
      // A different did is its own row — never addressable as _key's row, and
      // a fresh machine for it starts from zero (no cross-did inheritance).
      await db.transaction((txn) async {
        await store.persistInTransaction(
          txn,
          DeviceSyncCursorMachine(key: _otherDidKey),
          updatedAtMs: 2,
        );
      });

      final loadedA = await store.load(_key);
      expect(loadedA!.watermarks.appliedSeq, 20);
      final loadedB = await store.load(_otherDidKey);
      expect(loadedB!.phase, DeviceSyncPhase.bootstrap);
      expect(loadedB.watermarks.appliedSeq, 0);
      final rows = await db.query(DeviceSyncCursorStore.tableName);
      expect(rows, hasLength(2));
    },
  );

  test(
    'applied advance commits atomically WITH the message insert (G2)',
    () async {
      final machine = bootstrappedMachine();
      await db.transaction((txn) async {
        // Message persistence for the same logical batch, SAME transaction.
        await txn.insert('sync_g2_probe_message', <String, dynamic>{
          'msg_id': 'm-1',
          'body': 'hello',
        });
        machine.markApplied(30, lastEventId: 'evt-30');
        await store.persistInTransaction(txn, machine, updatedAtMs: 1000);
      });

      final msg = await db.query(
        'sync_g2_probe_message',
        where: 'msg_id = ?',
        whereArgs: ['m-1'],
      );
      expect(msg, hasLength(1));
      final persisted = await store.load(_key);
      expect(persisted!.watermarks.appliedSeq, 30);
      expect(persisted.lastEventId, 'evt-30');
    },
  );

  test(
    'message insert failure rolls back the applied advance (G2 red line)',
    () async {
      // Anchor the cursor at applied=20 in its own committed transaction.
      final machine = bootstrappedMachine();
      await db.transaction((txn) async {
        await store.persistInTransaction(txn, machine, updatedAtMs: 1000);
      });
      await db.insert('sync_g2_probe_message', <String, dynamic>{
        'msg_id': 'dup',
        'body': 'pre-existing',
      });

      await expectLater(
        db.transaction((txn) async {
          await txn.insert('sync_g2_probe_message', <String, dynamic>{
            'msg_id': 'm-2',
            'body': 'fresh',
          });
          machine.markApplied(30);
          await store.persistInTransaction(txn, machine, updatedAtMs: 2000);
          // Duplicate primary key → the whole transaction (messages AND the
          // applied write) must roll back together.
          await txn.insert('sync_g2_probe_message', <String, dynamic>{
            'msg_id': 'dup',
            'body': 'conflict',
          });
        }),
        throwsA(anything),
      );

      final persisted = await store.load(_key);
      expect(persisted, isNotNull);
      expect(persisted!.watermarks.appliedSeq, 20); // pre-claim value
      final msgs = await db.query('sync_g2_probe_message');
      expect(msgs, hasLength(1)); // only the pre-transaction row
      expect(machine.watermarks.appliedSeq, 30); // in-memory claim, never ACKed
    },
  );

  test('upsert replaces without duplicating rows', () async {
    final machine = bootstrappedMachine();
    await db.transaction((txn) async {
      await store.persistInTransaction(txn, machine, updatedAtMs: 1);
    });
    machine.markApplied(35);
    await db.transaction((txn) async {
      await store.persistInTransaction(txn, machine, updatedAtMs: 2);
    });
    final rows = await db.query(DeviceSyncCursorStore.tableName);
    expect(rows, hasLength(1));
    expect(rows.single['applied_seq'], 35);
  });

  test(
    'delete clears the cursor row and loadForDevice scopes by device',
    () async {
      await db.transaction((txn) async {
        await store.persistInTransaction(
          txn,
          bootstrappedMachine(),
          updatedAtMs: 1,
        );
      });

      final forA = await store.loadForDevice(
        environment: 'dev',
        uid: '100',
        did: 'device-A',
      );
      expect(forA, hasLength(1));
      final forB = await store.loadForDevice(
        environment: 'dev',
        uid: '100',
        did: 'device-B',
      );
      expect(forB, isEmpty);

      expect(await store.delete(_key), 1);
      expect(await store.load(_key), isNull);
    },
  );
}
