import 'dart:async';

import 'device_cursor_key.dart';
import 'device_sync_ack_protocol.dart';

/// One pending DEVICE_ACK claim. An entry exists ONLY after the local
/// transaction that produced the applied position has committed (T04 §6 /
/// C-05: 本地事务未提交绝不入队; 本地失败不推进 applied、不发 ACK).
class DeviceAckQueueEntry {
  DeviceAckQueueEntry({
    required this.key,
    required this.appliedSeq,
    required this.lastEventId,
    DateTime? nextAttemptAt,
  }) : nextAttemptAt = nextAttemptAt ?? DateTime.fromMillisecondsSinceEpoch(0);

  final DeviceCursorKey key;

  int appliedSeq;
  String lastEventId;

  int attempts = 0;

  /// Earliest wall-clock moment the next send may run.
  DateTime nextAttemptAt;

  /// Set when the server answered ACK_REJECTED_AHEAD: the claim exceeds the
  /// server's committed view. 整备重发 = stop blind resending, let the
  /// recovery/bootstrap flow re-anchor, then re-queue from fresh state.
  bool needsReprepare = false;
}

/// Explicit DEVICE_ACK retry queue — the T08 G3 closure.
///
/// Contract:
/// - Enqueue only committed applied positions; entries coalesce per
///   cursor_key (a newer claim replaces a pending older one — the server's
///   single-value acked model makes older claims redundant, and idempotent
///   duplicates are safe anyway).
/// - CONFIRM → advance acked through [onConfirmed] and drop the entry.
/// - ACK_REJECTED_NON_MONOTONIC / ACK_REJECTED_AHEAD → 整备重发:
///   NON_MONOTONIC re-reads local truth via [onReprepare] (the freshest
///   applied) and re-queues it; AHEAD marks the entry for re-anchor and
///   surfaces [onReprepare] with the bumped sequence the server refused.
/// - Timeout / transport error → exponential backoff, entry kept,
///   idempotent resend of the SAME applied value (T04 §6: duplicate ACK
///   returns the latest CONFIRM, never an error).
/// - A cursor that becomes revoked drops its pending entries (ACKs after
///   revocation are meaningless; the re-login/bootstrap path rebuilds).
class DeviceAckRetryQueue {
  DeviceAckRetryQueue({
    required DeviceAckSender ackSender,
    required this.onConfirmed,
    this.onReprepare,
    this.onGiveUp,
    this.maxAttempts = 8,
    this.baseBackoff = const Duration(seconds: 3),
    this.maxBackoff = const Duration(minutes: 2),
    this.sendTimeout = const Duration(seconds: 10),
    DateTime Function()? clock,
  }) : _sendSeam = ackSender,
       _now = clock ?? (() => DateTime.now());

  final DeviceAckSender _sendSeam;

  /// CONFIRM arrived: hand (cursor_key, acked_seq) to the caller (the
  /// runtime forwards it to the machine's monotonic confirmAcked).
  final void Function(DeviceCursorKey key, int ackedSeq) onConfirmed;

  /// Server asked for 整备重发 (NON_MONOTONIC/AHEAD): re-read local truth.
  final void Function(DeviceCursorKey key, int refusedSeq)? onReprepare;

  /// Entry exhausted its retry budget.
  final void Function(DeviceAckQueueEntry entry, DeviceAckSendStatus status)?
  onGiveUp;

  final int maxAttempts;
  final Duration baseBackoff;
  final Duration maxBackoff;
  final Duration sendTimeout;
  final DateTime Function() _now;

  final Map<String, DeviceAckQueueEntry> _pending = {};
  bool _pumping = false;

  int get pendingCount => _pending.length;

  DeviceAckQueueEntry? entryFor(DeviceCursorKey key) => _pending[key.storageId];

