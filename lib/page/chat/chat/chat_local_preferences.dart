part of 'chat_provider.dart';

Future<bool> runChatAccountTask(
  ChatNotifier notifier,
  Future<void> Function(bool Function() isCurrent) operation,
) async {
  final preferences = notifier._preferences;
  if (!preferences.isCurrent) return false;
  try {
    return await AccountLocalTaskRegistry.instance.run(
      preferences.owner,
      operation: (task) async {
        bool current() => preferences.isCurrent && !task.isCancelled;
        if (!current()) return false;
        await operation(current);
        return current();
      },
    );
  } on AccountLocalTaskCancelledException {
    return false;
  }
}

Future<void> _flushChatPending(ChatNotifier notifier, String key) async {
  if (!notifier._preferences.isCurrent || !MessagingFacade.instance.isOnline) {
    return;
  }
  if (!notifier._flushingPending.add(key)) {
    notifier._pendingFlushAgain.add(key);
    return;
  }
  final owner = notifier._preferences.owner.uid;
  final completed = <String>{};
  var retry = false;
  var active = false;
  try {
    active = await runChatAccountTask(notifier, (isCurrent) async {
      final items = await PendingChatActions.instance.snapshot(key);
      for (final item in items.whereType<Map<String, dynamic>>()) {
        if (!isCurrent()) break;
        if (item['from'] != owner) continue;
        if (await notifier._dispatchPending(key, item, isCurrent: isCurrent)) {
          completed.add('${item['id']}');
        } else {
          retry = true;
        }
      }
      if (completed.isEmpty) return;
      await PendingChatActions.instance.update(
        key,
        (items) => items.removeWhere(
          (item) =>
              item is Map &&
              item['from'] == owner &&
              completed.contains('${item['id']}'),
        ),
        isCurrent: isCurrent,
      );
    });
  } catch (e) {
    active = notifier._preferences.isCurrent;
    retry = true;
    iPrint('[chat_provider] pending receipt failure=${e.runtimeType}');
  } finally {
    notifier._flushingPending.remove(key);
    final again = notifier._pendingFlushAgain.remove(key);
    if (active && (retry || again) && notifier._preferences.isCurrent) {
      if (key == ChatNotifier._spPendingReadReceiptsKey) {
        // A new batch may already be scheduled or have fired during this flush.
        // Only a retry with no fresh work should wait for the backoff.
        if (again || notifier._readReceiptFlushTimer?.isActive != true) {
          notifier._readReceiptFlushTimer?.cancel();
          notifier._readReceiptFlushTimer = Timer(
            again ? Duration.zero : const Duration(seconds: 5),
            notifier._flushPendingReadReceipts,
          );
        }
      } else if (again) {
        unawaited(notifier._flushPending(key));
      }
    }
  }
}
