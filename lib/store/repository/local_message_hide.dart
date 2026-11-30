import 'package:imboy/store/repository/message_repo_schema.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

/// Deletion for this device in the current account's SQLite database.
abstract final class LocalMessageHide {
  static const _table = 'local_message_hide';
  static const _c2c = MessageRepoSchema.c2cTable;
  static const legacyBurnIdsKey = 'imboy.deleted_message_ids.v1';
  static const legacyBurnRetentionMs = 24 * 60 * 60 * 1000;

  static Set<String> retainedLegacyBurnIds(List<String> records, int nowMs) {
    final ids = <String>{};
    for (final record in records) {
      final separator = record.lastIndexOf(':');
      if (separator <= 0) continue;
      final deletedAt = int.tryParse(record.substring(separator + 1)) ?? 0;
      if (deletedAt > 0 && nowMs - deletedAt < legacyBurnRetentionMs) {
        ids.add(record.substring(0, separator));
      }
    }
    return ids;
  }

  static const visibleC2cProjectionSql =
      "AND NOT EXISTS (SELECT 1 FROM $_table AS local_hide "
      "WHERE local_hide.owner_digest = ? AND local_hide.message_table = '$_c2c' AND local_hide.message_id = r.msg_id) ";

  static Future<Set<String>> c2cIds(
    DatabaseExecutor db,
    String ownerDigest,
    List<String> ids,
  ) async {
    final placeholders = List.filled(ids.length, '?').join(', ');
    final rows = await db.query(
      _table,
      columns: ['message_id'],
      where:
          'owner_digest = ? AND message_table = ? AND message_id IN ($placeholders)',
      whereArgs: [ownerDigest, _c2c, ...ids],
    );
    return rows.map((row) => row['message_id'] as String).toSet();
  }

  static bool tracks(String messageTable) =>
      messageTable == MessageRepoSchema.c2cTable ||
      messageTable == MessageRepoSchema.c2gTable;

  static Future<bool> tableExists(DatabaseExecutor db) async {
    final tables = await db.rawQuery(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
      [_table],
    );
    return tables.isNotEmpty;
  }

  /// Null means visible. True means a hidden row still requires PFv3 validation.
  static Future<bool?> read(
    DatabaseExecutor db,
    String ownerDigest,
    String messageTable,
    String id,
  ) async {
    final rows = await db.query(
      _table,
      columns: ['requires_pfv3'],
      where: 'owner_digest = ? AND message_table = ? AND message_id = ?',
      whereArgs: [ownerDigest, messageTable, id],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.single['requires_pfv3'] == 1;
  }

  static Future<void> record(
    Transaction txn,
    String ownerDigest,
    String messageTable,
    String id, {
    required bool requiresPfv3,
  }) async {
    await txn.execute(
      'CREATE TABLE IF NOT EXISTS $_table ('
      'owner_digest TEXT NOT NULL, message_table TEXT NOT NULL, '
      'message_id TEXT NOT NULL, requires_pfv3 INTEGER NOT NULL, '
      'PRIMARY KEY (owner_digest, message_table, message_id))',
    );
    await txn.insert(_table, {
      'owner_digest': ownerDigest,
      'message_table': messageTable,
      'message_id': id,
      'requires_pfv3': requiresPfv3 ? 1 : 0,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
  }
}
