import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'account_local_task_registry.dart';
import 'storage_secure.dart';

/// Native account switching parks only the SQLCipher opening key, upload
/// material and the owner's upload directory. Login secrets never enter it.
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
      key.startsWith(
        'utk_${Uri.encodeComponent(owner.environment)}:${Uri.encodeComponent(owner.uid)}:',
      );

  static Directory parkedCache(Directory root, AccountLocalTaskOwner owner) =>
      Directory(
        p.join(root.path, 'account_switch_uploads', owner.storageDigest),
      );

  static Directory _activeCache(Directory root, AccountLocalTaskOwner owner) =>
      Directory(
        p.join(
          root.path,
          'attachment_uploads',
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
    for (final entry in (await storage.readAll()).entries) {
      if (ownsActiveSecret(owner, entry.key)) {
        await _store('$prefix${entry.key}', entry.value);
      }
    }
    // The active originals survive until logout's verified purge. Retrying the
    // exact interrupted park is safe, including after the directory rename.
    await _store(manifestKey(owner.uid), owner.storageDigest);
    final cache = await getApplicationCacheDirectory();
    await _move(_activeCache(cache, owner), parkedCache(cache, owner));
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
    final saved = (await storage.readAll()).entries
        .where((entry) => entry.key.startsWith(prefix))
        .toList();
    for (final entry in saved) {
      final key = entry.key.substring(prefix.length);
      if (!ownsActiveSecret(owner, key)) {
        throw StateError('Invalid account recovery material');
      }
      await _store(key, entry.value);
    }
    final cache = await getApplicationCacheDirectory();
    await _move(parkedCache(cache, owner), _activeCache(cache, owner));
    // The durable switch intent remains in place until login commits. If a
    // deletion fails, the next login can re-park the active copies and retry.
    for (final entry in saved) {
      await _deleteAndVerify(entry.key);
    }
    await _deleteAndVerify(manifestKey(owner.uid));
  }
}
