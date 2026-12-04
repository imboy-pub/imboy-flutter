/// CS 资产直连合同单测（V3 B01 §1/§3 + B4 GAP-1）。
///
/// 企业 content 端点只签发 `{url (S3 presigned GET), expires_at, sha256,
/// size, content_type}`；字节一律无凭据直取（不发 JWT/Cookie）；
/// 完整性锚定服务端 sha256+size；可恢复的 S3 GET 4xx（含 Garage 过期 400
/// "Date is too old"）→ 重新 mint 一次；404 对象不存在不重签。
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart' show MethodChannel;
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_api.dart';
import 'package:imboy/modules/enterprise/infrastructure/enterprise_api.dart';
import 'package:imboy/service/asset_url_resolver.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/config/const.dart' show Keys;
import 'package:shared_preferences/shared_preferences.dart';

import 'dart:io' show Directory;

const String orgId = '7266418340025468901';
const String assetId = '7266418340025468950';
const String wsId = '7266418340025468921';

const String presignedUrl =
    'https://s3.assets.example.invalid/imboy/eb/asset.bin'
    '?X-Amz-Algorithm=AWS4-HMAC-SHA256'
    '&X-Amz-Credential=ak%2F20261130%2Fgarage%2Fs3%2Faws4_request'
    '&X-Amz-Signature=cafe01';

class _GrantAdapter implements HttpClientAdapter {
  _GrantAdapter(this.payloads, {this.status = 200});

