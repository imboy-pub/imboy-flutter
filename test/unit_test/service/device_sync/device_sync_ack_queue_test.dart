import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/device_sync/device_cursor_key.dart';
import 'package:imboy/service/device_sync/device_sync_ack_protocol.dart';
import 'package:imboy/service/device_sync/device_sync_ack_queue.dart';

class _ScriptedSender implements DeviceAckSender {
  final List<DeviceAckOutcome> script;
  final List<DeviceAckFrame> received = [];
  Completer<void>? gate;

  _ScriptedSender(this.script);

  @override
  Future<DeviceAckOutcome> send(DeviceAckFrame frame) async {
    received.add(frame);
    final g = gate;
    if (g != null) {
      await g.future;
    }
    if (script.isEmpty) {
      return const DeviceAckOutcome.transportError();
    }
    return script.removeAt(0);
  }
}

DeviceCursorKey keyOf(String partition) => DeviceCursorKey(
  environment: 'dev',
  uid: '100',
  did: 'd1',
  partitionKey: partition,
);

DeviceAckOutcome confirmOf(int acked, {String partition = 'c2c:1:2'}) =>
    DeviceAckOutcome.confirmed(
      DeviceAckConfirmation(
        partitionKey: partition,
        ackedSeq: acked,
        correlation: 'evt-${acked.toString()}',
      ),
    );

DeviceAckOutcome rejectionOf(
  DeviceAckRejectionCode code, {
  String partition = 'c2c:1:2',
}) => DeviceAckOutcome.rejected(
  DeviceAckRejection(code: code, partitionKey: partition),
);

