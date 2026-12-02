import 'dart:async';

import 'package:flutter/foundation.dart'
    show debugDefaultTargetPlatformOverride;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/config/router/app_router.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/page/chat/chat/chat_page.dart';
import 'package:imboy/page/chat/widget/chat_input.dart';
import 'package:imboy/page/chat/widget/extra_item.dart';
import 'package:imboy/page/welcome/welcome_page.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/websocket_message_queue.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

import 'unit_test/smoke/smoke_test_harness.dart';

Future<void> _pumpUntil(WidgetTester tester, bool Function() ready) async {
  for (var frame = 0; frame < 30 && !ready(); frame++) {
    await tester.pump(const Duration(milliseconds: 32));
  }
  expect(ready(), isTrue, reason: '产品路由应在有限帧内完成导航');
  expect(tester.takeException(), isNull);
}

// ChatPage owns repeating work, so pump a bounded number of frames instead of
// waiting for the entire application to settle. This also finishes route and
// composer animations before checking whether a back attempt removed the page.
Future<void> _pumpFrames(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 32));
  }
  expect(tester.takeException(), isNull);
}

Future<void> _back(WidgetTester tester, {required bool edge}) async {
  if (edge) {
    await tester.dragFrom(const Offset(3, 250), const Offset(300, 0));
  } else {
    await tester.binding.handlePopRoute();
  }
  await _pumpFrames(tester);
}

Future<void> _withChatPage(
  WidgetTester tester, {
  required String type,
  required Future<void> Function(GoRouter router) exercise,
}) async {
  final previousPlatform = debugDefaultTargetPlatformOverride;
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  tester.view.padding = const FakeViewPadding(bottom: 34);
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPadding);

  expect(UserRepoLocal.to.isLoggedIn, isTrue);
  final navigator = GlobalKey<NavigatorState>();
  final router = createAppRouter(
    initialLocation: '/welcome',
    navigatorKeyOverride: navigator,
  );
  final container = ProviderContainer();
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  try {
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: buildRouterApp(router),
      ),
    );
    await _pumpUntil(
      tester,
      () => find.byType(WelcomePage).evaluate().isNotEmpty,
    );
    final baseMatches =
        router.routerDelegate.currentConfiguration.matches.length;
    expect(baseMatches, greaterThan(0));
    expect(router.canPop(), isFalse);

    unawaited(router.push('/chat/9007199254744010?type=$type'));
    await _pumpUntil(tester, () => find.byType(ChatPage).evaluate().isNotEmpty);
    await _pumpFrames(tester);
    expect(tester.widget<ChatPage>(find.byType(ChatPage)).type, type);
    expect(tester.widget<ChatInput>(find.byType(ChatInput)).type, type);
    expect(
      router.routerDelegate.currentConfiguration.matches.length,
      greaterThan(baseMatches),
    );
    expect(router.canPop(), isTrue);
    expect(navigator.currentState!.canPop(), isTrue);
    expect(find.byType(GlassBackButton), findsOneWidget);

    await exercise(router);

    await _pumpUntil(tester, () => find.byType(ChatPage).evaluate().isEmpty);
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(
      router.routerDelegate.currentConfiguration.matches.length,
      baseMatches,
    );
    expect(router.canPop(), isFalse);
  } finally {
    try {
      await tester.pumpWidget(const SizedBox.shrink());
      container.dispose();
      router.dispose();
      MessageRetry.instance.clearRetryQueue();
      PersistentMessageQueue.to.dispose();
      await _pumpFrames(tester);
    } finally {
      debugDefaultTargetPlatformOverride = previousPlatform;
    }
  }
  expect(tester.takeException(), isNull);
}

void _installConnectivityFixture() {
  const method = MethodChannel('dev.fluttercommunity.plus/connectivity');
  const events = MethodChannel('dev.fluttercommunity.plus/connectivity_status');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(method, (call) async {
    if (call.method == 'check') return <String>['wifi'];
    throw MissingPluginException('Unexpected connectivity method');
  });
  messenger.setMockMethodCallHandler(events, (call) async {
    if (call.method == 'listen' || call.method == 'cancel') return null;
    throw MissingPluginException('Unexpected connectivity event method');
  });
  addTearDown(() {
    messenger.setMockMethodCallHandler(method, null);
    messenger.setMockMethodCallHandler(events, null);
  });
}

void main() {
  late final MessageRetry retry;
  setUpAll(() async {
    installSmokeHttpOverrides();
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    // MessageActions retains the retry instance, so both services live for
    // the suite. The empty initial account makes its startup scan a no-op.
    MessageService.instance;
    retry = MessageRetry.instance;
    await retry.debugWaitForIdle();
  });
  tearDownAll(() {
    retry.dispose();
    MessageService.instance.dispose();
  });
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    await prepareSmokeEnv();
    await StorageService.setMap(Keys.currentUser, {
      'id': 'smoke_test_uid',
      'nickname': 'Synthetic MC22',
      'avatar': '',
      'setting': <String, dynamic>{},
    });
    _installConnectivityFixture();
  });

  testWidgets('MC22_REPRO 产品路由 push /chat 显示返回键并可回到基页', (tester) async {
    await _withChatPage(
      tester,
      type: 'C2G',
      exercise: (_) async {
        await tester.tap(find.byType(GlassBackButton));
      },
    );
  });

  for (final type in ['C2C', 'C2G']) {
    for (final edge in [false, true]) {
      final input = edge ? 'edge' : 'system';
      testWidgets('$type full ChatPage $input returns with a tall draft', (
        tester,
      ) async {
        await _withChatPage(
          tester,
          type: type,
          exercise: (_) async {
            const draft = 'line one\nline two\nline three';
            await tester.enterText(
              find.byKey(const Key('chat_message_input')),
              draft,
            );
            final composer = tester.state<ChatInputState>(
              find.byType(ChatInput),
            );
            composer.hideAllPanel();
            // Finish the real typing-idle callback while its page is mounted.
            await tester.pump(const Duration(seconds: 5));
            await _pumpFrames(tester);
            expect(composer.textController.text, draft);
            expect(composer.inputFocusNode.hasFocus, isFalse);
            expect(composer.widget.composerHeight.value, greaterThan(52));
            expect(find.byType(ExtraItems), findsNothing);
            final route = ModalRoute.of(tester.element(find.byType(ChatPage)))!;
            expect(
              route.popDisposition,
              RoutePopDisposition.pop,
              reason: 'a collapsed multiline composer must allow return',
            );
            await _back(tester, edge: edge);
          },
        );
      });

      testWidgets('$type full ChatPage $input closes attachment then returns', (
        tester,
      ) async {
        await _withChatPage(
          tester,
          type: type,
          exercise: (router) async {
            expect(find.byType(ExtraItems), findsNothing);
            await tester.tap(find.byKey(const ValueKey('extra_button')));
            await _pumpFrames(tester);
            expect(find.byType(ExtraItems), findsOneWidget);

            await _back(tester, edge: edge);
            expect(find.byType(ChatPage), findsOneWidget);
            expect(find.byType(ExtraItems), findsNothing);
            expect(router.canPop(), isTrue);
            final composer = tester.widget<ChatInput>(find.byType(ChatInput));
            expect(composer.composerHeight.value, greaterThan(52));

            await _back(tester, edge: edge);
          },
        );
      });
    }
  }
}
