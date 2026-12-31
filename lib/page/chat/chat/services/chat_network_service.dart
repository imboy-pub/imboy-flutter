import 'dart:convert';

import 'package:imboy/service/plaintext_text_limit.dart';

import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/config/env.dart';

import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:imboy/component/ui/app_loading.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:xid/xid.dart';

import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/image_gallery/image_gallery.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/modules/group_collab/public.dart';
import 'package:imboy/modules/messaging/public.dart';
import 'package:imboy/modules/security_privacy/public.dart'
    hide RecipientDevice;
import 'package:imboy/page/chat/chat/sqlite_chat_service.dart';
import 'package:imboy/service/app_logger.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/service/e2ee/attachment_seal_policy.dart';
import 'package:imboy/service/e2ee/crypto_store.dart';
import 'package:imboy/service/e2ee/protected_frame_v3.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/e2ee/e2ee_bootstrap.dart';
import 'package:imboy/service/e2ee/e2ee_outbound_router.dart';
import 'package:imboy/service/e2ee/e2ee_protocol.dart';
import 'package:imboy/service/e2ee/policy_gate.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/protocol/outbound_message.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/olm_session_service.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/service/group_session_service.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';

part 'chat_network_service_group.dart';
part 'chat_network_service_personal_history.dart';

/// 消息网络发送服务
///
/// 负责消息的 WebSocket 发送、E2EE 加密、重试逻辑以及
/// 添加消息到本地会话等功能。
///
/// 从 ChatNotifier 提取，保持公共 API 不变。
///
/// part 拆分（同库导出，公共 API/类名不变）：
/// - 群组操作：`chat_network_service_group.dart`（extension ChatNetworkServiceGroupOps）
/// - 个人云端历史域 API 客户端（MH-01 合同）：
///   `chat_network_service_personal_history.dart`
class ChatNetworkService {
  const ChatNetworkService();

  // ===== 添加消息到会话 =====

  /// 添加消息到会话（同时写库 + 发 WebSocket）
  /// 返回 false = 发送链失败（加密失败/策略拒发/WS 发送失败）。
  /// 消息已落库（error 或 sending 状态），调用方不得再向用户报告"发送成功"。
  Future<bool> addMessage({
    required Ref ref,
    required SqliteChatService chatService,
    required String fromId,
    required String toId,
    required String? avatar,
    required String title,
    required String type,
    required Message message,
    bool sendToServer = true,
    required Future<void> Function() syncMessagesToState,
  }) async {
    if (sendToServer &&
        message is TextMessage &&
        PlaintextTextLimit.exceeded(message.text)) {
      AppLoading.showBackendError(t.common.textTooLarge);
      return false;
    }
    iPrint(
      '📤 [ChatNetworkService.addMessage] 开始: msgId=${message.id}, type=$type, toId=$toId, sendToServer=$sendToServer',
    );
    try {
      final String subtitle = MessageModel.conversationSubtitle(message);
      final String msgType = MessageModel.conversationMsgType(message);
      final int createdAt = DateTimeHelper.millisecond();

      final ConversationRepo repo = ConversationRepo();
      ConversationModel? conversation = await repo.findByPeerId(type, toId);

      iPrint(
        '📤 [ChatNetworkService.addMessage] 会话查找: conversation=${conversation != null ? conversation.uk3 : 'null'}',
      );

      if (conversation == null) {
        conversation = await ref
            .read(conversationProvider.notifier)
            .createConversation(
              type: type,
              peerId: toId,
              avatar: avatar ?? '',
              title: title,
              subtitle: "",
              lastTime: createdAt,
            );
        iPrint('📤 [ChatNetworkService.addMessage] 创建新会话: ${conversation.uk3}');
      }

      if (conversation.id > 0) {
        final updates = <String, dynamic>{
          ConversationRepo.subtitle: subtitle,
          ConversationRepo.msgType: msgType,
          ConversationRepo.lastMsgId: message.id,
          ConversationRepo.lastTime: createdAt,
          ConversationRepo.lastMsgStatus: sendToServer ? 10 : 11,
          ConversationRepo.unreadNum: conversation.unreadNum,
          ConversationRepo.isShow: 1,
        };
        if (title.isNotEmpty) {
          updates[ConversationRepo.title] = title;
        }
        await repo.updateById(conversation.id, updates);
        iPrint(
          '📤 [ChatNetworkService.addMessage] 更新会话完成: ${conversation.uk3}',
        );
      }

      final MessageModel obj = getMsgFromTMsg(type, conversation.uk3, message);
      final String tb = MessageRepo.getTableName(conversation.type);
      iPrint(
        '📤 [ChatNetworkService.addMessage] 准备插入数据库: table=$tb, msgId=${obj.id}',
      );
      try {
        final insertResult = await (MessageRepo(tableName: tb))
            .insert(obj, outbound: sendToServer);
        iPrint(
          '📤 [ChatNetworkService.addMessage] 数据库插入完成: msgId=${obj.id}, result=$insertResult',
        );
      } catch (e) {
        // Finding 014：sqflite 异常会回显 SQL 参数（含消息预览/标题），只记类型
        iPrint(
          '❌ [ChatNetworkService.addMessage] 数据库插入异常: msgId=${obj.id}, errType=${e.runtimeType}',
        );
        rethrow;
      }

      AppEventBus.fireData(conversation);
      iPrint(
        "📤 [ChatNetworkService.addMessage] 发送事件到 EventBus: msgId=${message.id}, type: $type, toId: $toId, sendToServer=$sendToServer",
      );

      var sent = true;
      if (sendToServer) {
        iPrint('📤 [ChatNetworkService.addMessage] 准备通过 WebSocket 发送消息');
        sent = await sendWsMsg(obj);
        iPrint(
          '📤 [ChatNetworkService.addMessage] WebSocket 发送完成: msgId=${obj.id}, sent=$sent',
        );
      }

      if (message is ImageMessage) {
        ref
            .read(imageGalleryProvider.notifier)
            .pushToLast(message.id, message.source);
      }

      if (sent) {
        iPrint('✅ [ChatNetworkService.addMessage] 完成: msgId=${message.id}');
      } else {
        iPrint(
          '⛔ [ChatNetworkService.addMessage] 发送失败（已置错误状态或保留重试）: msgId=${message.id}',
        );
      }

      await syncMessagesToState();
      return sent;
    } catch (e) {
      // Finding 014：不输出异常对象与 stackTrace（可能含 payload/密文片段）
      iPrint(
        '❌ [ChatNetworkService.addMessage] 异常: msgId=${message.id}, errType=${e.runtimeType}',
      );
      rethrow;
    }
  }

  /// Present the canonical durable outbox row without persisting or dispatching again.
  Future<bool> presentAttachmentOutbox({
    required String type,
    required String peerId,
    required String conversationUk3,
    required String messageId,
    required bool Function() isCurrent,
    required Future<bool> Function(Message) present,
  }) async {
    final actor = UserRepoLocal.to;
    final uid = actor.currentUid;
    final generation = actor.sessionGeneration;
    final session = authSessionReader.current;
    final endpoint = Env().apiBaseUrl;
    bool current() =>
        authSessionReader.isCurrent(session) &&
        Env().apiBaseUrl == endpoint &&
        isCurrent() &&
        uid.isNotEmpty &&
        actor.currentUid == uid &&
        actor.isCurrentSession(generation) &&
        !actor.isAuthTransitioning;
    if (!current()) return false;
    final canonical = await _readConfirmedAttachment(
      type: type,
      peerId: peerId,
      conversationUk3: conversationUk3,
      messageId: messageId,
      uid: uid,
      current: current,
    );
    if (!current() || canonical == null) return false;
    final message = await canonical.toTypeMessage();
    if (!current()) return false;
    final refreshed = await _refreshAttachmentConversation(
      canonical,
      peerId,
      current,
    );
    if (!current() || !refreshed) return false;
    return present(message);
  }

