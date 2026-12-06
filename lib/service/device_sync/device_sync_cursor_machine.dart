import 'device_cursor_key.dart';

/// Per-cursor_key L4 state machine, implementing the frozen definitions of
/// ADR §5 (three watermarks), the state graph of T04 §4, the bootstrap
/// policy of T04 §5, and the explicit skip semantics of ADR §6.
///
/// Invariants (self-checked after EVERY transition; violation throws
/// [StateError] and leaves state untouched — validate before mutate):
///   acked_seq <= applied_seq <= committed_seq   (continuous authorized flow)
///   every field monotonic, never regresses
///
/// Ownership rules (ADR §5, fail-closed):
/// - committed_seq is server-pushed ONLY ([observeCommitted]); the client
///   never advances it on its own behalf.
/// - applied_seq advances only after the local SQLite transaction that also
///   persists the messages has committed ([markApplied] /
///   [markSkipApplied]); the caller contract is "commit first, then call".
/// - acked_seq advances only from an ACK_CONFIRM ([confirmAcked]); before
///   that, applied is merely a claim.
enum DeviceSyncPhase {
  /// New did (or explicit re-bootstrap): no local stream position yet.
  bootstrap,

  /// committed > applied: events pending application.
  syncing,

  /// applied == committed: normal steady loop.
  insync,

  /// Gap detected / cursor expired / B-boundary exceeded: recovery_required
  /// is explicit; an EMPTY SUCCESS PAGE is forbidden (T04 §4 red line).
  stale,

  /// Re-bootstrap or gap repair in flight.
  recovering,

  /// Terminal: device revoked / TTL expired; cursor is cleared.
  revoked,
}

/// Frozen watermark triplet (ADR §5).
class DeviceSyncWatermarks {
  const DeviceSyncWatermarks({
    required this.committedSeq,
    required this.appliedSeq,
    required this.ackedSeq,
  });

  final int committedSeq;
  final int appliedSeq;
  final int ackedSeq;

  bool get invariantHolds =>
      ackedSeq >= 0 && appliedSeq >= ackedSeq && committedSeq >= appliedSeq;

  @override
  bool operator ==(Object other) =>
      other is DeviceSyncWatermarks &&
      other.committedSeq == committedSeq &&
      other.appliedSeq == appliedSeq &&
      other.ackedSeq == ackedSeq;

  @override
  int get hashCode => Object.hash(committedSeq, appliedSeq, ackedSeq);

  @override
  String toString() =>
      'committed=$committedSeq applied=$appliedSeq acked=$ackedSeq';
}

/// Explicit skip record (ADR §6): an event excluded by the authorization
/// predicate still occupies one position of the continuously renumbered
/// authorized stream. It carries the raw partition position reference but no
/// content — consuming it advances the applied position without pretending
/// an invisible event was applied.
class DeviceSyncSkipRecord {
  const DeviceSyncSkipRecord({
    required this.uptoRaw,
    required this.reasonClass,
  });

  /// Raw partition position the skip extends to (server counting domain).
  final int uptoRaw;

  /// `authorization` | `visibility` (ADR §6).
  final String reasonClass;

  static const Set<String> knownReasonClasses = <String>{
    'authorization',
    'visibility',
  };
}

/// One L4 machine instance per cursor_key (T04 §4). Pure state — no I/O;
/// persistence goes through DeviceSyncCursorStore (same SQLite transaction
/// as the messages, closing T08 G2).
class DeviceSyncCursorMachine {
  DeviceSyncCursorMachine({
    required this.key,
    DeviceSyncPhase initialPhase = DeviceSyncPhase.bootstrap,
    DeviceSyncWatermarks initialWatermarks = const DeviceSyncWatermarks(
      committedSeq: 0,
      appliedSeq: 0,
      ackedSeq: 0,
    ),
    String lastEventId = '',
    int historyWindow = 0,
  }) : _phase = initialPhase,
       _watermarks = initialWatermarks {
    if (!_watermarks.invariantHolds) {
      throw StateError('initial watermarks violate invariant: $_watermarks');
    }
    if (initialPhase == DeviceSyncPhase.revoked) {
      throw StateError('a machine cannot be constructed revoked');
    }
    _lastEventId = lastEventId;
    _historyWindow = historyWindow < 0 ? 0 : historyWindow;
  }

