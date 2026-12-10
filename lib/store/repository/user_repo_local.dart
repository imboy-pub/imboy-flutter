import 'package:imboy/service/web_writer_gate.dart';
import 'package:imboy/app_core/feature_flags/runtime_feature_recovery.dart';

import 'dart:async';

import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/config/init.dart' show currentEnv;

import 'package:flutter/foundation.dart';

import 'package:imboy/config/const.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/modules/organization/public.dart'
    show CurrentOrganizationStore, OrganizationCache;
import 'package:imboy/service/e2ee/e2ee_secret_inventory.dart';
import 'package:imboy/service/account_local_data_service.dart';
import 'package:imboy/service/account_switch_recovery.dart';
import 'package:imboy/config/native_environment_selection.dart';
import 'package:imboy/service/sqflite_init.dart' show isEncryptionSupported;
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/login_account_history_service.dart';
import 'package:imboy/service/push_notification_service.dart';
import 'package:imboy/service/rsa.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/storage_secure.dart';
import 'package:imboy/component/upload/resumable_attachment_uploader.dart';
import 'package:imboy/service/asset_url_resolver.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_message_queue.dart'
    show PersistentMessageQueue;
import 'package:imboy/store/model/user_model.dart';
import 'package:imboy/service/app_logger.dart';

import 'package:imboy/service/secure_token_storage_service.dart'
    show SecureTokenStorageService;

part 'user_repo_account_switch.dart';

/// 用户本地数据仓库
/// 负责管理用户登录状态、令牌、用户信息等本地数据
///
/// 继承 [ChangeNotifier]：本地用户缓存变更（[changeInfo] / [changeSetting] /
/// [loginAfter] / [quitLogin]）后 notifyListeners，经 currentUserProvider
/// （见 user_repo_provider.dart 的桥接）驱动 UI 重建——上传头像等资料
/// 变更即时可见，无需重进页面。单例由裸 Provider 持有，无人调用 dispose。
class UserRepoLocal extends ChangeNotifier {
  // 私有构造函数，实现单例模式
  UserRepoLocal._();

  // 单例实例
  static final UserRepoLocal _instance = UserRepoLocal._();

  /// 获取单例实例
  static UserRepoLocal get to => _instance;

  int _sessionGeneration = 0;
  bool _isClearingSession = false;
  bool get isClearingSession => _isClearingSession;
  Future<void> _sessionWrites = Future<void>.value();
  final _authChanges = ChangeNotifier();
  int _pendingAuthTransitions = 0;
  bool _authTransitionFailed = false;
  bool get isAuthTransitionFailed => _authTransitionFailed;
  bool _isClearingAccountData = false;
  bool _isSwitchingEnvironment = false;
  bool get isSwitchingEnvironment => _isSwitchingEnvironment;

  // Lifecycle state only: UID/generation remain authoritative above.
  bool get isAuthTransitioning =>
      _pendingAuthTransitions > 0 || _authTransitionFailed || isClearingSession;

  @visibleForTesting
  void clearAuthTransitionFailureForTest() {
    assert(() {
      if (_pendingAuthTransitions != 0 || _isClearingSession) {
        throw StateError('Cannot clear auth failure during a transition');
      }
      _authTransitionFailed = false;
      return true;
    }());
  }

  void addAuthListener(VoidCallback listener) =>
      _authChanges.addListener(listener);
  void removeAuthListener(VoidCallback listener) =>
      _authChanges.removeListener(listener);

  void _notifySwitchIntent() => _authChanges.notifyListeners();

  void _beginAuthTransition() {
    requireWebWriter();
    _pendingAuthTransitions++;
  }

  void _endAuthTransition(bool? successful) {
    _pendingAuthTransitions--;
    if (successful != null) _authTransitionFailed = !successful;
    _authChanges.notifyListeners();
  }

  Future<bool> _finishAuthTransition(Future<bool?> Function() operation) async {
    bool? successful = false;
    try {
      successful = await operation();
      return successful ?? false;
    } finally {
      _endAuthTransition(successful);
    }
  }

  int get sessionGeneration => _sessionGeneration;
  bool isCurrentSession(int generation) => generation == _sessionGeneration;

  // Check only after awaiting quitLogin: cleanup may fail after UID removal.
  bool isLoggedOutAfter(int generation) =>
      isCurrentSession(generation + 1) && !isLoggedIn;

