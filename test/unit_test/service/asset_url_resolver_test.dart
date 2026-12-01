/// AssetUrlResolver 单元测试
///
/// 测试目标：
/// 1. TTL 缓存命中（未过期复用，不重复网络）
/// 2. 并发合并（同 key 并发请求复用一次 fetch）
/// 3. resolveForDisplay 双模（legacy 完整 URL 不 fetch；object_key 走 fetch）
/// 4. 错误路径清理 inflight（失败后可重试）
/// 5. TTL 过期后重新 fetch
library;

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/assets.dart';
import 'package:imboy/service/asset_url_resolver.dart';

void main() {
  late AssetUrlResolver resolver;
  late int fetchCount;
  late int fakeNow;

  setUp(() {
    resolver = AssetUrlResolver.forTest();
    fetchCount = 0;
    fakeNow = 1000;
    resolver.nowSeconds = () => fakeNow;
    resolver.fetcherOverride = (objectKey) async {
      fetchCount++;
      return 'https://garage.local/$objectKey?sig=$fetchCount';
    };
  });

  group('resolve - TTL 缓存', () {
    test('主动打开不复用进行中的旧签发', () async {
      const key = 'u1/file_1_a/x.png';
      final oldResult = Completer<String>();
      resolver.fetcherOverride = (_) => oldResult.future;
      final oldRequest = resolver.resolve(key);
      resolver.fetcherOverride = (_) async => 'https://example.com/fresh';
      expect(await resolver.resolveFresh(key), 'https://example.com/fresh');
      oldResult.complete('https://example.com/old');
      await oldRequest;
    });

    test('主动打开每次重新签发，不使用缓存', () async {
      const key = 'u1/file_1_a/x.png';
      await resolver.resolve(key);
      await resolver.resolveFresh(key);
      await resolver.resolveFresh(key);
      expect(fetchCount, 3);
    });

    test('已有缓存时，新授权失败仍然失败', () async {
      const key = 'u1/file_1_a/x.png';
      await resolver.resolve(key);
      resolver.fetcherOverride = (_) async => throw Exception('forbidden');
      await expectLater(resolver.resolveFresh(key), throwsException);
    });

    test('首次 fetch，二次命中缓存（不重复网络）', () async {
      const key = 'u1/file_1_a/x.png';
      final url1 = await resolver.resolve(key);
      final url2 = await resolver.resolve(key);
      expect(fetchCount, 1);
      expect(url1, url2);
    });

    test('TTL 过期后重新 fetch', () async {
      const key = 'u1/file_1_a/x.png';
      await resolver.resolve(key);
      expect(fetchCount, 1);
      // ordinary scope 缓存上限 90s（V3 B04：120s 签发，缓存先失效）；
      // 推进到 91s 后应过期。
      fakeNow += 91;
      await resolver.resolve(key);
      expect(fetchCount, 2);
    });

    test('未到过期点仍命中缓存', () async {
      const key = 'u1/file_1_a/x.png';
      await resolver.resolve(key);
      fakeNow += 89; // < 90
      await resolver.resolve(key);
      expect(fetchCount, 1);
    });

    test('旧 540s 上限不得复活（90s 后必失效）', () async {
      const key = 'u1/file_1_a/x.png';
      await resolver.resolve(key);
      fakeNow += 541; // 远超 90s：若 540s 常量回归则第二次仍命中缓存
      await resolver.resolve(key);
      expect(fetchCount, 2);
    });
  });

  group('resolve - 并发合并', () {
    test('同 key 并发请求复用一次 fetch', () async {
      const key = 'u1/file_1_a/x.png';
      final results = await Future.wait<String>([
        resolver.resolve(key),
        resolver.resolve(key),
        resolver.resolve(key),
      ]);
      expect(fetchCount, 1);
      expect(results.toSet().length, 1); // 三者同值
    });

    test('不同 key 各自 fetch', () async {
      await Future.wait<String>([
        resolver.resolve('u1/file_1_a/x.png'),
        resolver.resolve('u1/file_2_b/y.png'),
      ]);
      expect(fetchCount, 2);
    });
  });

  group('resolveForDisplay - 双模', () {
    test('legacy 完整 URL 不走 fetch（同步授权）', () async {
      final out = await resolver.resolveForDisplay(
        'https://fs.imboy.pub/g1/a.png',
      );
      expect(fetchCount, 0);
      expect(out.startsWith('https://fs.imboy.pub/'), isTrue);
    });

    test('object_key 走 fetch', () async {
      final out = await resolver.resolveForDisplay('u1/file_1_a/x.png');
      expect(fetchCount, 1);
      expect(out.contains('garage.local'), isTrue);
    });
  });

  group('错误路径', () {
    test('fetch 失败后抛出，且清理 inflight（可重试）', () async {
      const key = 'u1/file_1_a/x.png';
      var shouldFail = true;
      resolver.fetcherOverride = (objectKey) async {
        fetchCount++;
        if (shouldFail) throw Exception('network down');
        return 'https://ok/$objectKey';
      };

      await expectLater(resolver.resolve(key), throwsException);
      expect(fetchCount, 1);

      // inflight 已清理 → 第二次可重新 fetch（这次成功）
      shouldFail = false;
      final url = await resolver.resolve(key);
      expect(fetchCount, 2);
      expect(url.startsWith('https://ok/'), isTrue);
    });

    test('空 url 视为失败', () async {
      resolver.fetcherOverride = (objectKey) async => '';
      await expectLater(resolver.resolve('u1/file_1_a/x.png'), throwsException);
    });
  });

  group('invalidate / clear', () {
    test('invalidate 后重新 fetch', () async {
      const key = 'u1/file_1_a/x.png';
      await resolver.resolve(key);
      resolver.invalidate(key);
      await resolver.resolve(key);
      expect(fetchCount, 2);
    });

    test(
      'clear rejects late signatures without deleting the new request',
      () async {
        const key = 'u1/file_1_a/x.png';
        final old = Completer<String>();
        resolver.fetcherOverride = (_) => old.future;
        final previous = resolver.resolve(key);
        resolver.clear();
        final next = Completer<String>();
        resolver.fetcherOverride = (_) => next.future;
        final current = resolver.resolve(key);
        final denied = expectLater(previous, throwsStateError);
        old.complete('https://example.com/old');
        await denied;
        expect(identical(current, resolver.resolve(key)), isTrue);
        next.complete('https://example.com/new');
        expect(await current, 'https://example.com/new');
        expect(await resolver.resolve(key), 'https://example.com/new');
      },
    );

    test('clear also rejects a pending fresh signature', () async {
      final pending = Completer<String>();
      resolver.fetcherOverride = (_) => pending.future;
      final request = resolver.resolveFresh('u1/file_1_a/x.png');
      resolver.clear();
      final denied = expectLater(request, throwsStateError);
      pending.complete('https://example.com/old');
      await denied;
    });

    test('clear 清空全部缓存', () async {
      await resolver.resolve('u1/file_1_a/x.png');
      await resolver.resolve('u1/file_2_b/y.png');
      resolver.clear();
      await resolver.resolve('u1/file_1_a/x.png');
      expect(fetchCount, 3);
    });

    test('clear 全清共享 S3DirectUrlCache（含 talk/CS/workspace 域）', () async {
      // 模拟其他直连域先写入共享缓存。
      S3DirectUrlCache.shared.put(
        'talk|ep|700001',
        'r1',
        'https://s3.test/a',
        cacheCeilingSeconds: 90,
      );
      S3DirectUrlCache.shared.put(
        'cs|ep|700001',
        'asset',
        'https://s3.test/b',
        cacheCeilingSeconds: 45,
      );
      expect(S3DirectUrlCache.shared.peek('talk|ep|700001', 'r1'), isNotNull);
      // 账号切换清链入口：AssetUrlResolver.clear（user_repo/account_local
      // 已挂）→ 共享缓存全清。
      AssetUrlResolver.instance.clear();
      expect(S3DirectUrlCache.shared.peek('talk|ep|700001', 'r1'), isNull);
      expect(S3DirectUrlCache.shared.peek('cs|ep|700001', 'asset'), isNull);
      expect(S3DirectUrlCache.shared.length, 0);
    });
  });

  group('B04 scope TTL 分化', () {
    test('eb scope 缓存 ≤45s（60s 签发档）', () async {
      const key = 'u1/file_1_a/eb.png';
      await resolver.resolve(key, scope: S3UrlScope.eb);
      expect(fetchCount, 1);
      fakeNow += 44; // < 45：仍命中
      await resolver.resolve(key, scope: S3UrlScope.eb);
      expect(fetchCount, 1);
      fakeNow += 2; // 46 > 45：过期重签
      await resolver.resolve(key, scope: S3UrlScope.eb);
      expect(fetchCount, 2);
    });

    test('同 key 不同 scope 缓存互相隔离（各自 fetch）', () async {
      const key = 'u1/file_1_a/x.png';
      await resolver.resolve(key, scope: S3UrlScope.ordinary);
      await resolver.resolve(key, scope: S3UrlScope.eb);
      await resolver.resolve(key, scope: S3UrlScope.workspace);
      expect(fetchCount, 3);
    });

    test('public scope 零签发零网络、不过期', () async {
      final url = await resolver.resolve(
        'u1/avatar/face.png',
        scope: S3UrlScope.public,
      );
      expect(fetchCount, 0);
      expect(url, AssetsService.publicUrl('u1/avatar/face.png'));
      fakeNow += 100000;
      await resolver.resolve('u1/avatar/face.png', scope: S3UrlScope.public);
      expect(fetchCount, 0);
      // resolveFresh 同样直读公开 URL。
      expect(
        await resolver.resolveFresh(
          'u1/avatar/face.png',
          scope: S3UrlScope.public,
        ),
        AssetsService.publicUrl('u1/avatar/face.png'),
      );
    });
  });

  group('B04 expires_at 先到先失效', () {
    test('expires_at 短于 scope 缓存上限时以其为准', () async {
      const key = 'u1/file_1_a/x.png';
      resolver.grantFetcherOverride = (objectKey) async {
        fetchCount++;
        return S3DirectGrant(
          'https://garage.local/$objectKey?sig=$fetchCount',
          expiresAtSec: fakeNow + 30,
        );
      };
      await resolver.resolve(key);
      expect(fetchCount, 1);
      // 缓存失效点 = min(now+90, expires_at-15) = now+15。
      fakeNow += 14; // 仍命中
      await resolver.resolve(key);
      expect(fetchCount, 1);
      fakeNow += 2; // 16 > 15：过期重签
      await resolver.resolve(key);
      expect(fetchCount, 2);
    });

    test('expires_at 已进入提前量窗口则不缓存', () async {
      const key = 'u1/file_1_a/x.png';
      resolver.grantFetcherOverride = (objectKey) async {
        fetchCount++;
        return S3DirectGrant(
          'https://garage.local/$objectKey?sig=$fetchCount',
          expiresAtSec: fakeNow + 10, // ≤ 15s 提前量
        );
      };
      await resolver.resolve(key);
      await resolver.resolve(key);
      expect(fetchCount, 2); // 未入缓存 → 二次仍 fetch
    });
  });
}
