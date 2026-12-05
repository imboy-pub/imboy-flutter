part of 'user_repo_local.dart';

const _switchIntent = 'account_switch_pending_v1';

extension NativeAccountSwitch on UserRepoLocal {
  bool get _switchPending =>
      StorageService.to.getString(_switchIntent).isNotEmpty;

  AccountLocalTaskOwner _pendingSwitchOwner() {
    final value = StorageService.getMap(_switchIntent);
    final uid = value['uid'];
    final env = value['environment'];
    final endpoint = value['endpoint'];
    if (uid is! String ||
        uid.isEmpty ||
        env is! String ||
        endpoint is! String) {
      throw StateError('Invalid account switch receipt');
    }
    return AccountLocalTaskOwner(
      uid: uid,
      environment: env,
      endpoint: endpoint,
    );
  }

  Future<String> Function() _switchPushAccessToken(
    AccountLocalTaskOwner owner,
    int generation,
  ) {
    bool current() =>
        (_switchPending || _isSwitchingEnvironment) &&
        isAuthTransitioning &&
        isCurrentSession(generation) &&
        owner == AccountLocalTaskOwner.capture();
    return () async {
      if (!current()) return '';
      final token = await SecureTokenStorageService.getToken();
      return current() ? token : '';
    };
  }

  Future<bool> _finishSwitch(AccountLocalTaskOwner owner) async {
    if (owner.environment != AccountLocalTaskOwner.capture().environment ||
        owner.endpoint != Env().apiBaseUrl ||
        (currentUid.isNotEmpty && currentUid != owner.uid)) {
      throw StateError('Account switch environment changed');
    }
    await SqliteService.to.close();
    await AccountSwitchRecovery.park(owner);
    if (!await _clearLogin(switching: owner)) return false;
    // A failed native token deletion must never admit another account.
    await SecureTokenStorageService.clear();
    await StorageSecureService.to.delete(key: Keys.uploadKey);
    if (await Env.getUploadKey() != null) {
      throw StateError('Previous upload credential still present');
    }
    if ((await SecureTokenStorageService.getToken()).isNotEmpty ||
        (await SecureTokenStorageService.getRefreshToken()).isNotEmpty) {
      throw StateError('Previous credentials still present');
    }
    await StorageService.to.persistPreference(
      () => StorageService.to.remove(_switchIntent),
    );
    return true;
  }

  LoginAccountIdentity? _switchableIdentity() {
    if (!isEncryptionSupported) return null;
    final owner = AccountLocalTaskOwner.capture();
    final identity = LoginAccountIdentity.fromJson(
      StorageService.getMap(
        Keys.currentUser,
      )[LoginAccountHistoryService.localProfileKey],
    );
    if (identity == null ||
        identity.uid != owner.uid ||
        identity.environment != owner.environment ||
        identity.endpoint != owner.endpoint) {
      return null;
    }
    return identity;
  }

  Future<bool> switchAccount() async {
    if (_pendingAuthTransitions > 0 ||
        _isClearingAccountData ||
        currentUid.isEmpty) {
      return false;
    }
    final identity = _switchableIdentity();
    if (identity == null) return false;
    LoginAccountHistoryService().requireIndependentStorage(identity);
    return _parkCurrentAccount(identity);
  }

  /// Revoke the active session, making local recovery material available only
  /// after the same native owner authenticates again.
  Future<bool> requireReauthentication({
    required int expectedGeneration,
  }) async {
    if (!isCurrentSession(expectedGeneration) ||
        isAuthTransitioning ||
        _isClearingAccountData ||
        _isSwitchingEnvironment ||
        !isLoggedIn) {
      return false;
    }
    final identity = kIsWeb ? null : _switchableIdentity();
    if (identity == null) {
      return quitLogin(expectedGeneration: expectedGeneration);
    }
    try {
      LoginAccountHistoryService().requireIndependentStorage(identity);
    } catch (error) {
      if (error is! LoginAccountIdentityUnavailableException &&
          error is! LoginAccountSharedDataException &&
          error is! AccountLocalDataOwnershipException) {
        rethrow;
      }
      return quitLogin(expectedGeneration: expectedGeneration);
    }
    return _parkCurrentAccount(identity);
  }

  Future<bool> _parkCurrentAccount(LoginAccountIdentity identity) async {
    final owner = AccountLocalTaskOwner.capture();
    final tasks = AccountLocalTaskRegistry.instance.beginCleanup(owner);
    _isClearingAccountData = true;
    _sessionGeneration++;
    _beginAuthTransition();
    _notifySwitchIntent();
    try {
      return await _finishAuthTransition(() async {
        await tasks.stopped.timeout(const Duration(seconds: 30));
        return _serializeSessionWrite(() async {
          await StorageService.to.persistPreference(
            () => StorageService.setMap(_switchIntent, identity.toJson()),
          );
          return _finishSwitch(owner);
        });
      });
    } finally {
      tasks.release();
      _isClearingAccountData = false;
    }
  }

  Future<bool> _quitLogin({
    int? expectedGeneration,
    AccountLocalTaskOwner? environmentLogoutOwner,
    bool skipPush = false,
    Future<bool> Function()? afterLogout,
  }) {
    if (_isClearingAccountData) return Future<bool>.value(false);
    if (expectedGeneration != null && !isCurrentSession(expectedGeneration)) {
      return Future<bool>.value(false);
    }
    // Revoke at accepted intent time, including time waiting in the write queue.
    _beginAuthTransition();
    final result = _serializeSessionWrite(
      () => _finishAuthTransition(() async {
        if (expectedGeneration != null &&
            !isCurrentSession(expectedGeneration)) {
          // Balance a now-stale intent without changing the prior failure latch.
          return null;
        }
        _sessionGeneration++;
        _isClearingSession = true;
        try {
          if (environmentLogoutOwner != null) {
            await NativeEnvironmentSelection.recordCredentialCleanup(
              environmentLogoutOwner,
            );
          }
          final cleared = await _clearLogin(
            environmentLogoutOwner: environmentLogoutOwner,
            skipPush: skipPush,
          );
          if (!cleared || afterLogout == null) return cleared;
          return await afterLogout();
        } finally {
          _isClearingSession = false;
        }
      }),
    );
    _notifySwitchIntent();
    return result;
  }