  Future<T> _serializeSessionWrite<T>(Future<T> Function() operation) {
    final result = _sessionWrites.then((_) {
      requireWebWriter();
      return operation();
    });
    _sessionWrites = result.then<void>(
      (_) {},
      onError: (Object error, StackTrace stack) {},
    );
    return result;
  }

  Future<bool> saveAccessTokenForSession(int generation, String token) =>
      _serializeSessionWrite(() async {
        if (!isCurrentSession(generation) ||
            !isLoggedIn ||
            _isClearingAccountData) {
          return false;
        }
        await SecureTokenStorageService.saveToken(token);
        return isCurrentSession(generation);
      });

  Future<bool> saveHistoryCheckpointForSession({
    required String uid,
    required int generation,
    required String endpoint,
    required String key,
    required int sequence,
  }) => _serializeSessionWrite(() async {
    bool isCurrent() =>
        uid.isNotEmpty &&
        currentUid == uid &&
        isCurrentSession(generation) &&
        !isAuthTransitioning &&
        Env().apiBaseUrl == endpoint;
    if (!key.startsWith(Keys.msgHistorySeqPrefix) || !isCurrent()) return false;
    await StorageService.to.persistPreference(
      () => StorageService.to.setInt(key, sequence),
    );
    return isCurrent();
  });

  static const oaLoginAttemptKey = 'oa_inbound_login_attempt';
  static const _oaLoginRevokedKey = 'oa_inbound_login_revoked';

  Future<String?> readOaLoginAttempt() async {
    if (StorageService.to.getBool(_oaLoginRevokedKey) == true) return null;
    final raw = await StorageSecureService.to.read(key: oaLoginAttemptKey);
    return StorageService.to.getBool(_oaLoginRevokedKey) == true ? null : raw;
  }

  Future<void> writeOaLoginAttemptForSession(
    int generation,
    String uid,
    String? value,
  ) => _serializeSessionWrite(() async {
    void requireSession() {
      if (!isCurrentSession(generation) ||
          isAuthTransitioning ||
          currentUid != uid) {
        throw const FormatException('OA session changed');
      }
    }

    requireSession();
    await StorageSecureService.to.write(key: oaLoginAttemptKey, value: value);
    requireSession();
    if (value != null) {
      await StorageService.to.persistPreference(
        () => StorageService.to.setBool(_oaLoginRevokedKey, false),
      );
    }
  });

  /// 通用 SSO（BE10 v0.9，FL02）入站登录 attempt：OA attempt 同款
  /// 会话门序列化写，键独立（`sso_inbound_login_attempt`）——两类登录
  /// 流互不覆盖（⑤类 OA 保留边界不沾通用 SSO 状态）。
  static const ssoLoginAttemptKey = 'sso_inbound_login_attempt';
  static const _ssoLoginRevokedKey = 'sso_inbound_login_revoked';

  Future<String?> readSsoLoginAttempt() async {
    if (StorageService.to.getBool(_ssoLoginRevokedKey) == true) return null;
    final raw = await StorageSecureService.to.read(key: ssoLoginAttemptKey);
    return StorageService.to.getBool(_ssoLoginRevokedKey) == true ? null : raw;
  }

  Future<void> writeSsoLoginAttemptForSession(
    int generation,
    String uid,
    String? value,
  ) => _serializeSessionWrite(() async {
    void requireSession() {
      if (!isCurrentSession(generation) ||
          isAuthTransitioning ||
          currentUid != uid) {
        throw const FormatException('SSO session changed');
      }
    }

    requireSession();
    await StorageSecureService.to.write(key: ssoLoginAttemptKey, value: value);
    requireSession();
    if (value != null) {
      await StorageService.to.persistPreference(
        () => StorageService.to.setBool(_ssoLoginRevokedKey, false),
      );
    }
  });

  String get currentUid => StorageService.to.getString(Keys.currentUid);

  bool get hasCurrentProfileSettings =>
      StorageService.getMap(Keys.currentUser)['setting'] is Map;

  bool get isLoggedIn {
    return currentUid.isNotEmpty && !_switchPending;
  }

  //
  UserSettingModel get setting {
    Map<String, dynamic> u = StorageService.getMap(Keys.currentUser);
    return UserSettingModel.fromJson(
      u['setting'] as Map<String, dynamic>? ?? {},
    );
  }

