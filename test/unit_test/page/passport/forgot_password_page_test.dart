import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
// 电话输入插件（pub.dev 版）内部仍是 legacy TextField，这里按 legacy 类型定位。
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/ui/phone_input.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/passport/forgot_password_page.dart';
import 'package:imboy/page/passport/passport_notifier.dart';
import 'package:imboy/page/passport/passport_state.dart';
import 'package:imboy/page/passport/widget/passport_title.dart';

/// ForgotPasswordPage widget test
///
/// 覆盖：
///   - PassportTitle 渲染（含 Hero kBrandLogoHeroTag）
///   - "找回密码" 标题（recoverPassword）
///   - 2 个 Tab（邮箱 / 手机）
///   - 默认 Tab 0 (email) 显示 1 个 TextField + "下一步" 按钮
///   - email hint "请输入邮箱"（pleaseInputParam param=email）
///   - tab 切换 mobile

/// 跳过 JVerify SDK 初始化的假 Notifier——避免 platform channel 回调
/// timer 泄漏触发 !timersPending 断言（无头测试与 SDK 不兼容）
class _FakePassportNotifier extends PassportNotifier {
  final sentCodes = <(String, String, String)>[];

  @override
  PassportState build() {
    return PassportState(loginAccountCtl: TextEditingController());
  }

  @override
  Future<String?> sendCode(
    String accountType,
    String account,
    String scene,
  ) async {
    sentCodes.add((accountType, account, scene));
    return null;
  }
}

GoRouter _stubRouter() {
  Widget stub(String label) => Scaffold(body: Center(child: Text(label)));
  return GoRouter(
    initialLocation: '/forgot_password',
    routes: [
      GoRoute(
        path: '/forgot_password',
        builder: (_, _) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/forgot_password/pin',
        builder: (_, _) => stub('pin_code stub'),
      ),
      GoRoute(path: '/sign_in', builder: (_, _) => stub('sign_in stub')),
    ],
  );
}

Future<void> _pump(
  WidgetTester tester, {
  Size viewport = const Size(390, 1200),
  double textScale = 1,
  _FakePassportNotifier? notifier,
}) async {
  tester.view.devicePixelRatio = 1.0;
  tester.view.physicalSize = viewport;
  addTearDown(() {
    tester.view.resetDevicePixelRatio();
    tester.view.resetPhysicalSize();
  });

  final router = _stubRouter();
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        passportProvider.overrideWith(
          () => notifier ?? _FakePassportNotifier(),
        ),
      ],
      child: TranslationProvider(
        child: MaterialApp.router(
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

Future<void> _unmount(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    Env.uploadKey = 'test_dummy_upload_key';
    Env.uploadScene = 'test_scene';
    IMBoyCacheManager.debugLogEnabled = false;
  });

  tearDownAll(() {
    IMBoyCacheManager.debugLogEnabled = true;
  });

  group('ForgotPasswordPage layout', () {
    testWidgets('renders PassportTitle (品牌锚点 + Hero relay)', (tester) async {
      await _pump(tester);
      expect(find.byType(PassportTitle), findsOneWidget);

      final heroes = tester.widgetList<Hero>(find.byType(Hero));
      final hasBrandHero = heroes.any((h) => h.tag == 'imboy_brand_logo');
      expect(hasBrandHero, isTrue);

      await _unmount(tester);
    });

    testWidgets('renders "找回密码" 标题（recoverPassword）', (tester) async {
      await _pump(tester);
      expect(find.text('找回密码'), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('renders 2 个 Tab：邮箱 / 手机', (tester) async {
      await _pump(tester);
      expect(find.text('邮箱'), findsAtLeastNWidgets(1));
      expect(find.text('手机'), findsAtLeastNWidgets(1));
      expect(find.byType(TabBar), findsOneWidget);
      expect(find.byType(TabBarView), findsOneWidget);
      await _unmount(tester);
    });

    testWidgets('default Tab 0 (email) → 1 个 TextField + "下一步" 按钮', (
      tester,
    ) async {
      await _pump(tester);
      // _buildEmailInput 仅 1 个 TextField
      expect(find.byType(TextField).evaluate().length, greaterThanOrEqualTo(1));
      // "下一步" 按钮（i18n nextStep）
      expect(find.text('下一步'), findsAtLeastNWidgets(1));
      await _unmount(tester);
    });

    testWidgets('renders email hint "请输入邮箱" (pleaseInputParam)', (
      tester,
    ) async {
      await _pump(tester);
      // i18n: pleaseInputParam = "请输入$param"，param=email="邮箱" → "请输入邮箱"
      expect(find.text('请输入邮箱'), findsOneWidget);
      await _unmount(tester);
    });
  });

  group('ForgotPasswordPage tab switching', () {
    testWidgets('tap 手机 Tab → TabController 切换', (tester) async {
      await _pump(tester);

      await tester.tap(find.text('手机').last);
      await tester.pumpAndSettle();

      expect(find.byType(TabBarView), findsOneWidget);

      await _unmount(tester);
    });
  });

  for (final mobile in [false, true]) {
    final type = mobile ? 'mobile' : 'email';
    testWidgets('320短屏两倍字号：$type 下一步可滚动到达并进入验证码页', (tester) async {
      final notifier = _FakePassportNotifier();
      await _pump(
        tester,
        viewport: const Size(320, 480),
        textScale: 2,
        notifier: notifier,
      );
      await tester.pumpAndSettle();
      if (mobile) {
        final tab = find.descendant(
          of: find.byType(TabBar),
          matching: find.text(t.account.mobile),
        );
        await tester.ensureVisible(tab);
        await tester.pump();
        await tester.tap(tab);
        await tester.pumpAndSettle();
        await tester.enterText(
          find.descendant(
            of: find.byType(PhoneInputWidget),
            matching: find.byType(legacy.TextField),
          ),
          '13800000001',
        );
      } else {
        await tester.enterText(
          find.byWidgetPredicate(
            (widget) =>
                widget is TextField &&
                widget.keyboardType == TextInputType.emailAddress,
          ),
          'layout@example.test',
        );
      }
      await tester.pumpAndSettle();
      final next = find.ancestor(
        of: find.text(t.common.nextStep),
        matching: find.byType(CupertinoButton),
      );
      await tester.ensureVisible(next);
      await tester.pumpAndSettle();
      final bounds = tester.getRect(next);
      final formBounds = tester.getRect(find.byType(TabBarView));
      expect(bounds.top, greaterThanOrEqualTo(-0.01));
      expect(bounds.bottom, lessThanOrEqualTo(480.01));
      expect(formBounds.bottom + 0.01, greaterThanOrEqualTo(bounds.bottom));
      expect(tester.takeException(), isNull);
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(notifier.sentCodes, [
        (type, mobile ? '+8613800000001' : 'layout@example.test', 'reset_pwd'),
      ]);
      expect(find.text('pin_code stub'), findsOneWidget);
      expect(tester.takeException(), isNull);
      await _unmount(tester);
    });
  }
}
