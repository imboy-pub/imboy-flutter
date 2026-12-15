import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'storage_space_snapshot.dart';

/// Web 没有磁盘总量 API；使用浏览器 StorageManager 的已用额度与配额上限，
/// 并由 [StorageSpaceKind.browserQuota] 告知页面按配额语义展示。
///
/// `estimate()` 不可用或浏览器返回非法配额时抛出 [Exception]，交由页面
/// 渲染失败态并可重试，避免把读取失败伪装成 0 B 空数据。
Future<StorageSpaceSnapshot> readStorageSpaceSnapshot() async {
  try {
    final estimate = await web.window.navigator.storage.estimate().toDart;
    return StorageSpaceSnapshot.fromBrowserEstimate(
      usage: estimate.usage,
      quota: estimate.quota,
    );
  } catch (_) {
    throw Exception('browser_storage_estimate_unavailable');
  }
}

Future<bool> clearStoragePlatformCache() async {
  // 浏览器缓存由 cacheManager.emptyCache() 清理；无原生插件可调用。
  return true;
}
