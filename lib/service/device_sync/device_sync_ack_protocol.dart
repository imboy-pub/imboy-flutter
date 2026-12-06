/// DEVICE_ACK / ACK_CONFIRM / ACK_REJECTED wire shapes, frozen by C-04 §6
/// (JSON is the first carrier — T04 §7; protobuf stays untouched until its P0
/// asymmetries are fixed).
///
/// 64-bit sequence fields travel as DECIMAL STRINGS on the wire (TSID/EntityId
/// rule, safeParseBigIntJson semantics — root AGENTS.md); parsing back is via
/// [parseSeqString] which rejects anything that is not a canonical
/// non-negative decimal integer.
///
/// M08A (wiring card): the transport binding now exists —
/// [DeviceAckWsSender] puts real frames onto the standard v2 JSON business
/// channel, and the downstream CONFIRM/REJECT frames are routed into the
/// retry queue by WebSocketService._dispatchBusinessMessage.
library;

/// Device-scoped, idempotent ACK request (T04 §6).
class DeviceAckFrame {
  const DeviceAckFrame({
    required this.env,
    required this.uid,
    required this.did,
    required this.partitionKey,
    required this.appliedSeq,
    required this.lastEventId,
    this.protocolVersion = defaultProtocolVersion,
  });

  static const int defaultProtocolVersion = 1;

  final String env;
  final String uid;
  final String did;
  final String partitionKey;

  /// Highest continuously-applied position claimed by this device.
  final int appliedSeq;

  /// Correlation anchor: event id of the last applied position.
  final String lastEventId;

  final int protocolVersion;

  /// JSON envelope (first carrier per T04 §7). Sequence fields are
  /// stringified 64-bit-safe.
  Map<String, dynamic> toWire() => <String, dynamic>{
    'action': DeviceAckProtocol.ackAction,
    'env': env,
    'uid': uid,
    'did': did,
    'partition_key': partitionKey,
    'applied_seq': appliedSeq.toString(),
    'last_event_id': lastEventId,
    'protocol_version': protocolVersion,
  };
}

/// Positive acknowledgement (T04 §6 step 5):
/// `ACK_CONFIRM { partition_key, acked_seq, correlation: last_event_id }`.
class DeviceAckConfirmation {
  const DeviceAckConfirmation({
    required this.partitionKey,
    required this.ackedSeq,
    required this.correlation,
  });

  final String partitionKey;
  final int ackedSeq;
  final String correlation;

  /// Returns null when the payload is not a well-formed ACK_CONFIRM.
  static DeviceAckConfirmation? fromWire(Map<String, dynamic> message) {
    if (message['action'] != DeviceAckProtocol.confirmAction) return null;
    final partitionKey = message['partition_key'];
    final correlation = message['correlation'];
    final ackedSeq = parseSeqString(message['acked_seq']);
    if (partitionKey is! String ||
        partitionKey.isEmpty ||
        ackedSeq == null ||
        correlation is! String) {
      return null;
    }
    return DeviceAckConfirmation(
      partitionKey: partitionKey,
      ackedSeq: ackedSeq,
      correlation: correlation,
    );
  }
}

/// Server rejection codes (C-04 §6). AHEAD → our applied exceeds the
/// server's committed view, 整备重发 (re-anchor, then claim again);
/// NON_MONOTONIC → re-read local truth and resend (reserved protocol slot:
/// the MVP03 backend never emits it, C-04 §4 — fromWire stays compatible);
/// TRANSIENT → journal unreachable, keep the existing exponential backoff
/// resending the SAME applied value (C-04 §3, fail-closed).
enum DeviceAckRejectionCode {
  nonMonotonic('ACK_REJECTED_NON_MONOTONIC'),
  ahead('ACK_REJECTED_AHEAD'),
  transient('ACK_REJECTED_TRANSIENT');

  const DeviceAckRejectionCode(this.wire);

  final String wire;

  static DeviceAckRejectionCode? fromWire(Object? value) {
    for (final code in values) {
      if (code.wire == value) return code;
    }
    return null;
  }
}

/// Rejection envelope (C-04 §6 frozen shape):
/// `{action: device_ack_rejected, partition_key, reason, correlation}`.
/// The pre-freeze dormant shape (`device_ack_error` + `error_code`) remains
/// accepted as a wire alias so dormant-era peers/tests keep parsing.
class DeviceAckRejection {
  const DeviceAckRejection({required this.code, required this.partitionKey});

