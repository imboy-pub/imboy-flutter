/// Web 实现：同页顶层导航（标准 OIDC top-level redirect 形态）。
///
/// assign() 触发（跨源）顶层导航 → 当前文档销毁 → Web Locks 单写者租约随
/// 文档生命周期释放；OA gate 铸票后原路回跳 `<origin>/oa/login?ticket&state`
/// 重建全新文档，干净取得租约。
library;

import 'package:web/web.dart' as web;

Future<bool> navigateSameTabImpl(Uri uri) async {
  web.window.location.assign(uri.toString());
  return true;
}
