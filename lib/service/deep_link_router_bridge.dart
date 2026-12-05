import 'package:imboy/app_core/routing/channel_link.dart';

import 'package:imboy/app_core/routing/organization_invite_link.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// `imboy://` 深链 → Flutter 路由桥接（MC-AC-22 / AC05 直接路由）。
///
/// 数据来源：原生壳对自定义 scheme `imboy` 打开事件的分流，经
/// `imboy/deep_link` MethodChannel 传递（冷启动 pull / 热启动 push）。
/// 登录态与功能门守卫不在此重复实现——统一交给 [GoRouter.redirect]：
/// 未登录时 redirect 会拦截并把目标记为 pendingLocation。
///
/// 平台面（FL09 / G-8 全平台放开）：
/// - Android：`MainActivity` 已实现 `imboy/deep_link`（ACTION_VIEW 分流），
///   全链路可用（OA 入站登录回跳回归基线）；
/// - iOS/macOS：scheme 已注册（`ios/Runner/Info.plist:42-52`、
///   `macos/Runner/Info.plist:25-35`），但原生转发（AppDelegate URL open
///   回调 → `imboy/deep_link` channel）尚未落地——FL09 记 EXTERNAL_BLOCKED，
///   需原生侧实施（`ios/*`/`macos/*` 本 RUN 只读）；本桥已平台中立，
///   原生转发落地后零 Dart 改动即通；
/// - Web：`imboy://` 自定义 scheme 无法回跳进浏览器标签页，桥恒 no-op。
/// 未注册该 channel 的壳（旧构建/无原生侧）：`MissingPluginException` →
/// no-op（既有语义）。
class DeepLinkRouterBridge {
  DeepLinkRouterBridge._();

  static const _channel = MethodChannel('imboy/deep_link');

  /// Dart 侧可消费深链的原生壳平台（Web 恒 no-op；平台面见类注释）。
  ///
  /// 平台判定用 [defaultTargetPlatform] 而非 `dart:io Platform.isX`：
  /// 后者读的是**宿主操作系统**（CI Linux 宿主上恒 false → 桥静默 no-op，
  /// 平台矩阵测试在 flutter test 全数落空；PR #127 run 47485001776 后继
  /// run 实证），前者尊重 flutter 标准的 debugDefaultTargetPlatformOverride，
  /// 真机/桌面/测试模拟三态同源。
  static bool get _supportedShellPlatform {
    if (kIsWeb) return false;
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
        return true;
      default:
        return false;
    }
  }

  /// 冷启动：消费初始深链（App 由外部 VIEW intent/URL 拉起）。
  static Future<void> consumeInitialLink(GoRouter router) async {
    if (kIsWeb || !_supportedShellPlatform) return;
    try {
      final link = await _channel.invokeMethod<String>('getInitialLink');
      if (link != null && link.isNotEmpty) {
        await _navigate(router, link);
      }
    } on MissingPluginException {
      // 原生侧未注册（旧构建/非 Android 壳）：no-op。
    } on Object catch (e) {
      _debugLog('consumeInitialLink: $e');
    }
  }

  /// 热启动：监听 native 推送的深链（App 已在前台时收到打开事件）。
  static void watchIncomingLinks(GoRouter router) {
    if (kIsWeb || !_supportedShellPlatform) return;
    _channel.setMethodCallHandler((call) async {
      if (call.method == 'onDeepLink') {
        final link = call.arguments;
        if (link is String && link.isNotEmpty) {
          await _navigate(router, link);
        }
      }
      return null;
    });
  }

  /// `imboy://imboy.pub/web_shell?tab=chat&id=xxx` → `/web_shell?tab=chat&id=xxx`
  ///
  /// 仅接受 `/` 开头的相对路径（host 部分丢弃），拒绝 `//`（协议相对）
  /// 与非路径形态，避免把外部输入直接当绝对 URL 导航。
  static Future<void> _navigate(GoRouter router, String link) async {
    final invite = organizationInviteLocation(link);
    if (invite != null) {
      router.go(invite);
      return;
    }
    final channel = channelLinkLocation(link);
    if (channel != null) {
      router.go(channel);
      return;
    }
    Uri? uri;
    try {
      uri = Uri.parse(link);
    } on FormatException {
      _debugLog('invalid deep link');
      return;
    }
    if (uri.scheme != 'imboy') {
      _debugLog('unsupported scheme: ${uri.scheme}');
      return;
    }
    final path = uri.path;
    if (!path.startsWith('/') || path.startsWith('//')) {
      _debugLog('unsupported path: $path');
      return;
    }
    if (path == '/oa/login' && uri.host != 'imboy.pub') return;
    final location = uri.hasQuery ? '$path?${uri.query}' : path;
    _debugLog('navigating to $path');
    // push 而非 go：深链内容页要叠在当前栈上（GlassBackButton 依赖
    // Navigator.canPop；go 重置整栈会让深链页成根路由，页内无返回键）。
    // push 抛错（匹配/守卫失败）时回退 go 保持重定向语义。
    try {
      final Future<dynamic> pushing = router.push(location);
      _debugLog(
        'after push: canPop=${router.canPop()} '
        'matches=${router.routerDelegate.currentConfiguration.matches.length}',
      );
      await pushing;
    } on Object catch (e) {
      _debugLog(
        path == '/oa/login'
            ? 'OA callback navigation failed'
            : 'push failed ($e), falling back to go',
      );
      router.go(location);
    }
  }

  static void _debugLog(String message) {
    if (kDebugMode) {
      debugPrint('[DeepLinkBridge] $message');
    }
  }
}
