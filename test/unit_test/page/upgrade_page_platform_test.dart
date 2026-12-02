/// U-FL-05 — UpgradePage 平台闭环 widget 测试。
///
/// 覆盖（BLOCKED_PRODUCT_DECISION 三缺陷的客户端修复回归钉）：
/// - macOS + force：PopScope.canPop == true（原 canPop:false 死锁解除——
///   force 卡片在无安装动作的平台降级为可关闭引导）；
/// - macOS + force：「稍后提醒」负按钮可见（force 且 _forceCapable 才隐藏）；
/// - Android + force：PopScope.canPop == false（既有 force 行为保持不变）；
/// - Android + 非 force：可返回（既有 recommend 行为保持不变）。
///
/// 平台判据用 foundation.defaultTargetPlatform（_forceCapable 实现同源），
/// flutter test 以 debugDefaultTargetPlatformOverride 逐平台驱动；
/// dart:io 的 Platform 触点（initState r_upgrade 订阅）在 test VM（macOS host）
/// 上 isAndroid/isIOS 均为 false，天然不触发平台通道。
library;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/single/upgrade_page.dart';

Future<void> _pumpUpgrade(
  WidgetTester tester, {
  required TargetPlatform platform,
  required bool isForce,
}) async {
  debugDefaultTargetPlatformOverride = platform;
  addTearDown(() => debugDefaultTargetPlatformOverride = null);
  tester.view.physicalSize = const Size(430, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    TranslationProvider(
      child: ProviderScope(
        child: MaterialApp(
          home: UpgradePage(
            version: '9.9.9-test',
            downLoadUrl: 'https://example.invalid/imboy-9.9.9.dmg',
            message: 'U-FL-05 platform closure test',
            isForce: isForce,
          ),
        ),
      ),
    ),
  );
  // UpgradeCard 初始构造 + 可能的隐式动画收敛
  await tester.pump(const Duration(milliseconds: 200));
  await tester.pump(const Duration(milliseconds: 200));
}

PopScope? _findPopScope(WidgetTester tester) {
  final found = find.byType(PopScope);
  if (found.evaluate().isEmpty) return null;
  return tester.widget<PopScope>(found.first);
}

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets('U-FL-05 macOS force: PopScope canPop=true（死锁解除）', (
    tester,
  ) async {
    await _pumpUpgrade(tester, platform: TargetPlatform.macOS, isForce: true);
    final pop = _findPopScope(tester);
    expect(
      pop == null || pop.canPop,
      isTrue,
      reason:
          'macOS 无安装动作，force 不得配不可关闭弹窗（修复形态=无 PopScope '
          '包裹或 canPop=true，用户可自由离开；修复前为 PopScope(canPop:false) 死锁）',
    );
  });

  testWidgets('U-FL-05 macOS force: 「稍后提醒」负按钮可见（可关闭）', (tester) async {
    await _pumpUpgrade(tester, platform: TargetPlatform.macOS, isForce: true);
    expect(
      find.text(t.chat.remindMeLater),
      findsOneWidget,
      reason: 'force 且 _forceCapable 才隐藏负按钮；macOS 应可见（可离开）',
    );
  });

  testWidgets('U-FL-05 Android force: PopScope canPop=false（既有 force 行为保持）', (
    tester,
  ) async {
    await _pumpUpgrade(tester, platform: TargetPlatform.android, isForce: true);
    final pop = _findPopScope(tester);
    expect(pop, isNotNull);
    expect(pop!.canPop, isFalse, reason: 'Android 具备 APK 安装闭环，force 语义保持不变');
    expect(find.text(t.chat.remindMeLater), findsNothing);
  });

  testWidgets('U-FL-05 Android 非 force: 可返回（既有 recommend 行为保持）', (
    tester,
  ) async {
    await _pumpUpgrade(
      tester,
      platform: TargetPlatform.android,
      isForce: false,
    );
    final pop = _findPopScope(tester);
    expect(pop == null || pop.canPop, isTrue, reason: 'recommend 升级本来就允许离开');
    expect(find.text(t.chat.remindMeLater), findsOneWidget);
  });
}
