import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/pending_chat_actions.dart';

import 'dart:convert';

import 'package:dio/dio.dart' show CancelToken;
import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/page/chat/chat/services/chat_archive_service.dart'
    show archiveRowToOfflineShape;
import 'package:imboy/service/browser_attachment_durability.dart';
import 'package:imboy/store/api/msg_api.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/message_preview_text.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/store/repository/offline_message_writer.dart'
    show readC2cArchiveEdit, recordC2cArchiveEdit;
import 'package:xid/xid.dart';

import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/group_edit_versions.dart';
import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:imboy/store/repository/group_revoke_facts.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
// 充血域类型统一前缀 ddd，避免与 flutter_chat_core 的 Message/MessageStatus 冲突。
import 'package:imboy/modules/identity/domain/value/user_id.dart' as ddd;
import 'package:imboy/modules/messaging/domain/message.dart' as ddd;
import 'package:imboy/modules/messaging/domain/message_status.dart' as ddd;
import 'package:imboy/service/group_session_service.dart';
import 'package:imboy/page/chat/chat/services/chat_network_service.dart';
import 'package:imboy/modules/messaging/domain/value/message_id.dart' as ddd;
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';

part 'message_actions_domain_mapping.dart';
part 'message_actions_edit.dart';
part 'message_actions_revoke_recovery.dart';

// Legacy compatibility surface. External callers should now import
// `package:imboy/modules/messaging/public.dart`; this file remains the action
// implementation behind the messaging facade until internal migration ends.
/// Temporary compatibility wrapper for the messaging module shell.
/// New callers should prefer `package:imboy/modules/messaging/public.dart`.
///
/// MessageActions
/// 消息操作功能，包含撤回、编辑等操作
/// Message operations including revoke, edit, etc.
///
/// Compatibility note:
/// New module-facing callers should prefer
/// `package:imboy/modules/messaging/public.dart`. This class stays as the
/// temporary action implementation behind the messaging module facade.
class MessageActions {
  /// 单例实例
  static MessageActions? _instance;

  /// 获取单例实例
  static MessageActions get instance {
    _instance ??= MessageActions._internal();
    return _instance!;
  }

  /// 私有构造函数
  MessageActions._internal() {
    // 消息操作模块初始化
    // Message actions module initialization
  }

  @visibleForTesting
  static Future<MessageModel?> Function(String type, String id)?
  messageLoaderForTest;

  /// 客户端已实现的 action 分发集合。
  ///
  /// 必须与 [handleActionMessage] 的 switch 分支逐项对齐：新增分支时同步加
  /// 到这里，否则该 action 会被当成「未实现」。
  ///
  /// 注意语义：**未实现的 action 不是错误**。未知 action 视为向前兼容的新
  /// 控制帧，忽略并回 ACK 是既定设计（见 inbound_ack_ordering_test 里刻意
  /// 构造的 `future-compatible-action`）。本集合用于识别另一种组合——
  /// 服务端把可渲染的**内容类型**同时写进 msg_type 和未实现的 action 时，
  /// 整条消息会被 action 分发吞掉。历史事故：转发消息写
  /// `msg_type=forward` + `action=forward`，收发双方都收不到任何东西。
  static const Set<String> knownActions = <String>{
    C2SAction.messageRead,
    C2SAction.messageReadAck,
    C2SAction.messageReaction,
    C2SAction.messageRevoke,
    C2SAction.messageRevokeAck,
    C2SAction.messageEdit,
    C2SAction.messageEditAck,
    C2SAction.messageInput,
    C2SAction.e2eeRoomKey,
  };

  /// action 是否已被客户端实现（未实现的按向前兼容忽略并回 ACK）
  static bool handlesAction(String action) => knownActions.contains(action);

  /// 该 msg_type 是否代表「一个携带内容的消息帧」
  ///
  /// 判据刻意**不看类型是否已注册**：真正的历史事故是 `forward`——它既未注册、
  /// 又被写进 action，如果这里要求「类型可渲染」才报警，最该被抓住的那一例
  /// 反而静默通过。只要服务端同时给了非空 msg_type 和客户端没实现的 action，
  /// 这条消息就一定会被 action 分发吞掉，无论类型认不认识。
  ///
  /// `custom` 是控制帧载体，排除。
  static bool isContentMsgType(String msgType) =>
      msgType.isNotEmpty && msgType != MessageType.custom;

  final MessageRetry _messageRetry = MessageRetry.instance;
  // 缓存常用仓库实例，避免重复 new。
  // Cache repository instances to avoid repeated instantiation.
  final ConversationRepo _conversationRepo = ConversationRepo();

