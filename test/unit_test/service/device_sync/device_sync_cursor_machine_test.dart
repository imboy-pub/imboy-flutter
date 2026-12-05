import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/device_sync/device_cursor_key.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_machine.dart';

DeviceCursorKey keyOf(String did, String partition) => DeviceCursorKey(
  environment: 'dev',
  uid: '100',
  did: did,
  partitionKey: partition,
);

/// M08 GAP-1: L4 state machine per T04 §4 / ADR §5 / ADR §6.
void main() {
  group('partition key basis (ADR §7)', () {
    test('c2c is the canonical bidirectional conversation domain', () {
      expect(c2cPartitionKey('100', '200'), 'c2c:100:200');
      expect(c2cPartitionKey('200', '100'), 'c2c:100:200');
    });
    test('c2g/s2c bases', () {
      expect(c2gPartitionKey('g42'), 'c2g:g42');
      expect(s2cPartitionKey('100'), 's2c:100');
    });
    test('cursor key identity is the full quadruple', () {
      final a = keyOf('d1', 'c2c:100:200');
      final b = keyOf('d2', 'c2c:100:200');
      expect(a, isNot(b)); // did isolation (T04 §1)
      expect(a.hashCode, a.storageId.hashCode);
    });
  });

  group('three watermarks (ADR §5 frozen definitions)', () {
    test('bootstrap anchors applied at bootstrap_from, acked clamped', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:100:200'));
      expect(m.phase, DeviceSyncPhase.bootstrap);
      m.beginBootstrap(
        committedSeq: 120,
        bootstrapFrom: 100,
        historyWindow: 50,
      );
      expect(m.phase, DeviceSyncPhase.syncing);
      expect(m.watermarks.committedSeq, 120);
      expect(m.watermarks.appliedSeq, 100);
      expect(m.watermarks.ackedSeq, 0);
      expect(m.historyWindow, 50);
    });

    test('client NEVER self-advances committed (server-owned)', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:100:200'))
        ..beginBootstrap(committedSeq: 10, bootstrapFrom: 5);
      // markApplied beyond committed is refused — the client cannot push
      // committed forward by applying.
      expect(() => m.markApplied(11), throwsStateError);
      expect(m.watermarks.appliedSeq, 5);
      // observeCommitted is the ONLY committed writer, and it is monotonic.
      m.observeCommitted(15);
      expect(m.watermarks.committedSeq, 15);
      m.observeCommitted(12); // regression ignored
      m.observeCommitted(3); // stale frame ignored
      expect(m.watermarks.committedSeq, 15);
    });

    test('applied is monotonic and idempotent at the tail', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 's2c:100'))
        ..beginBootstrap(committedSeq: 20, bootstrapFrom: 0);
      m.markApplied(5);
      m.markApplied(10);
      expect(m.watermarks.appliedSeq, 10);
      m.markApplied(10); // repeated tail → no-op
      m.markApplied(3); // stale → no-op
      expect(m.watermarks.appliedSeq, 10);
    });

    test(
      'invariant acked<=applied<=committed holds after every transition',
      () {
        final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2g:g1'))
          ..beginBootstrap(committedSeq: 30, bootstrapFrom: 10);
        m.markApplied(20);
        m.confirmAcked(20);
        expect(m.watermarks.invariantHolds, isTrue);
        // acked beyond applied is a protocol violation, refused loudly.
        expect(() => m.confirmAcked(21), throwsStateError);
        expect(m.watermarks.ackedSeq, 20);
        // duplicate/older CONFIRM is idempotently accepted.
        m.confirmAcked(20);
        m.confirmAcked(15);
        expect(m.watermarks.ackedSeq, 20);
      },
    );

    test('new did cannot inherit another did cursor (T04 §5)', () {
      final d1 = keyOf('d1', 'c2c:100:200');
      final d2 = keyOf('d2', 'c2c:100:200');
      final m1 = DeviceSyncCursorMachine(key: d1)
        ..beginBootstrap(committedSeq: 500, bootstrapFrom: 490)
        ..markApplied(500)
        ..confirmAcked(500);
      // A fresh machine for d2 starts from ZERO — nothing of d1 is visible
      // or derivable; the storage layer keys rows by the full cursor_key.
      final m2 = DeviceSyncCursorMachine(key: d2);
      expect(
        m2.watermarks,
        const DeviceSyncWatermarks(committedSeq: 0, appliedSeq: 0, ackedSeq: 0),
      );
      expect(m2.phase, DeviceSyncPhase.bootstrap);
      // Bootstrap without server values is impossible.
      expect(() => m2.markApplied(1), throwsStateError);
      expect(m1.watermarks.ackedSeq, 500); // d1 untouched
    });
  });

  group('state machine (T04 §4)', () {
    test('BOOTSTRAP→SYNCING→INSYNC→SYNCING loop', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:1:2'));
      // applied before bootstrap is refused (no stream anchor yet).
      expect(() => m.markApplied(1), throwsStateError);
      m.beginBootstrap(committedSeq: 5, bootstrapFrom: 3);
      expect(m.phase, DeviceSyncPhase.syncing);
      m.markApplied(5);
      expect(m.phase, DeviceSyncPhase.insync);
      // committed advances → back to SYNCING (applied<committed).
      m.observeCommitted(8);
      expect(m.phase, DeviceSyncPhase.syncing);
      m.markApplied(8);
      expect(m.phase, DeviceSyncPhase.insync);
    });

    test(
      'STALE requires explicit recovery_required, no empty success page',
      () {
        final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2g:g9'))
          ..beginBootstrap(committedSeq: 10, bootstrapFrom: 10);
        expect(m.phase, DeviceSyncPhase.insync);
        expect(m.recoveryRequired, isFalse);
        m.markStale(reason: 'gap_detected');
        expect(m.phase, DeviceSyncPhase.stale);
        expect(m.recoveryRequired, isTrue);
        // STALE forbids ordinary apply progress; recovery walk first.
        expect(() => m.markApplied(11), throwsStateError);
      },
    );

    test(
      'STALE→RECOVERING→(re-bootstrap)→SYNCING clears recovery_required',
      () {
        final m = DeviceSyncCursorMachine(key: keyOf('d1', 's2c:7'))
          ..beginBootstrap(committedSeq: 4, bootstrapFrom: 4)
          ..markStale();
        m.beginRecovery();
        expect(m.phase, DeviceSyncPhase.recovering);
        expect(m.recoveryRequired, isTrue);
        m.beginBootstrap(committedSeq: 40, bootstrapFrom: 36);
        expect(m.phase, DeviceSyncPhase.syncing);
        expect(m.recoveryRequired, isFalse);
      },
    );

    test('RECOVERING catch-up via applied lands INSYNC', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2g:g3'))
        ..beginBootstrap(committedSeq: 9, bootstrapFrom: 9)
        ..markStale()
        ..beginRecovery();
      // Recovery fill: beyond committed refused, then catch up to INSYNC.
      m.observeCommitted(12);
      m.markApplied(12);
      expect(m.phase, DeviceSyncPhase.insync);
      expect(m.recoveryRequired, isFalse);
    });

    test('REVOKED is terminal and rejects every transition', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:4:5'))
        ..beginBootstrap(committedSeq: 2, bootstrapFrom: 2);
      m.markRevoked();
      expect(m.isRevoked, isTrue);
      expect(
        () => m.beginBootstrap(committedSeq: 3, bootstrapFrom: 3),
        throwsStateError,
      );
      expect(() => m.markApplied(3), throwsStateError);
      expect(() => m.observeCommitted(3), throwsStateError);
      expect(() => m.confirmAcked(1), throwsStateError);
      expect(() => m.markStale(), throwsStateError);
      expect(m.watermarks.committedSeq, 2);
    });

    test('illegal phase transitions are rejected', () {
      final fresh = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:8:9'));
      // beginRecovery only from STALE.
      expect(() => fresh.beginRecovery(), throwsStateError);
      // bootstrap only from bootstrap/stale/recovering.
      final syncing = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:8:9'))
        ..beginBootstrap(committedSeq: 5, bootstrapFrom: 1);
      expect(
        () => syncing.beginBootstrap(committedSeq: 6, bootstrapFrom: 2),
        throwsStateError,
      );
      // markStale only from syncing/insync/recovering.
      expect(() => fresh.markStale(), throwsStateError);
    });

    test('bootstrap with invalid anchors is refused', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:1:1'));
      expect(
        () => m.beginBootstrap(committedSeq: 5, bootstrapFrom: 6),
        throwsStateError,
      );
      expect(
        () => m.beginBootstrap(committedSeq: -1, bootstrapFrom: 0),
        throwsStateError,
      );
      expect(m.phase, DeviceSyncPhase.bootstrap);
    });
  });

  group('skip records (ADR §6)', () {
    test('skip advances applied like a message (normal ACK semantics)', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2g:g5'))
        ..beginBootstrap(committedSeq: 10, bootstrapFrom: 0);
      m.markApplied(3);
      m.markSkipApplied(
        6,
        record: const DeviceSyncSkipRecord(
          uptoRaw: 9,
          reasonClass: 'authorization',
        ),
        lastEventId: 'evt-skip-6',
      );
      expect(m.watermarks.appliedSeq, 6);
      expect(m.lastEventId, 'evt-skip-6');
      // The skip position ACKs like any applied position.
      m.confirmAcked(6);
      expect(m.watermarks.ackedSeq, 6);
    });

    test('unknown reason_class is refused (fail closed)', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2g:g5'))
        ..beginBootstrap(committedSeq: 10, bootstrapFrom: 0);
      expect(
        () => m.markSkipApplied(
          4,
          record: const DeviceSyncSkipRecord(uptoRaw: 8, reasonClass: 'magic'),
        ),
        throwsStateError,
      );
      expect(m.watermarks.appliedSeq, 0);
    });

    test('visibility reason class is admitted', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2c:2:3'))
        ..beginBootstrap(committedSeq: 5, bootstrapFrom: 0);
      m.markSkipApplied(
        2,
        record: const DeviceSyncSkipRecord(
          uptoRaw: 2,
          reasonClass: 'visibility',
        ),
      );
      expect(m.watermarks.appliedSeq, 2);
    });

    test('skip cannot push applied beyond committed', () {
      final m = DeviceSyncCursorMachine(key: keyOf('d1', 'c2g:g6'))
        ..beginBootstrap(committedSeq: 4, bootstrapFrom: 0);
      expect(
        () => m.markSkipApplied(
          9,
          record: const DeviceSyncSkipRecord(
            uptoRaw: 20,
            reasonClass: 'authorization',
          ),
        ),
        throwsStateError,
      );
    });
  });

  group('row round-trip (store bridge)', () {
    test('toRow/fromRow preserve phase, watermarks and anchors', () {
      final original = DeviceSyncCursorMachine(key: keyOf('dID-1', 'c2g:g7'))
        ..beginBootstrap(committedSeq: 30, bootstrapFrom: 10, historyWindow: 9)
        ..markApplied(25, lastEventId: 'evt-25');
      final row = original.toRow(12345);
      expect(row['env'], 'dev');
      expect(row['did'], 'dID-1');
      final restored = DeviceSyncCursorMachine.fromRow(row);
      expect(restored.key, keyOf('dID-1', 'c2g:g7'));
      expect(restored.watermarks, original.watermarks);
      expect(restored.historyWindow, 9);
      expect(restored.lastEventId, 'evt-25');
      expect(restored.phase, DeviceSyncPhase.syncing);
    });

    test('restored STALE keeps recovery_required', () {
      final original = DeviceSyncCursorMachine(key: keyOf('d1', 's2c:2'))
        ..beginBootstrap(committedSeq: 6, bootstrapFrom: 6)
        ..markStale();
      final restored = DeviceSyncCursorMachine.fromRow(original.toRow(1));
      expect(restored.phase, DeviceSyncPhase.stale);
      expect(restored.recoveryRequired, isTrue);
    });
  });
}
