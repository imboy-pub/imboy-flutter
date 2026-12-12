import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/group_revoke_facts.dart';
import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';

import 'pg30_bound_observer.dart';
import 'rtc_e2e_helpers.dart';

const marker = String.fromEnvironment('PG30_C2C_NATIVE_MARKER');
const enterpriseMarker = String.fromEnvironment(
  'PG30_ENTERPRISE_NATIVE_MARKER',
);
const groupActionReplay = bool.fromEnvironment('PG30_GROUP_ACTION_REPLAY');
const groupDeleteTarget = String.fromEnvironment('PG30_GROUP_DELETE_TARGET');
const directDeleteTarget = String.fromEnvironment('PG30_C2C_DELETE_TARGET');
const expected = int.fromEnvironment(
  'PG30_C2C_NATIVE_EXPECTED',
  defaultValue: 3,
);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'PG30 C2C QA durable inbox',
    (tester) async {
      if (pg30BoundRun.isEmpty && enterpriseMarker.isEmpty) {
        expect(marker, isNotEmpty);
      } else if (pg30BoundRun.isNotEmpty) {
        expect(RegExp(r'^[a-zA-Z0-9_-]{1,12}$').hasMatch(pg30BoundRun), isTrue);
      }
      expect(expected, greaterThan(0));
      expect(requireOneDeviceSetup(tester, 'f-m10-01'), isTrue);
      installPluginErrorFilter();
      expect(await ensureLoggedInAndIdle(tester), isTrue);
      expect(UserRepoLocal.to.currentUid, lkExpectedUid);
      expect(
        await pollUntil(
          () => WebSocketService.to.status == SocketStatus.connected,
          tester: tester,
          timeout: const Duration(seconds: 45),
        ),
        isTrue,
      );
      if (pg30BoundRun.isNotEmpty) {
        await Pg30BoundObserver().finish(tester);
        return;
      }
      if (enterpriseMarker.isNotEmpty) {
        await _checkEnterpriseReplay(tester);
        return;
      }
      if (groupActionReplay) {
        await _checkGroupActions(tester);
        return;
      }
      if (groupDeleteTarget.isNotEmpty || directDeleteTarget.isNotEmpty) {
        await _checkDeleteReplay(tester);
        return;
      }
      flowLog('PG30_C2C_QA_READY');
      final deadline = DateTime.now().add(const Duration(minutes: 20));
      var previous = <String>{};
      DateTime? allVisible;
      while (DateTime.now().isBefore(deadline)) {
        final db = await SqliteService.to.db;
        expect(db, isNotNull);
        final rows = await db!.rawQuery(
          'SELECT id, conv_seq FROM msg_c2c WHERE id LIKE ? ORDER BY conv_seq',
          ['$marker%'],
        );
        final current = <String>{};
        for (final row in rows) {
          expect(row['conv_seq'], isA<int>());
          final key = "${row['id']} ${row['conv_seq']}";
          expect(current.add(key), isTrue);
          if (!previous.contains(key)) flowLog('PG30_C2C_QA_ROW $key');
        }
        expect(current.containsAll(previous), isTrue);
        previous = current;
        expect(rows.length, lessThanOrEqualTo(expected));
        if (rows.length == expected) {
          allVisible ??= DateTime.now();
          expect(rows.map((row) => row['id']).toSet().length, expected);
          if (DateTime.now().difference(allVisible) >=
              const Duration(seconds: 20)) {
            flowLog('PG30_C2C_QA_REPLAY_UNIQUE');
            return;
          }
        }
        await Future<void>.delayed(const Duration(seconds: 2));
        await tester.pump();
      }
      fail('expected $expected matching inbox rows before deadline');
    },
    timeout: pg30BoundRun.isEmpty
        ? const Timeout(Duration(minutes: 24))
        : const Timeout(Duration(minutes: 80)),
  );
}

Future<void> _checkEnterpriseReplay(WidgetTester tester) async {
  final owner = AccountPreferences.capture();
  final db = (await SqliteService.to.db)!;
  expect(await db.rawQuery('PRAGMA cipher_version'), isNotEmpty);
  final socket = WebSocketService.to;
  Future<List<Map<String, Object?>>> messages(String table, String marker) =>
      db.rawQuery(
        'SELECT CAST(id AS TEXT) AS id, conv_seq FROM $table '
        "WHERE CASE WHEN json_valid(payload) THEN json_extract(payload, '\$.content') END = ?",
        [marker],
      );
  final markers = {
    'msg_c2c': '$enterpriseMarker-direct',
    'msg_c2g': '$enterpriseMarker-group',
  };
  for (final entry in markers.entries) {
    expect(await messages(entry.key, entry.value), isEmpty);
  }
  await socket.closeSocket();
  flowLog('PG30_ENTERPRISE_NATIVE_OFFLINE');
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(seconds: 20)),
  );
  await socket.openSocket(from: 'pg30-enterprise-native');
  final seen = <String, String>{};
  DateTime? allVisibleAt;
  expect(
    await pollUntil(
      () async {
        expect(owner.isCurrent, isTrue);
        expect(identical(await SqliteService.to.db, db), isTrue);
        if (socket.status != SocketStatus.connected) return false;
        for (final entry in markers.entries) {
          final rows = await messages(entry.key, entry.value);
          expect(rows.length, lessThanOrEqualTo(1));
          if (rows.isEmpty) {
            expect(seen.containsKey(entry.key), isFalse);
            continue;
          }
          expect(
            rows.single['conv_seq'],
            isA<int>().having((seq) => seq, 'sequence', greaterThan(0)),
          );
          final key = "${rows.single['id']} ${rows.single['conv_seq']}";
          if (seen.containsKey(entry.key)) {
            expect(seen[entry.key], key);
          } else {
            seen[entry.key] = key;
            flowLog('PG30_ENTERPRISE_NATIVE_ROW ${entry.key} $key');
          }
        }
        if (seen.length != markers.length) return false;
        allVisibleAt ??= DateTime.now();
        return DateTime.now().difference(allVisibleAt!) >=
            const Duration(seconds: 5);
      },
      tester: tester,
      timeout: const Duration(seconds: 80),
    ),
    isTrue,
  );
  flowLog('PG30_ENTERPRISE_NATIVE_VISIBLE');
}

