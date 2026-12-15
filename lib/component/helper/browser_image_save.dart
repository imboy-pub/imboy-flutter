/// 浏览器下载图片字节（二维码保存）。
///
/// 与 account_export_download 同款条件导入约定：Web 用 Blob + anchor，
/// 非 Web 端调用即抛 UnsupportedError（调用方按 kIsWeb 分流）。
library;

export 'browser_image_save_stub.dart'
    if (dart.library.js) 'browser_image_save_web.dart';
