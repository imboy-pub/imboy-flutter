import 'dart:convert';

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/assets.dart' show AssetsService;
import 'package:imboy/service/e2ee/attachment_open_registry.dart';
import 'package:imboy/service/e2ee/attachment_opener.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/repository/offline_message_payload.dart';
import 'package:imboy/service/e2ee_service.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/model/contact_model.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

import 'attachment_local_projection.dart';

/// MessageModel → flutter_chat_core.Message 富化映射 / enrichment mapper（T4.4b）。
///
/// **架构决策（2026-06-01，T4.4b）**：将原内联于 `MessageModel` 的运行时富化逻辑
/// （E2EE 解密、payload 解析、**作者昵称/头像取数**、消息子类型构造）迁出数据模型，
/// 落入 messaging 模块的 infrastructure 层——该层**允许**依赖仓储
/// （`ContactRepo`/`UserRepoLocal`）。由此 `store/model/message_model.dart`（数据层）
/// 不再反向 import 仓储层，消除分层违规（model → repository）。
///
/// **行为不变契约**：方法体逐字搬运自原 `MessageModel.toTypeMessage()`，零行为变更；
/// 调用方语法 `msg.toTypeMessage()` 经本 extension 保持不变，仅需 import 本文件。
///
/// **Architecture decision (T4.4b)**: moves the runtime enrichment out of the
/// data model into the messaging infrastructure layer (which may depend on
/// repositories), removing the `model → repository` layering violation. Method
/// body is a verbatim relocation — zero behavior change.
extension MessageModelMapper on MessageModel {
  int? get _archiveConvSeq {
    final raw = e2ee?['_archive_conv_seq'];
    final parsed = raw is int ? raw : int.tryParse(raw?.toString() ?? '');
    return parsed != null && parsed > 0 ? parsed : null;
  }

  /// 把持久化行还原成 `decryptInboundV3` 期望的**入站帧**形状。
  ///
  /// PFv3 的 context binding（ADR 15 §3.3）逐项比对帧顶层字段与受认证的
  /// `protected_header`：`id` / `from` / `type` / `to` / `msg_type` /
  /// `sender_did` / `session_id`。少任何一项都会判失配 —— 这是 fail-closed
  /// 设计，不是缺陷：帧字段就是被绑定的那份「服务端声明」。
  ///
  /// `sender_did` 在迁移 v25 之前落库的旧行为 null，此处**不补空串**：
  /// 让它如实失配，运维据 `context_mismatch_sender_did` 可区分「旧行」
  /// 与「真篡改」。补空串会把两者混成同一种失败。
  Map<String, dynamic> _toInboundFrame() {
    return <String, dynamic>{
      'id': id,
      'type': type ?? 'C2C',
      'from': fromId,
      'to': toId,
      'msg_type': msgType ?? '',
      'e2ee': e2ee,
      'payload': payload,
      if (senderDid != null) 'sender_did': senderDid,
    };
  }

  /// v1/v2 回落解密（旧消息仍需可读）。
  ///
  /// 返回解密后的明文 map；失败时返回 `{_e2ee_failed: true, _e2ee_reason: ...}`。
  /// 失败对象里**不含密文、不含密钥**——只有稳定的失败分类（ADR 15 §5：
  /// 不向上层暴露 oracle 细节）。
  Future<Map<String, dynamic>> _decryptLegacyPayload() async {
    try {
      final metadata = Map<String, dynamic>.from(e2ee!);
      final archiveConvSeq = metadata.remove('_archive_conv_seq');
      if (archiveConvSeq != null) {
        metadata['history_conv_seq'] = archiveConvSeq;
      }
      final decryptedJson = await E2EEService.decryptE2EEMessage(
        ciphertext: payload as String,
        e2ee: metadata,
      );
      final decoded = jsonDecode(decryptedJson);
      if (decoded is! Map<String, dynamic>) {
        throw FormatException(
          'Expected JSON object, got ${decoded.runtimeType}',
        );
      }
      iPrint('✅ toTypeMessage: E2EE 解密成功');
      return decoded;
    } on Object catch (e) {
      iPrint(
        '⚠️ toTypeMessage: E2EE 解密失败，'
        'error=${e.runtimeType}',
      );
      return <String, dynamic>{
        '_e2ee_failed': true,
        '_e2ee_reason': 'decrypt_failed',
      };
    }
  }