Future<void> _checkDeleteReplay(WidgetTester tester) async {
  final targets = {
    if (groupDeleteTarget.isNotEmpty) groupDeleteTarget: 'msg_c2g',
    if (directDeleteTarget.isNotEmpty) directDeleteTarget: 'msg_c2c',
  };
  final owner = AccountPreferences.capture();
  final sourceSeen = <String>{};
  final applied = <String>{};
  flowLog('PG30_DELETE_QA_READY');
  final deadline = DateTime.now().add(const Duration(minutes: 5));
  DateTime? allAppliedAt;
  while (DateTime.now().isBefore(deadline)) {
    final db = await SqliteService.to.db;
    expect(db, isNotNull);
    expect(owner.isCurrent, isTrue);
    final hasTombstones = await LocalMessageHide.tableExists(db!);
    for (final MapEntry(key: target, value: table) in targets.entries) {
      final rows = await db.query(table, where: 'id = ?', whereArgs: [target]);
      if (rows.isNotEmpty && sourceSeen.add(target)) {
        expect(rows, hasLength(1));
        flowLog('PG30_DELETE_QA_SOURCE $target');
      }
      if (!sourceSeen.contains(target) || !hasTombstones) continue;
      final tombstones = await db.query(
        'local_message_hide',
        where: 'owner_digest = ? AND message_id = ?',
        whereArgs: [owner.owner.storageDigest, target],
      );
      if (tombstones.isNotEmpty) {
        expect(tombstones, hasLength(1));
        final key = jsonDecode(tombstones.single['message_table'] as String);
        expect(key, isA<List<dynamic>>());
        expect((key as List<dynamic>).first, table);
        expect(
          key[1],
          isA<String>().having((peer) => peer, 'peer', isNotEmpty),
        );
        expect(rows, isEmpty);
        if (applied.add(target)) flowLog('PG30_DELETE_QA_APPLIED $target');
      } else {
        expect(applied, isNot(contains(target)));
      }
    }
    if (applied.length == targets.length) {
      allAppliedAt ??= DateTime.now();
      if (DateTime.now().difference(allAppliedAt) >=
          const Duration(seconds: 8)) {
        return;
      }
    }
    await Future<void>.delayed(const Duration(seconds: 1));
    await tester.pump();
  }
  fail('Group or direct delete did not produce a unique local tombstone');
}

Future<void> _checkGroupActions(WidgetTester tester) async {
  const group = '1282000000000000003';
  const sender = '1282000000000000001';
  final owner = AccountPreferences.capture();
  final seen = <String>{};
  final targets = ['edit', 'revoke', 'read'];
  flowLog('PG30_GROUP_ACTION_READY');
  final deadline = DateTime.now().add(const Duration(minutes: 5));
  DateTime? completedAt;
  while (DateTime.now().isBefore(deadline)) {
    final db = (await SqliteService.to.db)!;
    expect(owner.isCurrent, isTrue);
    final rows = {
      for (final kind in targets)
        kind: await db.query(
          'msg_c2g',
          where: 'id = ?',
          whereArgs: ['$marker-$kind'],
        ),
    };
    for (final entry in rows.entries) {
      if (entry.value.isEmpty || !seen.add(entry.key)) continue;
      expect(entry.value, hasLength(1));
      expect(entry.value.single['payload'].toString(), contains('source'));
      if (entry.key == 'read') {
        expect(entry.value.single['status'], lessThan(IMBoyMessageStatus.seen));
      }
      flowLog('PG30_GROUP_ACTION_SOURCE ${entry.key}');
    }
    if (seen.length == targets.length) {
      final edit = rows['edit']!;
      final read = rows['read']!;
      final revokedAt = await GroupRevokeFacts.read(
        db,
        ownerDigest: owner.owner.storageDigest,
        groupId: group,
        sourceId: '$marker-revoke',
        sender: sender,
      );
      if (edit.length == 1 &&
          edit.single['payload'].toString().contains('pg30-applied-edit') &&
          read.length == 1 &&
          read.single['status'] == IMBoyMessageStatus.seen &&
          revokedAt != null) {
        if (completedAt == null) {
          completedAt = DateTime.now();
          flowLog('PG30_GROUP_ACTION_APPLIED');
        }
        if (DateTime.now().difference(completedAt) >=
            const Duration(seconds: 8)) {
          return;
        }
      }
    }
    await Future<void>.delayed(const Duration(seconds: 1));
    await tester.pump();
  }
  fail('Expected edited content, revoke fact and read state in SQLCipher');
}
