import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'account_local_task_registry.dart';
import 'olm_session_service.dart'
    show olmAccountPickleStorageKey, olmIdentityStorageKeys;
import 'storage_secure.dart';

/// Native account switching parks only the SQLCipher opening key, upload
/// material, the owner's upload directory and the Olm device identity.
/// Authentication tokens and peer ratchets never enter it.
/// The manifest address protects the UID-only legacy database namespace across
/// deployments; only the same authenticated endpoint can unpark that UID.
class AccountSwitchRecovery {
  static String _hash(String value) =>
      sha256.convert(utf8.encode(value)).toString();

  static String manifestKey(String uid) => 'account_switch_v1:${_hash(uid)}';
  static String _prefix(AccountLocalTaskOwner owner) =>
      'account_switch_keys_v1:${owner.storageDigest}:';
  static bool ownsParkedSecret(AccountLocalTaskOwner owner, String key) =>
      key.startsWith(_prefix(owner)) || key == manifestKey(owner.uid);

  static bool ownsActiveSecret(AccountLocalTaskOwner owner, String key) =>
      key == 'db_cipher_key_${owner.uid}' ||
      olmIdentityStorageKeys.contains(key) ||
      key.startsWith(
        'utk_${Uri.encodeComponent(owner.environment)}:${Uri.encodeComponent(owner.uid)}:',
      );

  static void _requireCompleteOlmIdentity(Set<String> keys) {
    final present = keys.intersection(olmIdentityStorageKeys);
    if (present.isNotEmpty && present.length != olmIdentityStorageKeys.length) {
      throw StateError('Incomplete Olm identity for account recovery');
    }
  }

  static Directory parkedCache(Directory root, AccountLocalTaskOwner owner) =>
      Directory(
        p.join(root.path, 'account_switch_uploads', owner.storageDigest),
      );

  /// 持久 outbox 的停放目录（与旧缓存停放目录并列，避免路径冲突）。
  static Directory parkedOutbox(Directory root, AccountLocalTaskOwner owner) =>
      Directory(
        p.join(root.path, 'account_switch_outbox', owner.storageDigest),
      );

  static Directory _activeCache(Directory root, AccountLocalTaskOwner owner) =>
      Directory(
        p.join(
          root.path,
          'attachment_uploads',
          _hash('${owner.environment}:${owner.uid}'),
        ),
      );

  static Directory activeOutbox(Directory root, AccountLocalTaskOwner owner) =>
      Directory(
        p.join(
          root.path,
          'attachment_outbox',
          _hash('${owner.environment}:${owner.uid}'),
        ),
      );

  static Future<void> _move(Directory from, Directory to) async {
    final source = await FileSystemEntity.type(from.path, followLinks: false);
    if (source == FileSystemEntityType.notFound) return;
    if (source != FileSystemEntityType.directory ||
        await FileSystemEntity.type(to.path, followLinks: false) !=
            FileSystemEntityType.notFound) {
      throw StateError('Upload recovery directory ownership conflict');
    }
    await to.parent.create(recursive: true);
    await from.rename(to.path);
  }

  static Future<void> _store(String key, String value) async {
    final storage = StorageSecureService.to;
    final existing = await storage.read(key: key);
    if (existing == value) return;
    if (existing != null) {
      throw StateError('Account recovery material conflict');
    }
    await storage.write(key: key, value: value);
    if (await storage.read(key: key) != value) {
      throw StateError('Account recovery material was not saved');
    }
  }

  static Future<void> park(AccountLocalTaskOwner owner) async {
    final storage = StorageSecureService.to;
    final saved = await storage.read(key: manifestKey(owner.uid));
    if (saved != null && saved != owner.storageDigest) {
      throw StateError('Account recovery deployment changed');
    }
    final prefix = _prefix(owner);
    await storage.writeE2eeKeys(storage.e2eeKeyGeneration, () async {
      final active = await storage.readAll();
      final retainedOlm = olmIdentityStorageKeys
          .where(
            (key) =>
                active.containsKey(key) || active.containsKey('$prefix$key'),
          )
          .toSet();
      // The standalone pickle key may remain after a first identity write
      // failed. It represents no registered identity and is purged as usual.
      final hasAccount = retainedOlm.contains(olmAccountPickleStorageKey);
      if (hasAccount) _requireCompleteOlmIdentity(retainedOlm);
      for (final entry in active.entries) {
        if (ownsActiveSecret(owner, entry.key) &&
            (hasAccount || !olmIdentityStorageKeys.contains(entry.key))) {
          await _store('$prefix${entry.key}', entry.value);
        }
      }
    });
    // The active originals survive until logout's verified purge. Retrying the
    // exact interrupted park is safe, including after the directory rename.
    await _store(manifestKey(owner.uid), owner.storageDigest);
    final cache = await getApplicationCacheDirectory();
    await _move(_activeCache(cache, owner), parkedCache(cache, owner));
    final support = await _supportOrNull();
    if (support != null) {
      await _move(activeOutbox(support, owner), parkedOutbox(cache, owner));
    }
  }

