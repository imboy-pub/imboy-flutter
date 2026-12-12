import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart';

const _channel = String.fromEnvironment('PG30_CHANNEL');
const _marker = String.fromEnvironment('PG30_CHANNEL_TEST_CONTENT');
const _cold = bool.fromEnvironment('PG30_CHANNEL_COLD_CACHE');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 channel publication survives device reconnect', (
    tester,
  ) async {
    expect(requireOneDeviceSetup(tester, 'pg30-channel-publication'), isTrue);
    expect([_channel, _marker], everyElement(isNotEmpty));
    installPluginErrorFilter();
    expect(await ensureLoggedInAndIdle(tester), isTrue);
    expect(UserRepoLocal.to.currentUid, lkExpectedUid);

    final socket = WebSocketService.to;
    expect(
      await pollUntil(
        () => socket.status == SocketStatus.connected,
        tester: tester,
        timeout: const Duration(seconds: 45),
      ),
      isTrue,
    );
    final channelRepo = ChannelService.to.repo;
    final db = (await SqliteService.to.db)!;
    expect(await db.rawQuery('PRAGMA cipher_version'), isNotEmpty);
    if (_cold) {
      expect(await channelRepo.getChannel(_channel), isNull);
    } else {
      final channel = await ChannelService.to.refreshChannelChecked(
        _channel,
        authoritativeRole: true,
      );
      expect(channel?.isSubscribed, isTrue);
      expect(await channelRepo.getChannel(_channel), isNotNull);
    }
    Future<List<Map<String, Object?>>> matches() => db.rawQuery(
      'SELECT CAST(id AS TEXT) AS id FROM channel_message '
      'WHERE channel_id = ? AND content = ?',
      [_channel, _marker],
    );

    expect(await matches(), isEmpty);
    await socket.closeSocket();
    flowLog('PG30_CHANNEL_PUBLICATION_OFFLINE');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 20)),
    );
    await socket.openSocket(from: 'pg30-channel-publication');

    String? messageId;
    expect(
      await pollUntil(
        () async {
          expect(UserRepoLocal.to.currentUid, lkExpectedUid);
          expect(identical(await SqliteService.to.db, db), isTrue);
          final rows = await matches();
          expect(rows.length, lessThanOrEqualTo(1));
          if (socket.status != SocketStatus.connected || rows.isEmpty) {
            return false;
          }
          messageId = rows.single['id'] as String;
          return true;
        },
        tester: tester,
        timeout: const Duration(seconds: 65),
      ),
      isTrue,
    );
    flowLog('PG30_CHANNEL_PUBLICATION_VISIBLE id=$messageId');
  });
}