  /// Register a committed applied position. The caller contract: the SQLite
  /// transaction that advanced applied has ALREADY committed. Returns the
  /// coalesced entry.
  DeviceAckQueueEntry enqueue(
    DeviceCursorKey key,
    int appliedSeq, {
    String lastEventId = '',
  }) {
    if (appliedSeq <= 0) {
      throw ArgumentError('applied_seq must be positive to enqueue an ACK');
    }
    final existing = _pending[key.storageId];
    if (existing != null) {
      if (appliedSeq >= existing.appliedSeq) {
        existing
          ..appliedSeq = appliedSeq
          ..lastEventId = lastEventId.isNotEmpty
              ? lastEventId
              : existing.lastEventId
          // A newer claim from committed local state supersedes any reprepare
          // stale-mark: the fresh enqueue IS the re-prepared claim.
          ..needsReprepare = false;
      }
      return existing;
    }
    final entry = DeviceAckQueueEntry(
      key: key,
      appliedSeq: appliedSeq,
      lastEventId: lastEventId,
    );
    _pending[key.storageId] = entry;
    return entry;
  }

  /// Send every due entry once. Safe to call concurrently (re-entrant calls
  /// collapse into the running pump).
  Future<void> pump() async {
    if (_pumping) return;
    _pumping = true;
    try {
      final now = _now();
      for (final entry in _pending.values.toList(growable: false)) {
        if (entry.nextAttemptAt.isAfter(now)) continue;
        await _attempt(entry);
      }
    } finally {
      _pumping = false;
    }
  }

  Future<void> _attempt(DeviceAckQueueEntry entry) async {
    final frame = DeviceAckFrame(
      env: entry.key.environment,
      uid: entry.key.uid,
      did: entry.key.did,
      partitionKey: entry.key.partitionKey,
      appliedSeq: entry.appliedSeq,
      lastEventId: entry.lastEventId,
    );
    DeviceAckOutcome outcome;
    try {
      outcome = await _sendSeam.send(frame).timeout(sendTimeout);
    } on TimeoutException {
      outcome = const DeviceAckOutcome.timeout();
    } on Object {
      outcome = const DeviceAckOutcome.transportError();
    }
    switch (outcome.status) {
      case DeviceAckSendStatus.confirmed:
        final confirmation = outcome.confirmation!;
        // Correlation guard: a CONFIRM for an older correlation than the
        // entry's current claim is still a valid idempotent answer for the
        // acked value it carries; the acked monotonic guard on the machine
        // ignores regressions.
        onConfirmed(entry.key, confirmation.ackedSeq);
        _pending.remove(entry.key.storageId);
      case DeviceAckSendStatus.rejectedNonMonotonic:
      case DeviceAckSendStatus.rejectedAhead:
        entry.attempts++;
        if (outcome.status == DeviceAckSendStatus.rejectedAhead) {
          // Server committed < our claim: 整备 = re-anchor via recovery,
          // surface the refused value; blind resending cannot succeed.
          entry.needsReprepare = true;
        }
        // NON_MONOTONIC: server acked ≥ our claim — re-read local truth and
        // resend (T04 §6: 客户端重整后重发).
        onReprepare?.call(entry.key, entry.appliedSeq);
        _scheduleRetry(entry);
        if (entry.attempts >= maxAttempts) {
          _pending.remove(entry.key.storageId);
          onGiveUp?.call(entry, outcome.status);
        }
      case DeviceAckSendStatus.timeout:
      case DeviceAckSendStatus.transportError:
      case DeviceAckSendStatus.rejectedTransient:
        // TRANSIENT (C-04 §3, journal unreachable) keeps the same fail-closed
        // backoff as transport failures: resend the SAME applied value, no
        // reprepare — the claim itself was not refused.
        entry.attempts++;
        _scheduleRetry(entry);
        if (entry.attempts >= maxAttempts) {
          _pending.remove(entry.key.storageId);
          onGiveUp?.call(entry, outcome.status);
        }
    }
  }

  void _scheduleRetry(DeviceAckQueueEntry entry) {
    final shift = entry.attempts - 1;
    var delay = baseBackoff * (1 << (shift > 8 ? 8 : shift));
    if (delay > maxBackoff) delay = maxBackoff;
    entry.nextAttemptAt = _now().add(delay);
  }

  /// Drop pending state for a cursor (revocation / teardown). Pending ACKs
  /// for a revoked cursor must not survive the downgrade.
  int dropCursor(DeviceCursorKey key) {
    final removed = _pending.remove(key.storageId);
    return removed == null ? 0 : 1;
  }

  void clear() => _pending.clear();
}
