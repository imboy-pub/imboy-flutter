import 'package:flutter/foundation.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'storage_space_platform.dart';
import 'storage_space_snapshot.dart';

part 'storage_space_provider.g.dart';

/// StorageSpace 模块的状态
class StorageSpaceState {
  final StorageSpaceKind kind;
  final int totalDiskSpace;
  final int freeDiskSpace;
  final int usedDiskSpace;
  final int appBytes;
  final int cacheBytes;
  final int dataBytes;
  final int chatHistoryBytes;
  final int appAllBytes;
  final bool isLoading;

  const StorageSpaceState({
    this.kind = StorageSpaceKind.deviceDisk,
    this.totalDiskSpace = 0,
    this.freeDiskSpace = 0,
    this.usedDiskSpace = 0,
    this.appBytes = 0,
    this.cacheBytes = 0,
    this.dataBytes = 0,
    this.chatHistoryBytes = 0,
    this.appAllBytes = 0,
    this.isLoading = false,
  });

  StorageSpaceState copyWith({
    StorageSpaceKind? kind,
    int? totalDiskSpace,
    int? freeDiskSpace,
    int? usedDiskSpace,
    int? appBytes,
    int? cacheBytes,
    int? dataBytes,
    int? chatHistoryBytes,
    int? appAllBytes,
    bool? isLoading,
  }) {
    return StorageSpaceState(
      kind: kind ?? this.kind,
      totalDiskSpace: totalDiskSpace ?? this.totalDiskSpace,
      freeDiskSpace: freeDiskSpace ?? this.freeDiskSpace,
      usedDiskSpace: usedDiskSpace ?? this.usedDiskSpace,
      appBytes: appBytes ?? this.appBytes,
      cacheBytes: cacheBytes ?? this.cacheBytes,
      dataBytes: dataBytes ?? this.dataBytes,
      chatHistoryBytes: chatHistoryBytes ?? this.chatHistoryBytes,
      appAllBytes: appAllBytes ?? this.appAllBytes,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

@riverpod
class StorageSpaceNotifier extends _$StorageSpaceNotifier {
  @override
  StorageSpaceState build() {
    return const StorageSpaceState();
  }

  /// 初始化数据
  Future<void> initData() async {
    state = state.copyWith(isLoading: true);
    try {
      await _refreshSnapshot();

      if (kDebugMode) {
        final path = await SqliteService.to.dbPath();
        iPrint("StorageSpaceProvider dbPath $path");
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// 清理所有缓存
  Future<bool> clearAllCache() async {
    // 并发保护：清理进行中忽略重复调用，避免快速重复点击叠加执行。
    if (state.isLoading) return false;
    state = state.copyWith(isLoading: true);
    try {
      bool res = await clearStoragePlatformCache();
      if (res) {
        try {
          await cacheManager.emptyCache();
        } on Exception {
          // A partial cleanup must not be reported as a successful cleanup.
          res = false;
        }
        // 清理后磁盘空间也变了，需重新拉取 free/total/used，
        // 否则页面剩余空间停留在 initData 时的陈旧值。
        await _refreshSnapshot();
      }
      return res;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  /// 获取存储统计信息（原生走磁盘统计；Web 走浏览器 StorageManager 配额）。
  Future<void> _refreshSnapshot() async {
    final snapshot = await readStorageSpaceSnapshot();
    state = state.copyWith(
      kind: snapshot.kind,
      totalDiskSpace: snapshot.totalDiskSpace,
      freeDiskSpace: snapshot.freeDiskSpace,
      usedDiskSpace: snapshot.usedDiskSpace,
      appBytes: snapshot.appBytes,
      cacheBytes: snapshot.cacheBytes,
      dataBytes: snapshot.dataBytes,
      appAllBytes: snapshot.appAllBytes,
    );
    if (kDebugMode) iPrint("StorageSpaceProvider storageStats loaded");
  }
}
