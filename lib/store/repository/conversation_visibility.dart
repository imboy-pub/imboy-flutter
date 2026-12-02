part of 'conversation_repo_sqlite.dart';

class _ConversationVisibility {
  // Visibility changes fence projections already in flight for this account
  // and peer. A later authoritative request may still restore a conversation.
  static int revision = 0;
  static final _visibilityChanges = <(String, String, String), int>{};
  static final _pendingVisibilityChanges = <(String, String, String), int>{};

  static bool canApply(int revision, String account, String kind, String peer) {
    final key = (account, kind, peer);
    return !_pendingVisibilityChanges.containsKey(key) &&
        (_visibilityChanges[key] ?? 0) <= revision;
  }

  static Future<T> remove<T>(
    (String, String, String) key,
    Future<T> Function() write,
    bool Function(T) changed,
  ) async {
    _pendingVisibilityChanges.update(
      key,
      (count) => count + 1,
      ifAbsent: () => 1,
    );
    try {
      final result = await write();
      if (changed(result)) _visibilityChanges[key] = ++revision;
      return result;
    } finally {
      final pending = _pendingVisibilityChanges.update(
        key,
        (count) => count - 1,
      );
      if (pending == 0) _pendingVisibilityChanges.remove(key);
    }
  }
}
