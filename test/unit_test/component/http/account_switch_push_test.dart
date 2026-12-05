import 'dart:async';
import 'dart:io';

import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'package:imboy/config/init.dart';
import 'package:imboy/service/sqflite_init.dart'
    show debugIsEncryptionSupportedOverride;

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/store/api/user_api.dart';
import 'package:imboy/service/login_account_history_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

class _OwnedCachePaths extends PathProviderPlatform {
  _OwnedCachePaths(this.path);
  final String path;
  @override
  Future<String?> getApplicationCachePath() async => path;
  @override
  Future<String?> getTemporaryPath() async => path;
}

class _ResponseAdapter implements HttpClientAdapter {
  _ResponseAdapter(this.response, {this.onRequest});
  final void Function(RequestOptions)? onRequest;
  final Future<ResponseBody> Function() response;
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    onRequest?.call(options);
    return response();
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  debugIsEncryptionSupportedOverride = true;
  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  final repo = UserRepoLocal.to;
  Map<String, String> secure = {};
  Map<String, dynamic> payload() => {
    'uid': '1001',
    'token': 'synthetic-token-long',
    'refreshtoken': 'synthetic-refresh',
    'nickname': 'Synthetic',
  };
  late Directory cache;
  late PathProviderPlatform previousPaths;
  setUp(() async {
    previousPaths = PathProviderPlatform.instance;
    cache = await Directory.systemTemp.createTemp('imboy-auth-owned-');
    PathProviderPlatform.instance = _OwnedCachePaths(cache.path);
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    // UserRepoLocal 是进程级单例：前序用例失败的 loginAfter 会留下
    // _authTransitionFailed latch（isAuthTransitioning 变 true），
    // 不复位会让后续受保护请求在发出前被 _requireSession 短路成 409。
    repo.clearAuthTransitionFailureForTest();
    secure = {};
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.davidmartos96.sqflite_sqlcipher'),
          (call) async {
            if (call.method == 'getDatabasesPath') {
              return '/nonexistent-synthetic-auth-test';
            }
            return null;
          },
        );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          final args = Map<String, dynamic>.from(call.arguments as Map);
          final key = args['key'] as String?;
          switch (call.method) {
            case 'read':
              return secure[key];
            case 'write':
              secure[key!] = args['value'] as String;
              return null;
            case 'delete':
              secure.remove(key);
              return null;
            case 'readAll':
              return secure;
            case 'deleteAll':
              secure.clear();
              return null;
          }
          return null;
        });
  });
  tearDown(() async {
    PathProviderPlatform.instance = previousPaths;
    await cache.delete(recursive: true);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.davidmartos96.sqflite_sqlcipher'),
          null,
        );
    HttpClient.adapterForTest = null;
    HttpClient.onAuthExpired = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });
  test(
    'account switch only unregisters push with the outgoing access token',
    () async {
      final priorEnv = currentEnv;
      final priorDevice = deviceId;
      currentEnv = 'local';
      deviceId = 'qa-switch-device';
      addTearDown(() {
        currentEnv = priorEnv;
        deviceId = priorDevice;
      });
      SqliteService.setDbUnavailableForTest();
      const oldToken = 'synthetic-outgoing-token';
      final first = {...payload(), 'token': oldToken};
      await LoginAccountHistoryService().rememberLogin(
        account: '1001',
        profile: first,
        environment: currentEnv,
        endpoint: Env().apiBaseUrl,
        storageWasUnusedAtStartup: true,
      );
      expect(await repo.loginAfter('1001', first), isTrue);
      await StorageService.to.setString(Keys.pushRegisteredDeviceId, deviceId);
      final sent = <RequestOptions>[];
      final entered = Completer<void>();
      final unblock = Completer<void>();
      HttpClient.adapterForTest = _ResponseAdapter(() async {
        entered.complete();
        await unblock.future;
        return ResponseBody.fromString(
          '{"code":0,"payload":{}}',
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      }, onRequest: sent.add);
      final unrelated = HttpClient();
      final switching = repo.switchAccount();
      await entered.future.timeout(const Duration(seconds: 2));
      try {
        expect(sent, hasLength(1));
        final request = sent.single;
        expect(request.method, 'POST');
        expect(request.path, API.pushUnregister);
        expect(request.baseUrl, Env().apiBaseUrl);
        expect(request.data, {'device_id': deviceId});
        expect(request.headers[Keys.tokenKey], oldToken);
        expect(request.headers.containsKey(Keys.refreshTokenKey), isFalse);
        expect(await repo.accessToken, isEmpty);
        expect(await repo.refreshToken, isEmpty);
        expect((await unrelated.get('/api/v1/user/me')).code, 409);
        expect(
          await UserApi.to.refreshAccessTokenApi('synthetic-refresh'),
          isEmpty,
        );
        expect(sent, hasLength(1));
      } finally {
        unblock.complete();
      }
      expect(await switching, isTrue);
      expect(StorageService.to.getString(Keys.pushRegisteredDeviceId), isEmpty);
      expect(await repo.loginAfter('B', {...payload(), 'uid': '2002'}), isTrue);
      expect(await repo.accessToken, payload()['token']);
    },
  );
}
