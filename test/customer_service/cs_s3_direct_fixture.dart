/// V3 直连 CS 测试夹具：企业 content 端点改发 grant envelope
/// `{asset_id, url (presigned), method, expires_at, sha256, size, content_type}`（合同 B01
/// §1）；S3DirectHttp 的裸请求由本夹具按 URL 返回注册字节（无凭据直取）。
///
/// 用法：测试 setUp 调 [installCsS3DirectFixture]；adapter 的 content
/// 分支改返 [csAssetGrantResponse]（内部注册 URL→字节）。
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/service/asset_url_resolver.dart';

/// presigned URL → 服务字节（每个 grant 注册一次）。
final Map<String, List<int>> csS3DirectFixtures = <String, List<int>>{};

/// 生成企业 content 端点的 grant envelope 响应并注册 S3 字节夹具。
ResponseBody csAssetGrantResponse(
  String assetId,
  List<int> bytes, {
  String mime = 'application/octet-stream',
}) {
  final hash = sha256.convert(bytes).toString();
  final url =
      'https://s3-cs-fixture.test/imboy/$assetId.bin'
      '?X-Amz-Algorithm=AWS4-HMAC-SHA256'
      '&X-Amz-Credential=fixture'
      '&X-Amz-Signature=$hash';
  csS3DirectFixtures[url] = bytes;
  return ResponseBody.fromString(
    jsonEncode(<String, dynamic>{
      'code': 0,
      'msg': 'success',
      'payload': <String, dynamic>{
        'asset_id': assetId,
        'url': url,
        'expires_at': DateTime.now().millisecondsSinceEpoch ~/ 1000 + 60,
        'method': 'GET',
        'sha256': hash,
        'size': bytes.length,
        'content_type': mime,
      },
    }),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );
}

/// S3DirectHttp 裸请求夹具出口：按 URL 精确匹配返回注册字节。
class CsS3DirectFixtureAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final bytes = csS3DirectFixtures[options.uri.toString()];
    if (bytes == null) {
      return ResponseBody.fromBytes(Uint8List.fromList(<int>[]), 404);
    }
    return ResponseBody.fromBytes(bytes, 200);
  }

  @override
  void close({bool force = false}) {}
}

/// 安装 S3 直连夹具，并在当前测试结束时清理。
void installCsS3DirectFixture() {
  csS3DirectFixtures.clear();
  S3DirectHttp.adapterOverride = CsS3DirectFixtureAdapter();
  addTearDown(() {
    S3DirectHttp.adapterOverride = null;
    csS3DirectFixtures.clear();
  });
}