  static Future<Directory?> _supportOrNull() async {
    try {
      return await getApplicationSupportDirectory();
    } on Object {
      return null;
    }
  }

  static Future<void> _deleteAndVerify(String key) async {
    final storage = StorageSecureService.to;
    await storage.delete(key: key);
    if (await storage.read(key: key) != null) {
      throw StateError('Account recovery material was not deleted');
    }
  }

  /// Stale parked material from another deployment (same uid, different
  /// environment/endpoint digest) can neither be restored nor block logout:
  /// purgeAll no longer clears the marker (DF-01 exemption), so leaving it
  /// behind would brick every subsequent login. The marker's value IS the
  /// digest it was parked under, so the stale bucket can be dropped
  /// precisely under its own digest.
  static Future<void> discardStaleDeployment(
    AccountLocalTaskOwner owner,
  ) async {
    final storage = StorageSecureService.to;
    final markerKey = manifestKey(owner.uid);
    final marker = await storage.read(key: markerKey);
    if (marker == null || marker == owner.storageDigest) return;
    final stalePrefix = 'account_switch_keys_v1:$marker:';
    for (final key
        in (await storage.readAll()).keys
            .where((key) => key.startsWith(stalePrefix))
            .toList()) {
      await _deleteAndVerify(key);
    }
    await _deleteAndVerify(markerKey);
  }

  static Future<void> discard(AccountLocalTaskOwner owner) async {
    final storage = StorageSecureService.to;
    final markerKey = manifestKey(owner.uid);
    final marker = await storage.read(key: markerKey);
    if (marker != null && marker != owner.storageDigest) {
      await discardStaleDeployment(owner);
      return;
    }
    for (final key in (await storage.readAll()).keys.where(
      (key) => key.startsWith(_prefix(owner)),
    )) {
      await _deleteAndVerify(key);
    }
    final cache = parkedCache(await getApplicationCacheDirectory(), owner);
    final type = await FileSystemEntity.type(cache.path, followLinks: false);
    if (type != FileSystemEntityType.notFound) {
      if (type != FileSystemEntityType.directory) {
        throw StateError('Upload recovery directory ownership conflict');
      }
      await cache.delete(recursive: true);
      if (await FileSystemEntity.type(cache.path, followLinks: false) !=
          FileSystemEntityType.notFound) {
        throw StateError('Upload recovery directory was not deleted');
      }
    }
    final parkedOutboxDir = parkedOutbox(
      await getApplicationCacheDirectory(),
      owner,
    );
    final outboxType = await FileSystemEntity.type(
      parkedOutboxDir.path,
      followLinks: false,
    );
    if (outboxType != FileSystemEntityType.notFound) {
      if (outboxType != FileSystemEntityType.directory) {
        throw StateError('Upload recovery directory ownership conflict');
      }
      await parkedOutboxDir.delete(recursive: true);
      if (await FileSystemEntity.type(
            parkedOutboxDir.path,
            followLinks: false,
          ) !=
          FileSystemEntityType.notFound) {
        throw StateError('Upload recovery directory was not deleted');
      }
    }
    if (marker != null) {
      await _deleteAndVerify(markerKey);
    }
  }

  static Future<bool> hasParkedAccount(AccountLocalTaskOwner owner) async {
    final marker = await StorageSecureService.to.read(
      key: manifestKey(owner.uid),
    );
    if (marker != null && marker != owner.storageDigest) {
      throw StateError('Account recovery deployment changed');
    }
    return marker != null;
  }

  static Future<void> restoreAfterAuthentication(
    AccountLocalTaskOwner owner,
  ) async {
    if (!await hasParkedAccount(owner)) return;
    final storage = StorageSecureService.to;
    final prefix = _prefix(owner);
    final available = await storage.readAll();
    final saved = available.entries
        .where((entry) => entry.key.startsWith(prefix))
        .toList();
    final savedOlm = olmIdentityStorageKeys
        .where((key) => available.containsKey('$prefix$key'))
        .toSet();
    // Restoration writes the complete pair before deleting its parked copies.
    // After interrupted deletion, already restored copies can complete it.
    _requireCompleteOlmIdentity(
      savedOlm.isEmpty
          ? savedOlm
          : savedOlm.union(
              olmIdentityStorageKeys.where(available.containsKey).toSet(),
            ),
    );
    for (final entry in saved) {
      final key = entry.key.substring(prefix.length);
      if (!ownsActiveSecret(owner, key)) {
        throw StateError('Invalid account recovery material');
      }
      await _store(key, entry.value);
    }
    final cache = await getApplicationCacheDirectory();
    await _move(parkedCache(cache, owner), _activeCache(cache, owner));
    final support = await _supportOrNull();
    if (support != null) {
      await _move(parkedOutbox(cache, owner), activeOutbox(support, owner));
    }
    // The durable switch intent remains in place until login commits. If a
    // deletion fails, the next login can re-park the active copies and retry.
    for (final entry in saved) {
      await _deleteAndVerify(entry.key);
    }
    await _deleteAndVerify(manifestKey(owner.uid));
  }
}
