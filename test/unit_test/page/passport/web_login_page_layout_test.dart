import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:qr_flutter/qr_flutter.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/page/passport/passport_notifier.dart';
import 'package:imboy/page/passport/passport_state.dart';
import 'package:imboy/page/passport/web_login_page.dart';
import 'package:imboy/page/passport/widget/web_login_layout.dart';
import 'package:imboy/theme/default/app_colors.dart';

class _LayoutSessions extends ChangeNotifier implements AuthSessionReader {
  @override
  bool get transitionFailed => false;
  @override
  AuthSessionScope get current =>
      (uid: '', generation: 1, transitioning: false);
  @override
  bool isCurrent(AuthSessionScope scope) => false;
}

class _LayoutQrLogin extends QRLogin {
  @override
  QRLoginState build() => const QRLoginState(qrData: 'synthetic-layout-qr');

  // Web initState and the switch-back action share this boundary; neither
  // starts HTTP, polling, expiry timers or SSE in a layout test.
  @override
  Future<void> generateQRCode() async {
    state = const QRLoginState(qrData: 'synthetic-layout-qr');
  }
}

class _LayoutPassport extends PassportNotifier {
  @override
  PassportState build() {
    final controller = TextEditingController();
    ref.onDispose(controller.dispose);
    return PassportState(loginAccountCtl: controller);
  }
}

/// 过期态驱动：initState 的首次自动生成保持过期展示，之后的刷新才恢复 waiting。
/// 单生命周期假设：overrideWith(() => qr) 全测试复用同一实例，generateCalls
/// 跨用例累计是有意的；若未来在用例中途完全 dispose 再重听 provider，
/// Riverpod 3 会在同一实例上重跑 build()，计数与状态会静默串场（review P3）。
class _RefreshCountingQrLogin extends QRLogin {
  int generateCalls = 0;
  bool acceptGenerate = false;

  @override
  QRLoginState build() => const QRLoginState(status: QRLoginStatus.expired);

  @override
  Future<void> generateQRCode() async {
    generateCalls++;
    if (!acceptGenerate) return;
    state = const QRLoginState(qrData: 'synthetic-layout-qr');
  }
}

