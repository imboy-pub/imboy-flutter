// test/api/app_version_api_test.dart
//
// App 版本检查 API 契约测试（纯 dart test，无设备，可 CI）
//
// 运行：
//   API_BASE_URL=http://127.0.0.1:9800 \
//   dart test test/api/app_version_api_test.dart --concurrency=1
//
// 端点取自 lib/store/api/app_version_api.dart：
//   app_version/check 为 GET 只读，可能免登录可达。
//   app_ddl/get（升/降级 DDL）已删除；SQLite 迁移唯一真源为本地 kMigrationManifest。
//   使用真实 HTTP 404 断言拒绝旧入口，不能把非成功响应转成 skip。

@TestOn('vm')
library;

import 'package:test/test.dart';

import 'api_test_client.dart';

void main() {
  late ApiTestClient client;

  setUpAll(() {
    // 版本检查可能免登录：仅建立 client，不强制登录
    client = ApiTestClient(baseUrl: ApiTestConfig.apiBaseUrl);
  });

  tearDownAll(() => client.close());

  // ──────────────────────────────────────────────
  // 1. 版本检查 GET /api/v1/app_version/check
  // ──────────────────────────────────────────────
  group('版本检查', () {
    test('1.1 免登录可达 — 返回含 code 的 JSON', () async {
      if (!ApiTestConfig.hasSigningKey) {
        return markTestSkipped('签名密钥不可用（无凭证环境）');
      }
      final resp = await client.get(
        '/api/v1/app_version/check',
        queryParameters: {'vsn': '0.8.0'},
        expectedStatusCode: 200,
      );
      ApiAssert.success(resp, context: 'app_version/check');
    });

    test('1.2 成功时 payload 含升级判定字段', () async {
      if (!ApiTestConfig.hasSigningKey) {
        return markTestSkipped('签名密钥不可用（无凭证环境）');
      }
      final resp = await client.get(
        '/api/v1/app_version/check',
        queryParameters: {'vsn': '0.8.0'},
        expectedStatusCode: 200,
      );
      ApiAssert.success(resp, context: 'app_version/check');
      final payload = resp['payload'];
      expect(payload, isA<Map<String, dynamic>>());
      expect(payload['updatable'], isA<bool>());
      expect(payload['upgrade_type'], isA<String>());
    });
  });

  // ──────────────────────────────────────────────
  // 2. 旧服务端 DDL 路由已退役（Backend 83c15f7a7 / 2e13df674）
  // ──────────────────────────────────────────────
  group('退役的 SQLite DDL 路由', () {
    for (final type in ['upgrade', 'downgrade']) {
      test('旧 $type 路由明确 HTTP 404 — 不下发远端 DDL', () async {
        if (!ApiTestConfig.hasSigningKey) {
          return markTestSkipped('签名密钥不可用（无凭证环境）');
        }
        final resp = await client.get(
          '/api/v1/app_ddl/get',
          queryParameters: {'type': type, 'old_vsn': 1, 'new_vsn': 2},
          expectedStatusCode: 404,
        );
        expect(resp['code'], isNotNull);
        expect(resp['code'], isNot(0), reason: '退役入口不能返回成功');
        final payload = resp['payload'];
        if (payload is Map) {
          expect(payload.containsKey('ddl'), isFalse);
        }
      });
    }
  });
}
