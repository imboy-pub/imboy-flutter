import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';

import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/config/native_environment_selection.dart';
import 'package:imboy/service/sqflite_init.dart'
    show debugIsEncryptionSupportedOverride;
import 'package:imboy/component/upload/resumable_attachment_uploader.dart';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_config.dart';
import 'package:imboy/component/http/http_interceptor.dart';
import 'package:imboy/config/const.dart';
import 'package:crypto/crypto.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/store/api/user_api.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/account_switch_recovery.dart';
import 'package:imboy/service/login_account_history_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/push_notification_service.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

part 'native_environment_switch_auth_cases.dart';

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
  // 换号/E2EE 语义需要「加密平台」判定；linux CI 物理无 SQLCipher，
  // 经测试缝与 macOS 走同一代码路径（zero-skip 政策）。
  debugIsEncryptionSupportedOverride = true;
  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  final repo = UserRepoLocal.to;
  Map<String, String> secure = {};
  final requests = <String>[];
  Future<ResponseBody> Function() transport = () async =>
      ResponseBody.fromString(
        '{"code":0,"payload":{}}',
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
  Future<void> Function()? beforeWrite;
  Future<void> Function(String?)? beforeDelete;
  Future<void> Function(String?)? beforeRead;
  String? ignoredDeleteKey;
  Map<String, dynamic> payload() => {
    'uid': '1001',
    'token': 'synthetic-token-long',
    'refreshtoken': 'synthetic-refresh',
    'nickname': 'Synthetic',
  };
  late Directory cache;
  late Directory databaseRoot;
  setUpAll(() async {
    databaseRoot = await Directory.systemTemp.createTemp('imboy-auth-db-');
  });
  tearDownAll(() => databaseRoot.delete(recursive: true));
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
    requests.clear();
    transport = () async => ResponseBody.fromString(
      '{"code":0,"payload":{}}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
    HttpClient.adapterForTest = _ResponseAdapter(
      () => transport(),
      onRequest: (o) => requests.add(o.path),
    );
    beforeWrite = null;
    beforeDelete = null;
    beforeRead = null;
    ignoredDeleteKey = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.davidmartos96.sqflite_sqlcipher'),
          (call) async {
            if (call.method == 'getDatabasesPath') {
              return databaseRoot.path;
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
              await beforeRead?.call(key);
              return secure[key];
            case 'write':
              await beforeWrite?.call();
              secure[key!] = args['value'] as String;
              return null;
            case 'delete':
              await beforeDelete?.call(key);
              if (key != ignoredDeleteKey) secure.remove(key);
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
  _registerEnvironmentSwitchAuthTests(
    repo,
    payload,
    (key) => ignoredDeleteKey = key,
    (callback) => beforeDelete = callback,
    () => secure['secure_token'],
    (key, value) => secure[key] = value,
    () => transport(),
    () => databaseRoot,
    requests,
  );
  test('verified account switches restore owner-bound upload and Olm identity', () async {
    final priorEnv = currentEnv;
    currentEnv = 'local';
    addTearDown(() => currentEnv = priorEnv);
    SqliteService.setDbUnavailableForTest();
    Future<void> authenticate(String uid) async {
      final profile = {
        ...payload(),
        'uid': uid,
        'token': 'synthetic-token-$uid',
      };
      await LoginAccountHistoryService().rememberLogin(
        account: uid,
        profile: profile,
        environment: currentEnv,
        endpoint: Env().apiBaseUrl,
        storageWasUnusedAtStartup: true,
      );
      expect(await repo.loginAfter(uid, profile), isTrue);
    }

    await authenticate('1001');
    final owner = AccountLocalTaskOwner.capture();
    final cacheDir = Directory(
      '${cache.path}/attachment_uploads/${sha256.convert(utf8.encode('local:1001'))}',
    );
    await cacheDir.create(recursive: true);
    final bytes = File('${cacheDir.path}/task.source');
    await bytes.writeAsString('synthetic A bytes');
    final a = SecureUploadKeyStore();
    await a.write('same-task', {'content_key': 'A key'});
    secure['db_cipher_key_1001'] = 'A db';
    secure['olm_pickle_key'] = 'A pickle key';
    secure['olm_account_pickle'] = 'A account pickle';
    secure['olm_session_current'] = 'A session';
    secure[Keys.uploadKey] = 'A grant';
    expect(await repo.switchAccount(), isTrue);
    expect(secure.containsKey('secure_token'), isFalse);
    expect(secure.containsKey('secure_refresh_token'), isFalse);
    expect(secure.containsKey('olm_session_current'), isFalse);
    expect(secure.containsKey('olm_pickle_key'), isFalse);
    expect(secure.containsKey('olm_account_pickle'), isFalse);
    expect(secure.containsKey(Keys.uploadKey), isFalse);
    expect(secure.containsKey('db_cipher_key_1001'), isFalse);
    expect(await bytes.exists(), isFalse);
    final wrongEndpoint = AccountLocalTaskOwner(
      uid: owner.uid,
      environment: owner.environment,
      endpoint: 'https://other.invalid',
    );
    await expectLater(
      AccountSwitchRecovery.restoreAfterAuthentication(wrongEndpoint),
      throwsStateError,
    );
    await authenticate('2002');
    expect(secure.containsKey('olm_account_pickle'), isFalse);
    expect(await SecureUploadKeyStore().read('same-task'), isNull);
    await expectLater(a.read('same-task'), throwsStateError);
    expect(await bytes.exists(), isFalse);
    final b = SecureUploadKeyStore();
    await b.write('same-task', {'content_key': 'B key'});
    expect(await repo.switchAccount(), isTrue);
    await authenticate('1001');
    expect(await SecureUploadKeyStore().read('same-task'), {
      'content_key': 'A key',
    });
    expect(secure['db_cipher_key_1001'], 'A db');
    expect(secure['olm_pickle_key'], 'A pickle key');
    expect(secure['olm_account_pickle'], 'A account pickle');
    expect(secure.containsKey('olm_session_current'), isFalse);
    expect(await bytes.readAsString(), 'synthetic A bytes');
    expect(await repo.quitLogin(), isTrue);
    expect(await bytes.exists(), isFalse);
    await authenticate('1001');
    expect(await SecureUploadKeyStore().read('same-task'), isNull);
    expect(secure.containsKey('db_cipher_key_1001'), isFalse);
    expect(secure.containsKey('olm_pickle_key'), isFalse);
    expect(secure.containsKey('olm_account_pickle'), isFalse);
    expect(
      await AccountSwitchRecovery.parkedCache(cache, owner).exists(),
      isFalse,
    );
  });

  test('interrupted switch blocks stale credentials and completes before another login', () async {
    final oldEnvironment = currentEnv;
    currentEnv = 'local';
    addTearDown(() => currentEnv = oldEnvironment);
    SqliteService.setDbUnavailableForTest();
    await LoginAccountHistoryService().rememberLogin(
      account: '1001',
      profile: payload(),
      environment: currentEnv,
      endpoint: Env().apiBaseUrl,
      storageWasUnusedAtStartup: true,
    );
    expect(await repo.loginAfter('1001', payload()), isTrue);
    await SecureUploadKeyStore().write('same-task', {'content_key': 'A'});
    final entered = Completer<void>();
    final release = Completer<void>();
    beforeDelete = (key) async {
      if (key != 'secure_refresh_token') return;
      if (!entered.isCompleted) entered.complete();
      await release.future;
      throw PlatformException(code: 'synthetic-refusal');
    };
    final switching = repo.switchAccount();
    final failed = expectLater(switching, throwsA(isA<PlatformException>()));
    await entered.future;
    expect(repo.isLoggedIn, isFalse);
    expect(await repo.accessToken, isEmpty);
    expect(
      () => repo.loginAfter('B', {...payload(), 'uid': '2002'}),
      throwsA(isA<LoginAccountCleanupBusyException>()),
    );
    release.complete();
    await failed;
    expect(repo.isLoggedIn, isFalse);
    expect(repo.isAuthTransitioning, isTrue);
    beforeDelete = null;
    expect(await repo.loginAfter('B', {...payload(), 'uid': '2002'}), isTrue);
    expect(await SecureUploadKeyStore().read('same-task'), isNull);
    expect(repo.currentUid, '2002');
    expect(secure['utk_local:1001:same-task'], isNull);
  });

  test('cold start after interrupted switch never refreshes against a different endpoint', () async {
    const marker = 'account_switch_pending_v1';
    const oldEndpoint = 'https://old-account-endpoint.invalid';
    final currentEndpoint = Env().apiBaseUrl;
    expect(currentEndpoint, isNot(oldEndpoint));
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: '1001',
      marker: jsonEncode({
        'uid': '1001',
        'environment': 'local',
        'endpoint': oldEndpoint,
      }),
    });
    await StorageService.init();
    repo.clearAuthTransitionFailureForTest();
    expect(
      repo.isAuthTransitioning,
      isFalse,
      reason: 'no in-memory switch on cold start',
    );
    secure['secure_token'] = 'old-access';
    secure['secure_refresh_token'] = 'old-refresh';
    var sent = 0;
    UserApi.refreshAdapterForTest = _ResponseAdapter(() async {
      sent++;
      return ResponseBody.fromString('{}', 200);
    });
    addTearDown(() => UserApi.refreshAdapterForTest = null);
    expect(repo.isLoggedIn, isFalse);
    expect(await repo.accessToken, isEmpty);
    expect(await repo.refreshToken, isEmpty);
    expect(await UserApi.to.refreshAccessTokenApi('old-refresh'), isEmpty);
    expect(
      await UserApi.to.refreshAccessTokenApi(await repo.refreshToken),
      isEmpty,
    );
    expect(sent, 0);
  });

  test('parked cleanup verifies no-op key and manifest deletes before reporting success', () async {
    final owner = AccountLocalTaskOwner(
      uid: '1001',
      environment: 'local',
      endpoint: Env().apiBaseUrl,
    );
    final manifest = AccountSwitchRecovery.manifestKey(owner.uid);
    secure['db_cipher_key_1001'] = 'synthetic database key';
    await AccountSwitchRecovery.park(owner);
    final parkedKey = secure.keys.singleWhere(
      (key) => key.startsWith('account_switch_keys_v1:'),
    );
    final parkedDir = await AccountSwitchRecovery.parkedCache(
      cache,
      owner,
    ).create(recursive: true);

    ignoredDeleteKey = parkedKey;
    await expectLater(AccountSwitchRecovery.discard(owner), throwsStateError);
    expect(secure[manifest], owner.storageDigest);
    expect(secure[parkedKey], isNotNull);
    expect(await parkedDir.exists(), isTrue);

    ignoredDeleteKey = manifest;
    await expectLater(AccountSwitchRecovery.discard(owner), throwsStateError);
    expect(secure[manifest], owner.storageDigest);
    expect(secure[parkedKey], isNull);
    expect(await parkedDir.exists(), isFalse);

    ignoredDeleteKey = null;
    await AccountSwitchRecovery.discard(owner);
    expect(await AccountSwitchRecovery.hasParkedAccount(owner), isFalse);
  });

  for (final failManifest in [false, true]) {
    test(
      'incomplete restore keeps the intent until retry (manifest: $failManifest)',
      () async {
        final priorEnv = currentEnv;
        currentEnv = 'local';
        addTearDown(() => currentEnv = priorEnv);
        SqliteService.setDbUnavailableForTest();
        await LoginAccountHistoryService().rememberLogin(
          account: '1001',
          profile: payload(),
          environment: currentEnv,
          endpoint: Env().apiBaseUrl,
          storageWasUnusedAtStartup: true,
        );
        expect(await repo.loginAfter('1001', payload()), isTrue);
        final owner = AccountLocalTaskOwner.capture();
        await SecureUploadKeyStore().write('retry-task', {'content_key': 'A'});
        final active = Directory(
          '${cache.path}/attachment_uploads/${sha256.convert(utf8.encode('local:1001'))}',
        );
        await active.create(recursive: true);
        final bytes = await File('${active.path}/retry.source')
            .writeAsString('synthetic upload bytes');
        expect(await repo.switchAccount(), isTrue);
        final parked = AccountSwitchRecovery.parkedCache(cache, owner);
        expect(await parked.exists(), isTrue);
        ignoredDeleteKey = failManifest
            ? AccountSwitchRecovery.manifestKey(owner.uid)
            : secure.keys.singleWhere(
                (key) =>
                    key.startsWith('account_switch_keys_v1:') &&
                    key.endsWith('retry-task'),
              );

        await expectLater(repo.loginAfter('1001', payload()), throwsStateError);
        expect(repo.isLoggedIn, isFalse);
        expect(await repo.accessToken, isEmpty);
        expect(await AccountSwitchRecovery.hasParkedAccount(owner), isTrue);

        ignoredDeleteKey = null;
        expect(await repo.loginAfter('1001', payload()), isTrue);
        expect(await bytes.readAsString(), 'synthetic upload bytes');
        expect(await SecureUploadKeyStore().read('retry-task'), {
          'content_key': 'A',
        });
        expect(await AccountSwitchRecovery.hasParkedAccount(owner), isFalse);
        expect(await parked.exists(), isFalse);
        expect(
          secure.keys.where((key) => key.startsWith('account_switch_keys_v1:')),
          isEmpty,
        );
      },
    );
  }

  for (final key in ['secure_token', 'secure_refresh_token']) {
    test(
      'failed stale read of $key cannot flag a newly logged in session',
      () async {
        expect(await repo.loginAfter('A', payload()), isTrue);
        final entered = Completer<void>();
        final released = Completer<void>();
        beforeRead = (readKey) async {
          if (readKey != key || entered.isCompleted) return;
          entered.complete();
          await released.future;
          throw PlatformException(code: 'synthetic-failed-read');
        };
        final oldRead = key == 'secure_token'
            ? repo.accessToken
            : repo.refreshToken;
        await entered.future;
        expect(
          await repo.loginAfter('B', {...payload(), 'uid': '2002'}),
          isTrue,
        );
        released.complete();
        expect(await oldRead, isEmpty);
        expect(repo.currentUid, '2002');
        expect(repo.hasTokenDecryptionFailure, isFalse);
      },
    );
  }

  test(
    'upload secret write and logout purge serialize without late recreation',
    () async {
      await StorageService.to.setString(Keys.currentUid, '1001');
      secure['utk_legacy-task'] = 'legacy-material';
      final store = SecureUploadKeyStore();
      await store.write('namespace-probe', {
        'content_key': 'probe-key',
        'base_nonce': 'probe-nonce',
      });
      expect(
        secure['utk_${Uri.encodeComponent(currentEnv)}:1001:namespace-probe'],
        isNotNull,
      );
      expect(secure.containsKey('utk_namespace-probe'), isFalse);
      final entered = Completer<void>();
      final release = Completer<void>();
      var writes = 0;
      beforeWrite = () async {
        writes++;
        entered.complete();
        await release.future;
      };
      final writing = store.write('task-uuid', {
        'content_key': 'key',
        'base_nonce': 'nonce',
      });
      final rejected = expectLater(writing, throwsStateError);
      await entered.future;
      final logout = repo.quitLogin();
      expect(
        secure.containsKey(
          'utk_${Uri.encodeComponent(currentEnv)}:1001:task-uuid',
        ),
        isFalse,
      );
      release.complete();
      await rejected;
      await logout.timeout(const Duration(seconds: 10));
      expect(writes, 1);
      expect(secure.keys.where((k) => k.startsWith('utk_')), isEmpty);
      await expectLater(
        store.write('late-task', {'content_key': 'late'}),
        throwsStateError,
      );
      expect(writes, 1, reason: 'old epoch cannot write after purge');
      expect(secure.keys.where((k) => k.startsWith('utk_')), isEmpty);
    },
  );

  test(
    'UID remains unpublished while token persistence is pending/fails',
    () async {
      final entered = Completer<void>();
      final release = Completer<void>();
      beforeWrite = () async {
        if (!entered.isCompleted) entered.complete();
        await release.future;
        throw PlatformException(code: 'synthetic-write-failure');
      };
      final login = repo.loginAfter('synthetic', payload());
      final failure = expectLater(login, throwsA(isA<PlatformException>()));
      await entered.future;
      expect(repo.currentUid, isEmpty);
      expect(repo.isLoggedIn, isFalse);
      release.complete();
      await failure;
      expect(repo.currentUid, isEmpty);
    },
  );
  test(
    'stale logout and refresh cannot touch a newer session generation',
    () async {
      final old = repo.sessionGeneration;
      beforeWrite = () async =>
          throw PlatformException(code: 'synthetic-failure');
      await expectLater(
        repo.loginAfter('synthetic', payload()),
        throwsA(isA<PlatformException>()),
      );
      await StorageService.to.setString(Keys.currentUid, '1001');
      secure['secure_token'] = 'new-session-token';
      expect(await repo.quitLogin(expectedGeneration: old), isFalse);
      expect(
        await repo.saveAccessTokenForSession(old, 'old-response-token'),
        isFalse,
      );
      expect(repo.currentUid, '1001');
      expect(secure['secure_token'], 'new-session-token');
    },
  );
  test(
    'auth expiry restores the same native account Olm and upload state',
    () async {
      final priorEnv = currentEnv;
      currentEnv = 'local';
      addTearDown(() => currentEnv = priorEnv);
      SqliteService.setDbUnavailableForTest();
      final profile = payload();
      final tokenExpiry = base64Url
          .encode(utf8.encode('{"exp":4102444800}'))
          .replaceAll('=', '');
      profile['token'] = 'e30.$tokenExpiry.signature';
      await LoginAccountHistoryService().rememberLogin(
        account: '1001',
        profile: profile,
        environment: currentEnv,
        endpoint: Env().apiBaseUrl,
        storageWasUnusedAtStartup: true,
      );
      expect(await repo.loginAfter('1001', profile), isTrue);
      final oldGeneration = repo.sessionGeneration;
      secure['olm_account_pickle'] = 'synthetic account pickle';
      secure['olm_pickle_key'] = 'synthetic pickle key';
      await SecureUploadKeyStore().write('paused', {'content_key': 'fixture'});
      transport = () async => ResponseBody.fromString(
        '{"code":401,"msg":"synthetic expired"}',
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
      var notifications = 0;
      HttpClient.onAuthExpired = () => notifications++;
      final client = HttpClient(
        options: BaseOptions(baseUrl: 'http://127.0.0.1'),
      );
      expect((await client.get('/synthetic-protected')).code, 401);
      expect(repo.isLoggedOutAfter(oldGeneration), isTrue);
      expect(secure['secure_token'], isNull);
      expect(secure['secure_refresh_token'], isNull);
      expect(secure['olm_account_pickle'], isNull);
      expect(secure['olm_pickle_key'], isNull);
      expect(notifications, 1);

      expect(await repo.loginAfter('1001', profile), isTrue);
      expect(
        await repo.requireReauthentication(expectedGeneration: oldGeneration),
        isFalse,
      );
      expect(secure['olm_account_pickle'], 'synthetic account pickle');
      expect(secure['olm_pickle_key'], 'synthetic pickle key');
      expect(await SecureUploadKeyStore().read('paused'), {
        'content_key': 'fixture',
      });
    },
  );

  test('auth expiry still notifies when secret purge needs recovery', () async {
    await StorageService.to.setString(Keys.currentUid, '1001');
    final part = base64Url
        .encode(utf8.encode('{"exp":4102444800}'))
        .replaceAll('=', '');
    secure['secure_token'] = 'e30.$part.signature';
    secure['e2ee_synthetic'] = 'synthetic-secret';
    beforeDelete = (key) async {
      if (key == 'e2ee_synthetic') {
        throw PlatformException(code: 'synthetic-purge-failure');
      }
    };
    var notifications = 0;
    HttpClient.onAuthExpired = () => notifications++;
    transport = () async => ResponseBody.fromString(
      '{"code":401,"msg":"synthetic expired"}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
    final client = HttpClient(
      options: BaseOptions(baseUrl: 'http://127.0.0.1'),
    );
    final response = await client.get('/synthetic-protected');
    expect(response.code, 401);
    expect(repo.isLoggedIn, isFalse);
    expect(secure['secure_token'], isNull);
    expect(StorageService.to.getBool(Keys.e2eePurgePending), isTrue);
    expect(notifications, 1);
    await expectLater(
      repo.loginAfter('synthetic', payload()),
      throwsA(isA<Exception>()),
    );
    expect(repo.isLoggedIn, isFalse);
  });
  test('public login 401 does not expire the existing session', () async {
    await StorageService.to.setString(Keys.currentUid, '1001');
    var notifications = 0;
    HttpClient.onAuthExpired = () => notifications++;
    HttpClient.adapterForTest = _ResponseAdapter(
      () async => ResponseBody.fromString(
        '{"code":401,"msg":"synthetic rejected","payload":{}}',
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      ),
    );
    final client = HttpClient(
      options: BaseOptions(baseUrl: 'http://127.0.0.1'),
    );
    final result = await client.post(API.login, data: {'account': 'synthetic'});
    expect(result.code, 401);
    expect(repo.currentUid, '1001');
    expect(notifications, 0);
  });
  test(
    'same UID old protected response is rejected after a new login attempt',
    () async {
      await StorageService.to.setString(Keys.currentUid, '1001');
      final part = base64Url
          .encode(utf8.encode('{"exp":4102444800}'))
          .replaceAll('=', '');
      secure['secure_token'] = 'e30.$part.signature';
      final entered = Completer<void>();
      final reply = Completer<ResponseBody>();
      var notifications = 0;
      HttpClient.onAuthExpired = () => notifications++;
      HttpClient.adapterForTest = _ResponseAdapter(() {
        entered.complete();
        return reply.future;
      });
      final client = HttpClient(
        options: BaseOptions(baseUrl: 'http://127.0.0.1'),
      );
      final oldRequest = client.get('/synthetic-protected');
      await entered.future;
      beforeWrite = () async =>
          throw PlatformException(code: 'synthetic-failure');
      await expectLater(
        repo.loginAfter('synthetic', payload()),
        throwsA(isA<PlatformException>()),
      );
      reply.complete(
        ResponseBody.fromString(
          '{"code":401,"msg":"rejected"}',
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        ),
      );
      expect((await oldRequest).code, 409);
      expect(repo.currentUid, '1001');
      expect(notifications, 0);
    },
  );
  test(
    'login credential writes wait until logout secret cleanup completes',
    () async {
      await StorageService.to.setString(Keys.currentUid, '1001');
      final deleting = Completer<void>();
      final release = Completer<void>();
      beforeDelete = (key) async {
        if (key == 'secure_token' && !deleting.isCompleted) {
          deleting.complete();
          await release.future;
        }
      };
      final logout = repo.quitLogin();
      await deleting.future;
      var loginWrites = 0;
      beforeWrite = () async {
        loginWrites++;
        throw PlatformException(code: 'synthetic-failure');
      };
      final login = repo.loginAfter('synthetic', payload());
      final failed = expectLater(login, throwsA(isA<PlatformException>()));
      await Future<void>.delayed(Duration.zero);
      expect(loginWrites, 0);
      release.complete();
      await logout;
      await failed;
      expect(loginWrites, 1);
    },
  );
  for (final token in ['', 'e30.eyJleHAiOjF9.signature']) {
    test(
      'persisted push binding cleanup does not reenter auth with ${token.isEmpty ? 'empty' : 'expired'} token',
      () async {
        deviceId = 'synthetic-device';
        await StorageService.to.setString(Keys.currentUid, '1001');
        await StorageService.to.setString(
          Keys.pushRegisteredDeviceId,
          deviceId,
        );
        secure['secure_token'] = token;
        secure['secure_refresh_token'] = 'synthetic-refresh';
        expect(PushNotificationService.instance.hasServerBinding(), isTrue);
        transport = () async => ResponseBody.fromString(
          '{"code":401,"msg":"synthetic expired"}',
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
        final completed = await repo.quitLogin().timeout(
          const Duration(seconds: 5),
        );
        expect(completed, isTrue);
        expect(repo.currentUid, isEmpty);
        expect(requests, [API.pushUnregister]);
        expect(secure['secure_token'], isNull);
        expect(secure['secure_refresh_token'], isNull);
        await StorageService.to.remove(Keys.pushRegisteredDeviceId);
        deviceId = '';
      },
    );
  }
  testWidgets('socket expiry waits for logout before navigating', (
    tester,
  ) async {
    final router = GoRouter(
      navigatorKey: navigatorKey,
      initialLocation: '/safe',
      routes: [
        GoRoute(path: '/safe', builder: (_, state) => const Text('safe')),
        GoRoute(path: '/sign_in', builder: (_, state) => const Text('signin')),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    expect(find.text('safe'), findsOneWidget);
    expect(tester.binding.hasScheduledFrame, isFalse);
    await StorageService.to.setString(Keys.currentUid, '1001');
    late Completer<void> releaseCleanup;
    late Future<void> expiry;
    await tester.runAsync(() async {
      // 清理使用真实 I/O；屏障也在同一 async zone 中创建与等待。
      final deleting = Completer<void>();
      releaseCleanup = Completer<void>();
      beforeDelete = (key) async {
        if (key == 'secure_token' && !deleting.isCompleted) {
          deleting.complete();
          await releaseCleanup.future;
        }
      };
      expiry = quitLoginAndNavigateToSignIn(source: 'synthetic-socket');
      await deleting.future;
    });
    try {
      await tester.pumpAndSettle();
      expect(repo.isClearingSession, isTrue);
      expect(repo.currentUid, isEmpty);
      expect(find.text('safe'), findsOneWidget);
      expect(find.text('signin'), findsNothing);
    } finally {
      await tester.runAsync(() async {
        releaseCleanup.complete();
        await expiry;
      });
    }
    await tester.pumpAndSettle();
    expect(repo.isClearingSession, isFalse);
    expect(repo.currentUid, isEmpty);
    expect(find.text('signin'), findsOneWidget);
    // 导航已断言完成；排空既有防重入计时器，避免影响下一条会话用例。
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets(
    'queued expired navigation cannot override a newer login generation',
    (tester) async {
      final router = GoRouter(
        navigatorKey: navigatorKey,
        initialLocation: '/safe',
        routes: [
          GoRoute(path: '/safe', builder: (_, state) => const Text('safe')),
          GoRoute(
            path: '/sign_in',
            builder: (_, state) => const Text('signin'),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();
      navigateToSignIn(source: 'synthetic-old-session');
      expect(tester.binding.hasScheduledFrame, isTrue);
      beforeWrite = () async =>
          throw PlatformException(code: 'synthetic-failure');
      await tester.runAsync(() async {
        await expectLater(
          repo.loginAfter('synthetic', payload()),
          throwsA(isA<PlatformException>()),
        );
      });
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('safe'), findsOneWidget);
      expect(find.text('signin'), findsNothing);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );
}