  Future<String> get accessToken =>
      _readSessionToken(SecureTokenStorageService.getToken);

  Future<String> get refreshToken =>
      _readSessionToken(SecureTokenStorageService.getRefreshToken);

  Future<String> _readSessionToken(Future<String> Function() read) async {
    if (currentUid.isEmpty || _switchPending) return '';
    final generation = sessionGeneration;
    try {
      final value = await read();
      return currentUid.isEmpty ||
              _switchPending ||
              !isCurrentSession(generation)
          ? ''
          : value;
    } on Object {
      if (!_switchPending &&
          isCurrentSession(generation) &&
          !isAuthTransitioning) {
        _handleTokenDecryptionFailure();
      }
      return '';
    }
  }

  /// 令牌解密失败时标记当前会话需要重新登录。
  void _handleTokenDecryptionFailure() {
    StorageService.to.setBool('token_decryption_failed', true);
  }

  /// 检查是否存在令牌解密失败标记
  bool get hasTokenDecryptionFailure {
    return StorageService.to.getBool('token_decryption_failed') ?? false;
  }

  /// 清除令牌解密失败标记
  void clearTokenDecryptionFailureFlag() {
    StorageService.to.remove('token_decryption_failed');
  }

  /// 获取当前用户信息
  ///
  /// 注意：如果用户未登录或数据无效，会抛出异常
  /// 建议使用 [currentUser] getter 来安全地获取用户信息
  ///
  /// 抛出：
  /// - [StateError] 当用户未登录或数据无效时
  UserModel get current {
    Map<String, dynamic> user = StorageService.getMap(Keys.currentUser);
    // iPrint("current user ${user.toString()}");
    if (user.isEmpty) {
      // 不再在这里执行导航，由调用方处理
      // WebSocketService.to.closeSocket(permanent: true);
      // Get.offAll(() => const LoginPage());
      throw StateError('User not logged in or user data is empty');
    }
    return UserModel.fromJson(user);
  }

  /// 安全地获取当前用户信息
  ///
  /// 如果用户未登录或数据无效，返回 null
  /// 调用方需要处理 null 情况并执行相应的导航逻辑
  UserModel? get currentUser {
    Map<String, dynamic> user = StorageService.getMap(Keys.currentUser);
    if (user.isEmpty) {
      return null;
    }
    return UserModel.fromJson(user);
  }

  String get lastLoginAccount =>
      StorageService.to.getString(Keys.lastLoginAccount);

  /// Token 验证相关常量
  static const int _minTokenLength = 10;

  /// 验证登录响应 payload 中的必需字段
  ///
  /// 验证规则：
  /// - uid 不能为空
  /// - token 不能为空且长度必须大于 10（基本的 JWT 长度检查）
  /// - refreshtoken 不能为空
  ///
  /// 抛出 [ArgumentError] 当任何必需字段无效时
  void validateLoginPayload(Map<String, dynamic> payload) {
    // 验证 user_id（兼容旧键 uid，T22/BE-17）
    _validateUid(payload['user_id'] ?? payload['uid']);

    // 验证 token
    _validateToken(payload['token']);

    // 验证 refreshtoken
    _validateRefreshToken(payload['refreshtoken']);
  }

  /// 验证 uid 字段
  void _validateUid(dynamic uid) {
    if (uid == null || uid.toString().isEmpty) {
      throw ArgumentError('登录响应缺少有效的 uid 字段');
    }
  }

  /// 验证 token 字段
  void _validateToken(dynamic token) {
    if (token == null ||
        token is! String ||
        token.trim().isEmpty ||
        token.length < _minTokenLength) {
      // 安全考虑：不在日志中记录敏感 token 值
      throw ArgumentError(
        '登录响应包含无效的 token 字段: token 不能为空且长度必须大于 $_minTokenLength',
      );
    }
  }

  /// 验证 refreshtoken 字段
  void _validateRefreshToken(dynamic refreshToken) {
    if (refreshToken == null ||
        refreshToken is! String ||
        refreshToken.trim().isEmpty) {
      throw ArgumentError('登录响应包含无效的 refreshtoken 字段');
    }
  }

  bool _canUpdateProfile(String uid, int generation) =>
      uid.isNotEmpty &&
      currentUid == uid &&
      isCurrentSession(generation) &&
      !isAuthTransitioning &&
      !_isClearingAccountData;

