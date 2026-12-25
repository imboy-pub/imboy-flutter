import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:imboy/component/helper/datetime.dart' show DateTimeHelper;
import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/service/device_sync/device_sync_ack_protocol.dart';
import 'package:imboy/service/websocket.dart';
import 'package:xid/xid.dart';

/// WS transport binding for DEVICE_ACK (M08A, C-04 contract freeze §6).
///
/// UPLINK: a standard v2 JSON business frame
/// `{"id":xid,"type":"C2C","action":"device_ack","payload":{...toWire
/// fields...}}` sent through [WebSocketService.sendDirect] with the minimal
/// `_isDirectControl` whitelist extension (see the card report for the
/// choice rationale: ACK control frames must not enter the message outbox /
/// SERVER_ACK retry protocol — the same direct-control discipline as the
/// sibling `journal_c2c_lease` frame).
///
/// DOWNLINK: WebSocketService._dispatchBusinessMessage intercepts
/// `device_ack_confirm` / `device_ack_rejected` actions BEFORE any generic
/// ACK/SERVER_ACK tracking or event-bus fanout and hands them to
/// [handleDownlinkFrame], which resolves the pending send future by
/// `partition_key`. The retry queue enforces its own send timeout; a lost
/// CONFIRM simply leaves the entry on backoff (fail-closed, C-04 §3).
///
/// Dormancy: this sender is only constructed while the
/// `journal_device_cursor` manifest contract is active; with no contract
/// nothing in the app ever builds or sends a device_ack frame.
class DeviceAckWsSender implements DeviceAckSender {
  DeviceAckWsSender({bool Function(String raw)? sendDirect})
    : _sendDirect =
          sendDirect ?? ((raw) => WebSocketService.to.sendDirect(raw));

  final bool Function(String raw) _sendDirect;

  /// In-flight send futures keyed by partition_key (one coalesced claim per
  /// cursor, mirroring DeviceAckRetryQueue's per-cursor entry model).
  final Map<String, Completer<DeviceAckOutcome>> _pending = {};

  @visibleForTesting
  int get pendingCount => _pending.length;

  @override
  Future<DeviceAckOutcome> send(DeviceAckFrame frame) async {
    final partitionKey = frame.partitionKey;
    if (partitionKey.isEmpty) {
      return const DeviceAckOutcome.transportError();
    }
    final completer = Completer<DeviceAckOutcome>();
    // Any stale completer for this partition (e.g. a timed-out earlier
    // attempt) is superseded; the queue already accounted for that attempt.
    _pending[partitionKey] = completer;
    final wire = frame.toWire()..remove('action');
    final envelope = jsonEncode(<String, dynamic>{
      'id': Xid().toString(),
      'type': 'C2C',
      'action': DeviceAckProtocol.ackAction,
      // 兼容仍按通用 C2C 内容帧校验信封的旧服务端：补齐非权威外层字段。
      // 新服务端对 action=device_ack 豁免这些字段，且身份权威始终来自
      // 会话认证上下文（journal_auth_context），不采信这里的 from/to。
      'from': frame.uid,
      'to': frame.uid,
      'msg_type': 'text',
      'payload': wire,
      'created_at': DateTimeHelper.millisecond(),
    });
    var sent = false;
    try {
      sent = _sendDirect(envelope);
    } on Object catch (e) {
      iPrint('[device_ack] send failed: ${e.runtimeType}');
      sent = false;
    }
    if (!sent) {
      if (identical(_pending[partitionKey], completer)) {
        _pending.remove(partitionKey);
      }
      return const DeviceAckOutcome.transportError();
    }
    return completer.future;
  }

  /// Downlink router for `device_ack_confirm` / `device_ack_rejected`
  /// frames (called from WebSocketService._dispatchBusinessMessage).
  /// Malformed frames and frames without a matching pending send are
  /// dropped — they never fabricate an outcome.
  void handleDownlinkFrame(Map<String, dynamic> message) {
    final confirmation = DeviceAckConfirmation.fromWire(message);
    if (confirmation != null) {
      _pending
          .remove(confirmation.partitionKey)
          ?.complete(DeviceAckOutcome.confirmed(confirmation));
      return;
    }
    final rejection = DeviceAckRejection.fromWire(message);
    if (rejection != null) {
      _pending
          .remove(rejection.partitionKey)
          ?.complete(DeviceAckOutcome.rejected(rejection));
      return;
    }
    iPrint(
      '[device_ack] dropped malformed/mismatched downlink frame '
      '[${jsonEncode(message).length} bytes]',
    );
  }

  /// Teardown (account switch / logout): fail every pending send so queued
  /// attempts resolve deterministically instead of hanging on the socket's
  /// ghost.
  void dispose() {
    for (final completer in _pending.values) {
      if (!completer.isCompleted) {
        completer.complete(const DeviceAckOutcome.transportError());
      }
    }
    _pending.clear();
  }
}
