import 'package:sqflite_sqlcipher/sqflite.dart';

typedef GroupEditKey = ({
  String owner,
  String group,
  String sender,
  String source,
});
typedef PendingGroupEdit = ({int sequence, String text, int editedAt});

/// Group delivery order is independent of the original row's sequence and time.
abstract final class GroupEditVersions {
  static const _table = 'local_group_edit_version';
  static const _keyFilter =
      'owner = ? AND group_id = ? AND sender_id = ? AND source_id = ?';

  static List<String> _keyValues(GroupEditKey key) => [
    key.owner,
    key.group,
    key.sender,
    key.source,
  ];

  static Future<void> _ensure(Transaction txn) async {
    await txn.execute(
      'CREATE TABLE IF NOT EXISTS $_table ('
      'owner TEXT NOT NULL, group_id TEXT NOT NULL, sender_id TEXT NOT NULL, '
      'source_id TEXT NOT NULL, edit_seq INTEGER NOT NULL CHECK (edit_seq > 0), '
      'pending_text TEXT, pending_at INTEGER, '
      'PRIMARY KEY (owner, group_id, sender_id, source_id))',
    );
    final definitions = await txn.rawQuery('PRAGMA table_info($_table)');
    final names = definitions.map((column) => column['name']).toSet();
    if (!names.contains('pending_text')) {
      await txn.execute('ALTER TABLE $_table ADD COLUMN pending_text TEXT');
    }
    if (!names.contains('pending_at')) {
      await txn.execute('ALTER TABLE $_table ADD COLUMN pending_at INTEGER');
    }
  }

  static Future<int?> read(
    Transaction txn, {
    required String owner,
    required String group,
    required String sender,
    required String source,
  }) async {
    await _ensure(txn);
    final rows = await txn.query(
      _table,
      columns: ['edit_seq'],
      where: _keyFilter,
      whereArgs: _keyValues((
        owner: owner,
        group: group,
        sender: sender,
        source: source,
      )),
      limit: 1,
    );
    return rows.firstOrNull?['edit_seq'] as int?;
  }

  /// Called in the same transaction as the source update or pending delivery.
  static Future<void> record(
    Transaction txn, {
    required String owner,
    required String group,
    required String sender,
    required String source,
    required int sequence,
    String? pendingText,
    int? pendingAt,
  }) async {
    await _ensure(txn);
    await txn.rawInsert(
      'INSERT INTO $_table (owner, group_id, sender_id, source_id, edit_seq, pending_text, pending_at) '
      'VALUES (?, ?, ?, ?, ?, ?, ?) '
      'ON CONFLICT(owner, group_id, sender_id, source_id) DO UPDATE '
      'SET edit_seq = excluded.edit_seq, pending_text = excluded.pending_text, '
      'pending_at = excluded.pending_at WHERE excluded.edit_seq > $_table.edit_seq',
      [owner, group, sender, source, sequence, pendingText, pendingAt],
    );
  }

  static Future<PendingGroupEdit?> takePending(
    Transaction txn,
    GroupEditKey key, {
    required int? originalSequence,
  }) async {
    if (!await _hasPendingColumns(txn)) return null;
    final rows = await txn.query(
      _table,
      columns: ['edit_seq', 'pending_text', 'pending_at'],
      where: '$_keyFilter AND pending_text IS NOT NULL',
      whereArgs: _keyValues(key),
      limit: 1,
    );
    final row = rows.firstOrNull;
    if (row == null) return null;
    await _clearPending(txn, key);
    final sequence = row['edit_seq'] as int;
    if (originalSequence != null && sequence <= originalSequence) return null;
    return (
      sequence: sequence,
      text: row['pending_text'] as String,
      editedAt: row['pending_at'] as int,
    );
  }

  static Future<void> discardPending(Transaction txn, GroupEditKey key) async {
    if (await _hasPendingColumns(txn)) await _clearPending(txn, key);
  }

  static Future<bool> _hasPendingColumns(Transaction txn) async {
    final definitions = await txn.rawQuery('PRAGMA table_info($_table)');
    final names = definitions.map((column) => column['name']).toSet();
    return names.containsAll(['pending_text', 'pending_at']);
  }

  static Future<void> _clearPending(Transaction txn, GroupEditKey key) =>
      txn.update(
        _table,
        {'pending_text': null, 'pending_at': null},
        where: _keyFilter,
        whereArgs: _keyValues(key),
      );

  static Map<String, dynamic> applyPendingPayload(
    Map<String, dynamic> payload,
    PendingGroupEdit edit,
  ) => {
    ...payload,
    'text': edit.text,
    'edited_at': edit.editedAt,
    'is_edited': true,
  };
}