  Future<bool> changeSetting(UserSettingModel setting) =>
      changeSettingForSession(
        setting,
        uid: currentUid,
        generation: sessionGeneration,
      );

  /// 将设置写入与登录/退出串行化，拒绝已失效账号的异步结果。
  Future<bool> changeSettingForSession(
    UserSettingModel setting, {
    required String uid,
    required int generation,
  }) {
    if (!_canUpdateProfile(uid, generation)) return Future<bool>.value(false);
    final savedSetting = setting.toMap();
    return _serializeSessionWrite(() async {
      if (!_canUpdateProfile(uid, generation)) return false;
      final user = StorageService.getMap(Keys.currentUser);
      user['setting'] = savedSetting;
      await StorageService.to.persistPreference(
        () => StorageService.setMap(Keys.currentUser, user),
      );
      notifyListeners();
      return true;
    });
  }

  Future<bool> changeInfo(
    Map<String, dynamic> payload, {
    String? expectedUid,
    int? expectedGeneration,
    String? expectedEnvironment,
    String? expectedEndpoint,
  }) {
    final uid = expectedUid ?? currentUid;
    final generation = expectedGeneration ?? sessionGeneration;
    if (expectedUid != null && payload['uid'] != expectedUid) {
      return Future<bool>.value(false);
    }
    bool current() =>
        _canUpdateProfile(uid, generation) &&
        (expectedEnvironment == null || currentEnv == expectedEnvironment) &&
        (expectedEndpoint == null || Env().apiBaseUrl == expectedEndpoint);
    if (!current()) return Future<bool>.value(false);
    final savedPayload = Map<String, dynamic>.of(payload)
      ..remove(LoginAccountHistoryService.localProfileKey);
    // 与退出和历史账号清理共用写队列，迟到的资料响应不能恢复已删除的数据。
    return _serializeSessionWrite(() async {
      if (!current()) return false;
      final localIdentity = StorageService.getMap(
        Keys.currentUser,
      )[LoginAccountHistoryService.localProfileKey];
      await StorageService.to.persistPreference(
        () => StorageService.setMap(Keys.currentUser, {
          ...savedPayload,
          LoginAccountHistoryService.localProfileKey: ?localIdentity,
        }),
      );
      if (!current()) return false;
      notifyListeners();
      return true;
    });
  }

  Future<bool> loginAfter(String account, Map<String, dynamic> payload) {
    if (_isClearingAccountData) {
      throw const LoginAccountCleanupBusyException();
    }
    validateLoginPayload(payload);
    return _queueLogin(account, Map.of(payload));
  }

  /// QR authentication has no refresh token or selectable login alias.
  /// The confirmed response must identify its owner before any session write.
  Future<bool> loginAfterQr({required String? uid, required String token}) {
    if (_isClearingAccountData) {
      throw const LoginAccountCleanupBusyException();
    }
    if (uid == null || uid.trim().isEmpty) {
      throw ArgumentError('扫码登录响应缺少有效的 uid 字段');
    }
    _validateToken(token);
    return _queueLogin('', {'uid': uid, 'token': token}, qrLogin: true);
  }

  Future<bool> _queueLogin(
    String account,
    Map<String, dynamic> payload, {
    bool qrLogin = false,
  }) {
    if (_isSwitchingEnvironment ||
        NativeEnvironmentSelection.restartRequired ||
        (!kIsWeb && NativeEnvironmentSelection.credentialCleanupPending)) {
      throw const LoginAccountCleanupBusyException();
    }
    _sessionGeneration++;
    _beginAuthTransition();
    final result = _serializeSessionWrite(
      () => _finishAuthTransition(
        () => _commitLogin(account, payload, qrLogin: qrLogin),
      ),
    );
    _authChanges.notifyListeners();
    return result.then((ok) {
      if (ok) {
        unawaited(
          SqliteService.to.db.then<void>(
            (_) {},
            onError: (Object error, StackTrace _) {
              AppLogger.error(
                '[user_repo_local] Database warmup failed (${error.runtimeType})',
              );
            },
          ),
        );
        unawaited(ResumableAttachmentUploader.recoverCurrentSession());
      }
      return ok;
    });
  }