void main() {
  for (final locale in AppLocale.values) {
    testWidgets(
      '${locale.languageTag}: login does not promise unavailable features',
      (tester) async {
        final previousLocale = LocaleSettings.currentLocale;
        addTearDown(() => LocaleSettings.setLocale(previousLocale));
        await tester.runAsync(() => LocaleSettings.setLocale(locale));
        tester.view.physicalSize = const Size(1200, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            home: TranslationProvider(
              child: const WebLoginLayout(child: SizedBox()),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('ImBoy Web'), findsOneWidget);
        final logo = tester.widget<Image>(find.byType(Image));
        expect(
          (logo.image as AssetImage).assetName,
          'assets/images/imboy_logo0.png',
        );
        expect(logo.excludeFromSemantics, isTrue);
        expect(find.text(t.chat.webFeatureMultiDevice), findsOneWidget);
        for (final claim in [
          t.chat.webFeatureE2EE,
          t.chat.webFeatureE2EEDesc,
          t.common.webFeatureNotification,
          t.common.webFeatureNotificationDesc,
          t.chat.webFeatureFileTransfer,
          t.chat.webFeatureFileTransferDesc,
        ]) {
          expect(find.text(claim), findsNothing, reason: claim);
        }
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
      },
    );
  }

  for (final width in [320.0, 800.0, 899.0, 900.0, 1200.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('WebLoginPage $width / $scale：二维码完整并可实际切换密码登录', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 480);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              qRLoginProvider.overrideWith(_LayoutQrLogin.new),
              passportProvider.overrideWith(_LayoutPassport.new),
            ],
            child: MaterialApp(
              theme: ThemeData.dark(),
              builder: (context, child) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: TextScaler.linear(scale)),
                child: TranslationProvider(child: child!),
              ),
              home: WebLoginPage(sessionReader: _LayoutSessions()),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('ImBoy Web'),
          width >= 900 ? findsOneWidget : findsNothing,
        );
        final panelBounds = tester.getRect(find.byType(WebLoginLayout));
        expect(panelBounds.width, width);
        expect(panelBounds.left, 0);
        final qr = find.byType(QrImageView);
        expect(qr, findsOneWidget);
        final frame = find
            .ancestor(of: qr, matching: find.byType(Container))
            .first;
        await tester.ensureVisible(frame);
        await tester.pumpAndSettle();
        expect(tester.getSize(frame), const Size(256, 256));
        expect(tester.getSize(qr), const Size(224, 224));
        final bounds = tester.getRect(frame);
        expect(bounds.left, greaterThanOrEqualTo(-0.01));
        expect(bounds.right, lessThanOrEqualTo(width + 0.01));
        expect(bounds.top, greaterThanOrEqualTo(-0.01));
        expect(bounds.bottom, lessThanOrEqualTo(480.01));
        expect(tester.takeException(), isNull);

        final passwordAction = find.widgetWithText(
          CupertinoButton,
          t.account.webSwitchToPassword,
        );
        await tester.ensureVisible(passwordAction);
        await tester.pumpAndSettle();
        await tester.tap(passwordAction);
        await tester.pumpAndSettle();
        expect(find.byType(QrImageView), findsNothing);
        expect(find.text(t.account.webPasswordLoginTitle), findsOneWidget);
        expect(find.byType(TextField), findsNWidgets(2));
        expect(tester.getRect(find.byType(WebLoginLayout)), panelBounds);

        final qrAction = find.widgetWithText(
          CupertinoButton,
          t.main.webSwitchToQR,
        );
        await tester.ensureVisible(qrAction);
        await tester.pumpAndSettle();
        await tester.tap(qrAction);
        await tester.pumpAndSettle();
        expect(find.byType(QrImageView), findsOneWidget);
        expect(find.byType(TextField), findsNothing);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
      });
    }
  }

  testWidgets('WebLoginPage 过期态：刷新按钮文字/图标显式 onPrimary，按钮与状态文案行均可点击重新生成', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final qr = _RefreshCountingQrLogin();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          qRLoginProvider.overrideWith(() => qr),
          passportProvider.overrideWith(_LayoutPassport.new),
        ],
        child: MaterialApp(
          theme: ThemeData.dark(),
          home: TranslationProvider(
            child: WebLoginPage(sessionReader: _LayoutSessions()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    // initState 的首次自动生成被 fake 抑制，页面保持过期展示态。
    expect(qr.generateCalls, 1);
    expect(find.byType(QrImageView), findsNothing);
    expect(find.text(t.chat.webQRStatusExpired), findsOneWidget);
    final refreshButton = find.widgetWithText(
      CupertinoButton,
      t.main.webQRRefresh,
    );
    expect(refreshButton, findsOneWidget);
    // 白色文案回归：默认构造 CupertinoButton 启用时前景色=主题 primaryColor
    //（蓝），叠蓝底不可见——图标与文字必须显式 onPrimary。
    final icon = tester.widget<Icon>(
      find.descendant(
        of: refreshButton,
        matching: find.byIcon(CupertinoIcons.arrow_clockwise),
      ),
    );
    expect(icon.color, AppColors.onPrimary);
    final label = tester.widget<Text>(find.text(t.main.webQRRefresh));
    expect(label.style?.color, AppColors.onPrimary);

    // 点击刷新按钮 → 回到 waiting 并渲染新二维码
    qr.acceptGenerate = true;
    await tester.tap(refreshButton);
    await tester.pumpAndSettle();
    expect(qr.generateCalls, 2);
    expect(find.byType(QrImageView), findsOneWidget);
    expect(find.text(t.chat.webQRStatusExpired), findsNothing);
    expect(
      find.widgetWithText(CupertinoButton, t.main.webQRRefresh),
      findsNothing,
    );

    // 重新过期后，状态文案行本身也可点击刷新（用户按文案指引点击该行）
    qr.state = const QRLoginState(status: QRLoginStatus.expired);
    await tester.pumpAndSettle();
    expect(find.text(t.chat.webQRStatusExpired), findsOneWidget);
    await tester.tap(find.text(t.chat.webQRStatusExpired));
    await tester.pumpAndSettle();
    expect(qr.generateCalls, 3);
    expect(find.byType(QrImageView), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });
}
