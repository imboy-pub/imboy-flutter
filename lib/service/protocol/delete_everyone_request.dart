import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:imboy/component/helper/datetime.dart' show DateTimeHelper;
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:xid/xid.dart';

/// One explicit delete intent. Only the separate WAL notice changes local data.
final class DeleteEveryoneRequest {
  DeleteEveryoneRequest._(
    this.action,
    this.peerId,
    this.messageId,
    this.partition,
  );

  final String action;
  final String peerId;
  final String messageId;
  final String partition;
  final _result = Completer<bool>();

  static final _pending = <String, DeleteEveryoneRequest>{};
  static final _event = RegExp(r'^s2cdel:[0-9A-F]{64}$');

  static Future<bool> send({
    required String type,
    required String peerId,
    required String messageId,
    required String uid,
    required bool Function() isCurrent,
  }) {
    final actor = UserRepoLocal.to;
    final generation = actor.sessionGeneration;
    return sendUsing(
      type: type,
      peerId: peerId,
      messageId: messageId,
      uid: uid,
      isCurrent: () =>
          isCurrent() &&
          actor.currentUid == uid &&
          actor.isCurrentSession(generation) &&
          actor.isLoggedIn &&
          !actor.isClearingSession &&
          !actor.isAuthTransitioning,
      write: (wire, id, current) async {
        final socket = WebSocketService.instanceOrNull;
        if (socket == null || socket.status != SocketStatus.connected) {
          return false;
        }
        return socket.sendMessage(wire, id, singleAttemptCurrent: current);
      },
    );
  }

  @visibleForTesting
  static Future<bool> sendUsing({
    required String type,
    required String peerId,
    required String messageId,
    required String uid,
    required bool Function() isCurrent,
    required Future<bool> Function(String, String, bool Function()) write,
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final kind = type.toUpperCase();
    if ((kind != 'C2C' && kind != 'C2G') ||
        (kind == 'C2C' && uid == peerId) ||
        channelDecimalId(uid) != uid ||
        channelDecimalId(peerId) != peerId ||
        messageId.trim().isEmpty ||
        utf8.encode(messageId).length > 40) {
      return false;
    }
    final id = Xid().toString();
    final action = '${kind}_DEL_EVERYONE';
    final wire = jsonEncode({
      'id': id,
      'type': 'S2C',
      'action': action,
      'from': decimalIdForWire(uid),
      'to': decimalIdForWire(peerId),
      'created_at': DateTimeHelper.millisecond(),
      'payload': {'old_msg_id': messageId},
    });
    final peers = [BigInt.parse(uid), BigInt.parse(peerId)]..sort();
    final partition = kind == 'C2G'
        ? 's2cdel:c2g:$peerId'
        : 's2cdel:c2c:${peers.join(':')}';
    final request = DeleteEveryoneRequest._(
      action,
      peerId,
      messageId,
      partition,
    );
    try {
      if (!isCurrent()) return false;
      _pending[id] = request;
      bool current() => identical(_pending[id], request) && isCurrent();
      final accepted = await write(wire, id, current)
          .then<bool>((sent) => sent ? request._result.future : false)
          .timeout(timeout, onTimeout: () => false);
      return accepted && isCurrent();
    } on Object {
      return false;
    } finally {
      _pending.remove(id);
    }
  }

  static bool isDeleteAction(Object? action) =>
      action == 'C2C_DEL_EVERYONE' || action == 'C2G_DEL_EVERYONE';

  /// A notification carries an actor, old_msg_id and a WAL event ID. Never
  /// swallow it, even if it arrives before the initiating socket's receipt.
  static bool handleReceipt(Map<String, dynamic> frame) {
    if (frame['type'] != 'S2C' ||
        !isDeleteAction(frame['action']) ||
        frame['from'] != '' ||
        frame['status'] == null ||
        frame['payload'] is! Map ||
        (frame['payload'] as Map).isNotEmpty) {
      return false;
    }
    final request = _pending[frame['id']];
    if (request != null && !request._result.isCompleted) {
      final seq = frame['s2c_seq'];
      final event = frame['journal_event_id'];
      request._result.complete(
        frame['action'] == request.action &&
            frame['status'] == 'accepted' &&
            frame['target_msg_id'] == request.messageId &&
            channelDecimalId(frame['to']) == request.peerId &&
            frame['partition_key'] == request.partition &&
            event is String &&
            _event.hasMatch(event) &&
            seq is int &&
            seq > 0,
      );
    }
    return true;
  }
}
