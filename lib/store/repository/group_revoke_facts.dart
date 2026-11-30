import 'package:sqflite_sqlcipher/sqflite.dart';

/// Account-local C2G terminal facts from authorized server projections.
abstract final class GroupRevokeFacts {
  static const _table = 'local_group_revoke_fact';

  static Future<int?> read(
    DatabaseExecutor db, {
    required String ownerDigest,
    required String groupId,
    required String sourceId,
    required String sender,
  }) => _read(db, ownerDigest, groupId, sourceId, sender: sender);

  static Future<bool> quoteIsRevoked(
    DatabaseExecutor db, {
    required String ownerDigest,
    required String groupId,
    required String sourceId,
  }) async => await _read(db, ownerDigest, groupId, sourceId) != null;

  static Future<int?> _read(
    DatabaseExecutor db,
    String ownerDigest,
    String groupId,
    String sourceId, {
    String? sender,
  }) async {
    final tables = await db.rawQuery(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
      [_table],
    );
    if (tables.isEmpty) return null;

    final rows = await db.query(
      _table,
      columns: ['revoked_at'],
      where:
          'owner_digest = ? AND group_id = ? AND source_id = ?'
          '${sender == null ? '' : ' AND sender_id = ?'}',
      whereArgs: [ownerDigest, groupId, sourceId, ?sender],
      limit: 1,
    );
    return rows.firstOrNull?['revoked_at'] as int?;
  }

  /// Record only a server-authorized action or a canonical original projection.
  /// Later projections retain the first terminal time and the known action ID.
  static Future<void> record(
    Transaction txn, {
    required String ownerDigest,
    required String groupId,
    required String sourceId,
    required String sender,
    required int revokedAt,
    required String? actionId,
  }) async {
    await txn.execute(
      'CREATE TABLE IF NOT EXISTS $_table ('
      'owner_digest TEXT NOT NULL, group_id TEXT NOT NULL, '
      'source_id TEXT NOT NULL, sender_id TEXT NOT NULL, '
      'action_id TEXT, revoked_at INTEGER NOT NULL CHECK (revoked_at > 0), '
      'PRIMARY KEY (owner_digest, group_id, source_id, sender_id))',
    );
    await txn.rawInsert(
      'INSERT INTO $_table '
      '(owner_digest, group_id, source_id, sender_id, action_id, revoked_at) '
      'VALUES (?, ?, ?, ?, ?, ?) '
      'ON CONFLICT (owner_digest, group_id, source_id, sender_id) '
      'DO UPDATE SET action_id = excluded.action_id '
      'WHERE $_table.action_id IS NULL AND excluded.action_id IS NOT NULL',
      [ownerDigest, groupId, sourceId, sender, actionId, revokedAt],
    );
  }
}
