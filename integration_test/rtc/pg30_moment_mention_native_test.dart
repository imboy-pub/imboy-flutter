import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/migrations/role_revision_v44.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/model/moment_notify_columns.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart';

const _author = String.fromEnvironment(
  'PG30_MOMENT_AUTHOR',
  defaultValue: '910040',
);
const _blockedAuthor = String.fromEnvironment(
  'PG30_MOMENT_BLOCKED_AUTHOR',
  defaultValue: '910041',
);
const _channel = String.fromEnvironment('PG30_CHANNEL');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('PG30 replays only visible moment mentions on Android', (
    tester,
  ) async {
    expect(requireOneDeviceSetup(tester, 'pg30-moment-mention'), isTrue);
    installPluginErrorFilter();
    expect(await ensureLoggedInAndIdle(tester), isTrue);
    expect(UserRepoLocal.to.currentUid, lkExpectedUid);
    final ws = WebSocketService.to;
    expect(
      await pollUntil(
        () => ws.status == SocketStatus.connected,
        tester: tester,
        timeout: const Duration(seconds: 45),
      ),
      isTrue,
    );
    final db = (await SqliteService.to.db)!;
    Future<List<Map<String, Object?>>> mentions() => db.rawQuery(
      'SELECT CAST(moment_id AS TEXT) AS post, CAST(from_uid AS TEXT) AS author '
      'FROM ${MomentNotifyColumns.table} WHERE action = ? AND from_uid IN (?, ?)',
      ['moment_at', _author, _blockedAuthor],
    );
    expect(await mentions(), isEmpty);
    final channels = ChannelService.to;
    if (_channel.isNotEmpty) {
      final model = await channels.refreshChannelChecked(
        _channel,
        authoritativeRole: true,
      );
      expect(model?.userRole.toInt(), 2);
    }

    await ws.closeSocket();
    flowLog('PG30_MOMENT_OFFLINE');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 20)),
    );
    await ws.openSocket(from: 'pg30-moment-reconnect');
    final deadline = DateTime.now().add(const Duration(seconds: 65));
    DateTime? visibleAt;
    while (DateTime.now().isBefore(deadline)) {
      final rows = await mentions();
      expect(rows.length, lessThanOrEqualTo(1));
      if (rows.isNotEmpty) {
        expect(rows.single['author'], _author);
        visibleAt ??= DateTime.now();
        if (DateTime.now().difference(visibleAt) >=
            const Duration(seconds: 4)) {
          if (_channel.isEmpty ||
              (await channels.repo.getChannel(_channel))?.userRole.toInt() ==
                  0) {
            if (_channel.isNotEmpty) {
              final roles = await db.query(
                channelRoleRevisionTable,
                where: 'channel_id = ?',
                whereArgs: [_channel],
              );
              expect(roles, hasLength(1));
              flowLog(
                'PG30_CHANNEL_REVOKED revision=${roles.single['revision']}',
              );
            }
            flowLog('PG30_MOMENT_VISIBLE post=${rows.single['post']}');
            return;
          }
        }
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
    }
    fail('Visible moment mention missing from SQLite');
  });
}