  /// Handle action-based messages
  /// 处理基于action的消息（C2C/C2G/C2S 的消息操作）
  ///
  /// 职责：处理用户主动发起的消息操作
  /// - 消息已读：message_read
  /// - 表情回复：message_reaction
  /// - 消息撤回：message_revoke, message_revoke_ack
  /// - 消息编辑：message_edit, message_edit_ack
  ///
  /// 注意：S2C 消息的 action（服务端通知）在 MessageS2CService.switchS2C 中处理
  Future<bool> handleActionMessage(
    String action,
    Map<String, dynamic> data,
  ) async {
    iPrint(
      "🔄 处理action消息: action=$action, msgId=${data['id']}, type=${data['type']}",
    );

    try {
      switch (action) {
        case C2SAction.messageRead:
          await _handleReadAction(data);
          break;
        case C2SAction.messageReadAck:
          await _handleReadAckAction(data);
          break;
        case C2SAction.messageReaction:
          await _handleReactionAction(data);
          break;
        case C2SAction.messageRevoke:
          await _handleRevokeAction(data, isAck: false);
          break;
        case C2SAction.messageRevokeAck:
          await _handleRevokeAction(data, isAck: true);
          break;
        case C2SAction.messageEdit:
          await _handleEditAction(data, isAck: false);
          break;
        case C2SAction.messageEditAck:
          await _handleEditAction(data, isAck: true);
          break;
        case C2SAction.messageInput:
          await _handleInputAction(data);
          break;
        case C2SAction.e2eeRoomKey:
          // P0-B B4：Megolm 群会话密钥分发（不渲染、不落聊天库）
          return await GroupSessionService.to.handleRoomKeyMessage(data);
        default:
          iPrint('⚠️ [handleActionMessage] 未知的action类型: $action');
          // FL-02（LOCAL:04）：未知 action 且携带内容 msg_type（历史事故：
          // msg_type=forward + action=forward，整条消息被 action 分发吞掉且
          // 照常回 ACK）→ 返回 false 不确认：调用方不发 transport ACK，保留
          // 服务端 pending 重投/离线补拉恢复路径，不再静默丢关键内容事件。
          // 纯控制型未知 action（无内容 msg_type）维持向前兼容「忽略并回
          // ACK」既定设计（见 inbound_ack_ordering_test 的
          // future-compatible-action 用例）。
          if (isContentMsgType(data['msg_type']?.toString() ?? '')) {
            iPrint(
              '🚫 [FL-02] 未知关键 action 不确认（保留服务端待重投）: '
              'action=$action, msg_type=${data['msg_type']}, '
              'msgId=${data['id']}',
            );
            return false;
          }
      }
      return true;
    } on Object catch (e) {
      iPrint(
        '❌ [handleActionMessage] 处理action消息异常: '
        'action=$action, error=$e',
      );
      return false;
    }
  }

  Future<void> _handleReadAction(Map<String, dynamic> data) async {
    try {
      final msgType = parseModelString(data['type']);
      final payload = parseModelJsonMap(data['payload']) ?? {};
      final fromId = parseModelString(data['from']);
      final currentUid = UserRepoLocal.to.currentUid;

      if (fromId == currentUid) return;

      final idsRaw = payload['msg_ids'];
      final ids = idsRaw is List
          ? idsRaw.map((e) => e.toString()).toList()
          : <String>[];
      if (ids.isEmpty) return;

      final repo = MessageService.to.getMessageRepo(msgType);
      await _updateReadMessages(repo, ids);
    } on Object catch (e) {
      iPrint('❌ [_handleReadAction] 处理已读消息失败: ${e.runtimeType}');
      rethrow;
    }
  }

  /// 处理消息已读确认（message_read_ack）
  /// 当对方确认收到并查看了我们发送的消息时触发
  Future<void> _handleReadAckAction(Map<String, dynamic> data) async {
    try {
      final msgType = parseModelString(data['type']);
      final msgId = parseModelString(data['id']);
      final fromId = parseModelString(data['from']);
      final currentUid = UserRepoLocal.to.currentUid;

      // 只有消息发送者才需要处理已读确认
      if (fromId != currentUid) {
        iPrint(
          '⚠️ [_handleReadAckAction] 不是发送自己的消息，忽略: fromId=$fromId, currentUid=$currentUid',
        );
        return;
      }

      if (msgType.toUpperCase() == 'C2C') {
        final preferences = AccountPreferences.capture();
        await PendingChatActions.instance.settleC2cRead(
          currentUid,
          msgId,
          isCurrent: () => preferences.isCurrent,
        );
      }

      final payload = parseModelJsonMap(data['payload']) ?? {};
      final msgIdsRaw = payload['msg_ids'];
      final msgIds = msgIdsRaw is List
          ? msgIdsRaw.map((e) => e.toString()).toList()
          : <String>[];

      iPrint('📖 [_handleReadAckAction] 处理已读确认: msgId=$msgId, msgIds=$msgIds');

      if (msgIds.isEmpty) return;

      final repo = MessageService.to.getMessageRepo(msgType);
      await _updateReadMessages(repo, msgIds);
    } on Object catch (e) {
      iPrint('❌ [_handleReadAckAction] 处理已读确认失败: ${e.runtimeType}');
      rethrow;
    }
  }

  Future<void> _updateReadMessages(MessageRepo repo, List<String> ids) =>
      MessageService.to.updateReadMessages(repo, ids);

  Future<void> _handleReactionAction(Map<String, dynamic> data) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    void requireCurrent() {
      if (uid.isEmpty ||
          session.currentUid != uid ||
          !session.isCurrentSession(generation) ||
          session.isClearingSession) {
        throw StateError('reaction action session changed');
      }
    }

