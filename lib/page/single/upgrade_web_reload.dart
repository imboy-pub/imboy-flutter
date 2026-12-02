/// U-FL-05 平台闭环：Web 升级动作 = 刷新页面获取新构建。
///
/// 条件导入（与 account_export_download.dart 同款约定）：
/// - Web（dart.library.js）：调 window.location.reload()
/// - 原生：stub（native 编译目标不会走到，调用即抛 UnsupportedError 以防误用）
library;

export 'upgrade_web_reload_native.dart'
    if (dart.library.js) 'upgrade_web_reload_web.dart';
