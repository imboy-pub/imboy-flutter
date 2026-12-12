import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/modules/customer_service/domain/cs_session_flow.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_api.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_wal_cache.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_wal_history.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../rtc/rtc_e2e_helpers.dart';

const _package = String.fromEnvironment('PG30_QA_PACKAGE');
const _org = String.fromEnvironment('PG30_CS_ORG');
const _workspace = String.fromEnvironment('PG30_CS_WORKSPACE');
const _conversation = String.fromEnvironment('PG30_CS_CONVERSATION');
const _session = String.fromEnvironment('PG30_CS_SESSION');
const _identity = String.fromEnvironment('PG30_CS_IDENTITY');
const _marker = String.fromEnvironment('PG30_CS_TEST_CONTENT');
const _expectVisitor = bool.fromEnvironment('PG30_CS_EXPECT_VISITOR');
const _pauseSeconds = int.fromEnvironment(
  'PG30_CS_STOP_LEAD_SECONDS',
  defaultValue: 12,
);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 native CS WAL writes, replays and durably ACKs', (
    tester,
  ) async {
    expect(_package, matches(RegExp(r'^pub\.imboy\.app\.pg30[a-zA-Z0-9_]+$')));
    expect((await PackageInfo.fromPlatform()).packageName, _package);
    expect([
      _org,
      _workspace,
      _conversation,
      _session,
      _identity,
      _marker,
    ], everyElement(isNotEmpty));
    expect(requireOneDeviceSetup(tester, 'pg30-cs-owned-native'), isTrue);
    installPluginErrorFilter();
    expect(await ensureLoggedInAndIdle(tester), isTrue);
    expect(UserRepoLocal.to.currentUid, lkExpectedUid);

    final db = (await SqliteService.to.db)!;
    expect(await db.rawQuery('PRAGMA cipher_version'), isNotEmpty);
    final cache = await CsSqliteWalCache.open(db);
    final api = CsApi();
    expect(
      await api.discoverConversationHistory(_org, _workspace, _conversation),
      CsHistoryMode.wal,
    );
    CsSessionFlow buildFlow() => CsSessionFlow(
      orgId: _org,
      workspaceId: _workspace,
      conversationId: _conversation,
      sessionId: _session,
      identityId: _identity,
      csApi: api,
      walCache: () async => cache,
    );
    final bootstrap = buildFlow();
    expect(await bootstrap.loadNativeWalFirst(), isTrue);
    expect(bootstrap.historyError, isNull);
    bootstrap.dispose();

    final scope = '$_org/$_workspace/$_session/$_conversation/$_identity';
    final start = await cache.position(scope);
    final expected = {'$_marker-seat', if (_expectVisitor) '$_marker-visitor'};
    flowLog('PG30_CS_WAL_NATIVE_READY baseline=$start');
    await tester.runAsync(
      () => Future<void>.delayed(Duration(seconds: _pauseSeconds)),
    );

    // Fresh flow goes directly through WAL discovery and replay. It never
    // waits on PostgreSQL-only session detail or unread counters.
    final flow = buildFlow();
    addTearDown(flow.dispose);
    expect(await flow.loadNativeWalFirst(), isTrue);
    expect(flow.historyError, isNull);
    expect(await flow.send('$_marker-seat'), isTrue);
    final seen = <String>{};
    expect(
      await pollUntil(
        () async {
          await flow.loadNativeWalFirst();
          final checkpoint = await cache.position(scope);
          final rows = await db.rawQuery(
            '''
          SELECT w.sequence,w.message_id,m.content,p.sequence AS pending
          FROM enterprise_cs_wal_row w JOIN enterprise_message m
          ON (m.organization_id,m.conversation_id,m.id)=(?,?,w.message_id)
          LEFT JOIN enterprise_cs_wal_pending_ack p
          ON (p.scope,p.sequence)=(w.scope,w.sequence)
          WHERE w.scope=? AND w.sequence>? AND w.sequence<=?
          ORDER BY w.sequence
        ''',
            [_org, _conversation, scope, start, checkpoint],
          );
          var matching = 0;
          for (final row in rows) {
            if (!expected.contains(row['content']) || row['pending'] != null) {
              continue;
            }
            matching++;
            final key = '${row['message_id']} ${row['sequence']}';
            if (seen.add(key)) flowLog('PG30_CS_WAL_NATIVE_ROW $key');
          }
          expect(matching, lessThanOrEqualTo(expected.length));
          return matching == expected.length && seen.length == expected.length;
        },
        tester: tester,
        timeout: const Duration(seconds: 75),
      ),
      isTrue,
    );
    await flow.loadNativeWalFirst();
    expect(
      flow.messages.where((row) => expected.contains(row.content)).length,
      expected.length,
    );
    flowLog('PG30_CS_WAL_NATIVE_EXACT count=${seen.length}');
  });
}
