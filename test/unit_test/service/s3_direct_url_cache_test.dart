/// S3DirectUrlCache / S3DirectHttp 单元测试（V3 B04/B08 + B4 GAP-1 修正）。
///
/// 覆盖：
/// 1. 缓存 key 按主体/授权域隔离；expires_at 先到先失效；提前量内不缓存。
/// 2. 账号切换 clearAll 全清。
/// 3. S3DirectHttp：仅接受 presigned URL；裸请求**无任何凭据头**
///    （Authorization/Cookie/JWT 不发往 S3 host，credentials omit 合同
///    B01 §3）；可恢复 4xx（400/403/410）→ URL 失效；404 不重签。
library;

import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/asset_url_resolver.dart';

class _CapturingAdapter implements HttpClientAdapter {
  _CapturingAdapter(this.statusCode, this.body);

  final int statusCode;
  final List<int> body;
  RequestOptions? captured;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    captured = options;
    if (statusCode < 200 || statusCode >= 300) {
      return ResponseBody(
        Stream.value(Uint8List.fromList(body)),
        statusCode,
        headers: {
          Headers.contentTypeHeader: [Headers.textPlainContentType],
        },
      );
    }
    return ResponseBody.fromBytes(body, statusCode);
  }
}

void main() {
  group('S3DirectUrlCache', () {
    late int now;
    late S3DirectUrlCache cache;

    setUp(() {
      now = 1000;
      cache = S3DirectUrlCache(now: () => now);
    });

    test('key 按授权域+主体隔离', () {
      cache.put('ep-a|u1', 'k', 'https://s3/a', cacheCeilingSeconds: 90);
      cache.put('ep-a|u2', 'k', 'https://s3/b', cacheCeilingSeconds: 90);
      cache.put('ep-b|u1', 'k', 'https://s3/c', cacheCeilingSeconds: 90);
      expect(cache.peek('ep-a|u1', 'k'), 'https://s3/a');
      expect(cache.peek('ep-a|u2', 'k'), 'https://s3/b');
      expect(cache.peek('ep-b|u1', 'k'), 'https://s3/c');
      expect(cache.peek('ep-a|u1', 'other'), isNull);
    });

    test('scope 缓存上限到期失效', () {
      cache.put('d', 's', 'https://s3/x', cacheCeilingSeconds: 45);
      now += 44;
      expect(cache.peek('d', 's'), 'https://s3/x');
      now += 2;
      expect(cache.peek('d', 's'), isNull);
    });

    test('expires_at 先到先失效；提前量内不缓存', () {
      cache.put(
        'd',
        's',
        'https://s3/x',
        cacheCeilingSeconds: 90,
        expiresAtSec: now + 30,
      );
      now += 14; // 30-15=15 前仍有效
      expect(cache.peek('d', 's'), 'https://s3/x');
      now += 2; // 16 > 15
      expect(cache.peek('d', 's'), isNull);
      // 提前量窗口内的签发（expires_at-now ≤ 15）不写缓存。
      cache.put(
        'd',
        's2',
        'https://s3/y',
        cacheCeilingSeconds: 90,
        expiresAtSec: now + 10,
      );
      expect(cache.peek('d', 's2'), isNull);
    });

    test('clearAll 全清（账号切换语义）', () {
      cache.put('d1', 's', 'https://s3/1', cacheCeilingSeconds: 90);
      cache.put('d2', 's', 'https://s3/2', cacheCeilingSeconds: 90);
      expect(cache.length, 2);
      cache.clearAll();
      expect(cache.length, 0);
      expect(cache.peek('d1', 's'), isNull);
      expect(cache.peek('d2', 's'), isNull);
    });

    test('invalidate 单条失效', () {
      cache.put('d', 's', 'https://s3/1', cacheCeilingSeconds: 90);
      cache.invalidate('d', 's');
      expect(cache.peek('d', 's'), isNull);
    });
  });

  group('S3DirectHttp', () {
    const presigned =
        'https://s3.assets.example.invalid/bucket/u1/file_1_a/a.png?X-Amz-Algorithm='
        'AWS4-HMAC-SHA256&X-Amz-Credential=abc%2F20261130%2Fgarage%2Fs3%2F'
        'aws4_request&X-Amz-Signature=deadbeef';

    setUp(() {
      S3DirectHttp.adapterOverride = null;
      S3DirectHttp.fetchOverride = null;
    });

    tearDown(() {
      S3DirectHttp.adapterOverride = null;
      S3DirectHttp.fetchOverride = null;
    });

    test('credentials omit：裸请求不携带 Authorization/Cookie/JWT 头', () async {
      final adapter = _CapturingAdapter(200, <int>[1, 2, 3]);
      S3DirectHttp.adapterOverride = adapter;
      final bytes = await S3DirectHttp.getBytes(presigned, maxBytes: 1024);
      expect(bytes, <int>[1, 2, 3]);
      final options = adapter.captured!;
      // 请求发往 S3 host 且 URL 为 presigned。
      expect(options.uri.host, 's3.assets.example.invalid');
      expect(options.uri.queryParameters['X-Amz-Signature'], isNotEmpty);
      // 无凭据族头（合同 B01 §3：不发 JWT/Cookie/visit token/业务 Authorization）。
      final headers = options.headers.map(
        (k, v) => MapEntry(k.toLowerCase(), v.toString()),
      );
      expect(headers.containsKey('authorization'), isFalse);
      expect(headers.containsKey('cookie'), isFalse);
      expect(headers.containsKey('token'), isFalse);
      expect(headers.containsKey('visit-token'), isFalse);
      // 不跟随重定向（redirect: error 等价）。
      expect(options.followRedirects, isFalse);
      expect(options.maxRedirects, 0);
    });

    test('非 presigned URL 一律拒绝', () async {
      for (final bad in <String>[
        'https://s3.assets.example.invalid/bucket/a.png',
        'http://evil.test/a?X-Amz-Signature=x&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=c',
        'https://user@host/a?X-Amz-Signature=x&X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=c',
      ]) {
        await expectLater(
          S3DirectHttp.getBytes(bad, maxBytes: 1024),
          throwsFormatException,
        );
      }
    });

    test('可恢复 4xx（400/403/410）为 URL 失效；404 不重签', () async {
      for (final code in <int>[400, 403, 410]) {
        final adapter = _CapturingAdapter(code, <int>[]);
        S3DirectHttp.adapterOverride = adapter;
        try {
          await S3DirectHttp.getBytes(presigned, maxBytes: 1024);
          fail('expected S3DirectHttpException for $code');
        } on S3DirectHttpException catch (e) {
          expect(e.isUrlInvalid, isTrue, reason: 'status $code');
        }
      }
      final missing = _CapturingAdapter(404, <int>[]);
      S3DirectHttp.adapterOverride = missing;
      try {
        await S3DirectHttp.getBytes(presigned, maxBytes: 1024);
        fail('expected S3DirectHttpException for 404');
      } on S3DirectHttpException catch (e) {
        expect(
          e.isUrlInvalid,
          isFalse,
          reason: 'missing object must not remint',
        );
      }
      // 5xx 不属于 URL 失效族。
      final adapter = _CapturingAdapter(503, <int>[]);
      S3DirectHttp.adapterOverride = adapter;
      try {
        await S3DirectHttp.getBytes(presigned, maxBytes: 1024);
        fail('expected S3DirectHttpException for 503');
      } on S3DirectHttpException catch (e) {
        expect(e.isUrlInvalid, isFalse);
      }
    });
  });
}