  TextMessage _invalidPayloadMessage() => TextMessage(
    authorId: fromId.toString(),
    createdAt: DateTimeHelper.millisecondToDateTime(createdAt),
    id: id.toString(),
    text: t.chat.invalidMessagePlaceholder,
    status: MessageStatus.error,
    metadata: {
      'conversation_uk3': conversationUk3,
      'peer_id': toId,
      'error': 'invalid_payload',
    },
  );

  bool _registerBundleAttachments(Map<String, dynamic> bundle) {
    final entries = bundle['entries'];
    if (entries is! List) return true;
    final encrypted = <Map<Object?, Object?>>[];
    try {
      for (final entry in entries.whereType<Map<Object?, Object?>>()) {
        final payload = entry['payload'];
        if (payload is! Map) continue;
        final descriptors = AttachmentOpener.descriptorsFrom(payload);
        final images = payload['images'];
        for (final item in [
          payload,
          if (images is List) ...images.whereType<Map<Object?, Object?>>(),
        ]) {
          final descriptor = AttachmentOpener.descriptorFrom(item);
          if (item.containsKey('attachment_descriptor') && descriptor == null) {
            return false;
          }
          if (descriptor != null &&
              (item['uri'] != descriptor.objectKey ||
                  !AssetsService.isObjectKey(descriptor.objectKey))) {
            return false;
          }
        }
        if (descriptors.isNotEmpty) encrypted.add(payload);
      }
      if (encrypted.isEmpty) return true;
      // Validate every entry and the outer target binding before changing the registry.
      AttachmentOpener.bindingFor(
        messageId: id.toString(),
        chatType: type ?? 'C2C',
        fromUid: fromId.toString(),
        toUid: toId.toString(),
      );
      for (final payload in encrypted) {
        AttachmentOpenRegistry.registerFromMessage(
          payload: payload,
          messageId: id.toString(),
          chatType: type ?? 'C2C',
          fromUid: fromId.toString(),
          toUid: toId.toString(),
        );
      }
      return true;
    } on AttachmentOpenException {
      return false;
    }
  }

  Future<Message> toTypeMessage() async {
    final message = await _toTypeMessage();
    return message.copyWith(
      metadata: {
        ...?message.metadata,
        IMBoyMessageStatus.localStatusMetadataKey: status,
      },
    );
  }