  final DeviceCursorKey key;

  DeviceSyncPhase _phase = DeviceSyncPhase.bootstrap;
  DeviceSyncWatermarks _watermarks;
  String _lastEventId = '';
  int _historyWindow = 0;
  bool _recoveryRequired = false;

  DeviceSyncPhase get phase => _phase;
  DeviceSyncWatermarks get watermarks => _watermarks;
  String get lastEventId => _lastEventId;

  /// Bounded history catch-up ceiling handed out by the bootstrap response
  /// (T04 §5); 0 = unset. History itself still flows through the existing
  /// history/B-boundary face — the cursor never implies key recovery.
  int get historyWindow => _historyWindow;

  /// Explicit recovery marker. While true, consumers MUST surface
  /// recovery_required and MUST NOT report an empty success page (T04 §4).
  bool get recoveryRequired => _recoveryRequired;

  bool get isRevoked => _phase == DeviceSyncPhase.revoked;

  bool get isAppliedCaughtUp =>
      _watermarks.appliedSeq >= _watermarks.committedSeq;

  // --------------------------------------------------------------------------
  // Bootstrap (T04 §5)
  // --------------------------------------------------------------------------

  /// Enter the stream from a server bootstrap response. A NEW did never
  /// inherits any other did's cursor values — the ONLY admission ticket is a
  /// server-provided (committed_seq, bootstrap_from[, history_window]); the
  /// machine carries no cross-did fallback whatsoever (the store keys rows
  /// by the full cursor_key, so another did's row is simply not addressable).
  ///
  /// Valid from bootstrap / stale / recovering (re-bootstrap). SYNCING/
  /// INSYNC callers that need re-anchoring must pass through [markStale]
  /// first.
  void beginBootstrap({
    required int committedSeq,
    required int bootstrapFrom,
    int historyWindow = 0,
    String lastEventId = '',
  }) {
    _ensureNotRevoked('beginBootstrap');
    const allowed = {
      DeviceSyncPhase.bootstrap,
      DeviceSyncPhase.stale,
      DeviceSyncPhase.recovering,
    };
    if (!allowed.contains(_phase)) {
      throw StateError('beginBootstrap rejected in phase $_phase');
    }
    if (committedSeq < 0 || bootstrapFrom < 0 || bootstrapFrom > committedSeq) {
      throw StateError(
        'invalid bootstrap values committed=$committedSeq '
        'bootstrap_from=$bootstrapFrom',
      );
    }
    final next = DeviceSyncWatermarks(
      committedSeq: committedSeq,
      appliedSeq: bootstrapFrom,
      // A brand-new did has no server acked history; a re-anchored did keeps
      // its acked only while it still fits under the new applied position.
      ackedSeq: _watermarks.ackedSeq <= bootstrapFrom
          ? _watermarks.ackedSeq
          : bootstrapFrom,
    );
    // T04 §4: applied==committed is the steady loop; bootstrap_from at the
    // current committed watermark lands directly INSYNC.
    _phase = bootstrapFrom == committedSeq
        ? DeviceSyncPhase.insync
        : DeviceSyncPhase.syncing;
    _watermarks = next;
    _historyWindow = historyWindow < 0 ? 0 : historyWindow;
    _lastEventId = lastEventId;
    _recoveryRequired = false;
  }

  // --------------------------------------------------------------------------
  // committed_seq (server-owned, ADR §5)
  // --------------------------------------------------------------------------