  Future<bool> switchNativeEnvironment(String target) async {
    if (!NativeEnvironmentSelection.canRequest(currentEnv, target)) {
      return false;
    }
    return _runEnvironmentLogout(target: target);
  }

  Future<bool> replayNativeEnvironmentLogout() => _runEnvironmentLogout();

  Future<bool> _runEnvironmentLogout({String? target}) async {
    final pending = NativeEnvironmentSelection.credentialCleanupPending;
    if (kIsWeb ||
        _isSwitchingEnvironment ||
        NativeEnvironmentSelection.restartRequired ||
        _pendingAuthTransitions > 0 ||
        (!pending && (currentUid.isEmpty || isAuthTransitioning))) {
      return false;
    }

    final owner = pending
        ? NativeEnvironmentSelection.logoutOwner
        : AccountLocalTaskOwner.capture();
    if (currentEnv != owner.environment ||
        owner.endpoint != Env().apiBaseUrl ||
        (currentUid.isNotEmpty && currentUid != owner.uid)) {
      return false;
    }

    final generation = sessionGeneration;
    _isSwitchingEnvironment = true;
    try {
      if (pending && NativeEnvironmentSelection.logoutCompleted) {
        return await _serializeSessionWrite(
          () => _finishEnvironmentLogout(owner, target),
        );
      }
      return await _quitLogin(
        expectedGeneration: generation,
        environmentLogoutOwner: owner,
        skipPush: target == null || currentUid.isEmpty,
        afterLogout: () async {
          if (!isLoggedOutAfter(generation)) return false;
          await NativeEnvironmentSelection.recordCredentialCleanup(
            owner,
            completed: true,
          );
          return _finishEnvironmentLogout(owner, target);
        },
      );
    } finally {
      _isSwitchingEnvironment = false;
    }
  }

  Future<bool> _finishEnvironmentLogout(
    AccountLocalTaskOwner owner,
    String? target,
  ) async {
    if (currentUid.isNotEmpty ||
        owner != AccountLocalTaskOwner.capture(uid: owner.uid) ||
        !await NativeEnvironmentSelection.finishCredentialCleanup(owner)) {
      return false;
    }
    if (target == null) {
      _authTransitionFailed = false;
      return true;
    }
    final accepted = await NativeEnvironmentSelection.request(
      current: owner.environment,
      target: target,
      clearSession: () async => true,
    );
    if (accepted) _authTransitionFailed = false;
    return accepted;
  }

  Future<(LoginAccountIdentity, bool)> _prepareAuthenticatedOwner(
    String account,
    Map<String, dynamic> payload,
  ) async {
    // Persist deletion ownership before publishing credentials/currentUid. A
    // failed history write must not introduce a partially established session.
    final loginScope = LoginAccountIdentity(
      uid: (payload['user_id'] ?? payload['uid']).toString(),
      environment: currentEnv.isEmpty ? 'pro' : currentEnv,
      endpoint: Env().apiBaseUrl,
      aliases: const <String>{},
    );
    final owner = AccountLocalTaskOwner(
      uid: loginScope.uid,
      environment: loginScope.environment,
      endpoint: loginScope.endpoint,
    );
    var restoring = false;
    if (isEncryptionSupported) {
      try {
        restoring = await AccountSwitchRecovery.hasParkedAccount(owner);
      } on StateError {
        // A stale parked deployment for this uid must never brick a fresh
        // login: drop the stale bucket and continue without restoring. The
        // cleanup is best effort — test/platform storage may refuse deletes.
        try {
          await AccountSwitchRecovery.discardStaleDeployment(owner);
        } on Object {
          AppLogger.warning(
            '[user_repo_account_switch] stale parked deployment cleanup failed',
          );
        }
      }
    }
    final loginIdentity = await LoginAccountHistoryService().rememberLogin(
      account: account,
      profile: payload,
      environment: currentEnv.isEmpty ? 'pro' : currentEnv,
      endpoint: Env().apiBaseUrl,
      storageWasUnusedAtStartup:
          AccountLocalDataService.wasStorageUnusedAtStartup(loginScope),
    );
    if (restoring) {
      // Before making any parked files/keys active, persist the owner. An
      // interrupted credential commit must re-park this owner before the next login.
      await StorageService.to.persistPreference(
        () => StorageService.setMap(_switchIntent, loginIdentity.toJson()),
      );
      await AccountSwitchRecovery.restoreAfterAuthentication(owner);
    }
    return (loginIdentity, restoring);
  }

  Future<void> _rememberLoginHint(String account) async {
    // Only a committed local session can become visible login history. Failure
    // to save this optional display state must not strand an authenticated user.
    if (account.trim().isNotEmpty) {
      try {
        final previous = LoginAccountHistoryService().readHistory(
          Keys.loginHistory,
        );
        await StorageService.to.persistPreference(
          () => StorageService.to.setList(Keys.loginHistory, [
            account,
            ...previous.where((value) => value != account),
          ]),
        );
        await StorageService.to.persistPreference(
          () => StorageService.to.setString(Keys.lastLoginAccount, account),
        );
      } on Object catch (error, stack) {
        AppLogger.error(
          '[user_repo_local] login history save failed',
          error,
          stack,
        );
      }
    }
  }
}