  Future<bool> _commitLogin(
    String account,
    Map<String, dynamic> payload, {
    bool qrLogin = false,
  }) async {
    await StorageService.to.reload();
    if (_switchPending) {
      final previous = _pendingSwitchOwner();
      if (!await _finishSwitch(previous)) {
        throw StateError('Previous account switch was not completed');
      }
    }
    // E2EE-015：上次 logout 秘密清理未完成时先补救；
    // 补救仍失败则抛异常，拒绝建立新账号会话（fail-closed）。
    if (StorageService.to.getBool(Keys.e2eePurgePending) ?? false) {
      await SqliteService.to.close();
      await E2eeSecretInventory.production().purgeAll();
      await StorageService.to.remove(Keys.e2eePurgePending);
    }

    // 验证必需字段
    if (!qrLogin) validateLoginPayload(payload);
    final (loginIdentity, restoring) = await _prepareAuthenticatedOwner(
      account,
      payload,
    );
    AssetUrlResolver.instance.clear();

    AppFeatureRegistry.bindScope(
      endpoint: Env().apiBaseUrl,
      uid: (payload['user_id'] ?? payload['uid']).toString(),
    );
    RuntimeFeatureRecovery.dispose();
    await SecureTokenStorageService.saveToken(
      IMBoyHttpResponse.payloadStr(payload, 'token') ?? '',
    );
    if (qrLogin) {
      await SecureTokenStorageService.clearRefreshToken();
    } else {
      await SecureTokenStorageService.saveRefreshToken(
        IMBoyHttpResponse.payloadStr(payload, 'refreshtoken') ?? '',
      );
    }

    payload.remove('token');
    payload.remove('refreshtoken');
    payload.remove('enterprise_notices');

    // await StorageService.to.setString(Keys.currentUid, payload['uid']);
    await StorageService.to.persistPreference(
      () => StorageService.setMap(Keys.currentUser, {
        ...payload,
        LoginAccountHistoryService.localProfileKey: loginIdentity.toJson(),
      }),
    );
    await StorageService.to.persistPreference(
      () => StorageService.to.setString(
        Keys.currentUid,
        (payload['user_id'] ?? payload['uid']).toString(),
      ),
    );
    if (restoring) {
      await StorageService.to.persistPreference(
        () => StorageService.to.remove(_switchIntent),
      );
    }
    await _rememberLoginHint(account);
    unawaited(RuntimeFeatureRecovery.refreshNow());
    notifyListeners();
    // 初始化 WebSocket 链接
    // 检查WS链接状
    WebSocketService.to;

    // EPGZ-07 F4：登录成功后注册推送 token（离线推送的前提）。
    // 服务内部自守卫：未获取到 token / 网络失败时静默跳过，
    // 不阻塞登录主流程。JPush RegistrationID 由 SDK 接线后经
    // PushNotificationService.setToken(rid, providerId: 'jpush') 注入
    //（历史 JPush 集成注释见 git 历史，SDK 依赖接线归 A6 集成波次）。
    unawaited(PushNotificationService.instance.registerToken());

    return true;
  }

  /// 与 login/logout 同队列：清理必须排在所有旧会话秘密写入之后。
  Future<void> writeSessionSecret({
    required String uid,
    required int generation,
    required Future<void> Function() write,
    required Future<void> Function() discard,
  }) => _serializeSessionWrite(() async {
    bool active() =>
        uid.isNotEmpty &&
        currentUid == uid &&
        isCurrentSession(generation) &&
        !isAuthTransitioning;
    if (!active()) throw StateError('secret write session changed');
    try {
      await write();
      if (!active()) throw StateError('secret write session changed');
    } on Object {
      try {
        requireWebWriter();
        await discard();
      } on Object {
        await StorageService.to.setBool(Keys.e2eePurgePending, true);
        rethrow;
      }
      rethrow;
    }
  });

  Future<bool> quitLogin({int? expectedGeneration}) =>
      _quitLogin(expectedGeneration: expectedGeneration);

