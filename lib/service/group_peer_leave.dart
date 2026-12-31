import 'package:flutter/foundation.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

abstract final class GroupPeerLeave {
  static const _table = 'local_group_journal_peer_leave';
  static const _peer = 'group_id = ? AND user_id = ?';

  /// Verify the notice against Ra without holding a local write lock.
  /// Only an explicitly superseded notice may resolve to a null version.
  static Future<bool> apply({
    required String uid,
    required String gid,
    required String actor,
    required String epoch,
    required String version,
    required bool Function() isCurrent,
    required Future<String?> Function() verify,
  }) async {
    final revoked = GroupJournalTenureStore.parse(epoch, version);
    if (actor == uid || revoked.version <= BigInt.one) {
      throw const FormatException('Invalid peer leave');
    }
    void guard() {
      if (!isCurrent()) throw StateError('Peer leave account changed');
    }

    guard();
    final db = await SqliteService.to.db;
    guard();
    if (db == null) throw StateError('Peer leave storage unavailable');
    final peer = [gid, actor];
    final snapshot = await _member(db, peer);
    guard();
    final recipientVersion = await verify();
    guard();
    if (recipientVersion == null) return false;
    final recipient = GroupJournalTenureStore.parse(epoch, recipientVersion);
    final changed = await GroupJournalTenureStore.serialize(() {
      guard();
      return db.transaction((txn) async {
        guard();
        final result = await _apply(
          txn,
          uid,
          peer,
          snapshot,
          recipient,
          revoked,
        );
        guard();
        return result;
      });
    });
    if (changed) SqliteService.to.clearQueryCache('group');
    guard();
    return changed;
  }

  static Future<Map<String, Object?>?> _member(
    DatabaseExecutor db,
    List<String> peer,
  ) async {
    final rows = await db.query('group_member', where: _peer, whereArgs: peer);
    return rows.isEmpty ? null : rows.single;
  }

  static Future<bool> _apply(
    Transaction txn,
    String uid,
    List<String> peer,
    Map<String, Object?>? snapshot,
    GroupJournalTenure recipient,
    GroupJournalTenure revoked,
  ) async {
    final gid = peer.first;
    final local = await GroupJournalTenureStore.read(txn, uid, gid);
    if (local != null) {
      final order = GroupJournalTenureStore.compare(local, recipient);
      if (order > 0) return false;
      if (order < 0) throw StateError('Peer leave recipient tenure behind');
    }
    if (!await _advance(txn, uid, peer, revoked)) return false;
    final current = await _member(txn, peer);
    if (current != null && !mapEquals(snapshot, current)) {
      throw StateError('Peer changed during leave verification');
    }
    final group = await txn.rawQuery(
      'SELECT CAST(owner_uid AS TEXT) AS owner FROM "group" WHERE id = ?',
      [gid],
    );
    if (group.isEmpty && snapshot == null) return false;
    if ((group.isNotEmpty && group.single['owner'] == peer.last) ||
        snapshot?['role'] == 4) {
      throw StateError('Peer leave cannot remove group owner');
    }
    if (local == null) {
      await GroupJournalTenureStore.record(txn, uid, gid, recipient);
    }
    if (current == null) return false;
    await _delete(txn, peer, current, minimum: 1);
    return true;
  }

  /// Compare the same local membership across the HTTP request. A concurrent
  /// notice may already have removed it, or a rejoin may have replaced it.
  static Future<({List<String> removed, bool stale})?> removeConfirmed({
    required String gid,
    required List<String> members,
    required bool Function() isCurrent,
    Future<bool> Function()? confirm,
  }) async {
    if (!isCurrent()) return null;
    final db = await SqliteService.to.db;
    if (db == null || !isCurrent()) return null;
    final targets = members.toSet();
    final before = <String, Map<String, Object?>?>{};
    if (confirm != null) {
      for (final id in targets) {
        before[id] = await _member(db, [gid, id]);
      }
      if (!isCurrent() || !await confirm() || !isCurrent()) return null;
    }
    final outcome = await GroupJournalTenureStore.serialize(() {
      return db.transaction((txn) async {
        if (!isCurrent()) return (removed: <String>[], stale: true);
        var stale = false;
        final changes = <String>[];
        for (final id in targets) {
          final peer = [gid, id];
          final row = await _member(txn, peer);
          if (row == null) continue;
          if (confirm != null && !mapEquals(before[id], row)) {
            stale = true;
            continue;
          }
          await _delete(txn, peer, row, minimum: confirm == null ? 0 : 1);
          changes.add(id);
        }
        if (!isCurrent()) throw StateError('Group removal account changed');
        return (removed: changes, stale: stale);
      });
    });
    if (outcome.removed.isNotEmpty) SqliteService.to.clearQueryCache('group');
    return isCurrent() ? outcome : null;
  }

