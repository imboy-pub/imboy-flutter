import 'package:flutter_web_plugins/flutter_web_plugins.dart';

/// Web 真实现：启用 path URL 策略（ADR-000-17，FL08-c1）。
///
/// redirect_uri 为 `<web-origin>/oa/login` 路径形态原路返回，浏览器以 path 文档
/// 直接进入 /oa/login——必须启用 path URL 策略。Flutter Web 缺省为 hash 策略，
/// 会把回跳的 path+query 丢在 go_router 之外，客户端自派生的回跳目标无法被
/// 消费（同源代理拓扑回跳环根因之一）。
void useImboyPathUrlStrategy() {
  usePathUrlStrategy();
}