  /// Login-page cleanup shares the session write queue. A new login cannot
  /// reopen files or overwrite secrets while the confirmed account is cleared.
  Future<void> clearHistoricalAccountData(String value) {
    requireWebWriter();
    if (isLoggedIn ||
        _pendingAuthTransitions > 0 ||
        _isClearingSession ||
        _isClearingAccountData) {
      throw const LoginAccountCleanupBusyException();
    }
    final history = LoginAccountHistoryService();
    final identity = history.resolve(
      value: value,
      environment: currentEnv.isEmpty ? 'pro' : currentEnv,
      endpoint: Env().apiBaseUrl,
    );
    history.requireIndependentStorage(identity);
    // Revoke outstanding responses before queued cleanup starts. They must
    // not restore credentials or other session data after deletion completes.
    final generation = ++_sessionGeneration;
    _isClearingAccountData = true;
    _beginAuthTransition();
    final result = () async {
      AccountLocalTaskCleanup? tasks;
      try {
        tasks = AccountLocalTaskRegistry.instance.beginCleanup(
          AccountLocalTaskOwner(
            uid: identity.uid,
            environment: identity.environment,
            endpoint: identity.endpoint,
          ),
        );
        // Upload completion may still be waiting for writeSessionSecret. Drain
        // it before taking that same queue, otherwise cleanup would deadlock.
        await tasks.stopped.timeout(const Duration(seconds: 30));
        await _serializeSessionWrite(() async {
          // A preference cache may predate another instance's owner update.
          // Recheck after the task barrier and before entering any data store.
          await StorageService.to.reload();
          if (isLoggedIn || generation != _sessionGeneration) {
            throw const LoginAccountCleanupBusyException();
          }
          history.requireIndependentStorage(identity);
          await AccountLocalDataService().clear(
            uid: identity.uid,
            environment: identity.environment,
            endpoint: identity.endpoint,
            clearLastSessionData: history.ownsLastSession(identity),
          );
          await history.forget(identity);
          notifyListeners();
        });
      } finally {
        tasks?.release();
        _isClearingAccountData = false;
        // Historical-file cleanup failure does not invalidate another session.
        _endAuthTransition(null);
      }
    }();
    _authChanges.notifyListeners();
    return result;
  }

