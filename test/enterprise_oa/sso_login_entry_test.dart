/// FL02 — 通用 SSO 入口按钮可见性（feature flag 默认关）测试。
///
/// 核心钉子：flag 关（默认构建）→ 入口恒 `SizedBox.shrink` 零暴露
/// （登录页与任何宿主一致）；flag 开 + Android + 合法配置才渲染。
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/enterprise_oa/domain/generic_sso_config.dart';
import 'package:imboy/modules/enterprise_oa/presentation/sso_login_entry.dart';
import 'package:flutter_test/flutter_test.dart';

GenericSsoConfig enabledConfig() => const GenericSsoConfig(
  enabled: true,
  startUri: 'https://sso.corp.example.com/start',
);

Future<void> pumpEntry(WidgetTester tester, GenericSsoConfig? config) async {
  debugDefaultTargetPlatformOverride = TargetPlatform.android;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  await tester.pumpWidget(
    TranslationProvider(
      child: CupertinoApp(
        home: CupertinoPageScaffold(
          child: GenericSsoEntryButton(config: config),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('flag 默认关（fallback 配置）→ 入口不渲染（零暴露钉子）', (tester) async {
    await pumpEntry(tester, null);
    expect(find.byType(CupertinoButton), findsNothing);
    expect(find.byType(GenericSsoEntryButton), findsOneWidget);
    // 唯一子节点是 shrink 占位。
    final shrink = tester.widget<SizedBox>(
      find.descendant(
        of: find.byType(GenericSsoEntryButton),
        matching: find.byType(SizedBox),
      ),
    );
    expect(shrink.width, 0);
    expect(shrink.height, 0);
  });

  testWidgets('enabled=false 显式关闭 → 入口不渲染', (tester) async {
    await pumpEntry(
      tester,
      const GenericSsoConfig(
        enabled: false,
        startUri: 'https://sso.corp.example.com/start',
      ),
    );
    expect(find.byType(CupertinoButton), findsNothing);
  });

  testWidgets('flag 开 + 合法配置 + Android → 入口渲染且文案可解释', (tester) async {
    await pumpEntry(tester, enabledConfig());
    expect(find.byType(CupertinoButton), findsOneWidget);
    // 文案经 i18n 生成物（ssoStartInbound），存在即入口可解释。
    expect(
      find.byWidgetPredicate(
        (w) => w is Text && w.data != null && w.data!.isNotEmpty,
      ),
      findsOneWidget,
    );
  });

  testWidgets('flag 开但平台非 Android（iOS）→ 入口不渲染（G-8 维持现状）', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    await tester.pumpWidget(
      TranslationProvider(
        child: CupertinoApp(
          home: CupertinoPageScaffold(
            child: GenericSsoEntryButton(config: enabledConfig()),
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.byType(CupertinoButton), findsNothing);
  });
}
