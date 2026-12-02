/// U-FL-05：native stub——仅 Web 目标（dart.library.js）会替换本实现；
/// native 代码路径不得调用（调用即抛，见 upgrade_web_reload.dart 条件导出）。
void reloadForWebUpgrade() {
  throw UnsupportedError('reloadForWebUpgrade is web-only');
}
