import 'package:imboy/config/const.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/service/secure_token_storage_service.dart';
import 'package:imboy/service/storage_secure.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/account_local_task_registry.dart';

/// The requested environment is written only after the old session clears.
/// The last applied environment stays separate until configuration is cleared.
abstract final class NativeEnvironmentSelection {
  static const _selectionKey = 'native_environment_selection_v1';
  static const _appliedKey = 'env';
  static const _targets = {'local', 'dev', 'pro'};
  static bool _restartRequired = false;

  static bool get restartRequired => _restartRequired;

  static const _logoutCleanupKey = 'native_environment_logout_cleanup_v1';

  static bool get credentialCleanupPending =>
      StorageService.to.getString(_logoutCleanupKey).isNotEmpty;

  static bool get logoutCompleted =>
      StorageService.getMap(_logoutCleanupKey)['completed'] == true;

  static AccountLocalTaskOwner get logoutOwner {
    final value = StorageService.getMap(_logoutCleanupKey);
    final uid = value['uid'];
    final environment = value['environment'];
    final endpoint = value['endpoint'];
    if (uid is! String ||
        uid.isEmpty ||
        environment is! String ||
        environment.isEmpty ||
        endpoint is! String ||
        endpoint.isEmpty) {
      throw StateError('Invalid native environment logout receipt');
    }
    return AccountLocalTaskOwner(
      uid: uid,
      environment: environment,
      endpoint: endpoint,
    );
  }

  static Future<void> recordCredentialCleanup(
    AccountLocalTaskOwner owner, {
    bool completed = false,
  }) async {
    if (credentialCleanupPending && logoutOwner != owner) {
      throw StateError('Native environment logout owner changed');
    }
    await StorageService.to.persistPreference(
      () => StorageService.setMap(_logoutCleanupKey, {
        'uid': owner.uid,
        'environment': owner.environment,
        'endpoint': owner.endpoint,
        'completed': completed,
      }),
    );
  }

  static Future<bool> finishCredentialCleanup(
    AccountLocalTaskOwner owner,
  ) async {
    final storage = StorageService.to;
    if (!credentialCleanupPending ||
        logoutOwner != owner ||
        !logoutCompleted ||
        storage.getString(Keys.currentUid).isNotEmpty) {
      return false;
    }
    await SecureTokenStorageService.clear();
    if ((await SecureTokenStorageService.getToken()).isNotEmpty ||
        (await SecureTokenStorageService.getRefreshToken()).isNotEmpty) {
      return false;
    }
    await StorageSecureService.to.delete(key: Keys.uploadKey);
    if (await Env.getUploadKey() != null) return false;
    await storage.persistPreference(() => storage.remove(_logoutCleanupKey));
    return true;
  }

  static bool canRequest(String current, String target) =>
      current != 'pro' && current != target && _targets.contains(target);

  static Future<bool> request({
    required String current,
    required String target,
    required Future<bool> Function() clearSession,
  }) async {
    if (!canRequest(current, target) || !await clearSession()) return false;
    final storage = StorageService.to;
    _restartRequired = true;
    try {
      await storage.persistPreference(
        () => storage.setString(_selectionKey, target),
      );
    } on Object {
      _restartRequired = false;
      rethrow;
    }
    return true;
  }

  static Future<String> apply({
    required String buildEnvironment,
    required bool native,
    required Future<void> Function(String previous, String next)
    clearConfiguration,
  }) async {
    final storage = StorageService.to;
    final saved = storage.getString(_selectionKey);
    final previous = storage.getString(_appliedKey);
    final selected =
        native && buildEnvironment != 'pro' && _targets.contains(saved);
    var next = selected ? saved : buildEnvironment;
    if (native &&
        previous != next &&
        storage.getString(Keys.currentUid).isNotEmpty) {
      if (!selected || !_targets.contains(previous)) {
        throw StateError('Previous environment login is still active');
      }
      next = previous;
      await storage.persistPreference(
        () => storage.setString(_selectionKey, next),
      );
    }
    if (previous.isNotEmpty && previous != next) {
      await clearConfiguration(previous, next);
    }
    await storage.persistPreference(() => storage.setString(_appliedKey, next));
    _restartRequired = false;
    return next;
  }
}
