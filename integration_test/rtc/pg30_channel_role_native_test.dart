import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/migrations/role_revision_v43.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart';

const _initialRole = int.fromEnvironment(
  'PG30_INITIAL_CHANNEL_ROLE',
  defaultValue: 2,
);
const _expectedRole = int.fromEnvironment('PG30_EXPECTED_CHANNEL_ROLE');
const _channel = String.fromEnvironment('PG30_CHANNEL');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('PG30 reconnect persists channel role changes during PG outage', (
    tester,
  ) async {
    expect(requireOneDeviceSetup(tester, 'pg30-channel-revocation'), isTrue);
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
    final service = ChannelService.to;
    final channel = await service.refreshChannelChecked(
      _channel,
      authoritativeRole: true,
    );
    expect(channel?.userRole.toInt(), _initialRole);
    await ws.closeSocket();
    flowLog('PG30_CHANNEL_OFFLINE');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 20)),
    );
    await ws.openSocket(from: 'pg30-channel-reconnect');
    final deadline = DateTime.now().add(const Duration(seconds: 65));
    while (DateTime.now().isBefore(deadline)) {
      final local = await service.repo.getChannel(_channel);
      if (local?.userRole.toInt() == _expectedRole) {
        final db = (await SqliteService.to.db)!;
        final rows = await db.query(
          channelRoleRevisionTable,
          where: 'channel_id = ?',
          whereArgs: [_channel],
        );
        expect(rows, hasLength(1));
        flowLog(
          'PG30_CHANNEL_ROLE_APPLIED revision=${rows.single['revision']}',
        );
        return;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
    }
    fail('Channel role change missing from SQLite after reconnect');
  });
}
