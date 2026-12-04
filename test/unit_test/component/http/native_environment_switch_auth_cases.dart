part of 'auth_session_race_test.dart';

void _registerEnvironmentSwitchAuthTests(
  UserRepoLocal repo,
  Map<String, dynamic> Function() payload,
  void Function(String? key) ignoreDelete,
  void Function(Future<void> Function(String?) callback) beforeDelete,
  String? Function() readAccessToken,
  void Function(String key, String value) seedSecure,
  Future<ResponseBody> Function() transport,
  Directory Function() databaseRoot,
  List<String> requests,
) {
  test(
    'native request without a UID discards stored and supplied credentials',
    () async {
      seedSecure('secure_token', 'stale-access-token');
      seedSecure('secure_refresh_token', 'stale-refresh-token');
      var sent = false;
      HttpClient.adapterForTest = _ResponseAdapter(
        transport,
        onRequest: (options) {
          sent = true;
          expect(options.headers.containsKey(Keys.tokenKey), isFalse);
          expect(options.headers.containsKey(Keys.refreshTokenKey), isFalse);
        },
      );
      final response =
          await HttpClient(conf: HttpConfig(interceptors: [IMBoyInterceptor()]))
              .get(
                '/api/v1/user/me',
                options: Options(
                  headers: {
                    Keys.tokenKey.toUpperCase(): 'stale-explicit-token',
                    Keys.refreshTokenKey: 'stale-explicit-refresh',
                  },
                ),
              );
      expect(response.ok, isTrue);
      expect(sent, isTrue);
    },
  );
  for (final recovery in ['none', 'same process', 'cold start']) {
    final ignore = recovery != 'none';
    test(
      'environment switch requires verified token deletion ($recovery)',
      () async {
        final priorEnv = currentEnv;
        currentEnv = 'local';
        final storage = StorageService.to;
        await storage.setString('env', 'local');
        SqliteService.setDbUnavailableForTest();
        addTearDown(() async {
          ignoreDelete(null);
          if (NativeEnvironmentSelection.credentialCleanupPending) {
            await repo.replayNativeEnvironmentLogout();
          }
          await NativeEnvironmentSelection.apply(
            buildEnvironment: 'local',
            native: true,
            clearConfiguration: (_, _) async {},
          );
          currentEnv = priorEnv;
        });

        expect(await repo.loginAfter('1001', payload()), isTrue);
        if (ignore) {
          ignoreDelete('secure_token');
        } else {
          final priorDevice = deviceId;
          deviceId = 'synthetic-switch-device';
          addTearDown(() => deviceId = priorDevice);
          await storage.setString(Keys.pushRegisteredDeviceId, deviceId);
          HttpClient.adapterForTest = _ResponseAdapter(
            transport,
            onRequest: (options) {
              requests.add(options.path);
              expect(options.path, API.pushUnregister);
              expect(options.headers[Keys.tokenKey], payload()['token']);
              expect(
                options.headers.containsKey(Keys.refreshTokenKey),
                isFalse,
              );
              expect(options.followRedirects, isFalse);
            },
          );
        }
        var concurrentLoginBlocked = false;
        beforeDelete((key) async {
          if (key != 'secure_token' || concurrentLoginBlocked) return;
          expect(
            () => repo.loginAfter('2002', {...payload(), 'uid': '2002'}),
            throwsA(isA<LoginAccountCleanupBusyException>()),
          );
          concurrentLoginBlocked = true;
          expect((await HttpClient().post(API.login)).code, 409);
          final production = HttpClient(
            conf: HttpConfig(
              baseUrl: Env().apiBaseUrl,
              interceptors: [IMBoyInterceptor()],
            ),
          );
          await expectLater(
            production.dio.get<dynamic>('/api/v1/app/manifest'),
            throwsA(
              isA<DioException>().having(
                (error) => error.type,
                'type',
                DioExceptionType.cancel,
              ),
            ),
          );
        });
        expect(await repo.switchNativeEnvironment('dev'), !ignore);
        expect(concurrentLoginBlocked, isTrue);
        expect(storage.getString('env'), 'local');
        expect(NativeEnvironmentSelection.restartRequired, !ignore);
        if (ignore) {
          expect(readAccessToken(), isNotNull);
          expect(NativeEnvironmentSelection.credentialCleanupPending, isTrue);
          expect((await HttpClient().post(API.login)).code, 409);
          expect(requests, isEmpty);
          ignoreDelete(null);
          if (recovery == 'cold start') {
            await storage.reload();
            repo.clearAuthTransitionFailureForTest();
            expect(NativeEnvironmentSelection.credentialCleanupPending, isTrue);
            expect(await repo.replayNativeEnvironmentLogout(), isTrue);
            expect(
              NativeEnvironmentSelection.credentialCleanupPending,
              isFalse,
            );
            expect(readAccessToken(), isNull);
            expect(storage.getString('env'), 'local');
            return;
          }
          expect(await repo.switchNativeEnvironment('dev'), isTrue);
          expect(NativeEnvironmentSelection.credentialCleanupPending, isFalse);
        }

        expect(readAccessToken(), isNull);
        expect(
          () => repo.loginAfter('2002', {...payload(), 'uid': '2002'}),
          throwsA(isA<LoginAccountCleanupBusyException>()),
        );
        expect((await HttpClient().post(API.login)).code, 409);
        expect(requests, ignore ? isEmpty : [API.pushUnregister]);

        expect(
          await NativeEnvironmentSelection.apply(
            buildEnvironment: 'local',
            native: true,
            clearConfiguration: (previous, next) async {
              expect((previous, next), ('local', 'dev'));
              expect(storage.getString('env'), 'local');
              expect(repo.currentUid, isEmpty);
            },
          ),
          'dev',
        );
        expect(NativeEnvironmentSelection.restartRequired, isFalse);
      },
    );
  }
  test('cold start completes the original account cleanup before removing its receipt', () async {
    final priorEnv = currentEnv;
    currentEnv = 'local';
    final storage = StorageService.to;
    await storage.setString('env', 'local');
    SqliteService.setDbUnavailableForTest();
    var cleanupBlocked = true;
    const oldKey = 'db_cipher_key_1001';
    const parkedKey = 'account_switch_keys_v1:other';
    addTearDown(() async {
      cleanupBlocked = false;
      if (NativeEnvironmentSelection.credentialCleanupPending) {
        await repo.replayNativeEnvironmentLogout();
      }
      await NativeEnvironmentSelection.apply(
        buildEnvironment: 'local',
        native: true,
        clearConfiguration: (_, _) async {},
      );
      currentEnv = priorEnv;
    });
    expect(await repo.loginAfter('1001', payload()), isTrue);

    final oldDatabase = await File('${databaseRoot().path}/local_1001.db')
        .writeAsString('original account database');
    final otherDatabase = await File('${databaseRoot().path}/local_2002.db')
        .writeAsString('unrelated database');
    seedSecure(oldKey, 'synthetic old account cipher');
    seedSecure(parkedKey, 'synthetic parked account material');
    beforeDelete((key) async {
      expect(key, isNot(parkedKey));
      if (cleanupBlocked && key == oldKey) {
        throw PlatformException(code: 'synthetic-owner-cleanup-failure');
      }
    });
    expect(await repo.switchNativeEnvironment('dev'), isFalse);
    expect(repo.currentUid, isEmpty);
    expect(NativeEnvironmentSelection.logoutCompleted, isFalse);
    final owner = NativeEnvironmentSelection.logoutOwner;
    expect(owner.uid, '1001');
    expect(owner.environment, 'local');
    expect(owner.endpoint, Env().apiBaseUrl);

    // Reload the durable receipt and drop the in-memory failure state.
    await storage.reload();
    repo.clearAuthTransitionFailureForTest();
    currentEnv = 'dev';
    expect(await repo.replayNativeEnvironmentLogout(), isFalse);
    currentEnv = 'local';
    expect(await repo.replayNativeEnvironmentLogout(), isFalse);
    expect(NativeEnvironmentSelection.credentialCleanupPending, isTrue);
    expect(await oldDatabase.exists(), isTrue);

    cleanupBlocked = false;
    expect(await repo.replayNativeEnvironmentLogout(), isTrue);
    expect(NativeEnvironmentSelection.credentialCleanupPending, isFalse);
    expect(await oldDatabase.exists(), isFalse);
    expect(await otherDatabase.readAsString(), 'unrelated database');
    expect(storage.getString('env'), 'local');
    expect(requests, isEmpty);
    expect(
      await NativeEnvironmentSelection.apply(
        buildEnvironment: 'local',
        native: true,
        clearConfiguration: (_, _) async => fail('uncompleted target applied'),
      ),
      'local',
    );
  });
  test('queued native refresh never reaches the adapter after an environment switch', () async {
    final priorEnv = currentEnv;
    currentEnv = 'local';
    await StorageService.to.setString('env', 'local');
    SqliteService.setDbUnavailableForTest();
    final entered = Completer<void>();
    final release = Completer<void>();
    addTearDown(() async {
      if (!release.isCompleted) release.complete();
      UserApi.refreshInterceptorForTest = null;
      UserApi.refreshAdapterForTest = null;
      await NativeEnvironmentSelection.apply(
        buildEnvironment: 'local',
        native: true,
        clearConfiguration: (_, _) async {},
      );
      currentEnv = priorEnv;
    });
    expect(await repo.loginAfter('1001', payload()), isTrue);
    var adapterCalls = 0;
    UserApi.refreshAdapterForTest = _ResponseAdapter(
      transport,
      onRequest: (_) => adapterCalls++,
    );
    UserApi.refreshInterceptorForTest = InterceptorsWrapper(
      onRequest: (options, handler) async {
        entered.complete();
        await release.future;
        handler.next(options);
      },
    );

    final refresh = UserApi.to.refreshAccessTokenApi('synthetic-refresh');
    await entered.future.timeout(const Duration(seconds: 2));
    expect(await repo.switchNativeEnvironment('dev'), isTrue);
    expect(adapterCalls, 0);
    release.complete();
    expect(await refresh, isEmpty);
    expect(adapterCalls, 0);
  });
  test('native shared adapter rejects raw and guarded requests after interceptor approval', () async {
    final priorEnv = currentEnv;
    currentEnv = 'local';
    await StorageService.to.setString('env', 'local');
    SqliteService.setDbUnavailableForTest();
    final bothEntered = Completer<void>();
    final release = Completer<void>();
    addTearDown(() async {
      if (!release.isCompleted) release.complete();
      await NativeEnvironmentSelection.apply(
        buildEnvironment: 'local',
        native: true,
        clearConfiguration: (_, _) async {},
      );
      currentEnv = priorEnv;
    });
    expect(await repo.loginAfter('1001', payload()), isTrue);
    final client = HttpClient(
      conf: HttpConfig(
        baseUrl: Env().apiBaseUrl,
        interceptors: [IMBoyInterceptor()],
      ),
    );
    var entered = 0;
    // This interceptor deliberately runs after the built-in request guards.
    client.dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (++entered == 2) bothEntered.complete();
          await release.future;
          handler.next(options);
        },
      ),
    );
    final guarded = client.get('/api/v1/user/me');
    final raw = expectLater(
      client.dio.get<dynamic>('/api/v1/app/manifest'),
      throwsA(
        isA<DioException>().having(
          (error) => error.type,
          'type',
          DioExceptionType.cancel,
        ),
      ),
    );
    await bothEntered.future.timeout(const Duration(seconds: 2));
    expect(await repo.switchNativeEnvironment('dev'), isTrue);
    release.complete();
    expect((await guarded).code, 409);
    await raw;
    expect(requests, isEmpty);
  });
}
