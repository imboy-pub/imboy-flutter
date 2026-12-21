import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart' show MaterialApp;
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:imboy/config/const.dart';
import 'package:imboy/config/routes.dart';
import 'package:imboy/config/init.dart' show deviceId, navigatorKey;
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/service/websocket_message_queue.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_events.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

class _OwnedLogoutPaths extends PathProviderPlatform {
  _OwnedLogoutPaths(this.root);

  final Directory root;

  Future<String?> _ownedDirectory(String name) async =>
      (await Directory(p.join(root.path, name)).create()).path;

  @override
  Future<String?> getApplicationCachePath() => _ownedDirectory('cache');

  @override
  Future<String?> getApplicationDocumentsPath() => _ownedDirectory('documents');

  @override
  Future<String?> getApplicationSupportPath() => _ownedDirectory('support');

  @override
  Future<String?> getTemporaryPath() => _ownedDirectory('temporary');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const sqlCipher = MethodChannel('com.davidmartos96.sqflite_sqlcipher');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory isolatedDatabaseDirectory;

  setUpAll(() async {
    // SQLCipher caches this native path for the lifetime of this test isolate.
    isolatedDatabaseDirectory = await Directory.systemTemp.createTemp(
      'imboy-notice-test-db-',
    );
  });
  tearDownAll(() async {
    await isolatedDatabaseDirectory.delete(recursive: true);
  });

  setUp(() async {
    messenger.setMockMethodCallHandler(sqlCipher, (call) async {
      if (call.method == 'getDatabasesPath') {
        return isolatedDatabaseDirectory.path;
      }
      throw StateError('Unexpected fixture database call');
    });
    addTearDown(() => messenger.setMockMethodCallHandler(sqlCipher, null));
    final previousPaths = PathProviderPlatform.instance;
    final root = await Directory.systemTemp.createTemp('imboy-notice-test-');
    PathProviderPlatform.instance = _OwnedLogoutPaths(root);
    addTearDown(() async {
      PathProviderPlatform.instance = previousPaths;
      await root.delete(recursive: true);
    });
    SharedPreferences.setMockInitialValues({Keys.currentUid: '995011'});
    FlutterSecureStorage.setMockInitialValues({});
    await StorageService.init();
    expect(UserRepoLocal.to.isAuthTransitioning, isFalse);
  });
  tearDown(() => AckManager.to.dispose());

  test('another device coming online preserves the current session', () async {
    final user = UserRepoLocal.to;
    final generation = user.sessionGeneration;
    await MessageS2CService.switchS2C({
      'id': 'session-notice-other-device',
      'type': 'S2C',
      'action': 'logged_another_device',
      'to': '995011',
      'payload': {'did': 'another-native-device', 'dname': 'Synthetic device'},
    });
    expect(user.sessionGeneration, generation);
    expect(user.currentUid, '995011');
    expect(user.isLoggedIn, isTrue);
  });
  for (final action in ['device_kicked', 'device_force_offline']) {
    testWidgets('$action still clears the current session', (tester) async {
      final router = GoRouter(
        navigatorKey: navigatorKey,
        routes: [
          GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
          GoRoute(
            path: AppRoutes.signIn,
            builder: (_, _) => const SizedBox.shrink(),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MaterialApp.router(routerConfig: router, builder: AppLoading.init()),
      );
      final user = UserRepoLocal.to;
      final generation = user.sessionGeneration;
      late Future<void> handling;
      await tester.runAsync(() async {
        handling = MessageS2CService.switchS2C({
          'id': 'session-explicit-$action',
          'type': 'S2C',
          'action': action,
          'to': '995011',
          'payload': {'by_name': 'Synthetic device'},
        });
      });
      await tester.pumpAndSettle();
      expect(find.byType(CupertinoAlertDialog), findsOneWidget);
      await tester.tap(find.byType(CupertinoButton));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.runAsync(() => handling);
      expect(user.sessionGeneration, generation + 1);
      expect(user.currentUid, isEmpty);
      expect(user.isLoggedIn, isFalse);
      expect(user.isAuthTransitioning, isFalse);
      expect(router.routeInformationProvider.value.uri.path, AppRoutes.signIn);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() => AppLoading.dismiss(animation: false));
      PersistentMessageQueue.to.dispose();
    });

    testWidgets('$action cannot log out a same-device replacement session', (
      tester,
    ) async {
      final router = GoRouter(
        navigatorKey: navigatorKey,
        routes: [
          GoRoute(path: '/', builder: (_, _) => const SizedBox.shrink()),
          GoRoute(
            path: AppRoutes.signIn,
            builder: (_, _) => const SizedBox.shrink(),
          ),
        ],
      );
      addTearDown(router.dispose);
      final previousDid = deviceId;
      deviceId = 'synthetic-same-did';
      SqliteService.setDbUnavailableForTest();
      addTearDown(() {
        deviceId = previousDid;
        WebSocketService.suspendForStorageFailure();
        SqliteService.setDbForTest(null);
        PersistentMessageQueue.to.dispose();
      });
      final closes = <WebSocketForceCloseEvent>[];
      final closeSub = AppEventBus.on<WebSocketForceCloseEvent>().listen(
        closes.add,
      );
      addTearDown(closeSub.cancel);

      await tester.pumpWidget(
        MaterialApp.router(routerConfig: router, builder: AppLoading.init()),
      );
      final user = UserRepoLocal.to;
      final originalGeneration = user.sessionGeneration;
      late Future<void> handling;
      await tester.runAsync(() async {
        handling = MessageS2CService.switchS2C({
          'id': 'session-delayed-$action',
          'type': 'S2C',
          'action': action,
          'to': '995011',
          'payload': {'by_name': 'Synthetic device'},
        });
      });
      await tester.pumpAndSettle();
      expect(find.byType(CupertinoAlertDialog), findsOneWidget);

      expect(
        await tester.runAsync(
          () => user.loginAfter('synthetic-same-owner', {
            'uid': '995011',
            'token': 'synthetic-replacement-access',
            'refreshtoken': 'synthetic-replacement-refresh',
          }),
        ),
        isTrue,
      );
      final replacementGeneration = user.sessionGeneration;
      expect(replacementGeneration, originalGeneration + 1);
      expect(user.currentUid, '995011');
      expect(deviceId, 'synthetic-same-did');
      await tester.tap(find.byType(CupertinoButton));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.runAsync(() => handling);

      expect(user.sessionGeneration, replacementGeneration);
      expect(user.currentUid, '995011');
      expect(user.isLoggedIn, isTrue);
      expect(closes, isEmpty);
      expect(router.routeInformationProvider.value.uri.path, '/');
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.runAsync(() => AppLoading.dismiss(animation: false));
    });
  }
}
