import 'package:sqflite_sqlcipher/sqflite.dart';
import 'package:synchronized/synchronized.dart';

/// Ra membership coordinates are separate from PostgreSQL generation row IDs.
typedef GroupJournalTenure = ({BigInt epoch, BigInt version});

abstract final class GroupJournalTenureStore {
  static final _lock = Lock();

  static Future<T> serialize<T>(Future<T> Function() operation) =>
      _lock.synchronized(operation);

  static const _table = 'local_group_journal_tenure';
  static const _key = 'owner = ? AND group_id = ?';
  static final _positiveDecimal = RegExp(r'^[1-9][0-9]{0,18}$');
  static final _max = BigInt.parse('9223372036854775807');

  static GroupJournalTenure parse(Object? epoch, Object? version) =>
      (epoch: _parse(epoch), version: _parse(version));

  static BigInt _parse(Object? value) {
    if (value is! String || !_positiveDecimal.hasMatch(value)) {
      throw const FormatException('Invalid group Journal tenure');
    }
    final parsed = BigInt.parse(value);
    if (parsed > _max) {
      throw const FormatException('Invalid group Journal tenure');
    }
    return parsed;
  }

  static int compare(GroupJournalTenure a, GroupJournalTenure b) {
    final epoch = a.epoch.compareTo(b.epoch);
    return epoch == 0 ? a.version.compareTo(b.version) : epoch;
  }

  static Future<GroupJournalTenure?> read(
    Transaction txn,
    String owner,
    String group,
  ) async {
    await txn.execute(
      'CREATE TABLE IF NOT EXISTS $_table ('
      'owner TEXT NOT NULL, group_id TEXT NOT NULL, epoch TEXT NOT NULL, '
      'version TEXT NOT NULL, PRIMARY KEY (owner, group_id))',
    );
    final rows = await txn.query(
      _table,
      where: _key,
      whereArgs: [owner, group],
    );
    final row = rows.firstOrNull;
    return row == null ? null : parse(row['epoch'], row['version']);
  }

  static bool hasMessageTenure(Map<String, dynamic> frame) =>
      frame.containsKey('journal_member_epoch') ||
      frame.containsKey('journal_member_version');

  static Future<bool> recordMessage(
    Transaction txn,
    String owner,
    Map<String, dynamic> frame,
  ) {
    final group = frame['to']?.toString() ?? '';
    final event = frame['journal_event_id'];
    final sequence = BigInt.tryParse(frame['conv_seq']?.toString() ?? '');
    if (owner.isEmpty ||
        group.isEmpty ||
        event is! String ||
        event.isEmpty ||
        sequence == null ||
        sequence <= BigInt.zero) {
      throw const FormatException('Invalid group Journal message');
    }
    return record(
      txn,
      owner,
      group,
      parse(frame['journal_member_epoch'], frame['journal_member_version']),
    );
  }

  static Future<bool> record(
    Transaction txn,
    String owner,
    String group,
    GroupJournalTenure tenure,
  ) async {
    final current = await read(txn, owner, group);
    if (current != null && compare(tenure, current) < 0) return false;
    await txn.insert(_table, {
      'owner': owner,
      'group_id': group,
      'epoch': tenure.epoch.toString(),
      'version': tenure.version.toString(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    return true;
  }
}