  static Future<void> _delete(
    Transaction txn,
    List<String> peer,
    Map<String, Object?> row, {
    required int minimum,
  }) async {
    if (await txn.delete('group_member', where: _peer, whereArgs: peer) != 1) {
      throw StateError('Peer leave deletion failed');
    }
    // Historical rows with no status are active. Missing groups stay absent.
    if (row['status'] == 1 || row['status'] == null) {
      final updated = await txn.rawUpdate(
        'UPDATE "group" SET member_count = MAX(?, COALESCE(member_count, 1) - 1) WHERE id = ?',
        [minimum, peer.first],
      );
      if (updated != 1 &&
          (await txn.rawQuery('SELECT 1 FROM "group" WHERE id = ?', [
            peer.first,
          ])).isNotEmpty) {
        throw StateError('Peer leave group update failed');
      }
    }
  }

  static Future<void> _ensureTable(Transaction txn) async {
    await txn.execute(
      'CREATE TABLE IF NOT EXISTS $_table (owner TEXT NOT NULL, '
      'group_id TEXT NOT NULL, user_id TEXT NOT NULL, epoch TEXT NOT NULL, '
      'version TEXT NOT NULL, PRIMARY KEY (owner, group_id, user_id))',
    );
  }

  /// Reject the whole page: dropping an individual stale row would break the
  /// caller's paging cursor. Check again inside the page write transaction.
  static Future<void> checkPage(
    Transaction txn,
    String uid,
    String gid,
    List<Map<String, dynamic>> rows,
  ) async {
    if (rows.isEmpty) return;
    final members = <String, Map<String, dynamic>>{};
    for (final row in rows) {
      final id = channelDecimalId(row['user_id']);
      if (id == null ||
          channelDecimalId(row['group_id']) != gid ||
          members.containsKey(id)) {
        throw const FormatException('Invalid group member page');
      }
      members[id] = row;
    }
    // Most accounts have never processed a peer leave. Reads do not create
    // account schema and observe the table in the same SQLite snapshot.
    final table = await txn.query(
      'sqlite_master',
      columns: ['name'],
      where: 'type = ? AND name = ?',
      whereArgs: ['table', _table],
    );
    if (table.isEmpty) return;
    final ids = members.keys.toList();
    for (var start = 0; start < ids.length; start += 500) {
      final batch = ids.skip(start).take(500).toList();
      final params = List.filled(batch.length, '?').join(',');
      final leaves = await txn.query(
        _table,
        where: 'owner = ? AND group_id = ? AND user_id IN ($params)',
        whereArgs: [uid, gid, ...batch],
      );
      for (final leave in leaves) {
        final row = members[leave['user_id']]!;
        final revoked = GroupJournalTenureStore.parse(
          leave['epoch'],
          leave['version'],
        );
        final incoming = GroupJournalTenureStore.parse(
          row['journal_member_epoch'],
          row['journal_member_version'],
        );
        if (GroupJournalTenureStore.compare(incoming, revoked) <= 0) {
          throw StateError('Group member page predates peer leave');
        }
      }
    }
  }

  static Future<bool> _advance(
    Transaction txn,
    String uid,
    List<String> peer,
    GroupJournalTenure revoked,
  ) async {
    await _ensureTable(txn);
    final rows = await txn.query(
      _table,
      where: 'owner = ? AND $_peer',
      whereArgs: [uid, ...peer],
    );
    if (rows.isNotEmpty) {
      final row = rows.single;
      final prior = GroupJournalTenureStore.parse(row['epoch'], row['version']);
      if (GroupJournalTenureStore.compare(revoked, prior) <= 0) return false;
    }
    await txn.insert(_table, {
      'owner': uid,
      'group_id': peer.first,
      'user_id': peer.last,
      'epoch': revoked.epoch.toString(),
      'version': revoked.version.toString(),
    }, conflictAlgorithm: ConflictAlgorithm.replace);
    return true;
  }
}
