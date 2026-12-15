/// 存储空间快照：跨平台（原生 MethodChannel / Web StorageManager）统一出参。
class StorageSpaceSnapshot {
  const StorageSpaceSnapshot({
    required this.totalDiskSpace,
    required this.freeDiskSpace,
    required this.usedDiskSpace,
    required this.appBytes,
    required this.cacheBytes,
    required this.dataBytes,
  });

  final int totalDiskSpace;
  final int freeDiskSpace;
  final int usedDiskSpace;
  final int appBytes;
  final int cacheBytes;
  final int dataBytes;

  int get appAllBytes => appBytes + cacheBytes + dataBytes;
}
