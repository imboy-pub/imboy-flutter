/// APP-05 授权 URL 撤权/会话失效负例测试（issue #189 / PRD §6 APP-05）。
///
/// 与既有覆盖互补（不重复）：
/// - asset_url_resolver_test.dart:53「已有缓存时，新授权失败仍然失败」
///   只覆盖用户主动打开路径 resolveFresh；本文件补**渲染路径 resolve()**。
/// - asset_url_resolver_test.dart:168-197 已覆盖 clear 的在途签名拒绝
///   （generation check）。
/// - s3_direct_url_cache_test.dart:57-66 已覆盖 authDomain+主体 key 隔离。
///
/// 本文件断言的合同：缓存命中的授权 URL 在权限被吊销（下载侧 400/403 →
/// invalidate）或会话失效（账号切换/登出 → clear）后**不得复用**；
/// 缓存失效后的重新授权失败必须 fail-closed（抛错，绝不回退旧 URL）。
library;

import 'package:flutter_test/flutter_test.dart';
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

  group('resolve() 撤权 fail-closed（渲染路径）', () {
    test('下载侧检测到 URL 失效（invalidate）后，缓存不得复用、重新授权失败必须抛错', () async {
      const key = 'u1/file_1_a/revoked.png';
      final revokedUrl = await resolver.resolve(key);
      expect(fetchCount, 1);

      // 下载侧语义：S3DirectHttpException(400/403).isUrlInvalid → 重 mint。
      resolver.invalidate(key);

      // 撤权后的重新授权被服务端拒绝（403 forbidden）。
      resolver.fetcherOverride = (_) async {
        fetchCount++;
        throw Exception('forbidden');
      };
      await expectLater(
        resolver.resolve(key),
        throwsException,
        reason: 'must fail closed: never fall back to the revoked URL',
      );
      await expectLater(
        resolver.resolve(key),
        throwsException,
        reason: 'fail-closed must persist across retries while auth is denied',
      );
      // 每次失败都真实走了一次网络签发（无缓存可回退）。
      expect(fetchCount, 3);
      expect(revokedUrl, isNotNull);
    });

    test('撤权重授权成功后必须使用新签发 URL（旧 URL 不得复用）', () async {
      const key = 'u1/file_1_a/rotate.png';
      final oldUrl = await resolver.resolve(key);
      resolver.invalidate(key);
      final newUrl = await resolver.resolve(key);
      expect(fetchCount, 2);
      expect(newUrl, isNot(oldUrl));
    });

    test('账号切换 clear 后，缓存旧账号 URL 不得复用；重授权失败必须抛错', () async {
      const key = 'u1/file_1_a/switched.png';
      final oldAccountUrl = await resolver.resolve(key);
      expect(fetchCount, 1);

      // 登出/切号清链（user_repo_local.dart:528 / account_local_data_service.dart:514）。
      resolver.clear();
      expect(
        resolver.cache.peek('asset-url-resolver', 'ordinary\u241F$key'),
        isNull,
      );

      // 新会话的重授权被拒（会话失效 / 权限被吊销）。
      resolver.fetcherOverride = (_) async {
        fetchCount++;
        throw Exception('session invalid');
      };
      await expectLater(
        resolver.resolve(key),
        throwsException,
        reason: 'after account switch a denied re-auth must fail closed',
      );
      expect(oldAccountUrl.startsWith('https://garage.local/'), isTrue);
      expect(fetchCount, 2);
    });

    test('clear 后重授权成功：返回的是新账号签发，不是旧 URL', () async {
      const key = 'u1/file_1_a/newgrant.png';
      final oldUrl = await resolver.resolve(key);
      resolver.clear();
      final newUrl = await resolver.resolve(key);
      expect(fetchCount, 2);
      expect(newUrl, isNot(oldUrl));
      // 新签发重新入缓存，后续命中零网络。
      final again = await resolver.resolve(key);
      expect(fetchCount, 2);
      expect(again, newUrl);
    });
    // 注：in-flight 撤权竞态（clear 拒绝迟到签发）已由
    // asset_url_resolver_test.dart:168 与 :189 覆盖，此处不重复实现。
  });

  group(
    'workspace 直连域清链（AssetsService.workspaceAttachmentUrl 的 authDomain）',
    () {
      test('workspace|origin|uid 条目在账号切换清链后全清，跨 uid 域互不可见', () {
        const origin = 'https://api.example.com';
        S3DirectUrlCache.shared.put(
          'workspace|$origin|700001',
          '42:9001',
          'https://garage.local/ws-a?sig=1',
          cacheCeilingSeconds: 90,
        );
        expect(
          S3DirectUrlCache.shared.peek('workspace|$origin|700001', '42:9001'),
          isNotNull,
        );
        // 另一账号的授权域互不可见（key 隔离）。
        expect(
          S3DirectUrlCache.shared.peek('workspace|$origin|700002', '42:9001'),
          isNull,
        );
        // 账号切换清链入口：AssetUrlResolver.clear → 共享缓存 clearAll。
        AssetUrlResolver.instance.clear();
        expect(
          S3DirectUrlCache.shared.peek('workspace|$origin|700001', '42:9001'),
          isNull,
          reason: 'cached workspace URLs must not survive an account switch',
        );
      });
    },
  );
}
