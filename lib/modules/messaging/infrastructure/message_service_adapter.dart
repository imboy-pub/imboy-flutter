import 'package:imboy/modules/messaging/domain/message_models.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/e2ee/attachment_seal_policy.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/protocol/delete_everyone_request.dart';
import 'package:imboy/service/server_ack_receipts.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/utils/conversation_uk3_generator.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';

typedef SendDeletion = Future<bool> Function({
  required String type,
  required String peerId,
  required String messageId,
  required String uid,
  required bool Function() isCurrent,
});

/// Temporary adapter that exposes a stable module contract while delegating to
/// the legacy message services.
class MessageServiceAdapter {
  MessageServiceAdapter({MessageService? service, SendDeletion? sendDeletion})
    : _service = service ?? MessageService.instance,
      _sendDeletion = sendDeletion ?? DeleteEveryoneRequest.send;

  final SendDeletion _sendDeletion;

  static final MessageServiceAdapter instance = MessageServiceAdapter();

  final MessageService _service;

  MessageRepo getMessageRepo(String type) => _service.getMessageRepo(type);

  bool get isOnline => _service.isOnline;

  Stream<bool> get onlineStatusStream => _service.onlineStatusStream;

  Future<void> processMessage(String type, Map<String, dynamic> data) =>
      _service.processMessage(type, data);

  Future<void> addLocalMsg({
    required String media,
    required bool caller,
    required String msgId,
    required ContactModel peer,
  }) => _service.addLocalMsg(
    media: media,
    caller: caller,
    msgId: msgId,
    peer: peer,
  );

  Future<void> changeLocalMsgState(
    String msgId,
    int state, {
    int startAt = -1,
    int endAt = -1,
  }) => _service.changeLocalMsgState(
    msgId,
    state,
    startAt: startAt,
    endAt: endAt,
  );

  Future<bool> sendDeleteForEveryone(
    String messageId,
    String type,
    String peerId,
  ) async {
    final account = AccountPreferences.capture();
    final uid = account.owner.uid;
    if (!account.isCurrent ||
        (type != 'C2C' && type != 'C2G') ||
        channelDecimalId(uid) != uid ||
        channelDecimalId(peerId) != peerId ||
        (type == 'C2C' && uid == peerId) ||
        messageId.isEmpty) {
      return false;
    }

    final row = await getMessageRepo(type)
        .find(messageId, includeConversationSequence: true);
    if (!account.isCurrent ||
        row == null ||
        row.id != messageId ||
        row.type != type ||
        row.fromId != uid ||
        row.isAuthor != 1 ||
        row.toId != peerId ||
        row.conversationUk3 !=
            ConversationUk3Generator.generateSmart(
              type: type,
              currentUserId: uid,
              peerId: peerId,
            ) ||
        !_hasDeletableOriginal(row, account)) {
      return false;
    }

    final accepted = await _sendDeletion(
      type: type,
      peerId: peerId,
      messageId: messageId,
      uid: uid,
      isCurrent: () => account.isCurrent,
    );
    return accepted && account.isCurrent;
  }

  bool _hasDeletableOriginal(MessageModel row, AccountPreferences account) {
    final payload = row.payload;
    if (!MessageType.allTypes.contains(row.msgType) ||
        (row.action?.isNotEmpty ?? false) ||
        (row.e2ee?.isNotEmpty ?? false) ||
        payload is! Map ||
        payload['conversation_kind'] != null ||
        payload['conversation_id'] != null ||
        AttachmentSealPolicy.isSealedPayloadDeep(
          payload,
          msgType: row.msgType,
        )) {
      return false;
    }

    // An older local "sent" can mean only a socket write. Require server evidence.
    return switch (row.status) {
      IMBoyMessageStatus.delivered || IMBoyMessageStatus.seen => true,
      IMBoyMessageStatus.sent =>
        (row.convSeq ?? 0) > 0 ||
            ServerAckReceipts.contains(
              account.owner.uid,
              account.session.generation,
              row.id,
              row.conversationUk3,
            ),
      _ => false,
    };
  }

  Future<bool> sendRevokeMessage(String messageId, String messageType) =>
      _service.sendRevokeMessage(messageId, messageType);

  Future<bool> sendEditMessage(
    String messageId,
    String messageType,
    String newContent,
  ) => _service.sendEditMessage(messageId, messageType, newContent);

  bool canRevokeMessage(MessageModel msg) => _service.canRevokeMessage(msg);

  bool canEditMessage(MessageModel msg) => _service.canEditMessage(msg);

  Future<void> sendInputStatus({
    required String conversationUk3,
    required String toId,
    required String chatType,
    required TypingStatus status,
  }) => _service.sendInputStatus(
    conversationUk3: conversationUk3,
    toId: toId,
    chatType: chatType,
    status: status,
  );

  /// 标记消息为已读（轻量版，仅操作本地数据库，不触发 UI Provider 刷新）
  ///
  /// 适用于非 Widget 上下文（如 WebRTC 来电处理），避免 Riverpod 依赖。
  Future<bool> markAsRead(
    String type,
    String peerId,
    List<String> msgIds,
  ) async {
    if (msgIds.isEmpty) return false;
    final db = await SqliteService.to.db;
    if (db == null) return false;

    final c = await ConversationRepo().findByPeerId(type, peerId);
    if (c == null) return false;

    final tb = MessageRepo.getTableName(c.type);
    final newUnread = c.unreadNum - msgIds.length;
    c.unreadNum = newUnread > 0 ? newUnread : 0;

    return db.transaction((txn) async {
      await txn.update(
        ConversationRepo.tableName,
        {ConversationRepo.unreadNum: c.unreadNum},
        where: '${ConversationRepo.id}=?',
        whereArgs: [c.id],
      );
      for (final id in msgIds) {
        await txn.update(
          tb,
          {MessageRepo.status: IMBoyMessageStatus.seen},
          where: '${MessageRepo.id}=?',
          whereArgs: [id],
        );
      }
      return true;
    });
  }
}
