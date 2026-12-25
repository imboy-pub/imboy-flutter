import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/device_sync/device_ack_ws_sender.dart';
import 'package:imboy/service/device_sync/device_sync_ack_protocol.dart';

class _ScriptedDirect {
  final List<Map<String, dynamic>> envelopes = [];

  bool send(String raw) {
    envelopes.add(jsonDecode(raw) as Map<String, dynamic>);
    return true;
  }
}

const _frame = DeviceAckFrame(
  env: 'dev',
  uid: '100',
  did: 'device-A',
  partitionKey: 'c2c:100:200',
  appliedSeq: 30,
  lastEventId: 'evt-30',
);

void main() {
  group('DeviceAckWsSender uplink wire shape (C-04 §6 frozen)', () {
    test('sends standard v2 JSON business frame with toWire payload', () async {
      final direct = _ScriptedDirect();
      final sender = DeviceAckWsSender(sendDirect: direct.send);
      final future = sender.send(_frame);
      await Future<void>.delayed(Duration.zero);

      expect(direct.envelopes, hasLength(1));
      final envelope = direct.envelopes.single;
      expect(envelope['id'], isNotEmpty);
      expect(envelope['type'], 'C2C');
      expect(envelope['action'], 'device_ack');
      // Non-authoritative envelope fields for legacy generic C2C validators.
      expect(envelope['from'], '100');
      expect(envelope['to'], '100');
      expect(envelope['msg_type'], 'text');
      final payload = envelope['payload'] as Map<String, dynamic>;
      // payload == toWire minus the action key (frozen frame shape).
      final expected = _frame.toWire()..remove('action');
      expect(payload, expected);
      // 64-bit seq travels as a DECIMAL STRING (TSID rule).
      expect(payload['applied_seq'], '30');
      expect(payload['protocol_version'], 1);

      // Resolve the pending send so the test ends deterministically.
      sender.handleDownlinkFrame(<String, dynamic>{
        'action': 'device_ack_confirm',
        'partition_key': 'c2c:100:200',
        'acked_seq': '30',
        'correlation': 'evt-30',
      });
      final outcome = await future;
      expect(outcome.status, DeviceAckSendStatus.confirmed);
    });

    test(
      'send failure (socket down) → transportError, pending cleaned',
      () async {
        final sender = DeviceAckWsSender(sendDirect: (_) => false);
        final outcome = await sender.send(_frame);
        expect(outcome.status, DeviceAckSendStatus.transportError);
        expect(sender.pendingCount, 0);
      },
    );

    test('sendDirect throw → transportError', () async {
      final sender = DeviceAckWsSender(
        sendDirect: (_) => throw StateError('sink closed'),
      );
      final outcome = await sender.send(_frame);
      expect(outcome.status, DeviceAckSendStatus.transportError);
    });

    test('empty partition key refused without touching the channel', () async {
      var calls = 0;
      final sender = DeviceAckWsSender(
        sendDirect: (_) {
          calls++;
          return true;
        },
      );
      final outcome = await sender.send(
        const DeviceAckFrame(
          env: 'dev',
          uid: '100',
          did: 'device-A',
          partitionKey: '',
          appliedSeq: 1,
          lastEventId: 'x',
        ),
      );
      expect(outcome.status, DeviceAckSendStatus.transportError);
      expect(calls, 0);
    });
  });

  group('DeviceAckWsSender downlink routing (C-04 §6 frozen)', () {
    test('device_ack_confirm resolves the pending send', () async {
      final sender = DeviceAckWsSender(sendDirect: (_) => true);
      final future = sender.send(_frame);
      // Give the microtask loop a beat so the pending registration from
      // send() is observable, then answer.
      await Future<void>.delayed(Duration.zero);
      sender.handleDownlinkFrame(<String, dynamic>{
        'action': 'device_ack_confirm',
        'partition_key': 'c2c:100:200',
        'acked_seq': '30',
        'correlation': 'evt-30',
      });
      final outcome = await future;
      expect(outcome.status, DeviceAckSendStatus.confirmed);
      expect(outcome.confirmation?.ackedSeq, 30);
      expect(outcome.confirmation?.correlation, 'evt-30');
      expect(sender.pendingCount, 0);
    });

    test('device_ack_rejected AHEAD → rejectedAhead outcome', () async {
      final sender = DeviceAckWsSender(sendDirect: (_) => true);
      final future = sender.send(_frame);
      await Future<void>.delayed(Duration.zero);
      sender.handleDownlinkFrame(<String, dynamic>{
        'action': 'device_ack_rejected',
        'partition_key': 'c2c:100:200',
        'reason': 'ACK_REJECTED_AHEAD',
        'correlation': 'evt-30',
      });
      final outcome = await future;
      expect(outcome.status, DeviceAckSendStatus.rejectedAhead);
      expect(outcome.rejection?.code, DeviceAckRejectionCode.ahead);
    });

    test('device_ack_rejected TRANSIENT → rejectedTransient outcome', () async {
      final sender = DeviceAckWsSender(sendDirect: (_) => true);
      final future = sender.send(_frame);
      await Future<void>.delayed(Duration.zero);
      sender.handleDownlinkFrame(<String, dynamic>{
        'action': 'device_ack_rejected',
        'partition_key': 'c2c:100:200',
        'reason': 'ACK_REJECTED_TRANSIENT',
        'correlation': 'evt-30',
      });
      final outcome = await future;
      expect(outcome.status, DeviceAckSendStatus.rejectedTransient);
      expect(outcome.rejection?.code, DeviceAckRejectionCode.transient);
    });

    test(
      'legacy device_ack_error alias still parses (dormant-era compat)',
      () async {
        final sender = DeviceAckWsSender(sendDirect: (_) => true);
        final future = sender.send(_frame);
        await Future<void>.delayed(Duration.zero);
        sender.handleDownlinkFrame(<String, dynamic>{
          'action': 'device_ack_error',
          'partition_key': 'c2c:100:200',
          'error_code': 'ACK_REJECTED_NON_MONOTONIC',
        });
        final outcome = await future;
        expect(outcome.status, DeviceAckSendStatus.rejectedNonMonotonic);
      },
    );

    test('frame without pending send is dropped (no fabricated outcome)', () {
      final sender = DeviceAckWsSender(sendDirect: (_) => true);
      sender.handleDownlinkFrame(<String, dynamic>{
        'action': 'device_ack_confirm',
        'partition_key': 'c2c:100:999',
        'acked_seq': '5',
        'correlation': 'ghost',
      });
      expect(sender.pendingCount, 0);
    });

    test('malformed downlink frame does not crash the router', () {
      final sender = DeviceAckWsSender(sendDirect: (_) => true);
      sender.handleDownlinkFrame(<String, dynamic>{
        'action': 'device_ack_confirm',
        'partition_key': '',
        'acked_seq': 'not-a-number',
      });
      sender.handleDownlinkFrame(<String, dynamic>{});
      expect(sender.pendingCount, 0);
    });

    test('dispose fails pending sends as transportError', () async {
      final sender = DeviceAckWsSender(sendDirect: (_) => true);
      final future = sender.send(_frame);
      await Future<void>.delayed(Duration.zero);
      sender.dispose();
      final outcome = await future;
      expect(outcome.status, DeviceAckSendStatus.transportError);
      expect(sender.pendingCount, 0);
    });
  });
}
