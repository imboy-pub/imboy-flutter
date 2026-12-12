import 'package:imboy/modules/enterprise/domain/enterprise_models.dart';
import 'package:imboy/modules/enterprise/infrastructure/enterprise_sqflite_store.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'cs_api.dart';
import 'cs_wal_history.dart';

abstract interface class CsWalCache {
  Future<int> position(String scope);
  Future<List<EnterpriseMessage>> restored(
    String scope,
    String organization,
    String conversation,
    int sequence,
  );
  Future<void> persist(String scope, CsWalMessage row);
  static const pendingPageSize = 64;
  Future<List<CsWalAckTarget>> pending(String scope, {int after = 0});
  Future<void> confirm(String scope, CsWalAckTarget target);
}

/// The existing enterprise message table holds the body. One SQLCipher
/// transaction binds it to its WAL event, advances visibility, and enqueues
/// a device ACK. Network failures cannot roll back locally visible history.
class CsSqliteWalCache implements CsWalCache {
  CsSqliteWalCache._(this._db);

  final Database _db;

  static Future<CsSqliteWalCache> open(Database db) async {
    await db.transaction((tx) async {
      await createEnterpriseTables(tx);
      await tx.execute('''
        CREATE TABLE IF NOT EXISTS enterprise_cs_wal_cursor (
          scope TEXT PRIMARY KEY,
          sequence INTEGER NOT NULL CHECK(sequence >= 0)
        )
      ''');
      await tx.execute('''
        CREATE TABLE IF NOT EXISTS enterprise_cs_wal_row (
          scope TEXT NOT NULL,
          sequence INTEGER NOT NULL CHECK(sequence > 0),
          event_id TEXT NOT NULL,
          message_id TEXT NOT NULL,
          PRIMARY KEY (scope, sequence),
          UNIQUE (scope, event_id),
          UNIQUE (scope, message_id)
        )
      ''');
      await tx.execute('''
        CREATE TABLE IF NOT EXISTS enterprise_cs_wal_pending_ack (
          scope TEXT NOT NULL,
          sequence INTEGER NOT NULL CHECK(sequence > 0),
          event_id TEXT NOT NULL,
          message_id TEXT NOT NULL,
          PRIMARY KEY (scope, sequence)
        )
      ''');
    });
    return CsSqliteWalCache._(db);
  }

  @override
  Future<int> position(String scope) => _position(_db, scope);

  Future<int> _position(DatabaseExecutor db, String scope) async {
    final rows = await db.query(
      'enterprise_cs_wal_cursor',
      columns: ['sequence'],
      where: 'scope = ?',
      whereArgs: [scope],
      limit: 1,
    );
    return rows.isEmpty ? 0 : rows.single['sequence'] as int;
  }

  @override
  Future<List<EnterpriseMessage>> restored(
    String scope,
    String organization,
    String conversation,
    int sequence,
  ) async {
    final index = await _db.rawQuery(
      '''
      SELECT r.sequence, r.message_id, p.sequence AS pending
      FROM enterprise_cs_wal_row r
      LEFT JOIN enterprise_cs_wal_pending_ack p
        ON (p.scope,p.sequence)=(r.scope,r.sequence)
      WHERE r.scope=? AND r.sequence<=? ORDER BY r.sequence
    ''',
      [scope, sequence],
    );
    final messages = await EnterpriseSqfliteStore(_db)
        .messages(organization, conversation);
    final byId = {for (final row in messages) row.id: row};
    final result = <EnterpriseMessage>[];
    for (final row in index) {
      final body = byId[row['message_id']];
      if (body == null || row['sequence'] != result.length + 1) {
        throw const CsApiException(0, 'wal-local-checkpoint-incomplete');
      }
      result.add(row['pending'] == null ? body.withDelivered() : body);
    }
    if (result.length != sequence) {
      throw const CsApiException(0, 'wal-local-checkpoint-incomplete');
    }
    return result;
  }

  @override
  Future<void> persist(String scope, CsWalMessage row) {
    return _db.transaction((tx) async {
      final previous = await _position(tx, scope);
      if (row.sequence > previous + 1) {
        throw const CsApiException(0, 'wal-local-sequence-gap');
      }
      final values = {
        'scope': scope,
        'sequence': row.sequence,
        'event_id': row.eventId,
        'message_id': row.message.message.id,
      };
      await tx.insert(
        'enterprise_cs_wal_row',
        values,
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
      final found = await tx.query(
        'enterprise_cs_wal_row',
        where: 'scope = ? AND sequence = ? AND event_id = ? AND message_id = ?',
        whereArgs: values.values.toList(growable: false),
      );
      if (found.length != 1) {
        throw const CsApiException(0, 'wal-local-message-conflict');
      }
      if (row.sequence <= previous) return;
      await EnterpriseSqfliteStore(tx).saveMessage(row.message.message);
      await tx.insert('enterprise_cs_wal_pending_ack', values);
      await tx.insert('enterprise_cs_wal_cursor', {
        'scope': scope,
        'sequence': row.sequence,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
    });
  }

  @override
  Future<List<CsWalAckTarget>> pending(String scope, {int after = 0}) async {
    final rows = await _db.query(
      'enterprise_cs_wal_pending_ack',
      where: 'scope = ? AND sequence > ?',
      whereArgs: [scope, after],
      orderBy: 'sequence',
      limit: CsWalCache.pendingPageSize,
    );
    return [
      for (final row in rows)
        (
          messageId: row['message_id'] as String,
          sequence: row['sequence'] as int,
          eventId: row['event_id'] as String,
        ),
    ];
  }

  @override
  Future<void> confirm(String scope, CsWalAckTarget target) async {
    await _db.delete(
      'enterprise_cs_wal_pending_ack',
      where: 'scope = ? AND sequence = ? AND event_id = ? AND message_id = ?',
      whereArgs: [scope, target.sequence, target.eventId, target.messageId],
    );
  }
}
