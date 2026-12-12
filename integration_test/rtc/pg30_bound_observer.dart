import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show DatabaseExecutor;

import 'rtc_e2e_helpers.dart' show flowLog, lkExpectedUid;

const pg30BoundRun = String.fromEnvironment('PG30_BOUND_RUN');
const _observeSixRoutes = bool.fromEnvironment('PG30_BOUND_SIX_ROUTES');

// Read-only observer for the paired PG30 driver. The driver owns outages,
// reconnects and the external reconciliation against the actual commit set.
const _group = String.fromEnvironment(
  'PG30_BOUND_GROUP_ID',
  defaultValue: '999952',
);
const _sender = String.fromEnvironment(
  'PG30_BOUND_SENDER_UID',
  defaultValue: '995003',
);
final _source = RegExp(
  '^soak-(keep|c2c|c2g|c2g-rev)-${RegExp.escape(pg30BoundRun)}-'
  r'(phase0|pre|outage|recover)-([1-9][0-9]*)$',
);

typedef _Snapshot = Map<String, String>;

/// Cooperative sampling: only the outer RTC test pumps frames. Every query
/// is awaited, so a failed snapshot aborts the test without a detached task.
class Pg30BoundObserver {
  Pg30BoundObserver() {
    expect(RegExp(r'^[a-zA-Z0-9_-]{1,12}$').hasMatch(pg30BoundRun), isTrue);
    final positiveId = RegExp(r'^[1-9][0-9]*$');
    expect(positiveId.hasMatch(_group), isTrue);
    expect(positiveId.hasMatch(_sender), isTrue);
    expect(_sender, isNot(lkExpectedUid));
    expect(owner.isCurrent && owner.owner.uid == lkExpectedUid, isTrue);
    flowLog('PG30_BOUND_READY $pg30BoundRun');
  }

  final owner = AccountPreferences.capture();
  final deadline = DateTime.now().add(const Duration(minutes: 75));
  final sequences = <String, int>{};
  final _routeRows = <String, (String, int?)>{};
  var previous = <String, String>{};
  DateTime? stable;
  DateTime? _next;
  bool _done = false;

  Future<void> sample() async {
    if (_done) return;
    final now = DateTime.now();
    if (!now.isBefore(deadline)) {
      fail('Missing PG30 source or terminal state before deadline');
    }
    if (_next != null && now.isBefore(_next!)) return;
    _next = now.add(const Duration(seconds: 2));
    expect(owner.isCurrent, isTrue);
    final db = (await SqliteService.to.db)!;
    final rows = await db.transaction(
      (txn) => _snapshot(txn, owner.owner.storageDigest, sequences),
      exclusive: false,
    );
    expect(owner.isCurrent, isTrue);
    if (_observeSixRoutes) {
      final routeRows = await db.transaction(
        _sixRouteSnapshot,
        exclusive: false,
      );
      expect(owner.isCurrent, isTrue);
      for (final entry in _routeRows.entries) {
        expect(routeRows[entry.key], entry.value);
      }
      for (final entry in routeRows.entries) {
        if (_routeRows.containsKey(entry.key)) continue;
        final (id, seq) = entry.value;
        flowLog('PG30_BOUND_ROUTE_ROW ${entry.key} $id ${seq ?? "NA"}');
        _routeRows[entry.key] = entry.value;
      }
    }
    for (final entry in previous.entries) {
      if (rows[entry.key] != entry.value) {
        fail('Terminal state changed for ${entry.key}');
      }
    }
    if (rows.length != previous.length) stable = null;
    previous = rows;
    if (_complete(rows)) {
      final since = stable ??= DateTime.now();
      if (DateTime.now().difference(since) >= const Duration(seconds: 20)) {
        for (final id in rows.keys.toList()..sort()) {
          // Hidden/deleted records may arrive before any source row. Never
          // substitute a server sequence for an unobserved local one.
          flowLog('PG30_BOUND_ROW $id ${sequences[id] ?? "NA"} ${rows[id]}');
        }
        flowLog('PG30_BOUND_DONE $pg30BoundRun ${rows.length}');
        _done = true;
      }
    }
  }

  Future<void> finish(WidgetTester tester) async {
    while (!_done) {
      await sample();
      if (_done) return;
      await Future<void>.delayed(const Duration(seconds: 2));
      await tester.pump();
    }
  }
}

Future<Map<String, (String, int?)>> _sixRouteSnapshot(
  DatabaseExecutor db,
) async {
  final prefix = 'pg30-six-$pg30BoundRun-';
  final marker = RegExp(
    '^${RegExp.escape(prefix)}'
    r'(personal_c2c|personal_c2g|personal_channel|enterprise_c2c|enterprise_c2g|enterprise_channel)-[1-9][0-9]*$',
  );
  final results = <String, (String, int?)>{};
  for (final (table, body, seq, allowed) in [
    (
      'msg_c2c',
      r"CASE WHEN json_valid(payload) THEN json_extract(payload, '$.content') END",
      'conv_seq',
      {'personal_c2c', 'enterprise_c2c'},
    ),
    (
      'msg_c2g',
      r"CASE WHEN json_valid(payload) THEN json_extract(payload, '$.content') END",
      'conv_seq',
      {'personal_c2g', 'enterprise_c2g'},
    ),
    (
      'channel_message',
      'content',
      'NULL',
      {'personal_channel', 'enterprise_channel'},
    ),
  ]) {
    final rows = await db.rawQuery(
      'SELECT CAST(id AS TEXT) AS id, $seq AS seq, $body AS marker '
      'FROM $table WHERE $body GLOB ?',
      ['$prefix*'],
    );
    for (final row in rows) {
      final label = row['marker'] as String;
      final route = marker.firstMatch(label)?[1];
      if (route == null || !allowed.contains(route)) {
        fail('Unexpected PG30 route in local table $table');
      }
      final id = row['id'] as String;
      final sequence = row['seq'] as int?;
      expect(id, isNotEmpty);
      if (table != 'channel_message') expect(sequence, greaterThan(0));
      if (results.containsKey(label)) {
        fail('Duplicate PG30 route message $label');
      }
      results[label] = (id, sequence);
    }
  }
  return results;
}