  Future<MessageModel?> _readConfirmedAttachment({
    required String type,
    required String peerId,
    required String conversationUk3,
    required String messageId,
    required String uid,
    required bool Function() current,
  }) async {
    final db = await SqliteService.to.db;
    if (db == null || !current()) return null;
    return db.transaction((txn) async {
      final tasks = await txn.query(
        AttachmentUploadTaskRepo.tableName,
        columns: const ['stage'],
        where: 'anchor_msg_id = ? AND user_id = ?',
        whereArgs: [messageId, uid],
      );
      if (!current()) throw StateError('attachment presentation owner changed');
      if (tasks.isEmpty ||
          tasks.any(
            (task) => task['stage'] != AttachmentUploadStage.confirmed.value,
          )) {
        return null;
      }
      final model = await MessageRepo(tableName: MessageRepo.getTableName(type))
          .find(messageId, txn: txn);
      if (!current()) throw StateError('attachment presentation owner changed');
      if (model == null ||
          model.fromId.toString() != uid ||
          model.toId.toString() != peerId ||
          model.type != type ||
          model.conversationUk3 != conversationUk3) {
        return null;
      }
      return model;
    });
  }

  Future<bool> _refreshAttachmentConversation(
    MessageModel message,
    String peerId,
    bool Function() current,
  ) async {
    final db = await SqliteService.to.db;
    if (db == null || !current()) return false;
    final repo = ConversationRepo();
    final conversation = await db.transaction((txn) async {
      final row = await repo.findByPeerId(message.type!, peerId, txn: txn);
      if (!current()) throw StateError('attachment presentation owner changed');
      if (row == null || row.uk3 != message.conversationUk3) return null;
      final latest = await MessageRepo(
        tableName: MessageRepo.getTableName(message.type!),
      ).find(message.id, txn: txn);
      if (!current() || latest == null) {
        throw StateError('attachment presentation owner changed');
      }
      if (row.lastTime >= latest.createdAt && row.lastMsgId != latest.id) {
        return row;
      }
      final summary = {
        ConversationRepo.lastMsgId: latest.id,
        ConversationRepo.lastMsgStatus: latest.status,
        ConversationRepo.lastTime: row.lastTime > latest.createdAt
            ? row.lastTime
            : latest.createdAt,
        ConversationRepo.msgType: MessageModel.conversationMsgTypeFromModel(
          latest,
        ),
        ConversationRepo.subtitle: MessageModel.conversationSubtitleFromModel(
          latest,
        ),
        ConversationRepo.isShow: 1,
      };
      // Compare stored values, including NULLs that the model normalizes.
      final changed = await txn.update(
        ConversationRepo.tableName,
        summary,
        where:
            'id = ? AND (${summary.keys.map((key) => "$key IS NOT ?").join(" OR ")})',
        whereArgs: [row.id, ...summary.values],
      );
      if (!current()) throw StateError('attachment presentation owner changed');
      if (changed == 0) return row;
      final updated = await repo.findByPeerId(message.type!, peerId, txn: txn);
      if (!current()) throw StateError('attachment presentation owner changed');
      return updated;
    });
    if (!current() || conversation == null) return false;
    AppEventBus.fireData(conversation);
    return true;
  }

  // ===== 消息模型转换 =====

  /// 从UI层消息模型转换为数据库模型（可供外部调用）
  /// WebSocket API v2.0: msg_type 字段提升到顶层，payload 只包含内容
  MessageModel getMsgFromTMsg(
    String type,
    String conversationUk3,
    Message message,
  ) {
    if (message.id.isEmpty) {
      iPrint('[ERROR] getMsgFromTMsg: Message ID cannot be empty');
      throw ArgumentError('Message ID cannot be empty');
    }
    if (message.authorId.isEmpty) {
      iPrint('[ERROR] getMsgFromTMsg: Message authorId cannot be empty');
      throw ArgumentError('Message authorId cannot be empty');
    }
    if (message.createdAt == null) {
      iPrint('[ERROR] getMsgFromTMsg: Message createdAt cannot be null');
      throw ArgumentError('Message createdAt cannot be null');
    }

    Map<String, dynamic> payload = {};
    final metadata = message.metadata ?? <String, dynamic>{};

    String msgType = '';

    if (message is TextMessage) {
      msgType = 'text';
      payload = {"text": message.text};
      _cleanAndAddMetadata(payload, metadata);
    } else if (message is ImageMessage) {
      msgType = 'image';
      payload = {
        "name": message.text,
        "text": message.text,
        "size": message.size,
        "uri": message.source,
        "width": message.width,
        "height": message.height,
        "thumbhash": message.thumbhash,
      };
      _cleanAndAddMetadata(payload, metadata);
    } else if (message is FileMessage) {
      msgType = 'file';
      payload = {
        "name": message.name,
        "text": message.name,
        "size": message.size,
        "uri": message.source,
        "mime_type": message.mimeType,
        "file_hash256":
            message.metadata?["file_hash256"] ?? message.metadata?["md5"],
      };
      _cleanAndAddMetadata(payload, metadata);
    } else if (message is VideoMessage) {
      msgType = 'video';
      payload = {
        "name": message.name ?? (message.text ?? ''),
        "size": message.size,
        "uri": message.source,
        "width": message.width,
        "height": message.height,
      };
      if (message.text != null) {
        payload['text'] = message.text;
      }
      _cleanAndAddMetadata(payload, metadata);
    } else if (message is AudioMessage) {
      msgType = 'voice';
      payload = {
        "uri": message.source,
        "duration_ms": message.duration.inMilliseconds,
        "size": message.size,
      };
      if (message.text != null) {
        payload['name'] = message.text;
      }
      if (message.waveform != null) {
        payload['waveform'] = message.waveform;
      }
      _cleanAndAddMetadata(payload, metadata);
    } else if (message is TextStreamMessage) {
      msgType = 'textStream';
      payload = {"stream_id": message.streamId};
      _cleanAndAddMetadata(payload, metadata);
    } else if (message is SystemMessage) {
      msgType = 'system';
      payload = Map<String, dynamic>.from(metadata);
      payload.remove('msg_type');
      payload.remove('action');
      payload.remove('e2ee');
      payload.remove('burn_read_at');
    } else if (message is CustomMessage) {
      final customMsgType = message.metadata?['msg_type']?.toString() ?? '';
      msgType = customMsgType.isNotEmpty ? customMsgType : 'custom';
      final cleanMetadata = Map<String, dynamic>.from(message.metadata ?? {});
      cleanMetadata.remove('msg_type');
      cleanMetadata.remove('action');
      cleanMetadata.remove('e2ee');
      cleanMetadata.remove('burn_read_at');
      payload = {...cleanMetadata};
    } else {
      msgType = 'unsupported';
      iPrint(
        '[WARN] getMsgFromTMsg: 未知的消息类型: ${message.runtimeType}，默认使用 unsupported',
      );
      payload = {
        'error': 'unknown_message_type',
        'runtime_type': message.runtimeType.toString(),
      };
    }

    final String sysPrompt = parseModelString(message.metadata?['sys_prompt']);
    if (strNoEmpty(sysPrompt)) {
      payload['sys_prompt'] = sysPrompt;
    }
    payload['peer_id'] = message.metadata?['peer_id'];

    final MessageModel obj = MessageModel(
      message.id,
      autoId: 0,
      type: type,
      fromId: message.authorId,
      toId: message.metadata?['peer_id']?.toString() ?? '',
      payload: payload,
      createdAt: message.createdAt!.millisecondsSinceEpoch,
      isAuthor: message.authorId == UserRepoLocal.to.currentUid ? 1 : 0,
      conversationUk3: conversationUk3,
      status: IMBoyMessageStatus.sending,
      msgType: msgType,
      action: '',
    );
    obj.status = obj.toStatus(message.status ?? MessageStatus.sending);
    return obj;
  }

