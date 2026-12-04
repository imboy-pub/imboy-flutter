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
        _switchPending &&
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

  Future<bool> switchAccount() async {
    if (!isEncryptionSupported ||
        _pendingAuthTransitions > 0 ||
        _isClearingAccountData ||
        currentUid.isEmpty) {
      return false;
    }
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
      return false;
    }
    LoginAccountHistoryService().requireIndependentStorage(identity);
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
