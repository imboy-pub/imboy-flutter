import 'package:synchronized/synchronized.dart';

import 'account_preferences.dart';
import 'storage.dart';

/// 首项为待刷新帧 ID，随后保存近期 WAL 回执和删除目标。三者原子写入后才可 ACK。
/// 删除标记在未同步时不裁剪，成功后保留近期目标，防止滞后的分页响应回填。
class MomentFeedRefresh {
  static const key = 'moment_feed_refresh_wal';
  static const _recentLimit = 256;
  static const _deleted = 'deleted:';
  static final _lock = Lock();

  static AccountPreferences? captureOwner() {
    if (!StorageService.initialized) return null;
    final owner = AccountPreferences.capture();
    return owner.owner.uid.isEmpty ? null : owner;
  }

  static String? pending(AccountPreferences owner) {
    final entries = owner.readList(key);
    return entries.isEmpty || entries.first.isEmpty ? null : entries.first;
  }

  static Iterable<String> _targets(List<String> entries) =>
      entries.skip(1).where((entry) => entry.startsWith(_deleted));

  static Set<String> deletedIds(AccountPreferences? owner) => owner == null
      ? const {}
      : _targets(owner.readList(key))
            .map((entry) => entry.substring(_deleted.length))
            .toSet();

  static Future<bool> record(
    AccountPreferences owner,
    String id, {
    String? deletedId,
  }) => _lock.synchronized(() async {
    if (!owner.isCurrent || owner.owner.uid.isEmpty) {
      throw StateError('Moment refresh session changed');
    }
    if (owner.readList(key).skip(1).contains(id)) return false;
    final saved = await owner.updateList(key, (current) {
      final receipts = current.skip(1).where((e) => !e.startsWith(_deleted));
      final targets = {
        if (deletedId != null) '$_deleted$deletedId',
        ..._targets(current),
      };
      return [id, id, ...receipts.take(_recentLimit - 1), ...targets];
    });
    if (saved == null) throw StateError('Moment refresh not recorded');
    return true;
  });

  /// 请求期间若有新通知，只允许后续刷新清除最新水位。
  static Future<void> complete(AccountPreferences owner, String id) =>
      _lock.synchronized(() async {
        if (pending(owner) != id) return;
        await owner.updateList(
          key,
          (current) => [
            '',
            ...current.skip(1).where((e) => !e.startsWith(_deleted)),
            ..._targets(current).take(_recentLimit),
          ],
        );
      });
}