  /// 辅助：清理 metadata 并合并到 payload
  void _cleanAndAddMetadata(
    Map<String, dynamic> payload,
    Map<String, dynamic> metadata,
  ) {
    final cleanMetadata = Map<String, dynamic>.from(metadata);
    cleanMetadata.remove('msg_type');
    cleanMetadata.remove('action');
    cleanMetadata.remove('e2ee');
    // D01 冻结合同：burn_read_at 是接收端本地显示字段（已读起算倒计时起点），
    // 永不进入发送 payload——否则随重发被对端提前开烧（R05F-2）。
    cleanMetadata.remove('burn_read_at');
    payload.addAll(cleanMetadata);
  }

  // ===== WebSocket 发送 =====

  /// 判断业务消息是否必须走 E2EE。
  ///
  /// 群级 E2EE 是独立于全局策略的强制门：群详情/S2C 已确认开启时，
  /// 即使全局策略允许明文，也必须进入 [encryptPayload]。否则发送入口
  /// 会在调用 [encryptPayload] 之前直接把 C2G payload 按明文发出。
  ///
  /// LT02-SEC-01（AI-ID=B）：AI 明文豁免只经共享身份门
  /// [AiPlaintextGate]（用户显式确认绑定五元组）授权；本地徽章
  /// account_type 只能渲染 UI badge，不再单独授权明文。本路径是
  /// **UI 语境**（用户点击发送），允许触发首次确认弹窗。
  Future<bool> _shouldEncryptOutbound({
    required String chatType,
    required String toId,
    required String action,
    bool interactiveConfirm = true,
  }) async {
    // 编辑动作携带正文，必须与普通内容消息使用同一套 E2EE 策略。
    // 其它 action（已读、撤回、输入状态、ACK）仍是非内容控制帧。
    if (action.isNotEmpty && action != C2SAction.messageEdit) return false;
    return E2EEService.shouldEncryptOutgoingPayload(
      chatType,
      toId: toId,
      interactiveConfirm: interactiveConfirm,
    );
  }

  @visibleForTesting
  Future<bool> shouldEncryptOutboundForTest({
    required String chatType,
    required String toId,
    required String action,
  }) => _shouldEncryptOutbound(chatType: chatType, toId: toId, action: action);

  /// Prepare immutable existing-outbox bytes without a Ref, chat page or send.
  Future<MessageModel> prepareAttachmentOutboxMessage({
    required String type,
    required String conversationUk3,
    required Message message,
    void Function()? requireCurrent,
    Future<bool> Function()? verifyDispatch,
  }) async {
    final owner = UserRepoLocal.to;
    final uid = owner.currentUid;
    final generation = owner.sessionGeneration;
    requireCurrent?.call();
    if (message.authorId != uid) {
      throw const E2eeSecurityException('outbound_session_changed');
    }
    Future<void> verifySend() async {
      if (verifyDispatch != null && !await verifyDispatch()) {
        throw StateError('group attachment send permission denied');
      }
      _requireOutboundSession(uid, generation);
      requireCurrent?.call();
    }

    final obj = getMsgFromTMsg(type, conversationUk3, message);
    final organizationDirect = parseOrganizationDirectUk3(conversationUk3);
    final required = await _shouldEncryptOutbound(
      chatType: type,
      toId: obj.toId.toString(),
      action: '',
      interactiveConfirm: false,
    );
    _requireOutboundSession(uid, generation);
    requireCurrent?.call();
    if (!required) {
      // 终检用 bundle 感知谓词（A4FIX F3）：chat_history_bundle 的
      // descriptor 嵌在 entries[].payload 内，顶层检测不可见。
      if (AttachmentSealPolicy.isSealedPayloadDeep(
        obj.payload,
        msgType: obj.msgType,
      )) {
        throw const E2eeSecurityException('encryption_required_not_applied');
      }
      if (verifyDispatch != null) await verifySend();
      return obj;
    }
    final db = await SqliteService.to.db;
    requireCurrent?.call();
    if (db == null) throw StateError('outbox database unavailable');
    final store = CryptoStore(db);
    await store.ensureSchema();
    final cached = await store.getOutboxEntry(obj.id);
    requireCurrent?.call();
    if (cached != null && cached['status'] != 'pending') {
      throw StateError('outbox already acknowledged');
    }
    final encrypted = _requireEncryptedResult(
      cached == null
          ? await encryptPayload(
              chatType: type,
              toId: obj.toId.toString(),
              plaintextMap: obj.payloadMap,
              action: '',
              messageId: obj.id,
              messageType: obj.msgType ?? '',
              conversationKind: organizationDirect == null
                  ? null
                  : kOrganizationDirectKind,
              conversationId: organizationDirect?.conversationId,
            )
          : jsonDecode(cached['payload'] as String) as Map<String, dynamic>,
    );
    _requireOutboundSession(uid, generation);
    requireCurrent?.call();
    final metadata = Map<String, dynamic>.from(encrypted['e2ee'] as Map);
    if (metadata.isEmpty ||
        metadata['meta_version'] != 3 ||
        isDowngradedCipherRetryBlocked(
          encryptionRequired: true,
          chatType: type,
          e2ee: metadata,
        ) ||
        encrypted['payload'] != '') {
      throw const E2eeSecurityException('encryption_required_not_applied');
    }
    _validateAttachmentOutboxIdentity(obj, metadata, uid);
    if (verifyDispatch != null) await verifySend();
    if (cached == null) {
      await store.insertOutbox(id: obj.id, payload: jsonEncode(encrypted));
    }
    _requireOutboundSession(uid, generation);
    requireCurrent?.call();
    obj.payload = encrypted['payload'];
    obj.e2ee = metadata;
    obj.senderDid = deviceId;
    return obj;
  }

  void _validateAttachmentOutboxIdentity(
    MessageModel message,
    Map<String, dynamic> metadata,
    String uid,
  ) {
    final envelopes = metadata['fan_out'] == 'per_device'
        ? (metadata['devices'] as Map).values
        : [metadata];
    if (envelopes.isEmpty) throw StateError('outbox envelope missing');
    final organizationDirect = parseOrganizationDirectUk3(
      message.conversationUk3,
    );
    final scopedConversation = organizationDirect == null
        ? null
        : organizationDirectCryptoConversationId(
            organizationDirect.conversationId,
          );
    for (final envelope in envelopes) {
      final result = ProtectedFrameV3.verifyOuterEnvelope({
        'meta_version': 3,
        ...Map<String, dynamic>.from(envelope as Map),
      });
      final header = result.decodedHeader;
      if (!result.isValid ||
          header == null ||
          header['message_id'] != message.id ||
          header['sender_uid'] != uid ||
          header['sender_did'] != deviceId ||
          header['destination'] != message.toId.toString() ||
          header['message_type'] != message.msgType ||
          (scopedConversation != null &&
              header['conversation_id'] != scopedConversation)) {
        throw const E2eeSecurityException('outbox_context_mismatch');
      }
    }
  }

  /// 通过 WebSocket 发送消息（含 E2EE 加密）
  Future<bool> sendWsMsg(MessageModel obj) async {
    final session = UserRepoLocal.to;
    final ownerUid = session.currentUid;
    final generation = session.sessionGeneration;
    bool current() =>
        ownerUid.isNotEmpty &&
        session.currentUid == ownerUid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!current()) return false;
    iPrint('📤 [sendWsMsg] 开始: msgId=${obj.id}, status=${obj.status}');
    if (obj.status != IMBoyMessageStatus.sending) {
      iPrint(
        '⚠️ [sendWsMsg] 消息状态不是 sending，跳过发送: msgId=${obj.id}, status=${obj.status}',
      );
      return true;
    }

