/// 存储空间平台能力入口。
///
/// - 原生：走 `ic_storage_space` MethodChannel。
/// - Web：`ic_storage_space` 未提供 Web 实现，调用会抛
///   MissingPluginException 导致页面「加载失败，请重试」；改走浏览器
///   StorageManager.estimate()。
library;

export 'storage_space_platform_native.dart'
    if (dart.library.js) 'storage_space_platform_web.dart';
