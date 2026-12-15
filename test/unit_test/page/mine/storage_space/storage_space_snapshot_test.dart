import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/mine/storage_space/storage_space_provider.dart';
import 'package:imboy/page/mine/storage_space/storage_space_snapshot.dart';

void main() {
  group('StorageSpaceSnapshot.fromBrowserEstimate', () {
    test('maps usage/quota to browserQuota semantics', () {
      const usage = 17 * 1000 * 1000;
      const quota = 10750 * 1000 * 1000;
      final snap = StorageSpaceSnapshot.fromBrowserEstimate(
        usage: usage,
        quota: quota,
      );
      expect(snap.kind, StorageSpaceKind.browserQuota);
      expect(snap.usedDiskSpace, usage);
      expect(snap.totalDiskSpace, quota);
      expect(snap.freeDiskSpace, quota - usage);
      expect(snap.appAllBytes, usage);
      // Web 不伪造 app/cache/data 拆分。
      expect(snap.cacheBytes, 0);
      expect(snap.dataBytes, 0);
    });

    test('clamps remaining quota to zero when usage exceeds quota', () {
      final snap = StorageSpaceSnapshot.fromBrowserEstimate(
        usage: 200,
        quota: 100,
      );
      expect(snap.freeDiskSpace, 0);
      expect(snap.usedDiskSpace, 200);
    });

    test('rejects unusable quota or negative usage', () {
      expect(
        () => StorageSpaceSnapshot.fromBrowserEstimate(usage: 1, quota: 0),
        throwsFormatException,
      );
      expect(
        () => StorageSpaceSnapshot.fromBrowserEstimate(usage: 1, quota: -1),
        throwsFormatException,
      );
      expect(
        () => StorageSpaceSnapshot.fromBrowserEstimate(usage: -1, quota: 10),
        throwsFormatException,
      );
    });

    test('default snapshot kind stays deviceDisk', () {
      const snap = StorageSpaceSnapshot(
        totalDiskSpace: 100,
        freeDiskSpace: 40,
        usedDiskSpace: 60,
        appBytes: 1,
        cacheBytes: 2,
        dataBytes: 3,
      );
      expect(snap.kind, StorageSpaceKind.deviceDisk);
    });
  });

  group('StorageSpaceState kind', () {
    test('copyWith carries kind across updates', () {
      const base = StorageSpaceState(kind: StorageSpaceKind.browserQuota);
      final next = base.copyWith(isLoading: true);
      expect(next.kind, StorageSpaceKind.browserQuota);
      expect(next.isLoading, isTrue);
    });
  });
}