/// M08 GAP-1: explicit DEVICE_ACK retry queue (T08 G3 closure) per T04 §6.
void main() {
  test('wire shapes: 64-bit seq travels as canonical decimal strings', () {
    final frame = DeviceAckFrame(
      env: 'prod',
      uid: '9007199254740993',
      did: 'device-9',
      partitionKey: 'c2c:1:2',
      appliedSeq: 9007199254740993,
      lastEventId: 'evt-last',
    );
    final wire = frame.toWire();
    expect(wire['applied_seq'], '9007199254740993'); // string, not int
    expect(wire['action'], 'device_ack');
    expect(wire['protocol_version'], 1);

    final confirm = DeviceAckConfirmation.fromWire({
      'action': 'device_ack_confirm',
      'partition_key': 'c2c:1:2',
      'acked_seq': '9007199254740993',
      'correlation': 'evt-last',
    });
    expect(confirm!.ackedSeq, 9007199254740993);
    expect(confirm.correlation, 'evt-last');

    expect(
      DeviceAckRejection.fromWire({
        'action': 'device_ack_error',
        'error_code': 'ACK_REJECTED_NON_MONOTONIC',
        'partition_key': 'c2c:1:2',
      })!.code,
      DeviceAckRejectionCode.nonMonotonic,
    );
    expect(
      DeviceAckRejection.fromWire({
        'action': 'device_ack_error',
        'error_code': 'ACK_REJECTED_AHEAD',
        'partition_key': 'c2c:1:2',
      })!.code,
      DeviceAckRejectionCode.ahead,
    );
    // C-04 §6 frozen REJECT shape (device_ack_rejected + reason), incl. the
    // TRANSIENT code the MVP03 backend emits when the journal is unreachable.
    expect(
      DeviceAckRejection.fromWire({
        'action': 'device_ack_rejected',
        'reason': 'ACK_REJECTED_AHEAD',
        'partition_key': 'c2c:1:2',
        'correlation': 'evt-9',
      })!.code,
      DeviceAckRejectionCode.ahead,
    );
    expect(
      DeviceAckRejection.fromWire({
        'action': 'device_ack_rejected',
        'reason': 'ACK_REJECTED_TRANSIENT',
        'partition_key': 'c2c:1:2',
        'correlation': 'evt-9',
      })!.code,
      DeviceAckRejectionCode.transient,
    );
    expect(
      DeviceAckRejection.fromWire({
        'action': 'device_ack_rejected',
        'reason': 'ACK_REJECTED_NON_MONOTONIC',
        'partition_key': 'c2c:1:2',
        'correlation': 'evt-9',
      })!.code,
      DeviceAckRejectionCode.nonMonotonic,
    );
    expect(DeviceAckConfirmation.fromWire({'action': 'other'}), isNull);
    // safeParseBigIntJson semantics: canonical decimal strings only.
    expect(parseSeqString('007'), isNull);
    expect(parseSeqString('-1'), isNull);
    expect(parseSeqString('12x'), isNull);
    expect(parseSeqString(''), isNull);
    expect(parseSeqString('0'), 0);
    expect(parseSeqString('42'), 42);
    expect(parseSeqString(42), 42);
  });

  test('enqueue refuses non-positive claims and coalesces per cursor_key', () {
    final queue = DeviceAckRetryQueue(
      ackSender: _ScriptedSender([]),
      onConfirmed: (_, _) {},
    );
    expect(() => queue.enqueue(keyOf('c2c:1:2'), 0), throwsArgumentError);
    final first = queue.enqueue(keyOf('c2c:1:2'), 5, lastEventId: 'e5');
    final second = queue.enqueue(keyOf('c2c:1:2'), 9, lastEventId: 'e9');
    expect(identical(first, second), isTrue);
    expect(second.appliedSeq, 9);
    expect(second.lastEventId, 'e9');
    expect(queue.pendingCount, 1);
    // An older claim never regresses the pending one.
    queue.enqueue(keyOf('c2c:1:2'), 7);
    expect(queue.entryFor(keyOf('c2c:1:2'))!.appliedSeq, 9);
  });

  test('CONFIRM advances acked via onConfirmed and drops the entry', () async {
    final sender = _ScriptedSender([confirmOf(9)]);
    final confirmed = <(String, int)>[];
    final queue = DeviceAckRetryQueue(
      ackSender: sender,
      onConfirmed: (key, acked) => confirmed.add((key.partitionKey, acked)),
    );
    queue.enqueue(keyOf('c2c:1:2'), 9, lastEventId: 'e9');
    await queue.pump();
    expect(confirmed, <(String, int)>[('c2c:1:2', 9)]);
    expect(queue.pendingCount, 0);
    final wire = sender.received.single.toWire();
    expect(wire['did'], 'd1');
    expect(wire['partition_key'], 'c2c:1:2');
    expect(wire['applied_seq'], '9');
    expect(wire['last_event_id'], 'e9');
  });

  test('timeout/transport failure backs off and resends the SAME claim '
      '(idempotent path)', () async {
    var clockMs = 0;
    final sender = _ScriptedSender([
      const DeviceAckOutcome.timeout(),
      const DeviceAckOutcome.transportError(),
      confirmOf(9),
    ]);
    final queue = DeviceAckRetryQueue(
      ackSender: sender,
      onConfirmed: (_, _) {},
      clock: () => DateTime.fromMillisecondsSinceEpoch(clockMs),
    );
    queue.enqueue(keyOf('c2c:1:2'), 9);
    await queue.pump();
    expect(sender.received, hasLength(1));
    expect(queue.pendingCount, 1);
    // Backoff window: pump again immediately → suppressed (not due yet).
    await queue.pump();
    expect(sender.received, hasLength(1));
    // Advance past the 3s base backoff → resend of the SAME value.
    clockMs += 3100;
    await queue.pump();
    expect(sender.received, hasLength(2));
    expect(sender.received.last.appliedSeq, 9);
    // Second failure shifts the backoff to 3s * 2 = 6s.
    clockMs += 6100;
    await queue.pump();
    expect(sender.received, hasLength(3));
    expect(queue.pendingCount, 0);
  });

  test(
    'NON_MONOTONIC triggers 整备重发 via onReprepare and keeps trying',
    () async {
      var clockMs = 0;
      final sender = _ScriptedSender([
        rejectionOf(DeviceAckRejectionCode.nonMonotonic),
        confirmOf(12),
      ]);
      final reparared = <int>[];
      final queue = DeviceAckRetryQueue(
        ackSender: sender,
        onConfirmed: (_, _) {},
        onReprepare: (_, refused) => reparared.add(refused),
        clock: () => DateTime.fromMillisecondsSinceEpoch(clockMs),
      );
      queue.enqueue(keyOf('c2c:1:2'), 9);
      await queue.pump();
      expect(reparared, [9]);
      expect(queue.pendingCount, 1);
      clockMs += 3100;
      await queue.pump();
      expect(queue.pendingCount, 0);
    },
  );

  test('AHEAD marks needsReprepare and surfaces the refused claim', () async {
    final sender = _ScriptedSender([rejectionOf(DeviceAckRejectionCode.ahead)]);
    var clockMs = 0;
    final refused = <int>[];
    final queue = DeviceAckRetryQueue(
      ackSender: sender,
      onConfirmed: (_, _) {},
      onReprepare: (_, value) => refused.add(value),
      maxAttempts: 1,
      clock: () => DateTime.fromMillisecondsSinceEpoch(clockMs),
    );
    queue.enqueue(keyOf('s2c:100'), 9);
    await queue.pump();
    expect(refused, [9]);
    expect(queue.pendingCount, 0); // maxAttempts exhausted → give-up path
  });

  test('TRANSIENT (journal unreachable, C-04 §3) keeps the entry on backoff '
      'resending the SAME claim without needsReprepare', () async {
    var clockMs = 0;
    final sender = _ScriptedSender([
      rejectionOf(DeviceAckRejectionCode.transient),
      confirmOf(9),
    ]);
    final queue = DeviceAckRetryQueue(
      ackSender: sender,
      onConfirmed: (_, _) {},
      clock: () => DateTime.fromMillisecondsSinceEpoch(clockMs),
    );
    queue.enqueue(keyOf('c2c:1:2'), 9);
    await queue.pump();
    final entry = queue.entryFor(keyOf('c2c:1:2'))!;
    expect(entry.needsReprepare, isFalse); // not an 整备 case
    expect(entry.attempts, 1);
    expect(queue.pendingCount, 1);
    clockMs += 3100;
    await queue.pump();
    // Resend of the SAME applied value; CONFIRM closes the entry.
    expect(sender.received, hasLength(2));
    expect(sender.received.last.appliedSeq, 9);
    expect(queue.pendingCount, 0);
  });

  test(
    'entries exhaust their budget through repeated transport errors',
    () async {
      final sender = _ScriptedSender([]);
      var clockMs = 0;
      final giveUps = <DeviceAckSendStatus>[];
      final queue = DeviceAckRetryQueue(
        ackSender: sender,
        onConfirmed: (_, _) {},
        onGiveUp: (_, status) => giveUps.add(status),
        maxAttempts: 2,
        clock: () => DateTime.fromMillisecondsSinceEpoch(clockMs),
      );
      queue.enqueue(keyOf('c2c:1:2'), 4);
      await queue.pump();
      clockMs += 3100;
      await queue.pump();
      expect(giveUps, [DeviceAckSendStatus.transportError]);
      expect(queue.pendingCount, 0);
    },
  );

  test('dropCursor removes pending claims (revocation teardown)', () {
    final queue = DeviceAckRetryQueue(
      ackSender: _ScriptedSender([]),
      onConfirmed: (_, _) {},
    );
    queue.enqueue(keyOf('c2c:1:2'), 3);
    queue.enqueue(keyOf('c2g:g1'), 4);
    expect(queue.dropCursor(keyOf('c2c:1:2')), 1);
    expect(queue.dropCursor(keyOf('c2c:1:2')), 0);
    expect(queue.pendingCount, 1);
    queue.clear();
    expect(queue.pendingCount, 0);
  });
}
