/// Organization direct message send/decode helpers (T22/T23).
///
/// Outbound rows live in the existing `msg_c2c` table with a domain-scoped
/// `conversation_uk3` (`ORG_DM:<orgId>:<convId>`), disjoint from personal C2C
/// keys. Sending reuses the existing Journal C2C pipeline through
/// `ChatNetworkService.sendWsMsg` (E2EE, outbox, retry, ACK).
library;

import 'dart:convert';

import 'package:xid/xid.dart';

import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/page/chat/chat/services/chat_network_service.dart';
import 'package:imboy/service/assets.dart';
import 'package:imboy/service/e2ee_service.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

class DecodedOrganizationDirectMessage {
  const DecodedOrganizationDirectMessage({
    required this.text,
    this.encrypted = false,
    this.failed = false,
    this.failureReason,
    this.attachmentPayload,
  });

  final String text;
  final bool encrypted;
  final bool failed;
  final String? failureReason;
  final Object? attachmentPayload;
}

class OrganizationDirectMessageService {
  const OrganizationDirectMessageService();

  String get _uid => UserRepoLocal.to.currentUid;

  Future<MessageModel> sendText({
    required String organizationId,
    required String conversationId,
    required String peerUserId,
    required String text,
  }) async {
    final uid = _uid;
    if (uid.isEmpty) {
      throw StateError('Organization direct send requires an active session');
    }
    if (peerUserId.isEmpty || peerUserId == uid) {
      throw ArgumentError('Invalid organization direct peer');
    }
    if (text.isEmpty) {
      throw ArgumentError('Text must not be empty');
    }
    final uk3 = organizationDirectUk3(organizationId, conversationId);
    final now = DateTimeHelper.millisecond();
    final id = AppManifestService.newTextMessageId(
      Xid().toString(),
      type: 'C2C',
      burnEnabled: false,
      isQuote: false,
    );
    final model = MessageModel(
      id,
      autoId: 0,
      type: 'C2C',
      fromId: uid,
      toId: peerUserId,
      payload: <String, dynamic>{'text': text, 'peer_id': peerUserId},
      createdAt: now,
      isAuthor: 1,
      conversationUk3: uk3,
      status: IMBoyMessageStatus.sending,
      msgType: 'text',
      action: '',
    );
    final repo = MessageRepo(tableName: MessageRepo.c2cTable);
    await repo.insert(model, outbound: true);
    await const ChatNetworkService().sendWsMsg(model);
    return model;
  }

  Future<List<MessageModel>> localMessages(String conversationUk3) async {
    final repo = MessageRepo(tableName: MessageRepo.c2cTable);
    // Locally delivered attachment authority needs the persisted server sequence.
    // Generic chat pagination retains its existing projection.
    return repo.pageForConversation(
      conversationUk3,
      0,
      200,
      includeConversationSequence: true,
    );
  }

  /// A server-delivered plaintext local row can open through the same scoped
  /// attachment grant path as history. Never promote pending, foreign or
  /// undecrypted rows to attachment authority.
  static OrganizationDirectHistoryMessage? localPlainAttachmentHistory(
    MessageModel row, {
    required String uid,
    required String organizationId,
    required String conversationId,
  }) {
    final payload = row.payload;
    final sequence = row.convSeq;
    if (uid.isEmpty ||
        organizationId.isEmpty ||
        conversationId.isEmpty ||
        row.conversationUk3 !=
            organizationDirectUk3(organizationId, conversationId) ||
        row.type != 'C2C' ||
        row.isAuthor != 0 ||
        row.toId != uid ||
        row.fromId.isEmpty ||
        row.fromId == '0' ||
        row.fromId == uid ||
        row.id.isEmpty ||
        sequence == null ||
        sequence <= 0 ||
        (row.status != IMBoyMessageStatus.delivered &&
            row.status != IMBoyMessageStatus.seen) ||
        (row.msgType != 'file' && row.msgType != 'image') ||
        (row.action != null && row.action!.isNotEmpty) ||
        (row.e2ee?.isNotEmpty ?? false) ||
        payload is! Map ||
        payload['_e2ee_failed'] == true) {
      return null;
    }
    final key = payload['uri'];
    if (key is! String || !AssetsService.isObjectKey(key)) return null;
    return OrganizationDirectHistoryMessage(
      msgId: row.id,
      conversationId: conversationId,
      from: row.fromId,
      to: row.toId,
      msgType: row.msgType!,
      payload: payload,
      createdAt: row.createdAt,
      convSeq: sequence,
      senderDid: row.senderDid,
    );
  }