  /// 每次 mint 的响应载荷（依次弹出；最后一个重复使用）。
  final List<Map<String, dynamic>?> payloads;
  final int status;
  final requests = <RequestOptions>[];
  int grantCalls = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    grantCalls++;
    requests.add(options);
    final payload = payloads.length > grantCalls - 1
        ? payloads[grantCalls - 1]
        : payloads.last;
    return ResponseBody.fromString(
      status == 302 ? '' : jsonEncode({'code': 0, 'payload': payload}),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
        if (status == 302) 'location': [presignedUrl],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _S3Adapter implements HttpClientAdapter {
  _S3Adapter(this.statusCodes, this.body);

  /// 每次 S3 GET 的状态码（依次弹出；最后一个重复使用）。
  final List<int> statusCodes;
  final List<int> body;
  int fetches = 0;
  final List<RequestOptions> requests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add(options);
    fetches++;
    final status = statusCodes.length > fetches - 1
        ? statusCodes[fetches - 1]
        : statusCodes.last;
    if (status < 200 || status >= 300) {
      return ResponseBody(Stream.value(Uint8List.fromList(body)), status);
    }
    return ResponseBody.fromBytes(body, status);
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> grantPayload(List<int> bytes) => <String, dynamic>{
  'url': presignedUrl,
  'expires_at': DateTime.now().millisecondsSinceEpoch ~/ 1000 + 60,
  'method': 'GET',
  'asset_id': assetId,
  'sha256': sha256.convert(bytes).toString(),
  'size': bytes.length,
  'content_type': 'application/octet-stream',
};

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/path_provider'),
      (call) async => Directory.systemTemp.path,
    );
    messenger.setMockMethodCallHandler(
      const MethodChannel('com.davidmartos96.sqflite_sqlcipher'),
      (call) async =>
          call.method == 'getDatabasesPath' ? Directory.systemTemp.path : null,
    );
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, '7266418340025468999');
    // 会话守卫要求当前账号持有有效 JWT（镜像 cs_api_contract_test 做法）。
    String part(Object value) =>
        base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
    final token =
        '${part({'alg': 'none'})}.${part({'exp': 4102444800})}.${part('synthetic')}';
    messenger.setMockMethodCallHandler(
      const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
      (call) async {
        if (call.method == 'readAll') {
          return <String, String>{'secure_token': token};
        }
        if (call.method == 'read' &&
            (call.arguments as Map)['key'] == 'secure_token') {
          return token;
        }
        return null;
      },
    );
    S3DirectHttp.adapterOverride = null;
  });

  tearDown(() {
    HttpClient.adapterForTest = null;
    S3DirectHttp.adapterOverride = null;
  });

  test('grant + credential-free direct fetch + integrity anchor', () async {
    final bytes = <int>[101, 102, 103, 104];
    final grant = _GrantAdapter([grantPayload(bytes)]);
    final s3 = _S3Adapter([200], bytes);
    HttpClient.adapterForTest = grant;
    S3DirectHttp.adapterOverride = s3;
    final api = CsApi();
    final content = await api.fetchAssetContent(
      orgId,
      assetId,
      workspaceId: wsId,
    );
    // 签发载荷经 JWT 链（BEAM 侧），一次 mint。
    expect(grant.grantCalls, 1);
    final mintRequest = grant.requests.single;
    expect(mintRequest.uri.queryParameters, {
      'workspace_id': wsId,
      'delivery': 'direct',
    });
    expect(mintRequest.followRedirects, isFalse);
    expect(mintRequest.maxRedirects, 0);
    expect(mintRequest.headers['authorization'], isNotEmpty);
    // 字节直取：无凭据（credentials omit，合同 B01 §3）。
    expect(s3.fetches, 1);
    final request = s3.requests.single;
    expect(request.uri.host, 's3.assets.example.invalid');
    expect(request.uri.queryParameters['X-Amz-Signature'], 'cafe01');
    final headers = request.headers.map(
      (k, v) => MapEntry(k.toLowerCase(), v.toString()),
    );
    expect(headers.containsKey('authorization'), isFalse);
    expect(headers.containsKey('cookie'), isFalse);
    expect(headers.containsKey('token'), isFalse);
    // 完整性：sha256/size 锚定通过 → 内容可用且不含 URL。
    expect(content.bytes, bytes);
    expect(content.objectHash, sha256.convert(bytes).toString());
    expect(content.mime, 'application/octet-stream');
  });

  test(
    'S3 400 (Garage "Date is too old") re-mints once then succeeds',
    () async {
      final bytes = <int>[1, 2];
      final grant = _GrantAdapter([grantPayload(bytes), grantPayload(bytes)]);
      final s3 = _S3Adapter([400, 200], bytes);
      HttpClient.adapterForTest = grant;
      S3DirectHttp.adapterOverride = s3;
      final api = CsApi();
      final content = await api.fetchAssetContent(
        orgId,
        assetId,
        workspaceId: wsId,
      );
      // GAP-1：Garage 400 属于签名失效 → 重新 mint 一次（共 2 次）→ 第二次成功。
      expect(grant.grantCalls, 2);
      expect(s3.fetches, 2);
      expect(content.bytes, bytes);
    },
  );

  test(
    'S3 404 means object missing and does not re-mint',
    () async {
      final grant = _GrantAdapter([grantPayload([1])]);
      final s3 = _S3Adapter([404], <int>[]);
      HttpClient.adapterForTest = grant;
      S3DirectHttp.adapterOverride = s3;
      await expectLater(
        CsApi().fetchAssetContent(orgId, assetId, workspaceId: wsId),
        throwsA(
          isA<EnterpriseApiException>().having((e) => e.code, 'code', 404),
        ),
      );
      expect(grant.grantCalls, 1);
      expect(s3.fetches, 1);
    },
  );

  test(
    'persistent 4xx after re-mint surfaces the enterprise error contract',
    () async {
      final grant = _GrantAdapter([
        grantPayload([1]),
        grantPayload([1]),
      ]);
      final s3 = _S3Adapter([403, 403], <int>[]);
      HttpClient.adapterForTest = grant;
      S3DirectHttp.adapterOverride = s3;
      final api = CsApi();
      await expectLater(
        api.fetchAssetContent(orgId, assetId, workspaceId: wsId),
        throwsA(
          isA<EnterpriseApiException>().having((e) => e.code, 'code', 403),
        ),
      );
      expect(grant.grantCalls, 2);
      expect(s3.fetches, 2);
    },
  );

  test(
    'legacy redirect is never followed by the authenticated request',
    () async {
      final grant = _GrantAdapter([null], status: 302);
      final s3 = _S3Adapter([200], [1]);
      HttpClient.adapterForTest = grant;
      S3DirectHttp.adapterOverride = s3;
      await expectLater(
        CsApi().fetchAssetContent(orgId, assetId, workspaceId: wsId),
        throwsA(isA<EnterpriseApiException>()),
      );
      expect(grant.requests.single.followRedirects, isFalse);
      expect(s3.fetches, 0);
    },
  );

  test('wrong asset, method, or expiry cannot trigger a download', () async {
    final s3 = _S3Adapter([200], [1]);
    S3DirectHttp.adapterOverride = s3;
    for (final invalid in [
      {'asset_id': '7266418340025468951'},
      {'method': 'PUT'},
      {'expires_at': 0},
    ]) {
      HttpClient.adapterForTest = _GrantAdapter([
        {
          ...grantPayload([1]),
          ...invalid,
        },
      ]);
      await expectLater(
        CsApi().fetchAssetContent(orgId, assetId, workspaceId: wsId),
        throwsA(isA<EnterpriseApiException>()),
      );
    }
    expect(s3.fetches, 0);
  });

  test('sha256 mismatch refuses integrity regardless of transport', () async {
    final grant = _GrantAdapter([
      grantPayload([1, 2, 3])..['size'] = 3,
    ]);
    final s3 = _S3Adapter([200], <int>[9, 9, 9]);
    HttpClient.adapterForTest = grant;
    S3DirectHttp.adapterOverride = s3;
    final api = CsApi();
    await expectLater(
      api.fetchAssetContent(orgId, assetId, workspaceId: wsId),
      throwsA(
        isA<EnterpriseApiException>().having(
          (e) => e.message,
          'message',
          'asset content integrity refused',
        ),
      ),
    );
  });

  test(
    'grant without presigned url is refused (no credential fetch)',
    () async {
      final bytes = <int>[1];
      final payload = grantPayload(bytes)
        ..['url'] = 'https://s3.assets.example.invalid/unsigned';
      final grant = _GrantAdapter([payload]);
      HttpClient.adapterForTest = grant;
      final api = CsApi();
      await expectLater(
        api.fetchAssetContent(orgId, assetId, workspaceId: wsId),
        throwsA(isA<EnterpriseApiException>()),
      );
      expect(grant.grantCalls, 1);
    },
  );
}