bool _complete(_Snapshot rows) {
  if (!rows.containsKey('soak-keep-$pg30BoundRun-recover-2')) return false;
  final rounds = <String, int>{};
  for (final id in rows.keys) {
    final match = _source.firstMatch(id)!;
    final phase = match[2]!;
    final n = int.parse(match[3]!);
    if ((rounds[phase] ?? 0) < n) rounds[phase] = n;
  }
  if (!rounds.containsKey('phase0') || !rounds.containsKey('outage')) {
    return false;
  }
  for (final phase in rounds.keys) {
    for (var n = 1; n <= rounds[phase]!; n++) {
      for (final kind in ['keep', 'c2c', 'c2g', 'c2g-rev']) {
        if (!rows.containsKey('soak-$kind-$pg30BoundRun-$phase-$n')) {
          return false;
        }
      }
    }
  }
  return true;
}

Future<_Snapshot> _snapshot(
  DatabaseExecutor db,
  String owner,
  Map<String, int> sequences,
) async {
  final rows = <String, String>{};
  final visible = <String, int?>{};
  for (final table in ['msg_c2c', 'msg_c2g']) {
    final group = table == 'msg_c2g';
    final messages = await db.query(
      table,
      columns: ['id', 'conv_seq', 'payload', 'status'],
      where: 'id GLOB ? AND from_id = ? AND to_id = ?',
      whereArgs: [
        'soak-*-$pg30BoundRun-*',
        _sender,
        group ? _group : lkExpectedUid,
      ],
    );
    for (final message in messages) {
      final id = message['id'].toString();
      final match = _source.firstMatch(id);
      if (match == null || match[1]!.startsWith('c2g') != group) continue;
      if (visible.containsKey(id)) fail('Duplicate local row $id');
      visible[id] = message['status'] as int?;
      final seq = message['conv_seq'];
      if (seq != null) {
        if (seq is! int || seq <= 0 || (sequences[id] ?? seq) != seq) {
          fail('Invalid or changed sequence for $id');
        }
        sequences[id] = seq;
      }
      if (match[1] == 'keep' &&
          seq != null &&
          visible[id] != IMBoyMessageStatus.peerRevoked &&
          _hasText(message['payload'], 'keep ${match[2]} ${match[3]}')) {
        rows[id] = 'VISIBLE';
      }
      if (match[1] == 'c2g' &&
          seq != null &&
          _hasText(message['payload'], 'edited ${match[2]} ${match[3]}')) {
        rows[id] = 'EDITED';
      }
    }
  }
  await _terminals(db, owner, visible, rows);
  return rows;
}

bool _hasText(Object? raw, String expectedText) {
  if (raw is! String || raw.isEmpty) return false;
  final body = jsonDecode(raw);
  return body is Map &&
      (body['text'] == expectedText || body['content'] == expectedText);
}

Future<void> _terminals(
  DatabaseExecutor db,
  String owner,
  Map<String, int?> visible,
  _Snapshot rows,
) async {
  if (await LocalMessageHide.tableExists(db)) {
    final hidden = await db.query(
      'local_message_hide',
      columns: ['message_id', 'message_table'],
      where: 'owner_digest = ? AND message_id GLOB ?',
      whereArgs: [owner, 'soak-c2c-$pg30BoundRun-*'],
    );
    for (final row in hidden) {
      final id = row['message_id'].toString();
      if (_source.firstMatch(id)?[1] != 'c2c') continue;
      final scope = jsonDecode(row['message_table'] as String);
      if (scope is! List ||
          scope.length < 2 ||
          scope.first != 'msg_c2c' ||
          scope[1] != _sender ||
          visible.containsKey(id) ||
          rows.containsKey(id)) {
        fail('Inconsistent local deletion for $id');
      }
      rows[id] = 'DELETED';
    }
  }
  final table = await db.rawQuery(
    "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = ?",
    ['local_group_revoke_fact'],
  );
  if (table.isEmpty) return;
  final revoked = await db.query(
    'local_group_revoke_fact',
    columns: ['source_id'],
    where:
        'owner_digest = ? AND group_id = ? AND sender_id = ? '
        'AND source_id GLOB ? AND revoked_at > 0',
    whereArgs: [owner, _group, _sender, 'soak-c2g-rev-$pg30BoundRun-*'],
  );
  for (final row in revoked) {
    final id = row['source_id'].toString();
    if (_source.firstMatch(id)?[1] != 'c2g-rev') continue;
    if (!visible.containsKey(id) ||
        visible[id] == IMBoyMessageStatus.peerRevoked) {
      rows[id] = 'REVOKED';
    }
  }
}