  final DeviceAckRejectionCode code;
  final String partitionKey;

  static DeviceAckRejection? fromWire(Map<String, dynamic> message) {
    final action = message['action'];
    final isFrozen = action == DeviceAckProtocol.rejectedAction;
    final isLegacy = action == DeviceAckProtocol.errorAction;
    if (!isFrozen && !isLegacy) return null;
    final code = DeviceAckRejectionCode.fromWire(
      isFrozen ? message['reason'] : message['error_code'],
    );
    final partitionKey = message['partition_key'];
    if (code == null || partitionKey is! String) return null;
    return DeviceAckRejection(code: code, partitionKey: partitionKey);
  }
}

/// Protocol constants (single source of the wire action names).
abstract final class DeviceAckProtocol {
  static const String ackAction = 'device_ack';
  static const String confirmAction = 'device_ack_confirm';
  static const String rejectedAction = 'device_ack_rejected';

  /// Pre-freeze dormant alias, still parsed for compatibility.
  static const String errorAction = 'device_ack_error';
}

/// Outcome of one send attempt.
enum DeviceAckSendStatus {
  confirmed,

  /// Server rejected with ACK_REJECTED_NON_MONOTONIC.
  rejectedNonMonotonic,

  /// Server rejected with ACK_REJECTED_AHEAD.
  rejectedAhead,

  /// Server rejected with ACK_REJECTED_TRANSIENT (journal unreachable,
  /// C-04 §3): same handling as timeout — keep the entry on exponential
  /// backoff, resend the SAME applied value.
  rejectedTransient,

  /// No CONFIRM within the sender's deadline.
  timeout,

  /// Transport-level failure (connection down, encode error, ...).
  transportError,
}

class DeviceAckOutcome {
  const DeviceAckOutcome._(this.status, {this.confirmation, this.rejection});

  const DeviceAckOutcome.confirmed(DeviceAckConfirmation confirmation)
    : this._(DeviceAckSendStatus.confirmed, confirmation: confirmation);

  const DeviceAckOutcome.rejectedNonMonotonic(DeviceAckRejection rejection)
    : this._(DeviceAckSendStatus.rejectedNonMonotonic, rejection: rejection);

  const DeviceAckOutcome.rejectedAhead(DeviceAckRejection rejection)
    : this._(DeviceAckSendStatus.rejectedAhead, rejection: rejection);

  const DeviceAckOutcome.rejectedTransient(DeviceAckRejection rejection)
    : this._(DeviceAckSendStatus.rejectedTransient, rejection: rejection);

  const DeviceAckOutcome.timeout() : this._(DeviceAckSendStatus.timeout);

  const DeviceAckOutcome.transportError()
    : this._(DeviceAckSendStatus.transportError);

  /// Map a wire rejection to its outcome flavor.
  static DeviceAckOutcome rejected(DeviceAckRejection rejection) =>
      switch (rejection.code) {
        DeviceAckRejectionCode.nonMonotonic =>
          DeviceAckOutcome.rejectedNonMonotonic(rejection),
        DeviceAckRejectionCode.ahead => DeviceAckOutcome.rejectedAhead(
          rejection,
        ),
        DeviceAckRejectionCode.transient => DeviceAckOutcome.rejectedTransient(
          rejection,
        ),
      };

  final DeviceAckSendStatus status;
  final DeviceAckConfirmation? confirmation;
  final DeviceAckRejection? rejection;
}

/// Send-side seam for DEVICE_ACK (C-04 §6). The wiring card binds it to the
/// live channel via DeviceAckWsSender.
abstract interface class DeviceAckSender {
  Future<DeviceAckOutcome> send(DeviceAckFrame frame);
}

/// Canonical 64-bit seq parser for stringified wire values
/// (safeParseBigIntJson semantics). Accepts only canonical non-negative
/// decimal strings; digits are range-checked against Dart's 64-bit int via
/// int.tryParse overflow.
int? parseSeqString(Object? value) {
  if (value is int && value >= 0) return value;
  if (value is! String) return null;
  if (value.isEmpty) return null;
  // Canonical form only: no sign, no leading zeros (except "0" itself).
  if (value.length > 1 && value.startsWith('0')) return null;
  if (!RegExp(r'^[0-9]+$').hasMatch(value)) return null;
  return int.tryParse(value);
}
