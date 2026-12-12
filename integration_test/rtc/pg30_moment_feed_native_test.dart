import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/moment_feed_refresh.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart';

/// The external controller owns the network cut and PG lifecycle. No pull,
/// reconnect or receipt is triggered here. Only synthetic IDs leave the device.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'PG30 native moment feed observes automatic replay after reconnect',
    (tester) async {
      expect(lkRtcStrict, isTrue);
      expect(lkExpectedUid.isNotEmpty, isTrue);
      final api = Uri.parse(
        const String.fromEnvironment('API_BASE_URL_OVERRIDE'),
      );
      final ws = Uri.parse(const String.fromEnvironment('WS_URL_OVERRIDE'));
      expect(const String.fromEnvironment('APP_ENV'), 'local');
      expect(const String.fromEnvironment('API_BASE_URL'), api.toString());
      expect(api.scheme, 'http');
      expect(api.host, '127.0.0.1');
      expect(ws.scheme, 'ws');
      expect(ws.host, api.host);
      expect(ws.port, api.port);
      expect(ws.path, '/api/v1/ws');
      const token = String.fromEnvironment('TEST_TOKEN');
      expect(
        token.isEmpty
            ? requireOneDeviceSetup(tester, 'pg30-moment-feed')
            : requireTwoDeviceSetup(tester, 'pg30-moment-feed'),
        isTrue,
      );
      installPluginErrorFilter();
      expect(await ensureLoggedInAndIdle(tester), isTrue);
      final owner = AccountPreferences.capture();
      expect(owner.owner.uid == lkExpectedUid && owner.isCurrent, isTrue);
      expect(
        await pollUntil(
          () => WebSocketService.to.status == SocketStatus.connected,
          tester: tester,
          timeout: const Duration(seconds: 45),
        ),
        isTrue,
      );
      await _observe(tester, owner);
    },
    timeout: const Timeout(Duration(minutes: 8)),
  );
}

Future<void> _observe(WidgetTester tester, AccountPreferences owner) async {
  final previous = owner.readList(MomentFeedRefresh.key).toSet();
  final oldTargets = MomentFeedRefresh.deletedIds(owner);
  bool offline = false;
  bool reconnected = false;
  final statuses = AppEventBus.on<WebSocketStatusChangedEvent>().listen((e) {
    if (!offline && e.status == 'disconnected') {
      offline = true;
      flowLog('PG30_MOMENT_FEED_OFFLINE');
    } else if (offline && !reconnected && e.status == 'connected') {
      reconnected = true;
      flowLog('PG30_MOMENT_FEED_RECONNECTED');
    }
  });
  addTearDown(statuses.cancel);
  flowLog('PG30_MOMENT_FEED_READY');
  final observed = <String>{};
  final deadline = DateTime.now().add(const Duration(minutes: 4));
  DateTime? stable;
  while (DateTime.now().isBefore(deadline)) {
    expect(owner.isCurrent, isTrue);
    final fresh = owner
        .readList(MomentFeedRefresh.key)
        .skip(1)
        .where(
          (entry) =>
              entry.startsWith('s2cnotice:') && !previous.contains(entry),
        )
        .toList();
    final targets = MomentFeedRefresh.deletedIds(owner).difference(oldTargets);
    expect(fresh.length, fresh.toSet().length);
    observed.addAll(fresh);
    expect(observed.length, lessThanOrEqualTo(2));
    expect(targets.length, lessThanOrEqualTo(1));
    if (fresh.isNotEmpty || targets.isNotEmpty) expect(offline, isTrue);
    if (reconnected &&
        fresh.length == 2 &&
        targets.length == 1 &&
        WebSocketService.to.status == SocketStatus.connected) {
      stable ??= DateTime.now();
      if (DateTime.now().difference(stable) >= const Duration(seconds: 6)) {
        await _verifyDurable(owner, fresh, targets.single);
        return;
      }
    } else {
      stable = null;
    }
    await tester.pump(const Duration(milliseconds: 250));
    await Future<void>.delayed(const Duration(milliseconds: 250));
  }
  fail('Missing disconnect, automatic reconnect or exact moment feed replay');
}

Future<void> _verifyDurable(
  AccountPreferences owner,
  List<String> fresh,
  String target,
) async {
  await StorageService.to.reload();
  expect(owner.isCurrent, isTrue);
  final persisted = owner.readList(MomentFeedRefresh.key).skip(1);
  fresh.sort();
  for (final id in fresh) {
    expect(RegExp(r'^s2cnotice:[a-fA-F0-9]{64}$').hasMatch(id), isTrue);
    expect(persisted.where((entry) => entry == id).length, 1);
  }
  expect(RegExp(r'^[1-9][0-9]{0,18}$').hasMatch(target), isTrue);
  expect(MomentFeedRefresh.deletedIds(owner).contains(target), isTrue);
  flowLog(
    'PG30_MOMENT_FEED_PERSISTED id1=${fresh.first} id2=${fresh.last} '
    'deleted=$target',
  );
}
