import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart'
    show EasyLoading, EasyLoadingStyle;
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/ui/legacy_material_bridge.dart';

/// 真机取证背景（2026-08-09）：uiautomator dump 在 toast 的 2s 生命周期内
/// 连续抓取都读不到 toast 文本。
///
/// 结论（widget 测试实测）：**机制问题，非 dump 时机**——
/// 1. `find.text` 能找到渲染的 toast 文本（用户视觉可见）；
/// 2. 但 `tester.getSemantics(find.text(...)).label` 实测为 ''——
///    EasyLoading 的 container 用 Opacity 驱动动画（container.dart:142-167），
///    opacity 为 0 时 Opacity 从语义树排除子树，且 isPersistentCallbacks
///    分支把动画启动推迟到帧尾（container.dart:102-112），toast 文本
///    从不稳定地出现在 Flutter 语义树 → uiautomator 读不到是必然。
///
/// 所以本用例锁定可见性契约（渲染 + 自动消失），语义树不可达是
/// EasyLoading 组件层机制，记为无障碍发现项，不在此断言。
///
/// ⚠️ 不能 `await AppLoading.showError()`：easyloading 的 show* 返回的
/// future 要等 overlay 的 AnimationController 动画 complete 才完成
/// （container.dart:87-92），testWidgets 里 await 会阻塞事件循环、
/// pump 不进 → 死锁超时（曾实测 10min TimeoutException）。
/// 一律 unawaited + 显式 pump 推进动画帧。真实 app 事件循环自动流转，
/// 无此问题。
void main() {
  testWidgets('真实进度与 toast 使用新主题并显示中文关闭语义', (tester) async {
    final loading = EasyLoading.instance;
    final previousStyle = loading.loadingStyle;
    final previousDismissOnTap = loading.dismissOnTap;
    loading
      ..loadingStyle = EasyLoadingStyle.auto
      ..dismissOnTap = true;
    addTearDown(() {
      loading
        ..loadingStyle = previousStyle
        ..dismissOnTap = previousDismissOnTap;
    });

    for (final brightness in [Brightness.dark, Brightness.light]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(brightness: brightness),
          locale: const Locale('zh', 'CN'),
          supportedLocales: const [Locale('zh', 'CN')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          // 与 run.dart 同构：easyloading 来自 pub.dev，仍是 legacy 口径，
          // 取色走 legacy `Theme.of`。没有这层桥它拿不到 material_ui 主题，
          // 只能回落到 ThemeData.fallback()（亮色）——暗色下取到黑字。
          builder: (context, child) =>
              LegacyMaterialBridge(child: AppLoading.init()(context, child)),
          home: const Scaffold(),
        ),
      );
      unawaited(AppLoading.showProgress(0.4, status: '上传进度'));
      await tester.pumpAndSettle();
      final expectedColor = brightness == Brightness.dark
          ? Colors.white
          : Colors.black;
      expect(
        tester.widget<Text>(find.text('上传进度')).style!.color,
        expectedColor,
      );
      final dismiss = find.byWidgetPredicate(
        (widget) =>
            widget is Semantics &&
            widget.properties.button == true &&
            widget.properties.label == '关闭',
      );
      expect(dismiss, findsOneWidget);
      await tester.tapAt(tester.getTopLeft(dismiss) + const Offset(8, 8));
      await tester.pumpAndSettle();
      expect(find.text('上传进度'), findsNothing);

      unawaited(
        AppLoading.showToast('迁移后的提示', duration: const Duration(seconds: 1)),
      );
      await tester.pumpAndSettle();
      expect(
        tester.widget<Text>(find.text('迁移后的提示')).style!.color,
        expectedColor,
      );
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('迁移后的提示'), findsNothing);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('旧转文字任务不能覆盖或关闭新会话提示', (tester) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const Scaffold()),
    );
    final speech = AppLoading.beginProgress();
    unawaited(AppLoading.showOwned(speech, status: '转文字中'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('转文字中'), findsOneWidget);

    unawaited(AppLoading.show(status: '新会话'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    unawaited(AppLoading.showOwned(speech, status: '迟到的识别'));
    unawaited(AppLoading.dismissOwnedProgress(speech));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('新会话'), findsOneWidget);
    expect(find.text('转文字中'), findsNothing);
    expect(find.text('迟到的识别'), findsNothing);
    unawaited(AppLoading.dismiss(animation: false));
    await tester.pumpAndSettle();
  });

  testWidgets('新上传未显示进度就结束时清理继承的旧进度', (tester) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const Scaffold()),
    );
    final first = AppLoading.beginProgress();
    unawaited(AppLoading.showOwnedProgress(first, 0.2, status: '旧上传'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('旧上传'), findsOneWidget);
    final second = AppLoading.beginProgress();
    unawaited(AppLoading.dismissOwnedProgress(first));
    await tester.pump();
    expect(find.text('旧上传'), findsOneWidget);
    unawaited(AppLoading.dismissOwnedProgress(second));
    await tester.pumpAndSettle();
    expect(find.text('旧上传'), findsNothing);
  });

  testWidgets('旧上传不能覆盖或关闭后来的提示', (tester) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const Scaffold()),
    );
    final oldUpload = AppLoading.beginProgress();
    unawaited(AppLoading.showOwnedProgress(oldUpload, 0.2, status: '旧上传'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('旧上传'), findsOneWidget);

    unawaited(AppLoading.show(status: '新会话'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    unawaited(AppLoading.showOwnedProgress(oldUpload, 0.8, status: '旧上传'));
    unawaited(AppLoading.dismissOwnedProgress(oldUpload));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('新会话'), findsOneWidget);
    expect(find.text('旧上传'), findsNothing);

    unawaited(AppLoading.dismiss(animation: false));
    await tester.pumpAndSettle();
  });
  testWidgets('showError toast 文本渲染且自动消失', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: AppLoading.init(),
        home: const Scaffold(body: SizedBox()),
      ),
    );

    unawaited(AppLoading.showError('转账参数不合法'));
    // pumpAndSettle 代替手工 pump 序列：EasyLoading 的展示链是
    // postFrame forward → 动画 complete → completer.complete →
    // whenComplete 里注册 2s Timer，帧序脆弱，settle 到无帧调度最稳
    await tester.pumpAndSettle();

    // toast 文本渲染在 overlay（用户可见）
    expect(find.text('转账参数不合法'), findsOneWidget);

    // 默认 duration 2s：Timer 触发 dismiss → reverse 动画 → _reset
    // markNeedsBuild → 再 settle 让 overlay rebuild，toast 才真正移除
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('转账参数不合法'), findsNothing);
  });

  testWidgets('连续两次 showError 后显示的是最后一次（覆盖式）', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        builder: AppLoading.init(),
        home: const Scaffold(body: SizedBox()),
      ),
    );

    unawaited(AppLoading.showError('转账参数不合法'));
    await tester.pumpAndSettle();
    // sendTransfer 失败时内部先弹服务端 msg，_handleSend 再弹通用提示，
    // 两次 showError 连续调用，用户最终应看到后一次（覆盖式）。
    unawaited(AppLoading.showError('操作失败，请稍后再试'));
    await tester.pumpAndSettle();

    expect(find.text('操作失败，请稍后再试'), findsOneWidget);
    expect(find.text('转账参数不合法'), findsNothing);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
  });
}
