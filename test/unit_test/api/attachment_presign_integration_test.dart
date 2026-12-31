/// 附件 presign 直传 —— 真实后端集成测试
///
/// 从 Dart 侧对运行中的 imboy 后端 + Garage 跑完整链路：
///   presign → PUT 直传 → confirm 落库 → view_url 签发 → 读回校验 → 反向 403
///
/// 仅连接显式授权的本地合成后端与存储；凭证从环境变量读取。
/// 开启 TEST_ALLOW_API_WRITES 并指定本地 API_BASE_URL。可提供 IMBOY_TEST_TOKEN，
/// 或在 IMBOY_TEST_ISOLATED=true 的隔离栈使用合成测试账号登录。
///   flutter test test/unit_test/api/attachment_presign_integration_test.dart
/// 本目录的 flutter_test_config 恢复真实网络；缺凭证或写授权时跳过。
/// 对象由隔离存储的运行器在退出时回收，不可连接已有业务库或存储。
library;

import 'dart:convert';
import 'dart:io' show Platform;
import 'dart:typed_data';

import 'package:crypto/crypto.dart' show sha256;
import 'package:dio/dio.dart';
import 'package:test/test.dart';

import 'api_test_client.dart';

final String _token = Platform.environment['IMBOY_TEST_TOKEN'] ?? '';
final String _apiBase =
    Platform.environment['IMBOY_API_BASE'] ?? ApiTestConfig.apiBaseUrl;

void main() {
  final canLogin =
      Platform.environment['IMBOY_TEST_ISOLATED'] == 'true' &&
      ApiTestConfig.testPhone.isNotEmpty &&
      ApiTestConfig.testPassword.isNotEmpty;
  final enabled =
      ApiTestConfig.allowBusinessWrites && (_token.isNotEmpty || canLogin);

  test('附件集成测试拒绝外部地址和带用户信息的地址', () {
    for (final url in [
      'https://pro.imboy.pub/assets',
      'http://10.0.0.1/assets',
      'http://synthetic@127.0.0.1/assets',
      'file:///tmp/assets',
    ]) {
      expect(() => ensureLocalAttachmentTarget(url), throwsStateError);
    }
  });

  test('附件集成测试的本地请求仍需显式写入授权', () {
    for (final url in ['http://127.0.0.1:9800', 'https://localhost:9800']) {
      if (ApiTestConfig.allowBusinessWrites) {
        expect(() => ensureLocalAttachmentTarget(url), returnsNormally);
      } else {
        expect(() => ensureLocalAttachmentTarget(url), throwsStateError);
      }
    }
  });

  group('附件 presign 真实后端集成', () {
    late ApiTestClient client;
    late Dio storage;

    setUp(() async {
      ensureLocalAttachmentTarget(_apiBase);
      if (ApiTestConfig.isNetworkMocked) {
        throw StateError('附件集成测试的真实网络未启用');
      }
      storage = Dio(
        BaseOptions(
          followRedirects: false,
          validateStatus: (status) => status != null,
        ),
      );
      client = ApiTestClient(baseUrl: _apiBase, accessToken: _token);
      if (_token.isEmpty) {
        final login = await client.login(
          account: ApiTestConfig.testPhone,
          password: ApiTestConfig.testPassword,
        );
        ApiAssert.success(login, context: '附件测试登录');
      }
    });

    tearDown(() {
      client.close();
      storage.close(force: true);
    });

    test('presign → PUT → confirm → view_url → 读回一致 → 反向 403', () async {
      final bytes = base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8'
        'BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
      );
      final digest = sha256.convert(bytes).toString();
      // 1. presign
      final preBody = await client.get(
        '/api/v1/attachment/presign',
        expectedStatusCode: 200,
        queryParameters: <String, dynamic>{
          'filename': 'it_test.png',
          'sha256': digest,
          'size': bytes.length,
          'mime_type': 'image/png',
        },
      );
      expect(preBody['code'], 0);
      final payload = preBody['payload'] as Map<String, dynamic>;
      final String putUrl = payload['put_url'] as String;
      final String objectKey = payload['object_key'] as String;
      expect(putUrl, isNotEmpty);
      expect(
        RegExp(r'^u\d+/').hasMatch(objectKey),
        isTrue,
        reason: 'object_key 应绑定 uid 前缀: $objectKey',
      );

      // 2. PUT 直传 Garage（裸请求，不带 JWT）
      ensureLocalAttachmentTarget(putUrl);
      final put = await storage.put<dynamic>(
        putUrl,
        data: Stream<List<int>>.fromIterable(<List<int>>[bytes]),
        options: Options(
          contentType: 'image/png',
          headers: <String, dynamic>{Headers.contentLengthHeader: bytes.length},
        ),
      );
      expect(put.statusCode, anyOf(200, 204), reason: 'PUT 直传应成功');

      // 3. confirm 落库
      final confirmBody = await client.post(
        '/api/v1/attachment/confirm',
        data: <String, dynamic>{
          'object_key': objectKey,
          'file_hash256': digest,
          'mime_type': 'image/png',
          'size': bytes.length,
        },
      );
      expect(confirmBody['code'], 0, reason: 'confirm 应落库成功');

      // 4. view_url 签发
      final viewBody = await client.get(
        '/api/v1/attachment/view_url',
        queryParameters: <String, dynamic>{'object_key': objectKey},
      );
      expect(viewBody['code'], 0);
      final String signedUrl =
          (viewBody['payload'] as Map<String, dynamic>)['url'] as String;
      expect(signedUrl, contains('X-Amz-Signature'));

      // 5. 读回内容一致
      ensureLocalAttachmentTarget(signedUrl);
      storage.options.responseType = ResponseType.bytes;
      final got = await storage.get<List<int>>(signedUrl);
      expect(got.statusCode, 200);
      expect(Uint8List.fromList(got.data!), bytes, reason: '读回字节应与上传一致');

      // 6. 反向：去掉签名的直链应 403（公开读已关闭）
      final bare = signedUrl.split('?').first;
      final bareResp = await storage.get<List<int>>(bare);
      expect(
        bareResp.statusCode,
        anyOf(401, 403),
        reason: '无签名直链应被拒绝（bucket 未开公开读）',
      );
    });
  }, skip: enabled ? false : '需隔离测试账号或测试令牌，并显式授权写入');
}

/// 限制真实写入与签发链接都只连接本地运行器，避免响应诱导外部访问。
void ensureLocalAttachmentTarget(String url) {
  ApiTestConfig.ensureBusinessWriteAllowed(
    path: '/api/v1/attachment',
    baseUrl: url,
  );
  final target = Uri.tryParse(url);
  if (target == null ||
      !{'http', 'https'}.contains(target.scheme) ||
      !{'127.0.0.1', 'localhost'}.contains(target.host) ||
      target.userInfo.isNotEmpty) {
    throw StateError('附件集成测试仅允许本地隔离后端与存储');
  }
}
