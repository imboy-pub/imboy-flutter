/// 存储空间数据的语义来源。
///
/// [deviceDisk]：原生端磁盘统计，`totalDiskSpace` 是整盘容量、
/// `usedDiskSpace` 是整盘已用、`freeDiskSpace` 是磁盘剩余。
///
/// [browserQuota]：Web 端 `StorageManager.estimate()`，`totalDiskSpace`
/// 是浏览器给本站 origin 的配额上限、`usedDiskSpace` 是本站已用、
/// `freeDiskSpace` 是剩余配额。quota 不是设备磁盘容量，也不能换算成
/// 设备可用/已用空间，页面须按配额语义展示。
enum StorageSpaceKind { deviceDisk, browserQuota }

/// 存储空间快照：跨平台（原生 MethodChannel / Web StorageManager）统一出参。
class StorageSpaceSnapshot {
  const StorageSpaceSnapshot({
    this.kind = StorageSpaceKind.deviceDisk,
    required this.totalDiskSpace,
    required this.freeDiskSpace,
    required this.usedDiskSpace,
    required this.appBytes,
    required this.cacheBytes,
    required this.dataBytes,
  });

  /// 将浏览器 `StorageManager.estimate()` 的 usage/quota 映射为快照。
  ///
  /// 只接收浏览器可证明的两个量：本站已用与配额上限。Web 端无法可靠
  /// 拆出 app/cache/data，因此三者不做伪造拆分（保持 0，页面按
  /// [StorageSpaceKind.browserQuota] 不展示这些原生语义卡片）。
  factory StorageSpaceSnapshot.fromBrowserEstimate({
    required int usage,
    required int quota,
  }) {
    if (quota <= 0 || usage < 0) {
      throw const FormatException('invalid_browser_storage_estimate');
    }
    return StorageSpaceSnapshot(
      kind: StorageSpaceKind.browserQuota,
      totalDiskSpace: quota,
      freeDiskSpace: quota > usage ? quota - usage : 0,
      usedDiskSpace: usage,
      appBytes: usage,
      cacheBytes: 0,
      dataBytes: 0,
    );
  }

  final StorageSpaceKind kind;
  final int totalDiskSpace;
  final int freeDiskSpace;
  final int usedDiskSpace;
  final int appBytes;
  final int cacheBytes;
  final int dataBytes;

  int get appAllBytes => appBytes + cacheBytes + dataBytes;
}