  Future<bool> _clearLogin({
    AccountLocalTaskOwner? switching,
    AccountLocalTaskOwner? environmentLogoutOwner,
    bool skipPush = false,
  }) async {
    try {
      await StorageService.to.persistPreference(
        () => StorageService.to.setBool(_oaLoginRevokedKey, true),
      );
      final logoutUid =
          (switching ?? environmentLogoutOwner)?.uid ?? currentUid;
      final logoutOwner =
          switching ??
          environmentLogoutOwner ??
          AccountLocalTaskOwner.capture(uid: logoutUid);
      AppFeatureRegistry.bindScope(endpoint: Env().apiBaseUrl, uid: '');
      RuntimeFeatureRecovery.dispose();
      iPrint("> quitLogin: Starting logout process");
      if (to.isLoggedIn) {
        iPrint("> quitLogin: User is logged in");
      } else {
        iPrint("> quitLogin: User is not logged in");
      }

      // EPGZ-07 F4：登出先注销推送 token，再清本地登录态——
      // 注销 API 需要登录态（JWT），必须在 secure token 清除前调用；
      // 未注册过时服务内静默跳过；失败不阻断登出（后端对失效 token
      // 有 deactivate_by_token 下线兜底）。
      if (!skipPush && switching == null && !_isSwitchingEnvironment) {
        await PushNotificationService.instance.unregisterToken();
      } else if (!skipPush) {
        await PushNotificationService.instance.unregisterToken(
          switchingAccessToken: _switchPushAccessToken(
            logoutOwner,
            sessionGeneration,
          ),
        );
      }

      iPrint("> quitLogin: Removing storage data");
      // GZAPP-04 G11：登出清理企业域内存缓存与当前企业指针（账号 scope，
      // 不影响其他账号）——残留会让换号后串见上一账号的企业上下文。
      if (logoutUid.isNotEmpty) {
        OrganizationCache.disposeAccount(logoutUid);
        CurrentOrganizationStore.disposeAccount(logoutUid);
      }
      AssetUrlResolver.instance.clear();
      if (environmentLogoutOwner != null) {
        await StorageService.to.persistPreference(
          () => StorageService.to.remove(Keys.currentUid),
        );
      } else {
        await StorageService.to.remove(Keys.currentUid);
      }
      await StorageService.to.remove(Keys.wsUrl);
      await StorageService.to.remove(Keys.uploadUrl);
      await StorageService.to.remove(Keys.uploadKey);
      await StorageService.to.remove(Keys.uploadScene);

      // BUG#119 附带发现：聊天历史回填游标（msg_history_seq_<uk3>）只写不
      // 清理。残留游标会让换号/重装（SharedPreferences 保留）后无新消息的
      // 会话持续「暂无数据」——即使服务端归档正常。登出时按前缀全量清理。
      for (final key in StorageService.to.getKeys().where(
        (k) => k.startsWith(Keys.msgHistorySeqPrefix),
      )) {
        await StorageService.to.remove(key);
      }

      // SEC02-DRAFT-QUITLOGIN-RESIDUE（属主裁决 2026-11-16 修复窗二批）：
      // 草稿文本键 draft_v2:<uid>:<type>:<peer>（含 composer 的
      // :pending 待发变体，两者共用同一 per-uid 前缀）与 draftCursor_v2
      // 游标是 per-uid 数据，登出不清会让真实草稿文本残留在
      // localStorage（runs/sec02-census-rerun-20261116 实测）。
      // 按登出 uid 的前缀精确清理，不触碰其他历史账号的同族键与
      // 设备级共享键（主题/环境等）。
      if (logoutUid.isNotEmpty) {
        final encodedUid = Uri.encodeComponent(logoutUid);
        for (final prefix in <String>[
          'draft_v2:$encodedUid:',
          'draftCursor_v2:$encodedUid:',
        ]) {
          // getKeys() 返回快照（shared_preferences 2.5.6
          // Set<String>.from(_preferenceCache.keys)），边遍历边删安全。
          for (final key in StorageService.to.getKeys().where(
            (k) => k.startsWith(prefix),
          )) {
            await StorageService.to.remove(key);
          }
        }
      }

      // DEF-LOGOUT-RELOAD-INIT-POISON（属主裁决 owner-batch4 修复窗 R6b）：
      // 登出除草稿键外，还需使两类 per-uid 残留失效，避免登出后 reload 的
      // 启动清点（AccountLocalDataService.captureInitialOwnership）被毒化：
      // 1) ws_message_queue 中属主为登出 uid 的残留帧——正常帧虽可被启动
      //    清点归因，但任何损坏帧都会被读侧视为不可归因证据而 fail-closed
      //    （InitErrorPage）；属主已登出，帧没有再投递的意义。
      // 2) app_features/app_manifest/app_manifest_etag 的 *_scoped_* 旧 uid
      //    缓存——下次 init 以 uid='' 绑定 scope 不会读到它们，但残留会在
      //    持久存储保留旧 uid 载荷（census 实证 3814B 存活）。属主解码复用
      //    AccountLocalDataService.isScopedFeatureCacheOwnedBy（与历史账号
      //    清理授权链同一口径），不会误删其他账号的 scoped 缓存。
      try {
        await PersistentMessageQueue.removeAccount(logoutUid);
      } on Object catch (error, stack) {
        // 队列残留不毒化正常形状的启动清点，清失败不阻断登出，仅记日志。
        AppLogger.error(
          '[user_repo_local] ws message queue purge failed',
          error,
          stack,
        );
      }
      for (final key in StorageService.to.getKeys().where(
        (k) => AccountLocalDataService.isScopedFeatureCacheOwnedBy(
          k,
          uid: logoutUid,
          endpoint: Env().apiBaseUrl,
        ),
      )) {
        await StorageService.to.remove(key);
      }

      // SEC02 同批：current_user 登出后残留 504B 用户资料（昵称/头像等
      // 展示性 PII）。只保留 _login_account_identity_v1 所有权证明
      // （uid/env/endpoint 标识，LoginAccountIdentity 文档注明
      // "identifiers only, no credentials"），保住
      // ownsLastSession→clearLastSessionData 历史账号清理授权链不断；
      // hasCurrentProfileSettings 消费点（run.dart:389/402、
      // web_shell_bootstrap.dart:127）均为会话内闸门，空资料时安全降级。
      final localIdentity = StorageService.getMap(
        Keys.currentUser,
      )[LoginAccountHistoryService.localProfileKey];
      await StorageService.to.persistPreference(
        () => StorageService.setMap(Keys.currentUser, {
          LoginAccountHistoryService.localProfileKey: ?localIdentity,
        }),
      );

      // Drain initialization/key acquisition before purging: a late writer must
      // not recreate a key after the inventory's final residual check.
      var databaseClosed = false;
      iPrint("> quitLogin: Closing database");
      try {
        await SqliteService.to.close();
        databaseClosed = true;
      } on Object catch (error, stack) {
        AppLogger.error(
          '[user_repo_local] database close failed',
          error,
          stack,
        );
        try {
          await StorageService.to.setBool(Keys.e2eePurgePending, true);
        } on Object catch (error, stack) {
          AppLogger.error(
            '[user_repo_local] purge marker failed',
            error,
            stack,
          );
        }
      }

      // E2EE-015：logout 必须清空全部秘密（RSA/Olm/Megolm/SQLCipher key/
      // compliance 缓存/临时备份文件）。失败置位标记，由 loginAfter 闸门补救。
      // 关闭失败保留密钥；关闭或 purge 失败仍继续 token/WS 收尾并返回失败。
      var purgeFailed = !databaseClosed;
      if (databaseClosed) {
        iPrint("> quitLogin: Purging E2EE secret inventory");
        // Parked-material discard enumerates secure storage (readAll), so it
        // must run only after the database is closed — the lifecycle contract
        // forbids secret reads while the DB is still open. Failure keeps the
        // owner retryable via the purge marker, same as a purge failure.
        if (switching == null &&
            logoutUid.isNotEmpty &&
            isEncryptionSupported) {
          try {
            await AccountSwitchRecovery.discard(logoutOwner);
          } on Object catch (error, stack) {
            AppLogger.error(
              '[user_repo_local] parked material discard failed',
              error,
              stack,
            );
            purgeFailed = true;
          }
        }
        try {
          await StorageSecureService.to.delete(key: oaLoginAttemptKey);
        } on Object catch (error, stack) {
          AppLogger.error(
            '[user_repo_local] OA proof cleanup failed',
            error,
            stack,
          );
          purgeFailed = true;
        }
        // FL08 回归补漏：通用 SSO attempt（FL02）与 OA attempt 同款登出
        // 清理——豁免登记的前提是清理责任方真实存在，缺失即残留。
        try {
          await StorageSecureService.to.delete(key: ssoLoginAttemptKey);
        } on Object catch (error, stack) {
          AppLogger.error(
            '[user_repo_local] SSO proof cleanup failed',
            error,
            stack,
          );
          purgeFailed = true;
        }
        try {
          await E2eeSecretInventory.production(owner: logoutOwner).purgeAll();
          await StorageService.to.remove(Keys.e2eePurgePending);
          iPrint("> quitLogin: E2EE secrets purged");
        } on Object catch (e, s) {
          AppLogger.error('[user_repo_local] e2ee secret purge failed', e, s);
          await StorageService.to.setBool(Keys.e2eePurgePending, true);
          purgeFailed = true;
        }
      }

      iPrint("> quitLogin: Clearing secure tokens");
      try {
        await SecureTokenStorageService.clear();
        iPrint("> quitLogin: Secure tokens cleared successfully");
      } on Object {
        // FlutterKeychain 不支持 macos
      }

      // SEC-02（属主裁决 2026-11-16「以清除为准」）：Web 登录加密 RSA 密钥
      // 材料随登出清除（原实测保留与 rsa.dart 注释矛盾）。失败置位
      // purgeFailed，由既有登出闸门兜底；非 Web 为 no-op。
      try {
        await RSAService.clearWebKeysForLogout();
        iPrint("> quitLogin: Web RSA login keys cleared");
      } on Object catch (error, stack) {
        AppLogger.error(
          '[user_repo_local] web rsa key clear failed',
          error,
          stack,
        );
        purgeFailed = true;
      }

      iPrint("> quitLogin: Closing WebSocket");
      await WebSocketService.to.closeSocket(permanent: true);
      // 关闭或 purge 失败不算完整登出；已尝试 token/WS 收尾，不删除 DB 文件。
      if (purgeFailed) return false;
      if (switching == null && logoutUid.isNotEmpty) {
        iPrint("> quitLogin: Removing database for uid=$logoutUid");
        await SqliteService.to.deleteDatabaseForUid(
          logoutUid,
          environment: environmentLogoutOwner?.environment,
        );
      }
      iPrint("> quitLogin: Logout process completed successfully");
      notifyListeners();
      return true;
    } on Object {
      return false;
    }
  }
}
