import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/group_notice_s2c.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart';

const _group = String.fromEnvironment('PG30_GROUP_ID');
const _secondGroup = String.fromEnvironment('PG30_NOTICE_SECOND_GROUP');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets('PG30 group notice persists account refresh after reconnect', (
    tester,
  ) async {
    expect(_group, isNotEmpty);
    expect(requireOneDeviceSetup(tester, 'pg30-group-notice'), isTrue);
    installPluginErrorFilter();
    expect(await ensureLoggedInAndIdle(tester), isTrue);
    expect(UserRepoLocal.to.currentUid, lkExpectedUid);
    final owner = AccountPreferences.capture();
    final ws = WebSocketService.to;
    expect(
      await pollUntil(
        () => ws.status == SocketStatus.connected,
        tester: tester,
        timeout: const Duration(seconds: 45),
      ),
      isTrue,
    );
    final groups = [_group, if (_secondGroup.isNotEmpty) _secondGroup];
    for (final group in groups) {
      expect(owner.readList(groupNoticeRefreshKey(group)), isEmpty);
    }
    await ws.closeSocket();
    flowLog('PG30_GROUP_NOTICE_OFFLINE');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 20)),
    );
    await ws.openSocket(from: 'pg30-group-notice-reconnect');
    final end = DateTime.now().add(const Duration(seconds: 65));
    DateTime? recordedAt;
    final observed = <String, String>{};
    while (DateTime.now().isBefore(end)) {
      expect(owner.isCurrent, isTrue);
      var present = 0;
      for (final group in groups) {
        final ids = owner.readList(groupNoticeRefreshKey(group));
        if (ids.isEmpty) continue;
        present++;
        expect(ids, hasLength(1));
        expect(ids.single, startsWith('s2cnotice:'));
        expect(ids.single, observed.putIfAbsent(group, () => ids.single));
      }
      if (present == groups.length && ws.status == SocketStatus.connected) {
        recordedAt ??= DateTime.now();
        if (DateTime.now().difference(recordedAt) >=
            const Duration(seconds: 4)) {
          expect(observed.values.toSet(), hasLength(groups.length));
          for (final entry in observed.entries) {
            flowLog('PG30_GROUP_NOTICE_RECORDED ${entry.key} ${entry.value}');
          }
          return;
        }
      } else {
        recordedAt = null;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
    }
    fail('Group notice refresh not recorded after reconnect');
  });
}