  /// Observe a server-pushed committed watermark. Regressions and stale
  /// frames (seq < applied would break the invariant) are IGNORED, never
  /// applied — the field is monotonic non-regressing.
  void observeCommitted(int seq) {
    _ensureNotRevoked('observeCommitted');
    if (seq < 0 || seq <= _watermarks.committedSeq) return;
    if (seq < _watermarks.appliedSeq) return; // stale/out-of-order frame
    _watermarks = DeviceSyncWatermarks(
      committedSeq: seq,
      appliedSeq: _watermarks.appliedSeq,
      ackedSeq: _watermarks.ackedSeq,
    );
    if (_phase == DeviceSyncPhase.insync) {
      // T04 §4: committed advances while applied < committed → SYNCING.
      _phase = DeviceSyncPhase.syncing;
    }
  }

  // --------------------------------------------------------------------------
  // applied_seq (local-transaction-owned, ADR §5 / T08 G2)
  // --------------------------------------------------------------------------

  /// Record that a batch of positions ending at [seq] has been durably
  /// applied by the local store. The caller MUST have committed the same
  /// SQLite transaction that persisted the messages BEFORE calling this
  /// (C-05 step 3 → 4; the applied write itself belongs to that same
  /// transaction via DeviceSyncCursorStore.persistInTransaction).
  void markApplied(int seq, {String lastEventId = ''}) {
    _ensureNotRevoked('markApplied');
    if (_phase == DeviceSyncPhase.stale) {
      // T04 §4: STALE requires the explicit recovery walk; ordinary apply
      // progress while stale is forbidden (no empty success pages, no
      // advancing past an undetected gap).
      throw StateError('markApplied rejected: cursor is STALE, recover first');
    }
    if (seq <= _watermarks.appliedSeq) {
      // Idempotent no-op for a repeated tail; anything lower is stale.
      return;
    }
    if (seq > _watermarks.committedSeq) {
      throw StateError(
        'applied $seq would exceed committed ${_watermarks.committedSeq} '
        '(client must never self-advance committed)',
      );
    }
    final previous = _watermarks;
    final next = DeviceSyncWatermarks(
      committedSeq: previous.committedSeq,
      appliedSeq: seq,
      ackedSeq: previous.ackedSeq,
    );
    if (!next.invariantHolds) {
      throw StateError('invariant violation on apply: $previous -> $next');
    }
    _watermarks = next;
    if (lastEventId.isNotEmpty) _lastEventId = lastEventId;
    if (isAppliedCaughtUp &&
        (_phase == DeviceSyncPhase.syncing ||
            _phase == DeviceSyncPhase.recovering)) {
      _phase = DeviceSyncPhase.insync;
      _recoveryRequired = false;
    }
  }

  /// Consume an explicit skip record (ADR §6): the skipped range occupies
  /// positions of the authorized stream up to [seq]; advancing applied over
  /// it is ordinary applied progress and its ACK carries normal ACK
  /// semantics (ADR §6 red line — never pretend an invisible event was
  /// applied, and never dilute the ACK).
  void markSkipApplied(
    int seq, {
    required DeviceSyncSkipRecord record,
    String lastEventId = '',
  }) {
    if (!DeviceSyncSkipRecord.knownReasonClasses.contains(record.reasonClass)) {
      throw StateError('unknown skip reason_class: ${record.reasonClass}');
    }
    // Same admission rules as a message application.
    markApplied(seq, lastEventId: lastEventId);
  }

  // --------------------------------------------------------------------------
  // STALE / RECOVERING / REVOKED (T04 §4)
  // --------------------------------------------------------------------------

  /// Declare the stream stale: gap detected, cursor expired, or the B
  /// boundary was exceeded. Explicit recovery_required is mandatory from
  /// here on (empty success pages are forbidden). [reason] is diagnostic
  /// only and never enters protocol frames.
  void markStale({String reason = ''}) {
    _ensureNotRevoked('markStale');
    const allowed = {
      DeviceSyncPhase.syncing,
      DeviceSyncPhase.insync,
      DeviceSyncPhase.recovering,
    };
    if (!allowed.contains(_phase)) {
      throw StateError('markStale rejected in phase $_phase');
    }
    _phase = DeviceSyncPhase.stale;
    _recoveryRequired = true;
  }

