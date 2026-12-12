import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart';

const _channel = String.fromEnvironment('PG30_CHANNEL');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('PG30 reconnect deletes the cached channel during PG outage', (
    tester,
  ) async {
    expect(requireOneDeviceSetup(tester, 'pg30-channel-deletion'), isTrue);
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
    expect(channel?.id.toString(), _channel);
    final db = (await SqliteService.to.db)!;
    expect(await db.rawQuery('PRAGMA cipher_version'), isNotEmpty);
    Future<List<Map<String, Object?>>> cachedRows() =>
        db.rawQuery('SELECT id FROM channel WHERE id = ?', [_channel]);
    expect(await cachedRows(), hasLength(1));

    await ws.closeSocket();
    flowLog('PG30_CHANNEL_OFFLINE');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 20)),
    );
    await ws.openSocket(from: 'pg30-channel-reconnect');
    final deadline = DateTime.now().add(const Duration(seconds: 65));
    DateTime? absentSince;
    while (DateTime.now().isBefore(deadline)) {
      expect(UserRepoLocal.to.currentUid, lkExpectedUid);
      if ((await cachedRows()).isEmpty && ws.status == SocketStatus.connected) {
        absentSince ??= DateTime.now();
        if (DateTime.now().difference(absentSince) >=
            const Duration(seconds: 4)) {
          flowLog('PG30_CHANNEL_DELETED');
          return;
        }
      } else {
        absentSince = null;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
    }
    fail('Channel deletion missing from SQLite after reconnect');
  });
}