    try {
      requireCurrent();
      final msgType = parseModelString(data['type']);
      final payload = parseModelJsonMap(data['payload']) ?? {};

      final originalMsgId = payload['original_msg_id']?.toString() ?? '';
      final emoji = payload['emoji']?.toString() ?? '';
      final op = payload['op']?.toString() ?? '';
      final reactorId =
          payload['user_id']?.toString() ?? data['from']?.toString() ?? '';

      if (originalMsgId.isEmpty || emoji.isEmpty || reactorId.isEmpty) {
        throw const FormatException('invalid reaction action');
      }

      final repo = MessageService.to.getMessageRepo(msgType);
      final msg = await repo.find(originalMsgId);
      requireCurrent();
      if (msg == null) throw StateError('reaction target missing');

      final newPayload = Map<String, dynamic>.from(msg.payloadMap);
      final reactionsRaw = newPayload['reactions'];
      final reactions = reactionsRaw is Map<String, dynamic>
          ? reactionsRaw.cast<String, dynamic>()
          : <String, dynamic>{};
      final usersRaw = reactions[emoji];
      final users = usersRaw is List
          ? usersRaw.map((e) => e.toString()).toList()
          : <String>[];

      if (op == 'remove') {
        users.removeWhere((e) => e == reactorId);
        if (users.isEmpty) {
          reactions.remove(emoji);
        } else {
          reactions[emoji] = users;
        }
      } else {
        if (!users.contains(reactorId)) {
          users.add(reactorId);
        }
        reactions[emoji] = users;
      }

      newPayload['reactions'] = reactions;
      final updatedRows = await repo.update({
        'id': originalMsgId,
        'payload': json.encode(newPayload),
      });
      requireCurrent();
      if (updatedRows != 1) throw StateError('reaction target update failed');

      final updated = await repo.find(originalMsgId);
      requireCurrent();
      if (updated == null) throw StateError('updated reaction missing');
      final converted = await updated.toTypeMessage();
      requireCurrent();
      AppEventBus.fireData([converted], 'List<Message>');
    } on Object catch (e) {
      iPrint('❌ [_handleReactionAction] 处理消息表情失败: ${e.runtimeType}');
      rethrow;
    }
  }

  /// Handle revoke action messages
  /// 处理撤回action消息
  Future<void> _handleRevokeAction(
    Map<String, dynamic> data, {
    required bool isAck,
  }) async {
    final msgType = parseModelString(data['type']);
    final msgId = parseModelString(data['id']);
    final payload = parseModelJsonMap(data['payload']) ?? {};
    final originalMsgId = parseModelString(payload['original_msg_id']);

    iPrint(
      "🔄 处理撤回action: isAck=$isAck, msgType=$msgType, msgId=$msgId, originalMsgId=$originalMsgId",
    );

    if (isAck) {
      // 处理撤回确认
      await _processRevokeAck(data, originalMsgId);
    } else {
      // 处理撤回请求
      await _processRevokeRequest(data, originalMsgId);
    }
  }

  /// Process revoke acknowledgment
  /// 处理撤回确认
  Future<void> _processRevokeAck(
    Map<String, dynamic> data,
    String originalMsgId,
  ) async {
    final msgType = parseModelString(data['type']);
    final currentUid = UserRepoLocal.to.currentUid;
    final generation = UserRepoLocal.to.sessionGeneration;
    final owner = AccountLocalTaskOwner.capture(uid: currentUid);
    void requireCurrent() {
      if (currentUid.isEmpty ||
          AccountLocalTaskOwner.capture() != owner ||
          !UserRepoLocal.to.isCurrentSession(generation) ||
          UserRepoLocal.to.isAuthTransitioning) {
        throw StateError('revoke ACK session changed');
      }
    }

    requireCurrent();

    final revokeMsgId = parseModelString(data['id']);

    // 查找原始消息
    final repo = MessageService.to.getMessageRepo(msgType);
    final originalMsg = await repo.find(originalMsgId);
    requireCurrent();

    final sender = parseModelString(data['from']);
    final recipient = parseModelString(data['to']);
    final isMyRevoke = sender == currentUid;
    if (originalMsg == null) {
      await _recoverMissingRevoke(
        repo,
        chatType: msgType,
        messageId: originalMsgId,
        sender: sender,
        recipient: recipient,
        owner: owner,
        requireSession: requireCurrent,
      );
    } else {
      if (sender != originalMsg.fromId.toString() ||
          recipient != originalMsg.toId.toString() ||
          (msgType == 'C2C' && !isMyRevoke && recipient != currentUid)) {
        throw StateError('revoke ACK sender or target mismatch');
      }
      if (!IMBoyMessageStatus.isRevokedStatus(originalMsg.status)) {
        if (isMyRevoke) {
          await MessageActions.convertMessageToRevoked(
            originalMsg: originalMsg,
            repo: repo,
            revokeUserId: currentUid,
            isMyRevoke: true,
            requireCurrent: requireCurrent,
          );
        } else {
          await _processPeerRevoke(originalMsg, repo, data, requireCurrent);
        }
      }
    }
    await _confirmMessageActionDurable(owner.uid, requireCurrent);
    if (isMyRevoke &&
        revokeMsgId.isNotEmpty &&
        UserRepoLocal.to.currentUid == currentUid &&
        UserRepoLocal.to.isCurrentSession(generation) &&
        !UserRepoLocal.to.isClearingSession) {
      AppEventBus.fire(
        RemoveFromRetryQueueRequestedEvent(
          messageId: revokeMsgId,
          messageType: msgType,
          reason: 'revoked',
          ownerUid: currentUid,
          sessionGeneration: generation,
        ),
      );
    }
  }

  /// Process revoke request
  /// 处理撤回请求
  Future<void> _processRevokeRequest(
    Map<String, dynamic> data,
    String originalMsgId,
  ) async {
    final msgType = parseModelString(data['type']);
    final fromId = parseModelString(data['from']);
    final currentUid = UserRepoLocal.to.currentUid;
    final generation = UserRepoLocal.to.sessionGeneration;
    void requireCurrent() {
      if (currentUid.isEmpty ||
          UserRepoLocal.to.currentUid != currentUid ||
          !UserRepoLocal.to.isCurrentSession(generation) ||
          UserRepoLocal.to.isClearingSession) {
        throw StateError('revoke request session changed');
      }
    }

    requireCurrent();

    // 只有消息接收者才需要处理撤回请求
    if (fromId == currentUid) {
      iPrint('🔄 这是自己发送的撤回请求，无需处理');
      return;
    }

    // 查找原始消息
    final repo = MessageService.to.getMessageRepo(msgType);
    final originalMsg = await repo.find(originalMsgId);
    requireCurrent();

    if (originalMsg == null) {
      throw StateError('revoke target missing');
    }
    final toId = parseModelString(data['to']);
    if (originalMsg.fromId.toString() != fromId ||
        originalMsg.toId.toString() != toId ||
        (msgType == 'C2C' && toId != currentUid)) {
      throw StateError('revoke sender or target mismatch');
    }

    // 处理对方撤回
    await _processPeerRevoke(originalMsg, repo, data, requireCurrent);
    requireCurrent();

    // 发送撤回确认 (v2.0 格式)
    final ackMessage = {
      'id': data['id'],
      'type': msgType,
      'from': currentUid,
      'to': fromId,
      // v2.0: 字段提升到顶层
      'msg_type': 'custom',
      'action': C2SAction.messageRevokeAck,
      'e2ee': '',
      'payload': {
        'original_msg_id': originalMsgId,
        'revoked_at': DateTimeHelper.millisecond(),
      },
    };

    iPrint(
      '🔄 发送撤回确认ACK (v2.0): msgId=${data['id']}, action=message_revoke_ack, original_msg_id=$originalMsgId',
    );
    AppEventBus.fire(
      WebSocketMessageSendRequestEvent(
        message: json.encode(ackMessage),
        messageId: data['id'] as String,
      ),
    );
  }

  /// 处理对方撤回消息的通用方法
  /// Process peer revoke message
  /// 使用公共辅助类 MessageActionHelpers 消除代码重复
  Future<void> _processPeerRevoke(
    MessageModel msg,
    MessageRepo repo,
    Map<String, dynamic> data,
    void Function() requireCurrent,
  ) async {
    try {
      // 使用公共静态方法处理撤回（isMyRevoke = false 表示对方撤回）
      await MessageActions.convertMessageToRevoked(
        originalMsg: msg,
        repo: repo,
        revokeUserId: data['from'] as String,
        isMyRevoke: false, // 对方撤回
        requireCurrent: requireCurrent,
      );
      requireCurrent();
    } on Object catch (e) {
      iPrint('❌ 处理对方撤回消息异常: ${e.runtimeType}');
      rethrow;
    }
  }

  /// 发送撤回消息请求
  /// Send revoke message request.
  Future<bool> sendRevokeMessage(String messageId, String messageType) async {
    final session = UserRepoLocal.to;
    final currentUid = session.currentUid;
    final generation = session.sessionGeneration;
    bool current() =>
        currentUid.isNotEmpty &&
        session.currentUid == currentUid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!current()) return false;
    try {
      final loader = messageLoaderForTest;
      final msg = await (loader != null
          ? loader(messageType, messageId)
          : MessageService.to.getMessageRepo(messageType).find(messageId));
      if (!current()) return false;

      if (msg == null) {
        iPrint('❌ 未找到要撤回的消息: messageId=$messageId');
        return false;
      }

      // 检查是否可以撤回
      if (!canRevokeMessage(msg)) {
        iPrint('❌ 消息不符合撤回条件: messageId=$messageId');
        return false;
      }

      final String toUid = msg.fromId.toString() == currentUid
          ? msg.toId.toString()
          : msg.fromId.toString();

      // v2.0: msg_type/action 字段提升到顶层
      final revokeMessage = {
        'id': Xid().toString(),
        'type': messageType,
        'from': currentUid,
        'to': toUid,
        // v2.0: 字段提升到顶层
        'msg_type': 'custom',
        'action': C2SAction.messageRevoke,
        'e2ee': '',
        'payload': {'original_msg_id': messageId},
      };
      // 声明了 journal_c2g_actions 时群撤回走 WAL 动作通道（c2gact: 序），
      // 未声明或非 C2G 时保持 message_revoke 不变。
      AppManifestService.applyC2gJournalAction(revokeMessage);

      iPrint(
        '🔄 发送撤回消息请求 (v2.0): msgId=${revokeMessage['id']}, action=message_revoke, original_msg_id=$messageId',
      );

      // 先添加到重试队列（确保消息会被重试）
      _messageRetry.addToRetryQueue(
        revokeMessage['id'].toString(),
        messageType,
      );

      // 通过事件发送消息（fire-and-forget）
      AppEventBus.fire(
        WebSocketMessageSendRequestEvent(
          message: json.encode(revokeMessage),
          messageId: revokeMessage['id'].toString(),
          sessionGeneration: generation,
        ),
      );

      return true; // 返回 true 表示已提交发送请求
    } on Object catch (e, s) {
      iPrint('❌ 发送撤回消息异常: $e; $s');
      return false;
    }
  }

  /// 发送编辑消息请求
  /// Send edit message request.
  Future<bool> sendEditMessage(
    String messageId,
    String messageType,
    String newContent,
  ) async {
    final session = UserRepoLocal.to;
    final currentUid = session.currentUid;
    final generation = session.sessionGeneration;
    bool current() =>
        currentUid.isNotEmpty &&
        session.currentUid == currentUid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!current()) return false;
    try {
      final loader = messageLoaderForTest;
      final msg = await (loader != null
          ? loader(messageType, messageId)
          : MessageService.to.getMessageRepo(messageType).find(messageId));
      if (!current()) return false;

      if (msg == null) {
        iPrint('❌ 未找到要编辑的消息: messageId=$messageId');
        return false;
      }

      // 检查是否可以编辑
      if (!canEditMessage(msg)) {
        iPrint('❌ 消息不符合编辑条件: messageId=$messageId');
        return false;
      }

      // v2.0: msg_type/action 字段提升到顶层
      final editMessage = {
        'id': Xid().toString(),
        'type': messageType,
        'from': currentUid,
        'to': msg.fromId.toString() == currentUid
            ? msg.toId.toString()
            : msg.fromId.toString(),
        // v2.0: 字段提升到顶层
        'msg_type': 'text',
        'action': C2SAction.messageEdit,
        'e2ee': '',
        'payload': {'original_msg_id': messageId, 'content': newContent},
      };

      iPrint(
        '🔄 发送编辑消息请求 (v2.0): msgId=${editMessage['id']}, action=message_edit, original_msg_id=$messageId',
      );

      // 统一经过 ChatNetworkService，确保 E2EE 策略、加密失败和重试
      // 语义与普通内容消息一致；服务端只会看到 edit_of 元数据。
      return await const ChatNetworkService().sendMessage(editMessage);
    } on Object catch (e, s) {
      iPrint("❌ 发送编辑消息异常: $e; $s");
      return false;
    }
  }

  bool _hasEncryptedEnvelope(Map<String, dynamic> data) {
    final e2ee = data['e2ee'];
    if (e2ee is Map) return e2ee.isNotEmpty;
    return e2ee is String && e2ee.isNotEmpty;
  }

  /// 检查消息是否可以撤回
  /// Check if message can be revoked.
  bool canRevokeMessage(MessageModel msg) {
    try {
      // 撤回资格由领域模型判定。此处映射本地消息并注入当前用户和时间。
      final now = DateTime.fromMillisecondsSinceEpoch(
        DateTimeHelper.millisecond(),
      );
      final ok = _toDomainMessage(msg)
          .canRevoke(currentUid: _currentUserId(), now: now);
      if (!ok) {
        iPrint('❌ 消息不满足撤回条件: messageId=${msg.id}, status=${msg.status}');
      }
      return ok;
    } on Object catch (e, s) {
      iPrint("❌ 检查撤回条件异常: $e; $s");
      return false;
    }
  }

  /// 检查消息是否可以编辑
  /// Check if message can be edited.
  bool canEditMessage(MessageModel msg) {
    try {
      // 编辑资格由领域模型判定。此处映射本地消息并注入当前用户和时间。
      final now = DateTime.fromMillisecondsSinceEpoch(
        DateTimeHelper.millisecond(),
      );
      final ok = _toDomainMessage(msg)
          .canEdit(currentUid: _currentUserId(), now: now);
      if (!ok) {
        iPrint('❌ 消息不满足编辑条件: messageId=${msg.id}, status=${msg.status}');
      }
      return ok;
    } on Object catch (e, s) {
      iPrint("❌ 检查编辑条件异常: $e; $s");
      return false;
    }
  }

  /// 当前登录用户 ID 值对象（未登录/空串时 UserId.parse 抛错，由调用方 try 捕获
  /// → 返回 false，与原 `fromId != currentUid` 不匹配的行为等价）。  /// 处理输入状态消息
  Future<void> _handleInputAction(Map<String, dynamic> data) async {
    try {
      final msgType = parseModelString(data['type']);
      final fromId = parseModelString(data['from']);
      final payload = parseModelJsonMap(data['payload']) ?? {};
      final statusStr = payload['status']?.toString() ?? 'start';

      final currentUid = UserRepoLocal.to.currentUid;
      if (fromId == currentUid) return;

      final TypingStatus status = statusStr == 'stop'
          ? TypingStatus.stop
          : TypingStatus.start;

      // 获取 conversationUk3
      // 如果是 C2C，conversationUk3 应该由 fromId 决定（因为是对方发来的）
      // 如果是 C2G，conversationUk3 应该由 toId (groupId) 决定
      String conversationUk3 = '';
      if (msgType == 'C2C') {
        // C2C: peerId 就是对方ID (fromId)
        // uk3 = ConversationModel.getUk3(msgType, fromId, currentUid)
        // 但这里为了简便，我们直接使用 ConversationModel 的辅助方法或者通过 Repo 查找
        final conv = await _conversationRepo.findByPeerId(msgType, fromId);
        if (conv != null) {
          conversationUk3 = conv.uk3;
        }
      } else if (msgType == 'C2G') {
        final groupId = parseModelString(data['to']);
        final conv = await _conversationRepo.findByPeerId(msgType, groupId);
        if (conv != null) {
          conversationUk3 = conv.uk3;
        }
      }

      if (conversationUk3.isNotEmpty) {
        AppEventBus.fire(
          MessageTypingEvent(
            conversationUk3: conversationUk3,
            typierId: fromId,
            status: status,
          ),
        );
        // iPrint('✅ [INPUT] 触发输入状态事件: from=$fromId, status=$status');
      }
    } on Object catch (e) {
      iPrint('❌ [_handleInputAction] 处理输入状态异常: ${e.runtimeType}');
      rethrow;
    }
  }

  /// 发送输入状态
  /// Send input status (typing/stopped)
  Future<void> sendInputStatus({
    required String conversationUk3,
    required String toId,
    required String chatType,
    required TypingStatus status,
  }) async {
    try {
      final currentUid = UserRepoLocal.to.currentUid;
      final statusStr = status == TypingStatus.start ? 'start' : 'stop';

      // 统一走 JSON action=message_input（后端 registry 路由 c2c_input 转发）。
      // 曾有的 0x25 二进制分支：后端从无该帧类型路由（收到即回
      // unsupported_frame_type ERROR 帧），toId 为数字 TSID 时必然抢跑，
      // typing 在 v2 连接上从未生效，已删除。
      final inputMessage = {
        'id': Xid().toString(),
        'type': chatType,
        'from': currentUid,
        'to': toId,
        'msg_type': 'custom',
        'action': C2SAction.messageInput,
        'e2ee': '',
        'payload': {'status': statusStr},
      };

      // iPrint('🔄 发送输入状态: $statusStr, to=$toId');

      // 通过事件发送消息（fire-and-forget）
      AppEventBus.fire(
        WebSocketMessageSendRequestEvent(
          message: json.encode(inputMessage),
          messageId: inputMessage['id'].toString(),
        ),
      );
    } on Object catch (e, s) {
      iPrint('❌ [sendInputStatus] 发送异常: $e; $s');
    }
  }

  // ============================================
  // 公共静态方法（供 MessageS2CService 调用）
  // ============================================

  /// 将消息转换为撤回提示
  ///
  /// 用于：
  /// - MessageActions._processPeerRevoke: 用户撤回自己的消息
  /// - MessageS2CService._handleC2CRevoke: 服务端通知对方撤回了消息
  ///
  /// 参数：
  /// - [originalMsg]: 原始消息
  /// - [repo]: 消息仓库
  /// - [revokeUserId]: 执行撤回操作的用户ID
  /// - [originalText]: 原始消息文本（可选，优先从消息中获取）
  /// - [isMyRevoke]: 是否为自己撤回（默认 true）
  static Future<void> convertMessageToRevoked({
    required MessageModel originalMsg,
    required MessageRepo repo,
    required String revokeUserId,
    String? originalText,
    bool isMyRevoke = false,
    void Function()? requireCurrent,
  }) async {
    try {
      final session = UserRepoLocal.to;
      final ownerUid = session.currentUid;
      final generation = session.sessionGeneration;
      void checkSession() {
        requireCurrent?.call();
        if (ownerUid.isEmpty ||
            session.currentUid != ownerUid ||
            !session.isCurrentSession(generation) ||
            session.isClearingSession) {
          throw StateError('revoke session changed');
        }
      }

      checkSession();
      // 获取联系人信息（静态方法中创建新的仓库实例）
      final contactRepo = ContactRepo();
      final contact = await contactRepo.findByUid(revokeUserId);
      checkSession();
      iPrint("🔄 获取联系人信息: ${contact?.nickname ?? '未知用户'}");

      // 根据撤回类型设置状态码
      final revokeStatus = isMyRevoke
          ? IMBoyMessageStatus
                .myRevoked // 31: 自己撤回
          : IMBoyMessageStatus.peerRevoked; // 30: 对方撤回

      iPrint(
        '🔄 处理撤回消息: originalMsgId=${originalMsg.id}, '
        'isMyRevoke=$isMyRevoke, status=$revokeStatus',
      );

      // 更新数据库
      // WebSocket API v2.0: msg_type 保留原始内容类型，status 标识撤回状态
      final database = await SqliteService.to.db;
      checkSession();
      if (database == null) throw StateError('revoke database unavailable');
      final updatedConv = await database.transaction((txn) async {
        checkSession();
        final current = await repo.find(originalMsg.id.toString(), txn: txn);
        checkSession();
        if (current == null ||
            current.fromId != originalMsg.fromId ||
            current.toId != originalMsg.toId ||
            current.type != originalMsg.type ||
            current.msgType != originalMsg.msgType) {
          throw StateError('revoke target changed');
        }
        if (IMBoyMessageStatus.isRevokedStatus(current.status)) return null;
        final newPayload = <String, dynamic>{
          'peer_name': contact?.nickname ?? '',
          'text': originalText ?? current.payload['text'] ?? '',
          'revoke_time': DateTimeHelper.millisecond(),
          'revoke_user': revokeUserId,
        };
        final rows = await repo.update({
          'id': current.id,
          'status': revokeStatus,
          'payload': json.encode(newPayload),
        }, txn: txn);
        checkSession();
        if (rows != 1) throw StateError('revoke target update failed');
        await repo.redactRevokedPersonalQuote(
          sourceId: current.id,
          conversationKey: current.conversationUk3,
          txn: txn,
        );
        checkSession();
        final peerId =
            current.type == 'C2C' && current.fromId.toString() != ownerUid
            ? current.fromId.toString()
            : current.toId.toString();
        if (peerId.isEmpty || current.type == null) return null;
        final conversations = ConversationRepo();
        final conversation = await conversations.findByPeerId(
          current.type!,
          peerId,
          txn: txn,
        );
        checkSession();
        if (conversation == null) return null;
        final latest = conversation.lastMsgId == current.id;
        final watermark = conversation.payload?['last_read_auto_id'];
        final wasUnread =
            current.type == 'C2C' &&
            current.isAuthor == 0 &&
            (current.status ?? IMBoyMessageStatus.seen) <
                IMBoyMessageStatus.seen &&
            current.autoId > (int.tryParse('$watermark') ?? 0) &&
            conversation.unreadNum > 0;
        if (!latest && !wasUnread) return null;
        final conversationRows = await conversations.updateById(
          conversation.id,
          {
            if (wasUnread)
              ConversationRepo.unreadNum: conversation.unreadNum - 1,
            if (latest) ...{
              ConversationRepo.lastMsgStatus: revokeStatus,
              ConversationRepo.payload: {
                ...ConversationRepo.retainedSettingsPayload(
                  conversation.payload,
                ),
                ...newPayload,
              },
            },
          },
          txn: txn,
        );
        checkSession();
        if (conversationRows != 1) {
          throw StateError('revoke conversation update failed');
        }
        final updated = await conversations.findById(conversation.id, txn: txn);
        checkSession();
        if (updated == null) throw StateError('revoke conversation missing');
        return updated;
      });
      checkSession();
      SqliteService.to.clearQueryCache(repo.tableName);
      if (updatedConv != null) AppEventBus.fireData(updatedConv);

      // 重新获取更新后的消息
      final updatedMsg = await repo.find(originalMsg.id.toString());
      checkSession();
      if (updatedMsg == null) throw StateError('revoked message missing');
      iPrint('🔄 重新获取更新后的消息成功: msgId=${updatedMsg.id}');

      final updatedMessage = await updatedMsg.toTypeMessage();
      checkSession();
      iPrint('🔄 触发撤回消息更新事件: msgId=${updatedMsg.id}');

      AppEventBus.fireData([updatedMessage], 'List<Message>');
    } on Object catch (e) {
      iPrint('❌ [convertMessageToRevoked] 处理异常: ${e.runtimeType}');
      rethrow;
    }
  }

  /// Delete a C2C row; persisted self-notices bind its scope with [peerId].
  static Future<void> handleC2CDeleteMessage({
    required String oldMsgId,
    required String from,
    required String to,
    Object? peerId,
  }) async {
    final uid = UserRepoLocal.to.currentUid;
    if (uid != from && uid != to) {
      throw const FormatException('delete frame has no current participant');
    }
    var peer = uid == from ? to : from;
    if (from == to) {
      peer = channelDecimalId(peerId) ?? '';
      if (peer.isEmpty || peer == uid || peer != peerId) {
        throw const FormatException('self notice requires a distinct peer ID');
      }
    }
    await _deleteMessageForEveryone(
      oldMsgId: oldMsgId,
      type: 'C2C',
      peerId: peer,
      author: from,
    );
  }

  /// Delete the persisted group row even when no chat page is open.
  static Future<void> handleC2GDeleteMessage({
    required String oldMsgId,
    required String groupId,
    String? author,
  }) => _deleteMessageForEveryone(
    oldMsgId: oldMsgId,
    type: 'C2G',
    peerId: groupId,
    author: author,
  );

  static Future<void> _deleteMessageForEveryone({
    required String oldMsgId,
    required String type,
    required String peerId,
    required String? author,
  }) async {
    if (oldMsgId.isEmpty || peerId.isEmpty) {
      throw const FormatException('delete frame requires message and peer');
    }
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    final owner = AccountLocalTaskOwner.capture(uid: uid);
    void requireCurrent() {
      if (uid.isEmpty ||
          AccountLocalTaskOwner.capture() != owner ||
          !session.isCurrentSession(generation) ||
          session.isAuthTransitioning) {
        throw StateError('delete action session changed');
      }
    }

    requireCurrent();
    final repo = MessageRepo(tableName: MessageRepo.getTableName(type));
    final conversation = await MessageRepo.runInFtsTransaction((txn) async {
      requireCurrent();
      final original = await repo.find(oldMsgId, txn: txn);
      requireCurrent();
      var conversation = await ConversationRepo().findByPeerId(
        type,
        peerId,
        txn: txn,
      );
      requireCurrent();
      if (original != null) {
        final originalPeer = type == 'C2G' || original.fromId.toString() == uid
            ? original.toId.toString()
            : original.fromId.toString();
        if (originalPeer != peerId ||
            (author != null && original.fromId.toString() != author) ||
            (type == 'C2C' && original.fromId != uid && original.toId != uid)) {
          throw const FormatException('delete frame conversation mismatch');
        }
        final removed = await repo.delete(oldMsgId, txn: txn);
        requireCurrent();
        if (removed != 1) throw StateError('delete target not removed');
      }
      await LocalMessageHide.record(
        txn,
        owner.storageDigest,
        repo.tableName,
        oldMsgId,
        peer: peerId,
        author: author,
        requiresPfv3: original?.e2ee?['meta_version'] == 3,
      );
      requireCurrent();
      if (conversation != null && conversation.lastMsgId == oldMsgId) {
        final previous = await txn.query(
          repo.tableName,
          columns: [
            MessageRepo.id,
            MessageRepo.createdAt,
            MessageRepo.msgType,
            MessageRepo.status,
            MessageRepo.payload,
          ],
          where: '${MessageRepo.conversationUk3} = ?',
          whereArgs: [conversation.uk3],
          orderBy: '${MessageRepo.createdAt} DESC, ${MessageRepo.autoId} DESC',
          limit: 1,
        );
        requireCurrent();
        final row = previous.isEmpty ? null : previous.single;
        final body = parseModelJsonMap(row?[MessageRepo.payload]) ?? {};
        // The old head payload contains message text as well as local
        // preferences. Carry only preferences forward, never deleted content.
        final payload = <String, dynamic>{
          ...body,
          ...ConversationRepo.retainedSettingsPayload(conversation.payload),
        };
        final msgType = parseModelString(row?[MessageRepo.msgType]);
        final status = parseModelInt(row?[MessageRepo.status]);
        final values = <String, dynamic>{
          ConversationRepo.lastMsgId: parseModelString(row?[MessageRepo.id]),
          ConversationRepo.lastTime: parseModelInt(row?[MessageRepo.createdAt]),
          ConversationRepo.lastMsgStatus: status,
          ConversationRepo.msgType: msgType,
          ConversationRepo.subtitle: row == null
              ? ''
              : messagePreviewText(
                  IMBoyMessageStatus.isRevokedStatus(status)
                      ? 'revoked'
                      : msgType,
                  body,
                ),
          ConversationRepo.payload: jsonEncode(payload),
        };
        await ConversationRepo().updateById(conversation.id, values, txn: txn);
        conversation = await ConversationRepo().findById(
          conversation.id,
          txn: txn,
        );
        requireCurrent();
      }
      return conversation;
    });
    requireCurrent();
    SqliteService.to.clearQueryCache(repo.tableName);
    // No model conversion/network lookup is needed for a removal. Replays
    // still notify the page, including when the row was already removed.
    if (conversation != null) {
      AppEventBus.fireData(conversation);
      AppEventBus.fire(
        ChatExtendEvent(
          type: 'delete_msg',
          payload: {'conversation': conversation, 'message_id': oldMsgId},
        ),
      );
    }
  }

  static Future<void> handleNotAFriendError({
    required String? msgId,
    required String chatType,
  }) => _handleSendRejection(
    msgId: msgId,
    reason: 'not_a_friend',
    errorMessage: t.chat.notFriendCannotSend,
  );

  static Future<void> handleDenylistError({
    required String? msgId,
    required String chatType,
  }) => _handleSendRejection(
    msgId: msgId,
    reason: 'in_denylist',
    errorMessage: t.common.chatErrorInDenylist,
  );

  /// S2C is the error envelope's type, not the original message's table.
  /// Persist failure before stopping retries or acknowledging the rejection.
  static Future<void> _handleSendRejection({
    required String? msgId,
    required String reason,
    required String errorMessage,
  }) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    void requireCurrent() {
      if (uid.isEmpty ||
          session.currentUid != uid ||
          !session.isCurrentSession(generation) ||
          session.isAuthTransitioning) {
        throw StateError('send rejection session changed');
      }
    }

    requireCurrent();
    if (msgId != null && msgId.isNotEmpty) {
      final database = await SqliteService.to.db;
      requireCurrent();
      if (database == null) throw StateError('rejection database unavailable');
      for (final type in ['C2C', 'C2G', 'C2S']) {
        final repo = MessageRepo(tableName: MessageRepo.getTableName(type));
        final original = await repo.find(msgId);
        requireCurrent();
        if (original == null) continue;
        if (original.fromId.toString() != uid) {
          throw const FormatException('rejected message belongs to a peer');
        }
        final updated = await MessageService.to.updateStatus(
          repo,
          msgId,
          IMBoyMessageStatus.error,
        );
        requireCurrent();
        if (updated == null) throw StateError('rejected message not updated');
        AppEventBus.fire(
          RemoveFromRetryQueueRequestedEvent(
            messageId: msgId,
            messageType: type,
            ownerUid: uid,
            sessionGeneration: generation,
            reason: reason,
          ),
        );
        try {
          final message = await updated.toTypeMessage();
          requireCurrent();
          AppEventBus.fireData([message], 'List<Message>');
        } on Object catch (error) {
          requireCurrent();
          iPrint('send rejection UI update failed: ${error.runtimeType}');
        }
        break;
      }
    }
    requireCurrent();
    AppEventBus.fire(AppErrorEvent(message: errorMessage, errorType: reason));
  }
}
