/// FL08-c2（FIND-FL08-1 A0 裁定②「同标签页返回契约」）：Web 平台 OA SSO
/// 起跳改走同页顶层导航（window.location.assign，标准 OIDC top-level
/// redirect 形态）。跨源导航销毁旧文档 → Web Locks 单写者租约随文档生命周期
/// 自然释放 → 回跳 `<origin>/oa/login?ticket&state` 重建全新文档干净取锁，
/// 消除 W14 L3 实证的「noopener 新标签页 → 第二应用 tab 租约 fail-closed
/// 落恢复页」问题。redirect_uri 派生（webRedirectUri/Uri.base）与
/// callbackTicket 七项不变式零触碰（ADR-000-17 未冻结 start 机制）。
///
/// 条件导入（与 upgrade_web_reload.dart 同款约定）：
/// - Web（dart.library.html）：window.location.assign(uri)
/// - 非 Web：stub（native 编译目标不会走到，调用即抛 UnsupportedError）
library;

import 'oa_web_navigation_stub.dart'
    if (dart.library.html) 'oa_web_navigation_web.dart';

/// 决策纯函数：`isWeb`（调用方传 kIsWeb）为 true 时 Web 起跳走同页顶层
/// 导航；false（iOS/macOS/Android/桌面）保持 url_launcher 外跳字节不动。
bool usesSameTabNavigation(bool isWeb) => isWeb;

/// 同页顶层导航。返回 true 表示已发起导航（浏览器随后销毁当前文档）。
Future<bool> navigateSameTab(Uri uri) => navigateSameTabImpl(uri);