    if (PlaintextTextLimit.exceededPayload(
      msgType: obj.msgType,
      action: obj.action,
      payload: obj.payloadMap,
    )) {
      AppLoading.showBackendError(t.common.textTooLarge);
      return false;
    }

    final int clientSendTs = DateTimeHelper.millisecond();
    final Map<String, dynamic> payloadWithTs = Map<String, dynamic>.from(
      obj.payloadMap,
    );
    payloadWithTs['client_send_ts'] = clientSendTs;

    final String msgType = obj.msgType ?? '';
    final String action = obj.action ?? '';
    final orgSelection = parseOrganizationDirectUk3(obj.conversationUk3);
    final String? orgConversationId = orgSelection?.conversationId;
    final String? orgConversationKind = orgSelection == null
        ? null
        : kOrganizationDirectKind;
    Map<String, dynamic>? e2ee;
    dynamic finalPayload;

    final bool needEncrypt;
    try {
      needEncrypt = await _shouldEncryptOutbound(
        chatType: obj.type ?? 'C2C',
        toId: obj.toId.toString(),
        action: action,
      );
      if (!current()) return false;
    } on E2eeSecurityException catch (e) {
      if (!current()) return false;
      // 策略门 fail-closed 拒发。旧行为：异常直接向上穿透，
      // _addMessage 一个裸 catch 吞掉 → 用户点了发送什么都没发生（消息连
      // UI 列表都进不去），且 _pageMessages 会因此整页加载失败。
      // 现在：给可见反馈并返回 false，消息保持 sending 留在库里。
      //
      // 安全语义：这里刻意**不**调用 updateMessageStatus(error)。error 状态会
      // 亮出手动重试入口，而 MessageRetry 直接重发库里的原始（明文）报文、
      // 不再经过本策略门——把拒发消息推到那条路径等于绕开 fail-closed。
      // 保持 sending 则由 _pageMessages 在重开会话时重新走本函数（经门）发送，
      // 策略恢复后自然补发。
      iPrint('🚫 [E2EE] 策略门拒发: msgId=${obj.id}, reason=${e.reason}');
      AppLoading.showToast(getE2EEErrorMessage(e));
      return false;
    }

    if (needEncrypt) {
      try {
        final encrypted = await encryptPayload(
          chatType: obj.type ?? 'C2C',
          toId: obj.toId.toString(),
          plaintextMap: obj.payloadMap,
          action: action,
          // 必须与下方外层 msg 的 'id' / 'msg_type' 同源，否则接收侧
          // context binding 比对失败，整条消息不可读。
          messageId: obj.id,
          messageType: msgType,
          removeKeys: ['client_send_ts'],
          conversationKind: orgConversationKind,
          conversationId: orgConversationId,
        );
        if (!current()) return false;
        final protected = _requireEncryptedResult(encrypted);
        e2ee = protected['e2ee'] as Map<String, dynamic>;
        finalPayload = protected['payload'];
        // 消息先以 sending 状态落库，再在这里完成 E2EE 加密。必须把同一份
        // PFv3 元数据回写到本地记录，否则发送端当场能发出密文，但重进会话
        // 或严格验收从 msg_c2c 读取时会误判为“没有 E2EE 元数据”。
        obj.e2ee = e2ee;
        await MessageRepo(
          tableName: MessageRepo.getTableName(obj.type ?? 'C2C'),
        ).update({MessageRepo.id: obj.id, MessageRepo.e2ee: e2ee});
        if (!current()) return false;
      } catch (e) {
        if (!current()) return false;
        // Finding 014：不输出异常对象/stackTrace（加密链异常可能携带明文/密文片段）
        iPrint('❌ [E2EE] v2.0 加密失败: msgId=${obj.id}, errType=${e.runtimeType}');
        AppLogger.error(
          'E2EE加密失败(sendWsMsg) - msgId:${obj.id} msgType:${obj.type} to:${obj.toId} errType=${e.runtimeType}',
        );
        AppLoading.showToast(getE2EEErrorMessage(e));
        if (obj.id.isNotEmpty) {
          await updateMessageStatus(obj.id, IMBoyMessageStatus.error);
        }
        return false;
      }
    } else {
      // E2EE-061：descriptor 里躺着 content key。封装判定发生在**上传时**，
      // 到这里可能已经过了几秒——策略若在这中间翻成明文，照发就等于把
      // 解开附件的钥匙明文送出去，比明文附件本身更糟。故最后一刻再拦一次。
      // A4FIX F3：终检用 bundle 感知谓词——chat_history_bundle wrapper 顶层
      // 是合同字段，重封装的新 descriptor 嵌在 entries[].payload 内，顶层
      // 检测不可见；递归扫描命中即 fail-closed 拒发（消息留库待策略恢复）。
      if (AttachmentSealPolicy.isSealedPayloadDeep(
        payloadWithTs,
        msgType: msgType,
      )) {
        iPrint('🚫 [E2EE] 带 content key 的 payload 不得明文发送: msgId=${obj.id}');
        AppLoading.showToast(getE2EEErrorMessage('policy_not_initialized'));
        return false;
      }
      finalPayload = payloadWithTs;
    }

    iPrint(
      '📤 [发送 v2.0] msgId: ${obj.id}, msg_type: $msgType, action: $action, e2ee: ${e2ee != null}',
    );

    final Map<String, dynamic> msg = {
      'id': obj.id,
      'type': obj.type,
      'from': decimalIdForWire(obj.fromId),
      'to': decimalIdForWire(obj.toId),
      'msg_type': msgType,
      'action': action,
      'e2ee': e2ee,
      'payload': finalPayload,
      'created_at': obj.createdAt,
      if (orgConversationId != null) ...{
        'conversation_kind': kOrganizationDirectKind,
        'conversation_id': orgConversationId,
      },
    };

    OutboundMessage.attachPersonalQuoteReference(msg, payloadWithTs);

