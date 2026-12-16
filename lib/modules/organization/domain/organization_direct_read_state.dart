import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/store/model/message_model.dart';

/// Msg ids of inbound organization direct messages that are on screen and not
/// marked read yet.
///
/// The conversation page draws two sources: server history rows and rows the
/// realtime path persisted locally (`OrganizationDirectSaved`). A message that
/// arrives while the page is open exists only in the local source until the
/// next history refresh, so both have to be considered here — otherwise it
/// stays unread while the user is looking at it.
List<String> pendingOrganizationDirectReadIds({
  required String uid,
  required Iterable<OrganizationDirectHistoryMessage> history,
  required Iterable<MessageModel> local,
  required Set<String> markedReadIds,
}) {
  if (uid.isEmpty) return const [];
  final seen = <String>{};
  final pending = <String>[];
  void add(String id) {
    if (id.isEmpty || seen.contains(id) || markedReadIds.contains(id)) return;
    seen.add(id);
    pending.add(id);
  }

  for (final row in history) {
    if (row.to == uid) add(row.msgId);
  }
  for (final row in local) {
    if (row.toId == uid) add(row.id);
  }
  return pending;
}

/// Bounded retry for mark-read.
///
/// Realtime delivery runs ahead of the archive: a read sent right after a
/// message arrives was rejected with 400 for 1-2.5s (T22 device window), and
/// the endpoint is all-or-nothing, so the same ids have to be sent again.
class OrganizationDirectReadRetry {
  OrganizationDirectReadRetry({
    this.limit = 3,
    this.delay = const Duration(milliseconds: 1500),
  });

  /// Retries after the first attempt; `null` once the limit is reached.
  final int limit;
  final Duration delay;
  int _failures = 0;

  /// Delay to wait before the next attempt, or `null` when to give up.
  Duration? nextDelay() => ++_failures > limit ? null : delay;

  /// An accepted batch: the count starts over.
  void reset() => _failures = 0;
}