  Future<Message> _toTypeMessage() async {
    // WebSocket API v2.0: payload 可能是 Map 或 String（E2EE 场景）
    final checkQuote = type == 'C2C' && msgType == MessageType.quote;
    final checkGroupQuote = type == 'C2G' && msgType == MessageType.quote;
    final quoteSession = checkQuote || checkGroupQuote
        ? UserRepoLocal.to
        : null;
    final quoteOwner = quoteSession?.currentUid;
    final quoteGeneration = quoteSession?.sessionGeneration;
    final groupOwner = checkGroupQuote
        ? AccountLocalTaskOwner.capture(uid: quoteOwner)
        : null;
    Map<String, dynamic> payloadData;

    final localPayload = await loadLocalAttachmentPayload(this);
    if (localPayload != null) {
      payloadData = localPayload;
    } else if (payload is String) {
      // payload 是加密的 JSON 字符串（E2EE 消息）
      if (e2ee != null && e2ee!.isNotEmpty) {
        // A2-b：PFv3 分流必须在 v1/v2 之前。
        //
        // v3 的密文在 `e2ee.devices[<did>].ciphertext` 内，**外层 payload 恒为空串**；
        // 直接把外层 payload 当 ciphertext 传给 decryptE2EEMessage 是传错了输入，
        // 任何协议都解不出明文（实证见
        // test/service/e2ee/decrypt_on_read_v3_gap_test.dart）。
        //
        // decryptInboundV3 返回 null 表示「不是 v3」，继续走下面的 v1/v2 路径；
        // 与实时路径 message.dart::_handleE2EEMessage 同一分流范式与同一返回形状。
        final v3Result = await E2EEService.decryptInboundV3(
          data: _toInboundFrame(),
          trustedArchiveConvSeq: _archiveConvSeq,
        );
        if (v3Result != null) {
          if (v3Result['_e2ee_failed'] == true) {
            // 发生率度量：读时解密失败，密文行每次渲染都会重试，
            // 同行同原因本次启动只计一次（E2EEDecryptFailureMetrics 口径）
            E2EEDecryptFailureMetrics.count(
              v3Result['_e2ee_reason'],
              dedupKey: 'r:$id',
            );
            // fail-closed：不回落 v1/v2、不暴露密文，只给出稳定的失败分类
            iPrint(
              '⚠️ toTypeMessage: v3 解密失败，reason=${E2EEDecryptFailureMetrics.normalizeReason(v3Result['_e2ee_reason'])}',
            );
            return TextMessage(
              authorId: fromId.toString(),
              createdAt: DateTimeHelper.millisecondToDateTime(createdAt),
              id: id.toString(),
              text: E2EEService.e2eeFailedPlaceholderText(
                v3Result['_e2ee_reason'],
              ),
              status: MessageStatus.error,
              metadata: {
                'conversation_uk3': conversationUk3,
                'peer_id': toId,
                'msg_type': msgType ?? 'custom',
                '_e2ee_failed': true,
                '_e2ee_reason': v3Result['_e2ee_reason'],
              },
            );
          }
          payloadData = v3Result;
          iPrint('✅ toTypeMessage: v3 解密成功');
        } else {
          payloadData = await _decryptLegacyPayload();
          if (payloadData.containsKey('_e2ee_failed')) {
            // 发生率度量：与 v3 失败分支同口径（每次启动按行去重）
            E2EEDecryptFailureMetrics.count(
              payloadData['_e2ee_reason'],
              dedupKey: 'r:$id',
            );
            return TextMessage(
              authorId: fromId.toString(),
              createdAt: DateTimeHelper.millisecondToDateTime(createdAt),
              id: id.toString(),
              text: E2EEService.e2eeFailedPlaceholderText(
                payloadData['_e2ee_reason'],
              ),
              status: MessageStatus.error,
              metadata: {
                'conversation_uk3': conversationUk3,
                'peer_id': toId,
                'msg_type': msgType ?? 'custom',
                ...payloadData,
              },
            );
          }
        }
      } else {
        // payload 是 String 但没有 e2ee 元数据：先按 JSON 对象解析（兼容
        // 历史 map 形状）；解析失败时按**纯文本正文**处理——归档回填链
        // （archiveRowToOfflineShape）解包 wire 信封后，明文正文就是裸
        // 字符串（生产 msg_store c2g 行实证），按占位渲染会让明文部署
        // 的全部历史群消息显示「[加密消息]」（EO-20261006 WS 段 r13）。
        try {
          final decoded = jsonDecode(payload as String);
          if (decoded is! Map<String, dynamic>) {
            throw FormatException(
              'Expected JSON object, got ${decoded.runtimeType}',
            );
          }
          payloadData = decoded;
        } catch (e) {
          iPrint('ℹ️ toTypeMessage: payload 非 JSON，按纯文本正文渲染，id=$id');
          payloadData = {'text': payload};
        }
      }
    } else if (payload is Map<String, dynamic>) {
      payloadData = payload as Map<String, dynamic>;
    } else {
      iPrint(
        '⚠️ toTypeMessage: payload 无效或为空，id=$id, '
        'type=${payload.runtimeType}',
      );
      return _invalidPayloadMessage();
    }

    if (checkQuote) {
      payloadData = OfflineMessagePayload.checkReplySource(
        payloadData,
        e2ee,
        OfflineMessagePayload.localReplySourceKey,
      );
    }
    if (quoteSession != null && payloadData['quote_msg'] is Map) {
      bool current() =>
          quoteOwner?.isNotEmpty == true &&
          quoteSession.currentUid == quoteOwner &&
          quoteSession.sessionGeneration == quoteGeneration &&
          !quoteSession.isClearingSession &&
          (groupOwner == null || groupOwner == AccountLocalTaskOwner.capture());
      try {
        final database = current() ? await SqliteService.to.db : null;
        payloadData = await OfflineMessagePayload.redactQuoteForStoredSource(
          current() ? database : null,
          payloadData,
          conversationUk3,
          group: checkGroupQuote,
          ownerDigest: groupOwner?.storageDigest,
          groupId: groupOwner == null ? null : toId,
        );
      } on Object {
        payloadData = OfflineMessagePayload.withoutQuoteSnapshot(payloadData);
      }
      if (!current()) {
        payloadData = OfflineMessagePayload.withoutQuoteSnapshot(payloadData);
      }
    }

    // E2EE-061 Slice 6：payload 此刻已是**明文**，若带 attachment_descriptor
    // 就把「object_key → 开封材料」登记给下载漏斗。
    // 放在这里而不是各 message builder：这是消息转换的**唯一**入口，
    // 而下载侧有 9 个调用点（见 AttachmentOpenRegistry 文件头）。
    AttachmentOpenRegistry.registerFromMessage(
      payload: payloadData,
      messageId: id.toString(),
      chatType: type ?? 'C2C',
      fromUid: fromId.toString(),
      toUid: toId.toString(),
    );

    // WebSocket API v2.0: msgType 必须在顶层（不再兼容从 payload 读取）
    final currentMsgType = msgType;
    final currentType = type;
    final currentAction = action;

    // C1 修复: 将 int 类型 ID 转为 flutter_chat_core 期望的 String 类型
    final String safeFromId = fromId.toString();
    final String safeId = id.toString();

    // 验证 msg_type 有效性
    // WebSocket API v2.0 规范：
    // - S2C 消息：如果 action 有效，msg_type 可以为空（由 action 驱动消息处理）
    // - 非 S2C 消息（C2C/C2G/C2S）：msg_type 必须非空（由 msg_type 驱动消息类型）
    bool isValidMsgType = false;
    if (currentType == 'S2C') {
      // S2C 消息：如果 action 有效，msg_type 可以为空
      isValidMsgType = (currentAction != null && currentAction.isNotEmpty);
    } else {
      // 非 S2C 消息：msg_type 必须非空
      isValidMsgType = (currentMsgType != null && currentMsgType.isNotEmpty);
    }

    if (!isValidMsgType) {
      iPrint(
        '[ERROR] toTypeMessage: msg_type 为空或无效, id=$safeId, type=$currentType, action=$currentAction',
      );
      return TextMessage(
        authorId: safeFromId,
        createdAt: DateTimeHelper.millisecondToDateTime(createdAt),
        id: safeId,
        text: t.chat.invalidMessageType,
        status: MessageStatus.error,
        metadata: {
          'conversation_uk3': conversationUk3,
          'peer_id': toId,
          'error': 'invalid_msg_type',
          'original_type': currentType,
        },
      );
    }

    // C2 修复: 对于 S2C 消息，如果 msg_type 为空，将其视为 'custom' 类型
    // 对于非 S2C 消息，msg_type 必须非空
    //
    // 【重构】使用 effectiveMsgType getter 获取归一化后的类型
    // 该 getter 会自动处理：
    // 1. custom -> 保持 custom
    // 2. 去除首尾空白
    // 3. 无效类型 -> 'unsupported'
    String effectiveMsgType;
    if (currentType == 'S2C') {
      // S2C 消息：msg_type 可能为空，优先使用 custom
      // 对于 S2C 消息，我们直接使用 currentMsgType（如果有），否则使用 'custom'
      effectiveMsgType = currentMsgType ?? 'custom';
      if (effectiveMsgType.isEmpty) {
        effectiveMsgType = 'custom';
      }
    } else {
      // C2C/C2G/C2S 消息：使用 effectiveMsgType getter 进行归一化
      // 统一做消息类型归一化
      effectiveMsgType = this.effectiveMsgType;
      // 这里应该不会为空，因为已经通过了 isValidMsgType 检查
    }

    // 保留撤回优先级和缺失/null 正文的空串语义；其他形状不转为可见正文。
    // Preserve revoked messages and null text; never stringify invalid bodies.
    final textBody = legacyGroupTextFrom(payloadData) ?? payloadData['text'];
    if (!IMBoyMessageStatus.isRevokedStatus(status) &&
        (effectiveMsgType == MessageType.text ||
            effectiveMsgType == MessageType.textStream) &&
        textBody != null &&
        textBody is! String) {
      return _invalidPayloadMessage();
    }

    String sysPrompt = payloadData['sys_prompt'] as String? ?? '';
    Message? message;
    // enum MessageType { custom, file, image, text, unsupported }
    // WebSocket API v2.0: 将 msgType、status、action、effectiveMsgType 添加到 metadata，供 UI 层使用
    Map<String, dynamic> metadata = {
      'conversation_uk3': conversationUk3,
      'sys_prompt': sysPrompt,
      'peer_id': toId,
      'msg_type': currentMsgType, // 添加 msg_type 到 metadata（原始值）
      'effective_msg_type': effectiveMsgType, // 【重构】添加归一化后的类型，UI 层优先使用此字段
      'status': status, // 添加 status 到 metadata
      'auto_id': autoId, // 添加 auto_id 到 metadata，用于分页查询
      if (currentAction != null && currentAction.isNotEmpty)
        'action': currentAction, // 添加 action 到 metadata（S2C 消息需要）
    };
    String nickname = '';
    String avatar = '';
    if (safeFromId == UserRepoLocal.to.currentUid) {
      nickname = UserRepoLocal.to.current.nickname;
      avatar = UserRepoLocal.to.current.avatar;
    } else {
      ContactModel? cm = await ContactRepo().findByUid(safeFromId);
      nickname = cm?.nickname ?? '';
      avatar = cm?.avatar ?? '';
    }
    User author = User(
      id: safeFromId,
      imageSource: avatar,
      // payload['peer_name'] 目前只在收到撤回消息的时候才存在 peer_name
      name: nickname.isEmpty
          ? ((payloadData['peer_name'] ??
                    (payloadData['quote_msg_author_name'] ?? ''))
                as String?)
          : nickname,
    );
    DateTime createdDt = DateTimeHelper.millisecondToDateTime(createdAt);

    // WebSocket API v2.0: 优先检查 status 字段（撤回状态 30-39）
    // 撤回状态应该在所有类型检查之前处理，因为 msg_type 保留的是原始内容类型
    if (IMBoyMessageStatus.isRevokedStatus(status)) {
      // status = 30 (peer_revoked) 或 31 (my_revoked)
      // 使用 CustomMessage，UI 层会根据 status 渲染撤回样式
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == MessageType.text) {
      message = TextMessage(
        authorId: author.id,
        createdAt: createdDt,
        id: safeId,
        // peerId: toId,
        text: textBody as String? ?? '',
        status: typesStatus,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == MessageType.image) {
      message = ImageMessage(
        authorId: author.id,
        createdAt: createdDt,
        id: safeId,
        // peerId: toId,
        text: (payloadData['name'] ?? '') as String,
        size: (payloadData['size'] ?? 0) as int?,
        source: AssetsService.viewUrl((payloadData['uri'] ?? '') as String)
            .toString(),
        width: ((payloadData['width'] ?? 0) as num) / 1.0,
        height: ((payloadData['height'] ?? 0) as num) / 1.0,
        status: typesStatus,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == MessageType.file) {
      message = FileMessage(
        authorId: author.id,
        createdAt: createdDt,
        id: safeId,
        // peerId: toId,
        name: (payloadData['name'] ?? '') as String,
        size: (payloadData['size'] ?? 0) as int?,
        source: AssetsService.viewUrl((payloadData['uri'] ?? '') as String)
            .toString(),
        status: typesStatus,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == MessageType.video ||
        effectiveMsgType == MessageType.voice) {
      // 视频/语音消息：使用 VideoMessage 或 AudioMessage
      // 语音消息统一使用 voice 命名
      if (effectiveMsgType == MessageType.video) {
        message = VideoMessage(
          authorId: author.id,
          createdAt: createdDt,
          id: safeId,
          // peerId: toId,
          source: AssetsService.viewUrl((payloadData['uri'] ?? '') as String)
              .toString(),
          text: (payloadData['name'] ?? '') as String?,
          name: (payloadData['name'] ?? '') as String?,
          size: (payloadData['size'] ?? 0) as int?,
          width: ((payloadData['width'] ?? 0) as num) / 1.0,
          height: ((payloadData['height'] ?? 0) as num) / 1.0,
          status: typesStatus,
          metadata: {...metadata, ...payloadData},
        );
      } else {
        // voice 消息使用 AudioMessage
        message = AudioMessage(
          authorId: author.id,
          createdAt: createdDt,
          id: safeId,
          // peerId: toId,
          source: AssetsService.viewUrl((payloadData['uri'] ?? '') as String)
              .toString(),
          text: (payloadData['name'] ?? '') as String?,
          size: (payloadData['size'] ?? 0) as int?,
          duration: Duration(
            milliseconds: (payloadData['duration_ms'] ?? 0) as int,
          ),
          waveform: payloadData['waveform'] != null
              ? List<double>.from(payloadData['waveform'] as Iterable<dynamic>)
              : null,
          status: typesStatus,
          metadata: {...metadata, ...payloadData},
        );
      }
    } else if (effectiveMsgType == MessageType.quote) {
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        // peerId: toId,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == MessageType.textStream) {
      // 文本流消息：使用 TextMessage，带额外的流式 metadata
      message = TextMessage(
        authorId: author.id,
        createdAt: createdDt,
        id: safeId,
        text: textBody as String? ?? '',
        status: typesStatus,
        metadata: {
          ...metadata,
          ...payloadData,
          'index': payloadData['index'] ?? 0,
          'is_end': payloadData['is_end'] ?? false,
          'stream_id': payloadData['stream_id'],
        },
      );
    } else if (effectiveMsgType == MessageType.imageMulti) {
      // 多图消息：使用 CustomMessage，带 images 数组
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        status: typesStatus,
        metadata: {
          ...metadata,
          ...payloadData,
          'images': payloadData['images'] ?? <String>[],
          'total': payloadData['total'] ?? 0,
        },
      );
    } else if (effectiveMsgType == MessageType.chatHistoryBundle) {
      if (!_registerBundleAttachments(payloadData)) {
        return _invalidPayloadMessage();
      }
      // 合并转发聊天记录（chat_history_bundle_v1）：bundle payload
      // （bundle_version/title/exported_at/entries）原样进 metadata，
      // 由 ChatHistoryBundleMessageTypePlugin 渲染气泡 + 详情页；
      // 详情页只消费这份转发时快照，不回查原会话。
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        status: typesStatus,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == 'system') {
      // 系统消息：使用 CustomMessage，系统消息通常不需要复杂处理
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        metadata: {...metadata, ...payloadData, 'is_system': true},
      );
    } else if (effectiveMsgType == MessageType.location) {
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        status: typesStatus,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == MessageType.visitCard ||
        effectiveMsgType == MessageType.channelCard ||
        effectiveMsgType == MessageType.talkRecordCard ||
        effectiveMsgType == MessageType.webrtcAudio ||
        effectiveMsgType == MessageType.webrtcVideo ||
        effectiveMsgType == MessageType.redPacket ||
        effectiveMsgType == MessageType.transfer ||
        effectiveMsgType == MessageType.groupSchedule ||
        // 群协作卡另外三兄弟（投票/作业/公告）此前漏在这条白名单外，
        // 落到下面的 unknown 分支被打上 `unknown_msg_type` 标记 ——
        // 渲染虽仍能命中 builder，但「已知类型」被记成未知会误导排查。
        effectiveMsgType == MessageType.groupVote ||
        effectiveMsgType == MessageType.groupTask ||
        effectiveMsgType == MessageType.groupNotice) {
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        metadata: {...metadata, ...payloadData},
      );
    } else if (effectiveMsgType == MessageType.custom) {
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        // peerId: toId,
        // status: typesStatus,
        metadata: {...metadata, ...payloadData},
      );
    } else {
      // 真未知类型：只有既不在白名单也不被归一化器认可时才打 unsupported
      // 标记。历史别名（如 channel_message → channel_card）在走到这里之前
      // 已被 `effectiveMsgType` 归一，不会再落进本分支。
      message = CustomMessage(
        authorId: author.id,
        id: safeId,
        createdAt: createdDt,
        metadata: {
          ...metadata,
          ...payloadData,
          'unsupported': true,
          'error': 'unknown_msg_type',
          'original_type': effectiveMsgType,
        },
      );
    }

    // debugPrint("> on toTypeMessage md ${toJson().toString()}");
    return message;
  }
}