  Future<List<MessageModel>> pendingMessages(String conversationUk3) async {
    final repo = MessageRepo(tableName: MessageRepo.c2cTable);
    final sending = await repo.findByStatus(
      conversationUk3,
      IMBoyMessageStatus.sending,
    );
    final failed = await repo.findByStatus(
      conversationUk3,
      IMBoyMessageStatus.error,
    );
    final rows = <String, MessageModel>{
      for (final row in sending) row.id: row,
      for (final row in failed) row.id: row,
    }.values.toList();
    rows.sort((a, b) => a.autoId.compareTo(b.autoId));
    return rows;
  }

  Future<bool> retryFailed(String messageId) =>
      MessageRetry.instance.retryMessage(messageId, 'C2C');

  Future<DecodedOrganizationDirectMessage> decodeHistory(
    OrganizationDirectHistoryMessage message,
  ) async {
    if (!message.isEncrypted) {
      return DecodedOrganizationDirectMessage(
        text: extractText(message.payload),
        encrypted: false,
        attachmentPayload: message.payload,
      );
    }
    final rawE2ee = message.e2ee;
    Map<String, dynamic>? e2ee;
    if (rawE2ee is Map) {
      e2ee = Map<String, dynamic>.from(rawE2ee);
    } else if (rawE2ee is String && rawE2ee.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawE2ee);
        if (decoded is Map) e2ee = Map<String, dynamic>.from(decoded);
      } on FormatException {
        e2ee = null;
      }
    }
    if (e2ee == null || e2ee.isEmpty) {
      return const DecodedOrganizationDirectMessage(
        text: '[加密消息]',
        encrypted: true,
        failed: true,
        failureReason: 'invalid_e2ee',
      );
    }
    final frame = <String, dynamic>{
      'id': message.msgId,
      'type': 'C2C',
      'from': message.from,
      'to': message.to,
      'msg_type': message.msgType,
      'sender_did': message.senderDid ?? '',
      'e2ee': e2ee,
      'payload': message.payload,
      'conversation_kind': kOrganizationDirectKind,
      'conversation_id': message.conversationId,
    };
    final Map<String, dynamic> result;
    if (e2ee['meta_version'] == 3) {
      result =
          await E2EEService.decryptInboundV3(data: frame) ??
          await E2EEService.decryptIncomingPayload(payload: frame);
    } else {
      result = await E2EEService.decryptIncomingPayload(payload: frame);
    }
    if (result['_e2ee_failed'] == true) {
      final reason = result['_e2ee_reason']?.toString() ?? 'decrypt_error';
      return DecodedOrganizationDirectMessage(
        text: E2EEService.e2eeFailedPlaceholderText(reason),
        encrypted: true,
        failed: true,
        failureReason: reason,
      );
    }
    return DecodedOrganizationDirectMessage(
      text: extractText(result),
      encrypted: true,
      attachmentPayload: result,
    );
  }

  static String extractText(dynamic payload) {
    dynamic body = payload;
    if (body is String && body.isNotEmpty) {
      try {
        final decoded = jsonDecode(body);
        if (decoded is Map) body = decoded;
      } on FormatException {
        return body.toString();
      }
    }
    if (body is Map) {
      for (final key in const ['text', 'quote_text', 'name']) {
        final value = body[key];
        if (value != null && value.toString().isNotEmpty) {
          return value.toString();
        }
      }
      return '[消息]';
    }
    if (body == null) return '';
    return body.toString();
  }
}
