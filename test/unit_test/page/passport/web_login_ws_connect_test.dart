import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/passport/passport_notifier.dart';
import 'package:imboy/page/passport/passport_state.dart';
import 'package:imboy/page/passport/web_login_page.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_message_queue.dart';

class _FakeQrLogin extends QRLogin {
  @override
  QRLoginState build() => const QRLoginState(qrData: 'synthetic-live-qr');

  @override
  Future<void> generateQRCode() async {}
}

class _FakePassport extends PassportNotifier {
  @override
  PassportState build() {
    final controller = TextEditingController();
    ref.onDispose(controller.dispose);
    return PassportState(loginAccountCtl: controller);
  }
}

/// 模拟已落地会话（扫码登录完成后 auth 非空且 transition 结束）。
class _LandedSessions extends ChangeNotifier implements AuthSessionReader {
  @override
  bool get transitionFailed => false;

  @override
  AuthSessionScope get current =>
      (uid: 'u1', generation: 1, transitioning: false);

  @override
  bool isCurrent(AuthSessionScope scope) => scope == current;
}

void main() {
  setUpAll(() async {
    await LocaleSettings.setLocale(AppLocale.zhCn);
  });

  testWidgets('Web auth landed opens WebSocket before entering shell', (
    tester,
  ) async {
    WebSocketService.resetForTest();
    final sessions = _LandedSessions();
    final router = GoRouter(
      initialLocation: '/sign_in',
      routes: [
        GoRoute(
          path: '/sign_in',
          builder: (context, state) => WebLoginPage(sessionReader: sessions),
        ),
        GoRoute(
          path: '/bottom_navigation',
          builder: (context, state) => const Text('shell-landed'),
        ),
      ],
    );

    addTearDown(() {
      router.dispose();
      sessions.dispose();
    });

    try {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            qRLoginProvider.overrideWith(_FakeQrLogin.new),
            passportProvider.overrideWith(_FakePassport.new),
          ],
          child: MaterialApp.router(
            routerConfig: router,
            builder: (context, child) => TranslationProvider(child: child!),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('shell-landed'), findsOneWidget);
      expect(
        WebSocketService.to.isInitializedForTest,
        isTrue,
        reason: '登录落地必须触发 openSocket，否则设备管理会把当前设备判为离线',
      );
    } finally {
      WebSocketService.to.dispose();
      PersistentMessageQueue.to.dispose();
      WebSocketService.resetForTest();
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    }
  });
}
