import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart'
    show
        debugPaintBaselinesEnabled,
        debugPaintLayerBordersEnabled,
        debugPaintSizeEnabled,
        debugPaintTextLayoutBoxes;

import 'config/init.dart';
import 'config/web_url_strategy.dart' show useImboyPathUrlStrategy;
import 'page/error/init_error_page.dart';
import 'run.dart';

/// 通过 --dart-define=APP_ENV=xxx 指定运行环境
/// 可用环境: pro, dev, local_home, local_office
/// 默认环境: pro
const String appEnv = String.fromEnvironment('APP_ENV', defaultValue: 'pro');

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // ADR-000-17 Web 回跳合同（FL08-c1）：redirect_uri=<web-origin>/oa/login 路径
  // 形态原路返回，浏览器以 path 文档直接进入 /oa/login——必须启用 path URL 策略。
  // Flutter Web 缺省为 hash 策略，会把回跳的 path+query 丢在 go_router 之外，
  // 客户端自派生的回跳目标无法被消费（同源代理拓扑回跳环根因之一）。
  // 非 Web 平台此调用为 no-op。直连 import flutter_web_plugins 会把
  // dart:ui_web 拖进 VM/原生编译图（PR #127 Build APK/iOS 与 VM 测试连锁
  // 编译炸的根因），故经 config/web_url_strategy.dart 条件导出门面进入。
  useImboyPathUrlStrategy();

  // 防止 Inspector 的渲染辅助线遗留到真机调试会话中：启动时归零一次即可。
  // 每帧重置会让 DevTools 的对应开关永久失效，故不用 persistentFrameCallback。
  // assert 在 profile/release 构建中不会执行，因此不改变正式包行为。
  assert(() {
    debugPaintBaselinesEnabled = false;
    debugPaintSizeEnabled = false;
    debugPaintTextLayoutBoxes = false;
    debugPaintLayerBordersEnabled = false;
    return true;
  }());

  await bootstrap();
}

/// 完整启动链：init → run。
///
/// #95：init 失败不再永久白屏——渲染 [InitErrorPage]，用户点「重试」
/// 重新进入本函数（AppInitializer._initialized 仅在成功后置位，可重入）。
Future<void> bootstrap() async {
  try {
    await AppInitializer.initialize(env: appEnv, signKeyVsn: '1');
  } catch (e) {
    runApp(InitErrorPage(error: e, onRetry: bootstrap));
    return;
  }

  await run();
}