    if (obj.id.isEmpty) {
      iPrint('消息ID为空，无法发送');
      return false;
    }
    if (!current()) return false;
    return await sendWithRetry(obj.id, msg, sessionGeneration: generation);
  }

  /// 直接发送消息（不经过数据库），含 E2EE 加密
  Future<bool> sendMessage(Map<String, dynamic> msg) async {
    final rawPayload = msg['payload'];
    final rawType =
        msg['msg_type'] ?? (rawPayload is Map ? rawPayload['msg_type'] : null);
    final rawAction =
        msg['action'] ?? (rawPayload is Map ? rawPayload['action'] : null);
    if (PlaintextTextLimit.exceededPayload(
      msgType: rawType,
      action: rawAction,
      payload: rawPayload,
    )) {
      AppLoading.showBackendError(t.common.textTooLarge);
      return false;
    }
    final session = UserRepoLocal.to;
    final ownerUid = session.currentUid;
    final generation = session.sessionGeneration;
    bool current() =>
        ownerUid.isNotEmpty &&
        session.currentUid == ownerUid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!current()) return false;
    final String chatType = msg['type']?.toString() ?? '';
    final String msgAction = msg['action']?.toString() ?? '';
    final String? msgId = msg['id']?.toString();
    String? orgConversationId;
    if (msg.containsKey('conversation_kind') ||
        msg.containsKey('conversation_id')) {
      final kind = msg['conversation_kind']?.toString() ?? '';
      final conv = msg['conversation_id']?.toString() ?? '';
      final from = msg['from']?.toString() ?? '';
      final to = msg['to']?.toString() ?? '';
      final validConv = RegExp(r'^[0-9]{1,19}$').hasMatch(conv);
      if (kind != kOrganizationDirectKind ||
          !validConv ||
          from != ownerUid ||
          to.isEmpty ||
          to == from) {
        iPrint('🚫 [org-direct] invalid conversation selection: msgId=$msgId');
        return false;
      }
      orgConversationId = conv;
    }
    iPrint(
      'ChatNetworkService.sendMessage: msgId=$msgId, type=$chatType, action=$msgAction',
    );

    final dynamic originalPayload = msg['payload'];

    if (!msg.containsKey('msg_type') &&
        originalPayload is Map<String, dynamic>) {
      msg['msg_type'] = originalPayload['msg_type']?.toString() ?? '';
    }
    if (!msg.containsKey('action')) {
      msg['action'] = msgAction;
    }

    if (originalPayload is Map<String, dynamic>) {
      final payload = Map<String, dynamic>.from(originalPayload);
      OutboundMessage.attachPersonalQuoteReference(msg, payload);

      final bool needEncrypt;
      try {
        needEncrypt = await _shouldEncryptOutbound(
          chatType: chatType,
          toId: msg['to']?.toString() ?? '',
          action: msgAction,
        );
        if (!current()) return false;
      } on E2eeSecurityException catch (e) {
        if (!current()) return false;
        // 同 sendWsMsg：fail-closed 拒发 + 可见反馈，绝不落到明文分支。
        iPrint('🚫 [E2EE] 策略门拒发: msgId=${msg['id']}, reason=${e.reason}');
        AppLoading.showToast(getE2EEErrorMessage(e));
        return false;
      }

      if (needEncrypt) {
        try {
          final String toUid = msg['to']?.toString() ?? '';
          final encrypted = await encryptPayload(
            chatType: chatType,
            toId: toUid,
            plaintextMap: payload,
            action: msgAction,
            // 同源于外层 msg，见 encryptPayload 文档注释
            messageId: msg['id']?.toString() ?? '',
            messageType: msg['msg_type']?.toString() ?? '',
            removeKeys: ['msg_type'],
            conversationKind: orgConversationId == null
                ? null
                : kOrganizationDirectKind,
            conversationId: orgConversationId,
          );
          if (!current()) return false;
          final protected = _requireEncryptedResult(encrypted);
          final protectedE2ee = Map<String, dynamic>.from(
            (protected['e2ee'] as Map).cast<String, dynamic>(),
          );
          // 服务端不能解密编辑正文，但需要这个不敏感的路由引用完成
          // 归属/时间窗校验。正文仍在 PFv3 inner payload 内。
          if (msgAction == C2SAction.messageEdit) {
            final editOf = payload['original_msg_id']?.toString() ?? '';
            if (editOf.isEmpty) {
              throw const E2eeSecurityException('edit_target_missing');
            }
            protectedE2ee['edit_of'] = editOf;
            protectedE2ee['relay_action'] = C2SAction.messageEdit;
          }
          msg['e2ee'] = protectedE2ee;
          msg['payload'] = protected['payload'];
          iPrint(
            'ChatNetworkService.sendMessage: E2EE v2.0 加密成功 (${msg['id']})',
          );
        } catch (e) {
          if (!current()) return false;
          // Finding 014：不输出异常对象/stackTrace（加密链异常可能携带明文/密文片段）
          iPrint(
            'ChatNetworkService.sendMessage: E2EE v2.0 加密失败: errType=${e.runtimeType}',
          );
          AppLogger.error(
            'E2EE加密失败 - msgId:${msg['id']?.toString()} msgType:${msg['type']?.toString()} to:${msg['to']?.toString()} errType=${e.runtimeType}',
          );
          AppLoading.showToast(getE2EEErrorMessage(e));
          return false;
        }
      } else {
        // E2EE-061 对齐（RT-P3-01）：与 sendWsMsg 的明文分支同一道终检——
        // descriptor 里的 content key 绝不允许在明文 payload 中出网。
        // A4FIX F3：bundle 感知——chat_history_bundle 的密钥在
        // entries[].payload 内，须递归检测（命中即拒发，消息留库）。
        if (AttachmentSealPolicy.isSealedPayloadDeep(
          payload,
          msgType: msg['msg_type']?.toString(),
        )) {
          iPrint(
            '🚫 [E2EE] sendMessage: 带 content key 的 payload 不得明文发送: '
            'msgId=${msg['id']}',
          );
          AppLoading.showToast(getE2EEErrorMessage('policy_not_initialized'));
          return false;
        }
        final cleanPayload = Map<String, dynamic>.from(payload);
        cleanPayload.remove('msg_type');
        cleanPayload.remove('action');
        cleanPayload.remove('e2ee');
        msg['payload'] = cleanPayload;
      }
    }

    if (!current()) return false;
    if (msgId != null &&
        msgId.isNotEmpty &&
        !await AttachmentUploadTaskRepo().claimOutboxDispatch(
          msgId,
          ownerUid,
          isCurrent: current,
        )) {
      return false;
    }
    if (!current()) return false;
    // 群编辑走 WAL 动作通道：只有明文帧能进（机器只判决明文正文），已加密
    // 的编辑保持 message_edit，仍由旧 PG 动作路径处理。
    AppManifestService.applyC2gJournalAction(msg);
    final encoded = json.encode(msg);
    if (!current()) return false;
    MessageRetry.instance.dispatchClaimedMessage(
      encoded,
      msgId,
      msg['type']?.toString() ?? 'C2C',
      generation,
    );
    if (!current()) return false;

    iPrint('ChatNetworkService.sendMessage已提交: ${msg['id']}');
    return true;
  }

  /// 带重试机制的消息发送
  Future<bool> sendWithRetry(
    String messageId,
    Map<String, dynamic> msg, {
    int? sessionGeneration,
  }) async {
    final session = UserRepoLocal.to;
    final ownerUid = session.currentUid;
    final generation = sessionGeneration ?? session.sessionGeneration;
    bool current() =>
        ownerUid.isNotEmpty &&
        session.currentUid == ownerUid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!current()) return false;
    try {
      iPrint(
        '📤 [sendWithRetry] 开始发送: msgId=$messageId, type=${msg['type']}, msgType=${msg['msg_type']}',
      );

      if (!await AttachmentUploadTaskRepo().claimOutboxDispatch(
        messageId,
        ownerUid,
        isCurrent: current,
      )) {
        return false;
      }
      final encoded = json.encode(msg);
      if (!current()) return false;
      MessageRetry.instance.dispatchClaimedMessage(
        encoded,
        messageId,
        msg['type']?.toString() ?? 'C2C',
        generation,
      );

      iPrint('✅ [sendWithRetry] 消息已提交到重试队列: msgId=$messageId');
      return true;
    } catch (e) {
      if (!current()) return false;
      // Finding 014：WS 发送异常可能回显报文内容；此处只落异常类型 +
      // Error stack 前 5 行（不含报文内容），Exception 不落 stack。
      iPrint(
        '❌ [sendWithRetry] 消息发送失败: msgId=$messageId, errType=${e.runtimeType}, '
        'stack=${e is Error ? e.stackTrace.toString().split('\n').take(5).join(' | ') : ''}',
      );
      await updateMessageStatus(messageId, IMBoyMessageStatus.error);
      return false;
    }
  }

  /// 更新消息状态
  Future<void> updateMessageStatus(String messageId, int status) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    bool isCurrent() =>
        uid.isNotEmpty &&
        session.currentUid == uid &&
        session.sessionGeneration == generation &&
        !session.isClearingSession;
    if (!isCurrent()) return;
    try {
      final bool found = await MessageRepo.updateStatusInAnyTable(
        messageId,
        status,
      );
      if (!isCurrent()) return;
      if (found) {
        for (final String tableType in ['C2C', 'C2G', 'C2S']) {
          final String tb = MessageRepo.getTableName(tableType);
          final repo = MessageRepo(tableName: tb);
          final msg = await repo.find(messageId);
          if (!isCurrent()) return;
          if (msg != null) {
            final updatedMessage = await msg.toTypeMessage();
            if (!isCurrent()) return;
            AppEventBus.fireData([updatedMessage], 'List<Message>');
            break;
          }
        }
      }
    } catch (e) {
      // Finding 014：sqflite 异常会回显 SQL 参数，只记类型
      iPrint('更新消息状态失败: $messageId, errType=${e.runtimeType}');
    }
  }

  // ===== E2EE 加密 =====

  /// E2EE 加密 payload
  /// 返回加密后的 {e2ee, payload}，或 null 表示不需要加密
  /// 失败时抛出异常，调用方负责处理
  /// [messageId] / [messageType] 必须是**外层 WS 消息实际使用的**值。
  ///
  /// 二者会进入 PFv3 的 `protected_header`，接收侧
  /// `E2eeService._validateContextBinding` 第 1、5 项会拿它们与外层
  /// `payload['id']` / `payload['msg_type']` 做**精确相等**比对，不等即整条拒收。
  ///
  /// 历史事故（E2EE-012/024 复核）：`_encryptC2COlmFanOut` 曾在内部
  /// `Xid().toString()` 自造 id、并把 `messageType` 硬编码为 `'text'`，
  /// 与外层消息完全脱节 → 每条 C2C v3 消息都被判 `context_mismatch_id`，
  /// 非文本消息再多命中 `context_mismatch_msg_type`。
  /// 改为 `required` 入参后，漏传在**编译期**即不可表达。
  Future<Map<String, dynamic>?> encryptPayload({
    required String chatType,
    required String toId,
    required Map<String, dynamic> plaintextMap,
    required String action,
    required String messageId,
    required String messageType,
    List<String> removeKeys = const [],
    String? conversationKind,
    String? conversationId,
  }) async {
    final outboundUid = UserRepoLocal.to.currentUid;
    final outboundGeneration = UserRepoLocal.to.sessionGeneration;
    final needEncrypt = await _shouldEncryptOutbound(
      chatType: chatType,
      toId: toId,
      action: action,
      interactiveConfirm: false,
    );
    _requireOutboundSession(outboundUid, outboundGeneration);
    if (!needEncrypt) return null;

    // 发送路径全量 Megolm（vodozemac）：C2G 群会话、C2C 二人会话。
    // 自研 RSA+AES 套件（e2ee_ver 1）仅保留解密兼容历史密文，不再产生新密文。
    final plaintextPayload = Map<String, dynamic>.from(plaintextMap);
    for (final key in removeKeys) {
      plaintextPayload.remove(key);
    }
    final plaintext = jsonEncode(plaintextPayload);

    // E2EE-029: C2C defaults to per-device Olm fan-out（ADR 15 Protected Frame v3）
    if (chatType == 'C2C') {
      final result = await _encryptC2COlmFanOut(
        toId,
        plaintext,
        action,
        messageId: messageId,
        messageType: messageType,
        outboundUid: outboundUid,
        outboundGeneration: outboundGeneration,
        conversationKind: conversationKind,
        conversationId: conversationId,
      );
      _requireOutboundSession(outboundUid, outboundGeneration);
      return _addEditRoutingMetadata(result, plaintextPayload, action);
    }

    // 默认路径：Megolm（C2G 群聊；C2C 已全部走 Olm fan-out）
    await E2eeBootstrap.ensureReady(requiredSuite: ProtocolSuite.megolm);
    _requireOutboundSession(outboundUid, outboundGeneration);
    final context = E2eeContext(gid: toId, scope: 'c2g');
    // PFv3 升级：C2G 群消息统一使用 Protected Frame v3 信封，
    // 将路由字段（gid/msg_type/action 等）纳入认证加密范围。
    // 与 C2C PFv3 同一套 inner_frame + outer envelope 结构，
    // 差异仅在于协议套件（Megolm vs Olm）与扇出方式（单次 vs per-device）。
    final myUid = outboundUid;
    final now = DateTime.now().millisecondsSinceEpoch;
    // E2EE-025（Megolm 版）：session_ref 必须在构造 protected_header 前可知，
    // 但不能用「先加密一次拿 sessionId」的方式获取——那会让每条消息被
    // Megolm encrypt 两次（首段密文直接丢弃，ratchet 推进两步，100 条配额
    // 实际只发 50 条）。ensureOutboundSession 与随后的 encrypt 共用同一把
    // 发送锁与同一套 rotate 判定：必要时建会话/分发 room key，但不加密。
    final sessionRef = await GroupSessionService.to.ensureOutboundSession(
      gid: toId,
    );
    _requireOutboundSession(outboundUid, outboundGeneration);
    final encrypted = await E2eeOutboundRouter.encryptV3(
      suite: ProtocolSuite.megolm,
      plaintext: plaintext,
      recipients: const [],
      context: context,
      messageId: messageId,
      senderUid: myUid,
      senderDid: deviceId,
      destination: toId,
      messageType: messageType,
      action: action.isEmpty ? 'message' : action,
      sessionRef: sessionRef,
      createdAtMs: now,
      persistOutbox: false,
    );
    _requireOutboundSession(outboundUid, outboundGeneration);
    return _addEditRoutingMetadata(
      {'e2ee': encrypted.metadata, 'payload': encrypted.ciphertext},
      plaintextPayload,
      action,
    );
  }

  Map<String, dynamic> _addEditRoutingMetadata(
    Map<String, dynamic> encrypted,
    Map<String, dynamic> plaintext,
    String action,
  ) {
    if (action != C2SAction.messageEdit) return encrypted;
    final editOf = plaintext['original_msg_id']?.toString() ?? '';
    if (editOf.isEmpty) {
      throw const E2eeSecurityException('edit_target_missing');
    }
    final e2ee =
        Map<String, dynamic>.from(
            (encrypted['e2ee'] as Map).cast<String, dynamic>(),
          )
          ..['edit_of'] = editOf
          ..['relay_action'] = C2SAction.messageEdit;
    return {...encrypted, 'e2ee': e2ee};
  }

  void _requireOutboundSession(String uid, int generation) {
    final repo = UserRepoLocal.to;
    if (repo.isClearingSession ||
        repo.currentUid != uid ||
        !repo.isCurrentSession(generation)) {
      throw const E2eeSecurityException('outbound_session_changed');
    }
  }

  /// S2.2: C2C per-device Olm fan-out。
  ///
  /// 对对端每个设备分别建立/复用 Olm 会话，加密完整 inner_frame（PFv3），
  /// 产出 `fan_out: "per_device"` 格式的信封 map。
  Future<Map<String, dynamic>> _encryptC2COlmFanOut(
    String toId,
    String plaintext,
    String action, {
    required String messageId,
    required String messageType,
    required String outboundUid,
    required int outboundGeneration,
    String? conversationKind,
    String? conversationId,
  }) async {
    final orgCryptoId =
        conversationKind == kOrganizationDirectKind &&
            conversationId != null &&
            conversationId.isNotEmpty
        ? organizationDirectCryptoConversationId(conversationId)
        : null;
    final sessionScope = orgCryptoId;
    _requireOutboundSession(outboundUid, outboundGeneration);
    await E2eeBootstrap.ensureReady(requiredSuite: ProtocolSuite.olm);
    _requireOutboundSession(outboundUid, outboundGeneration);

    // 获取对端所有设备公钥
    final keyResult = await E2EEService.getUserDevicePublicKeys(toId);
    _requireOutboundSession(outboundUid, outboundGeneration);
    final didToPem = keyResult['didToPem'] ?? {};
    final didToKid = keyResult['didToKid'] ?? {};

    if (didToPem.isEmpty) {
      // H2 真机走查发现④：对端账号从未在任何设备登录（设备表为空）与
      // 密钥/会话故障必须区分——前者需要"等对方登录一次"的引导文案，
      // 后者才属于设备密钥故障。getE2EEErrorMessage 按此 reason 路由。
      throw E2eeDecryptException('peer_has_no_device');
    }

    // AC-06（C02 FixedSuitePolicy 生产接线）：进入逐设备加密前，先对
    // fan-out 目标集合做固定套件能力校验。任一活跃设备不支持 Olm
    // （旧端仅有 RSA 身份 / 能力未知）→ FixedSuiteIncompatibleException
    // 显式失败——不回退明文、不静默跳过该设备、不产出半份密文。
    // 发送路径将其映射为「对端设备不支持加密」类用户可见错误。
    await E2EEService.enforceC2CFanoutSuitePolicy(
      peerUid: toId,
      fanoutDeviceIds: didToPem.keys.toSet(),
    );

    _requireOutboundSession(outboundUid, outboundGeneration);
    final myUid = outboundUid;
    final myDid = deviceId;
    final now = DateTime.now().millisecondsSinceEpoch;

    // AC-16（own-device fan-out）：发送者自己的其他设备也必须收到该消息的
    // 独立密文副本——服务端会把 C2C 消息 echo 给发送者的其他设备，若
    // devices map 没有它们，接收侧按 fan_out_missing_devices 判不可恢复。
    final selfKeyResult = await E2EEService.getUserDevicePublicKeys(myUid);
    _requireOutboundSession(outboundUid, outboundGeneration);
    final selfDidToPem =
        ((selfKeyResult['didToPem'] ?? {}) as Map).cast<String, String>()
          ..remove(myDid); // 当前设备本地已有明文行，不需要密文副本
    final selfDidToKid = ((selfKeyResult['didToKid'] ?? {}) as Map)
        .cast<String, String>();

    // A cached Olm session must not bypass the current self-device directory.
    if (selfDidToPem.isNotEmpty) {
      await E2EEService.enforceC2CFanoutSuitePolicy(
        peerUid: myUid,
        fanoutDeviceIds: selfDidToPem.keys.toSet(),
        excludedFromGhostDetection: {myDid},
      );
    }

    _requireOutboundSession(outboundUid, outboundGeneration);

    // fan-out 目标：对端全部活跃设备 + 自己的其他设备。
    // 每个目标一台独立 Olm 会话（AC-16：各目标密文互不相同且各自可解）。
    final targets = <({String uid, String did, String pem, String kid})>[
      for (final entry in didToPem.entries)
        (
          uid: toId,
          did: entry.key,
          pem: entry.value,
          kid: didToKid[entry.key] ?? entry.key,
        ),
      for (final entry in selfDidToPem.entries)
        (
          uid: myUid,
          did: entry.key,
          pem: entry.value,
          kid: selfDidToKid[entry.key] ?? entry.key,
        ),
    ];

    // 逐设备加密
    final devices = <String, dynamic>{};
    // AC-16（缺钥设备）：瞬态失败（离线设备 claim 不上 OTK / 网络错误）的
    // 设备**明确跳过**并记录在信封元数据——不静默消失、不阻塞其他设备；
    // 后续补投以该记录为依据。安全/能力类错误不跳过（fail-closed 拒发）。
    final skippedDevices = <String, String>{};
    for (final target in targets) {
      _requireOutboundSession(outboundUid, outboundGeneration);
      final peerDid = target.did;

      // E2EE-025：session_ref 必须是**真实**的 Olm 会话标识，且必须在构造
      // protected_header 之前取得——header 要先进 inner_frame 才能被加密，
      // 而 OlmProtocol.encrypt 直到返回才带出 session_id（循环依赖）。
      // 接收侧 `_validateContextBinding` §7 硬比对
      // `protocol_metadata.session_id == protected_header.session_ref`，
      // 这里若留空，整条消息会被判 context_mismatch_session_id 而不可读。
      //
      // 每一个活跃收件设备都必须拥有可用的 Olm 身份和会话。
      //
      // 不能静默跳过 `device_not_registered`：那会让发送者看到「发送成功」，
      // 但对端的另一台活跃设备永远收不到该消息，破坏 per-device fan-out
      // 的完整投递语义。strict E2EE 下宁可拒发并要求该设备完成密钥注册，
      // 也不能产出一条不完整的密文消息。
      final String sessionRef;
      try {
        sessionRef = await OlmSessionService.to.ensureSessionId(
          target.uid,
          peerDid,
          sessionScope: sessionScope,
        );
      } on Exception catch (e) {
        if (e.toString().contains('device_not_registered')) {
          throw E2eeDecryptException('recipient_device_not_olm_ready:$peerDid');
        }
        // AC-16：仅瞬态基础设施错误可跳过（OlmSessionService.isTransient
        // SessionFailure 白名单，安全类异常仍 rethrow 拒发整条）。
        //
        // 补投策略：跳过只对**本条消息**生效，设备不出任何持久黑名单——
        // 下一次发送的 fan-out 目标仍取「对端全部活跃设备 + 自己其他设备」，
        // 离线设备恢复（claim 可达）后自动回到密文集合，投递随下一条消息
        // 收敛（Matrix per-device fan-out 同款语义）。skipped_devices 元数据
        // 让跳过**可审计**：不静默消失、不阻塞其他设备、不产出未持久密文。
        if (isTransientSessionFailure(e)) {
          skippedDevices[peerDid] = e.runtimeType.toString();
          iPrint(
            '[E2EE][AC-16] device skipped (transient): did=$peerDid '
            'errType=${e.runtimeType}（下次发送自动补投）',
          );
          continue;
        }
        rethrow;
      }

      _requireOutboundSession(outboundUid, outboundGeneration);
      final encrypted = await E2eeOutboundRouter.encryptV3(
        suite: ProtocolSuite.olm,
        plaintext: plaintext,
        recipients: [
          RecipientDevice(
            deviceId: peerDid,
            keyId: target.kid,
            publicKey: target.pem,
          ),
        ],
        // self 设备的 Olm 会话 peer 是自己账号（claim 自己设备的 OTK）；
        // PFv3 信封 destination 仍是对端（消息最终目的地不变）。
        context: E2eeContext(
          peerUid: target.uid,
          peerDeviceId: peerDid,
          scope: 'c2c',
          conversationId: orgCryptoId,
          sessionScope: sessionScope,
        ),
        messageId: messageId,
        senderUid: myUid,
        senderDid: myDid,
        destination: toId,
        messageType: messageType,
        action: action.isEmpty ? 'message' : action,
        sessionRef: sessionRef,
        createdAtMs: now,
        outerMetadata: action == C2SAction.messageEdit
            ? _editOuterMetadata(plaintext)
            : const {},
        persistOutbox: false,
      );

      // encrypted.metadata 是 v3 外层信封（不含 meta_version，由外层统一标注）
      final envelope = Map<String, dynamic>.from(encrypted.metadata);
      envelope.remove('meta_version'); // 避免重复
      devices[peerDid] = envelope;
    }

    if (devices.isEmpty) {
      throw E2eeDecryptException('no_olm_recipient_devices');
    }

    final e2ee = <String, dynamic>{
      'meta_version': 3,
      'protocol': 'olm',
      'version': 1,
      'fan_out': 'per_device',
      'devices': devices,
      if (skippedDevices.isNotEmpty) 'skipped_devices': skippedDevices,
      if (action == C2SAction.messageEdit) ..._editOuterMetadata(plaintext),
    };
    _requireOutboundSession(outboundUid, outboundGeneration);
    await E2eeOutboundRouter.persistOutboxPayload(
      messageId: messageId,
      payload: {'e2ee': e2ee, 'payload': ''},
    );

    _requireOutboundSession(outboundUid, outboundGeneration);
    return {'e2ee': e2ee, 'payload': ''};
  }

  Map<String, dynamic> _editOuterMetadata(String plaintext) {
    final decoded = jsonDecode(plaintext);
    if (decoded is! Map<String, dynamic>) {
      throw const E2eeSecurityException('edit_payload_invalid');
    }
    final editOf = decoded['original_msg_id']?.toString() ?? '';
    if (editOf.isEmpty) {
      throw const E2eeSecurityException('edit_target_missing');
    }
    return {'edit_of': editOf, 'relay_action': C2SAction.messageEdit};
  }

  /// 加密已被上游判定为必需时，空结果只能表示竞态或实现错误。
  ///
  /// 不能把 null 当成“无需加密”再把原文送出；否则策略在判定与实际
  /// 加密之间变化时会形成 fail-open。调用方在 catch 中统一拒发。
  Map<String, dynamic> _requireEncryptedResult(
    Map<String, dynamic>? encrypted,
  ) {
    if (encrypted == null) {
      throw const E2eeSecurityException('encryption_required_not_applied');
    }
    return encrypted;
  }

  @visibleForTesting
  Map<String, dynamic> requireEncryptedResultForTest(
    Map<String, dynamic>? encrypted,
  ) => _requireEncryptedResult(encrypted);

  /// 是否对 C2C 单聊启用 Olm（X3DH + Double Ratchet）套件。
  ///
  /// 部署门控状态（B.2 发送侧）：
  /// - 默认 `true`：新消息走 Olm per-device fan-out（PFv3）；
  /// - Olm 解密已经过 Protocol Registry 就绪；
  /// - 当前发送选择器在后端未部署前不读取此常量，不得把
  ///   claim 404 后的 Megolm 发送冒充 Olm PASS。
  ///
  /// 多设备注意：Olm 是 per-device 会话，完整启用需对对端每个设备分别 claim+encrypt，
  /// 与 Megolm「一次加密所有设备」语义不同。启用前还需接入
  /// Signed Capabilities、逐设备 claim 与 fan-out。
  static const bool useOlmForC2C = true;

  /// 生成 E2EE 加密失败的用户友好错误消息
  String getE2EEErrorMessage(dynamic error) {
    final String errorStr = error.toString().toLowerCase();

    if (errorStr.contains('fixedsuiteincompatible')) {
      // AC-06（C02 FixedSuitePolicy 生产接线）：fan-out 目标设备不支持
      // scope 固定套件（旧端仅有 RSA 身份 / 能力未知）。fail-closed 拒发是
      // 安全设计；用户侧行动指引是让对方更新应用，故给专属文案而非
      // 笼统默认（FixedSuiteIncompatibleException 的类名即稳定错误码）。
      return t.main.e2eeErrPeerSuiteUnsupported;
    }
    if (errorStr.contains('policy_not_initialized')) {
      // 真因就是 policy 端点拉不到（网络/后端不可达）；这条文案给出了最关键的
      // 事实——"消息未发送"，避免用户以为已经发出去了。
      // ponytail: 曾复用 e2eeErrNetwork——已升级专属键 e2eeErrPolicyNotReady，
      // 把"能做什么"（稍后重试）也说清楚。
      return t.error.e2eeErrPolicyNotReady;
    }
    if (errorStr.contains('compliance_key_expired')) {
      // 合规密钥已过期：与"已轮换"（changed，需用户确认）和"拿不到"
      // （unavailable，稍后重试）语义都不同——密钥存在但有效期已过，
      // 用户侧重试无效，只能联系管理员。
      return t.main.e2eeErrComplianceExpired;
    }
    if (errorStr.contains('compliance_key_changed')) {
      // 合规审计密钥与本地 TOFU 固定不一致（审计 P1-1）：fail-closed 拒发，
      // 用户需在弹窗中确认管理员轮换后才可继续发送加密消息。
      return t.main.e2eeErrComplianceChanged;
    }
    if (errorStr.contains('peer_has_no_device')) {
      // 对端从未登录过任何设备：给"等对方登录"的行动指引，
      // 而非通用的"无法获取设备密钥"。
      return t.common.e2eeErrPeerNotOnboarded;
    }
    if (errorStr.contains('olm_wrap_failed')) {
      // strict 模式 fail-closed（ADR 14 §S1.1）：Megolm rotate 时给某台
      // 成员设备包裹 room key 失败——典型为新成员设备未完成 Olm onboarding
      // 或对端 OTK 尚未就绪。拒绝是安全设计，但重试有意义（对方设备就绪
      // 后即可发送），必须给出与"对方从未登录"不同的"稍后重试"指引；
      // 否则落到笼统默认文案，用户与开发者都无法定位（release 无日志）。
      return t.main.e2eeErrPeerDeviceNotReady;
    }
    if (errorStr.contains('sender_device_id_missing')) {
      // strict 模式下本机 deviceId 为空（attachOlmWraps §S1.1）：
      // 设备初始化未完成或登录态不完整。退出重新登录可触发设备密钥
      // 重建，是用户侧唯一可操作的恢复路径。
      return t.main.e2eeErrDeviceNotReady;
    }
    if (errorStr.contains('megolm_export_failed')) {
      // vodozemac GroupSession.toInbound().exportAt(0) 返回 null/empty：
      // Megolm session 创建后无法导出 room key。可能为库版本兼容性
      // 或平台层面问题。重试可能因重建 session 而恢复。
      return t.main.e2eeErrSessionExportFailed;
    }
    if (errorStr.contains('compliance_key_unavailable')) {
      // 合规密钥获取失败（网络/后端不可达或密钥过期）：与已轮换的
      // compliance_key_changed 语义不同——这里是"拿不到密钥"，用户无从
      // 确认轮换，给"稍后重试"而非"确认轮换"指引。
      return t.main.e2eeErrComplianceUnavailable;
    }
    if (errorStr.contains('suite_mismatch') ||
        errorStr.contains('suite mismatch')) {
      // 协议套件注册不匹配：应用版本/协议注册异常，
      // 通常需更新应用。
      return t.main.e2eeErrProtocolMismatch;
    }
    if (errorStr.contains('no_recipient_keys') ||
        errorStr.contains('recipient_device_not_olm_ready') ||
        errorStr.contains('设备密钥') ||
        errorStr.contains('device.*key')) {
      return t.common.e2eeErrNoRecipientKey;
    }
    if (errorStr.contains('timeout') || errorStr.contains('超时')) {
      return t.error.e2eeErrTimeout;
    }
    if (errorStr.contains('network') || errorStr.contains('网络')) {
      return t.error.e2eeErrNetwork;
    }
    if (errorStr.contains('invalid') || errorStr.contains('格式')) {
      return t.chat.e2eeErrInvalidFormat;
    }
    // 兜底：未匹配任何已知错误码。Finding 014：异常 toString 可能携带
    // 明文/密文/库错误原文，不得进入用户可见文案，只返回稳定默认文案。
    // 定位手段 = 上方各稳定错误码路由（文案本身即错误码语义）+ 服务端日志。
    return t.main.e2eeErrDefault;
  }

  // ===== 队列操作（read receipts / reactions）=====

  /// 构建已读回执消息体（v2.0 格式）
  Map<String, dynamic> buildReadReceiptItem(
    String type,
    String peerId,
    List<String> msgIds,
    int now,
  ) {
    final item = <String, dynamic>{
      'id': Xid().toString(),
      'type': type,
      'from': UserRepoLocal.to.currentUid,
      'to': peerId,
      'msg_type': 'custom',
      'action': C2SAction.messageRead,
      'e2ee': '',
      'payload': {'msg_ids': msgIds, 'read_at': now},
      'created_at': now,
    };
    // 服务端声明 journal_c2g_actions 时，群已读改走 WAL 动作通道（c2gact: 序）；
    // 未声明则保持 message_read，旧服务端不认识新 action。
    AppManifestService.applyC2gJournalAction(item);
    return item;
  }
}
