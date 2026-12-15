import 'dart:io' show Platform;

import 'package:ic_storage_space/ic_storage_space.dart';

import 'storage_space_snapshot.dart';

int _asInt(Object? value) => value is int ? value : 0;

Future<StorageSpaceSnapshot> readStorageSpaceSnapshot() async {
  final freeDiskSpace = await IcStorageSpace.getFreeDiskSpaceInBytes;
  final totalDiskSpace = await IcStorageSpace.getTotalDiskSpaceInBytes;
  final usedDiskSpace = await IcStorageSpace.getUsedDiskSpaceInBytes;
  final stats = await IcStorageSpace.storageStats;

  final appBytes = _asInt(stats['appBytes']);
  final cacheBytes = _asInt(stats['cacheBytes']);
  var dataBytes = _asInt(stats['dataBytes']);
  if (Platform.isAndroid) {
    dataBytes = dataBytes - cacheBytes;
  }

  return StorageSpaceSnapshot(
    totalDiskSpace: totalDiskSpace,
    freeDiskSpace: freeDiskSpace,
    usedDiskSpace: usedDiskSpace,
    appBytes: appBytes,
    cacheBytes: cacheBytes,
    dataBytes: dataBytes,
  );
}

Future<bool> clearStoragePlatformCache() async {
  return IcStorageSpace.clearAllCache();
}