  /// Start the recovery walk (re-bootstrap or gap repair): STALE →
  /// RECOVERING. recovery_required stays set until a bootstrap or applied
  /// catch-up lands.
  void beginRecovery() {
    if (_phase != DeviceSyncPhase.stale) {
      throw StateError('beginRecovery rejected in phase $_phase');
    }
    _phase = DeviceSyncPhase.recovering;
  }

  /// Server-authoritative revocation (device revoked / TTL expired). The
  /// cursor becomes terminal; the store clears the row.
  void markRevoked() {
    if (_phase == DeviceSyncPhase.revoked) return;
    _phase = DeviceSyncPhase.revoked;
  }

  // --------------------------------------------------------------------------
  // acked_seq (ACK_CONFIRM-owned, ADR §5 / T04 §6)
  // --------------------------------------------------------------------------

  /// Advance acked from an ACK_CONFIRM. Only values up to applied are
  /// admissible: the server can never durably confirm more than this device
  /// claimed. Duplicates (seq == acked) are idempotently accepted.
  void confirmAcked(int seq) {
    _ensureNotRevoked('confirmAcked');
    if (seq < 0 || seq < _watermarks.ackedSeq) {
      return; // stale/duplicate CONFIRM
    }
    if (seq > _watermarks.appliedSeq) {
      throw StateError(
        'ACK_CONFIRM acked=$seq exceeds applied=${_watermarks.appliedSeq} '
        '(protocol violation)',
      );
    }
    _watermarks = DeviceSyncWatermarks(
      committedSeq: _watermarks.committedSeq,
      appliedSeq: _watermarks.appliedSeq,
      ackedSeq: seq,
    );
  }

  // --------------------------------------------------------------------------
  // Serialization (store bridge)
  // --------------------------------------------------------------------------

  Map<String, dynamic> toRow(int updatedAtMs) => <String, dynamic>{
    'env': key.environment,
    'uid': key.uid,
    'did': key.did,
    'partition_key': key.partitionKey,
    'committed_seq': _watermarks.committedSeq,
    'applied_seq': _watermarks.appliedSeq,
    'acked_seq': _watermarks.ackedSeq,
    'phase': _phase.name,
    'last_event_id': _lastEventId,
    'history_window': _historyWindow,
    'updated_at': updatedAtMs,
  };

  static DeviceSyncCursorMachine fromRow(Map<String, Object?> row) {
    final key = DeviceCursorKey(
      environment: row['env']! as String,
      uid: row['uid']! as String,
      did: row['did']! as String,
      partitionKey: row['partition_key']! as String,
    );
    final phaseName = row['phase']! as String;
    final phase = DeviceSyncPhase.values.firstWhere(
      (p) => p.name == phaseName,
      orElse: () => DeviceSyncPhase.bootstrap,
    );
    final machine = DeviceSyncCursorMachine(
      key: key,
      // STALE restores through markStale below so recovery_required is set.
      initialPhase: phase == DeviceSyncPhase.revoked
          ? DeviceSyncPhase.bootstrap
          : phase == DeviceSyncPhase.stale
          ? DeviceSyncPhase.syncing
          : phase,
      initialWatermarks: DeviceSyncWatermarks(
        committedSeq: (row['committed_seq'] as num?)?.toInt() ?? 0,
        appliedSeq: (row['applied_seq'] as num?)?.toInt() ?? 0,
        ackedSeq: (row['acked_seq'] as num?)?.toInt() ?? 0,
      ),
      lastEventId: row['last_event_id'] as String? ?? '',
      historyWindow: (row['history_window'] as num?)?.toInt() ?? 0,
    );
    if (phase == DeviceSyncPhase.stale) machine.markStale(reason: 'restored');
    return machine;
  }

  void _ensureNotRevoked(String operation) {
    if (_phase == DeviceSyncPhase.revoked) {
      throw StateError('$operation rejected: cursor revoked');
    }
  }
}
