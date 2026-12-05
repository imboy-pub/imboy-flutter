/// native stub——仅 Web 目标（dart.library.html）会替换本实现；
/// native 代码路径不得调用（调用即抛，见 oa_web_navigation.dart 条件导入；
/// 调用方以 usesSameTabNavigation(kIsWeb) 门禁，native 恒走 url_launcher）。
Future<bool> navigateSameTabImpl(Uri uri) async {
  throw UnsupportedError('navigateSameTab is web-only');
}
