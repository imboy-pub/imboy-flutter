import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart' as web;

/// 将 PNG 字节交给浏览器下载（Web 端没有相册保存能力，photo_manager
/// 在 Web 抛 MissingPluginException）。
Future<void> saveImageBytesToBrowser(Uint8List bytes, String fileName) async {
  final blob = web.Blob(
    <web.BlobPart>[bytes.toJS].toJS,
    web.BlobPropertyBag(type: 'image/png'),
  );
  final url = web.URL.createObjectURL(blob);
  final anchor = web.HTMLAnchorElement()
    ..href = url
    ..download = fileName;
  var clicked = false;
  try {
    anchor.style.display = 'none';
    web.document.body?.append(anchor);
    anchor.click();
    clicked = true;
  } finally {
    anchor.remove();
    // 让浏览器消费本次下载后再释放对象 URL。
    if (clicked) {
      Timer(const Duration(seconds: 1), () => web.URL.revokeObjectURL(url));
    } else {
      web.URL.revokeObjectURL(url);
    }
  }
}
