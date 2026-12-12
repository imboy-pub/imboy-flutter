import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart';

const _gid = String.fromEnvironment('PG30_GROUP_ID');
const _former = String.fromEnvironment('PG30_GROUP_OWNER');

const _leave = bool.fromEnvironment('PG30_SELF_LEAVE');
const _peerLeave = bool.fromEnvironment('PG30_PEER_LEAVE');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('PG30 group control after reconnect', (tester) async {
    expect(_leave && _peerLeave, isFalse);
    expect(_gid, isNotEmpty);
    expect(_former, isNotEmpty);
    expect(
      Uri.parse(const String.fromEnvironment('API_BASE_URL_OVERRIDE')).host,
      '127.0.0.1',
    );
    expect(
      Uri.parse(const String.fromEnvironment('WS_URL_OVERRIDE')).host,
      '127.0.0.1',
    );
    expect(requireOneDeviceSetup(tester, 'pg30-transfer'), isTrue);
    installPluginErrorFilter();
    expect(await ensureLoggedInAndIdle(tester), isTrue);
    final account = AccountPreferences.capture();
    expect(account.owner.uid, lkExpectedUid);
    expect(_former, isNot(lkExpectedUid));
    await _prepareLocalGroup();
    expect(
      await pollUntil(
        () => WebSocketService.to.status == SocketStatus.connected,
        tester: tester,
        timeout: const Duration(seconds: 45),
      ),
      isTrue,
    );
    if (_leave || _peerLeave) {
      await _verifyLeave(tester, account);
      return;
    }
    flowLog('PG30_TRANSFER_READY');
    final end = DateTime.now().add(const Duration(seconds: 120));
    while (DateTime.now().isBefore(end)) {
      expect(account.isCurrent, isTrue);
      final revision = await _projectedRevision();
      if (revision != null) {
        flowLog('PG30_TRANSFER_APPLIED revision=$revision');
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(seconds: 8)),
        );
        expect(account.isCurrent, isTrue);
        expect(await _projectedRevision(), revision);
        flowLog('PG30_TRANSFER_STABLE');
        return;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
    }
    fail('No durable transfer on receiving device');
  });
}

Future<void> _prepareLocalGroup() async {
  final db = (await SqliteService.to.db)!;
  expect(await db.rawQuery('PRAGMA cipher_version'), isNotEmpty);
  await db.transaction((txn) async {
    final owner = _peerLeave ? lkExpectedUid : _former;
    final member = _peerLeave ? _former : lkExpectedUid;
    await txn.rawInsert(
      'INSERT OR IGNORE INTO "group" (id, owner_uid, creator_uid, created_at, member_count) VALUES (?, ?, ?, 1, 2)',
      [_gid, owner, _former],
    );
    for (final pair in [(owner, 4), (member, 1)]) {
      await txn.rawInsert(
        'INSERT OR IGNORE INTO group_member (group_id,user_id,role,status,created_at) VALUES (?,?,?,1,1)',
        [_gid, pair.$1, pair.$2],
      );
      final rows = await txn.query(
        'group_member',
        where: 'group_id=? AND user_id=?',
        whereArgs: [_gid, pair.$1],
      );
      expect(rows.single['role'], pair.$2);
      expect(rows.single['status'], 1);
    }
    final group = await txn.rawQuery(
      'SELECT owner_uid, member_count FROM "group" WHERE id=?',
      [_gid],
    );
    expect(group.single['owner_uid'].toString(), owner);
    if (_peerLeave) expect(group.single['member_count'], 2);
    expect(
      await GroupJournalTenureStore.record(
        txn,
        lkExpectedUid,
        _gid,
        GroupJournalTenureStore.parse('1', '1'),
      ),
      isTrue,
    );
  });
}

Future<String?> _projectedRevision() async {
  final db = (await SqliteService.to.db)!;
  final group = await db.rawQuery('SELECT owner_uid FROM "group" WHERE id=?', [
    _gid,
  ]);
  if (group.single['owner_uid'].toString() != lkExpectedUid) return null;
  final change = await db.query(
    'local_group_journal_edit_revision',
    where: 'scope=? AND gid=?',
    whereArgs: ['owner-transfer:$lkExpectedUid:1', _gid],
  );
  final revision = change.single['revision'].toString();
  expect(BigInt.parse(revision) > BigInt.zero, isTrue);
  for (final pair in [(_former, 1), (lkExpectedUid, 4)]) {
    final rows = await db.query(
      'group_member',
      where: 'group_id=? AND user_id=?',
      whereArgs: [_gid, pair.$1],
    );
    expect(rows.single['role'], pair.$2);
    final versions = await db.query(
      'local_group_journal_role_revision',
      where: 'owner=? AND group_id=? AND member=?',
      whereArgs: [lkExpectedUid, _gid, pair.$1],
    );
    expect(versions.single['epoch'], '1');
    expect(versions.single['revision'].toString(), revision);
  }
  return revision;
}

Future<bool> _peerRemoved() async {
  final db = (await SqliteService.to.db)!;
  return db.transaction((txn) async {
    final members = await txn.rawQuery(
      'SELECT user_id, role, status FROM group_member WHERE group_id=?',
      [_gid],
    );
    if (members.any((m) => m['user_id'].toString() == _former)) return false;
    expect(members.single['user_id'].toString(), lkExpectedUid);
    expect(members.single['role'], 4);
    expect(members.single['status'], 1);
    final group = await txn.rawQuery(
      'SELECT owner_uid, member_count FROM "group" WHERE id=?',
      [_gid],
    );
    expect(group.single['owner_uid'].toString(), lkExpectedUid);
    expect(group.single['member_count'], 1);
    expect(
      await GroupJournalTenureStore.read(txn, lkExpectedUid, _gid),
      GroupJournalTenureStore.parse('1', '1'),
    );
    final receipt = await txn.query(
      'local_group_journal_peer_leave',
      where: 'owner=? AND group_id=? AND user_id=?',
      whereArgs: [lkExpectedUid, _gid, _former],
    );
    expect(receipt.single['epoch'], '1');
    expect(receipt.single['version'], '2');
    return true;
  });
}

Future<void> _verifyLeave(
  WidgetTester tester,
  AccountPreferences account,
) async {
  final db = (await SqliteService.to.db)!;
  Future<bool> cleared() => db.transaction((txn) async {
    expect(account.isCurrent, isTrue);
    final version = await GroupJournalTenureStore.read(
      txn,
      lkExpectedUid,
      _gid,
    );
    if (version != GroupJournalTenureStore.parse('1', '2')) return false;
    expect(
      await txn.rawQuery('SELECT id FROM "group" WHERE id=?', [_gid]),
      isEmpty,
    );
    expect(
      await txn.query('group_member', where: 'group_id=?', whereArgs: [_gid]),
      isEmpty,
    );
    return true;
  });
  const marker = _peerLeave ? 'PG30_PEER_LEAVE' : 'PG30_SELF_LEAVE';
  final applied = _peerLeave ? _peerRemoved : cleared;
  flowLog('${marker}_READY');
  final end = DateTime.now().add(const Duration(seconds: 120));
  while (DateTime.now().isBefore(end)) {
    expect(account.isCurrent, isTrue);
    if (await applied()) {
      flowLog('${marker}_APPLIED epoch=1 version=2');
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(seconds: 8)),
      );
      expect(await applied(), isTrue);
      expect(account.isCurrent, isTrue);
      flowLog('${marker}_STABLE');
      return;
    }
    await tester.pump(const Duration(milliseconds: 200));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 300)),
    );
  }
  fail('No $marker projection on receiving device');
}
