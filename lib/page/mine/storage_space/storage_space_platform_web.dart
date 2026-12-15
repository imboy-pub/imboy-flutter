import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'storage_space_snapshot.dart';

/// Web 没有磁盘总量 API；使用浏览器 StorageManager 配额/已用额度，
/// 并将浏览器已用存储视为应用占用（Web 端缓存与聊天数据同源）。
Future<StorageSpaceSnapshot> readStorageSpaceSnapshot() async {
  try {
    final estimate = await web.window.navigator.storage.estimate().toDart;
    final total = estimate.quota;
    final used = estimate.usage;
    final free = total > used ? total - used : 0;
    return StorageSpaceSnapshot(
      totalDiskSpace: total,
      freeDiskSpace: free,
      usedDiskSpace: used,
      appBytes: used,
      cacheBytes: 0,
      dataBytes: 0,
    );
  } catch (_) {
    return const StorageSpaceSnapshot(
      totalDiskSpace: 0,
      freeDiskSpace: 0,
      usedDiskSpace: 0,
      appBytes: 0,
      cacheBytes: 0,
      dataBytes: 0,
    );
  }
}

Future<bool> clearStoragePlatformCache() async {
  // 浏览器缓存由 cacheManager.emptyCache() 清理；无原生插件可调用。
  return true;
}
