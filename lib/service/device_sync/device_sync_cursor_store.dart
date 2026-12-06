import 'package:sqflite_common/sqlite_api.dart'
    show ConflictAlgorithm, Database, Transaction;

import 'device_cursor_key.dart';
import 'device_sync_cursor_machine.dart';

/// Canonical DDL for the L4 device-cursor table.
///
/// Rows are keyed by the FULL cursor_key (env, uid, did, partition_key), so a
/// new did is physically unable to inherit another did's row (T04 §5).
///
/// SCHEMA GOVERNANCE NOTE (M08): this card ships the machine DORMANT — the
/// server does not advertise `journal_device_cursor` yet, the engine is never
/// constructed, and this table is therefore never created on user devices.
/// Migration-manifest registration (schema v42+) is deferred to the wiring
/// card that activates the machine, after the C-04 storage-path owner
/// decision (ADR-4) freezes. Tests create the table from this exact DDL.
const String deviceSyncCursorDdl = '''
CREATE TABLE IF NOT EXISTS device_sync_cursor (
  env TEXT NOT NULL,
  uid TEXT NOT NULL,
  did TEXT NOT NULL,
  partition_key TEXT NOT NULL,
  committed_seq INTEGER NOT NULL DEFAULT 0,
  applied_seq INTEGER NOT NULL DEFAULT 0,
  acked_seq INTEGER NOT NULL DEFAULT 0,
  phase TEXT NOT NULL DEFAULT 'bootstrap',
  last_event_id TEXT NOT NULL DEFAULT '',
  history_window INTEGER NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (env, uid, did, partition_key)
)
''';

/// SQLite persistence for the three watermarks.
///
/// THE invariant-carrying operation is [persistInTransaction]: the machine
/// state (applied advance included) is written on the SAME DatabaseExecutor
/// (Transaction) that persists the messages. If the message inserts fail and
/// the transaction rolls back, the applied position rolls back with it —
/// this is the T08 G2 closure (no more fire-and-forget cursor gradient).
class DeviceSyncCursorStore {
  DeviceSyncCursorStore(this.db);

  final Database db;

  static const String tableName = 'device_sync_cursor';

  /// Idempotent creation from the canonical DDL. Production activation is
  /// gated by the manifest contract; see the class docs for the migration
  /// governance note.
  Future<void> ensureTable() async {
    await db.execute(deviceSyncCursorDdl);
  }

  /// Load the machine for [key], or null when this cursor_key has no row
  /// (brand-new did — bootstrap is mandatory; no cross-did inheritance).
  Future<DeviceSyncCursorMachine?> load(DeviceCursorKey key) async {
    final rows = await db.query(
      tableName,
      where: 'env = ? AND uid = ? AND did = ? AND partition_key = ?',
      whereArgs: [key.environment, key.uid, key.did, key.partitionKey],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return DeviceSyncCursorMachine.fromRow(rows.first);
  }

  /// Upsert the machine state INSIDE [txn] — the caller's message-persisting
  /// transaction (T08 G2). The executor must be the transaction itself;
  /// passing the bare database is rejected because an applied advance that
  /// escapes the message transaction would reopen the G2 durability gap.
  Future<void> persistInTransaction(
    Transaction txn,
    DeviceSyncCursorMachine machine, {
    required int updatedAtMs,
  }) async {
    final row = machine.toRow(updatedAtMs);
    await txn.insert(
      tableName,
      row,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Remove a cursor row (REVOKED clearing / account-environment teardown).
  Future<int> delete(DeviceCursorKey key) => db.delete(
    tableName,
    where: 'env = ? AND uid = ? AND did = ? AND partition_key = ?',
    whereArgs: [key.environment, key.uid, key.did, key.partitionKey],
  );

  /// Enumerate stored cursors for an account scope (env+uid+did). Read side
  /// for observability and recovery tooling; the sync path itself always
  /// goes through [load] per key.
  Future<List<DeviceSyncCursorMachine>> loadForDevice({
    required String environment,
    required String uid,
    required String did,
  }) async {
    final rows = await db.query(
      tableName,
      where: 'env = ? AND uid = ? AND did = ?',
      whereArgs: [environment, uid, did],
    );
    return rows.map(DeviceSyncCursorMachine.fromRow).toList(growable: false);
  }
}
