import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/notification.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'rtc_e2e_helpers.dart';

const _liveTitle = String.fromEnvironment('PG30_LIVE_SCHEDULE_TITLE');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  if (_liveTitle.isNotEmpty) {
    testWidgets('PG30 live reminder reaches Android notification tray once', (
      tester,
    ) async {
      expect(requireOneDeviceSetup(tester, 'pg30-live-schedule'), isTrue);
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
      final service = NotificationService();
      final owner = AccountPreferences.capture().owner;
      final group = 'imboy-account:${owner.storageDigest}';
      flowLog('PG30_LIVE_SCHEDULE_READY');
      final deadline = DateTime.now().add(const Duration(minutes: 3));
      int? firstId;
      DateTime? observedAt;
      while (DateTime.now().isBefore(deadline)) {
        final notifications = await service.getActiveNotifications();
        final matching = notifications.where(
          (item) =>
              item.groupKey == group &&
              ((item.title?.contains(_liveTitle) ?? false) ||
                  (item.body?.contains(_liveTitle) ?? false)),
        );
        expect(matching.length, lessThanOrEqualTo(1));
        if (matching.isNotEmpty) {
          final id = matching.single.id;
          expect(id, isNotNull);
          if (firstId == null) {
            firstId = id;
            observedAt = DateTime.now();
            flowLog('PG30_LIVE_SCHEDULE_VISIBLE $id');
          } else {
            expect(id, firstId);
            if (DateTime.now().difference(observedAt!) >=
                const Duration(seconds: 5)) {
              flowLog('PG30_LIVE_SCHEDULE_UNIQUE $id');
              return;
            }
          }
        }
        await tester.pump(const Duration(milliseconds: 200));
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      fail('Live reminder never reached the Android notification tray');
    });
    return;
  }

  testWidgets('PG30 schedule reaches the Android notification tray once', (
    tester,
  ) async {
    await tester.runAsync(() async {
      const uid = '995011';
      SharedPreferences.setMockInitialValues({Keys.currentUid: uid});
      await StorageService.init();
      final preferences = AccountPreferences.capture();
      expect(preferences.isCurrent, isTrue);
      final notifications = NotificationService();
      final groupKey = 'imboy-account:${preferences.owner.storageDigest}';
      addTearDown(() => notifications.cancelAccount(preferences.owner));
      final event = <String, dynamic>{
        'id': 'pg30-qa-synthetic-schedule-notification',
        'type': 'S2C',
        'action': 'schedule_remind',
        'msg_type': '',
        'from': '0',
        'to': uid,
        'payload': {
          'schedule_id': 'sched_0123456789ABCDEF0123456789ABCDEF',
          'title': 'PG30 synthetic schedule',
          'start_at': '2026-12-10T08:00:00Z',
        },
      };

      Future<int> notificationId() async {
        for (var attempt = 0; attempt < 20; attempt++) {
          final active = await notifications.getActiveNotifications();
          final scoped = active.where((item) => item.groupKey == groupKey);
          if (scoped.isNotEmpty) {
            expect(scoped, hasLength(1));
            expect(scoped.single.id, isNotNull);
            return scoped.single.id!;
          }
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
        throw StateError(
          'Synthetic reminder not present in Android notifications',
        );
      }

      await MessageS2CService.switchS2C(event, propagateErrors: true);
      final first = await notificationId();
      MessageS2CService.resetS2CDedupForTest();
      await MessageS2CService.switchS2C(event, propagateErrors: true);
      expect(await notificationId(), first);
      await notifications.cancelAccount(preferences.owner);
      final active = await notifications.getActiveNotifications();
      expect(active.any((item) => item.groupKey == groupKey), isFalse);
    });
  });
}
