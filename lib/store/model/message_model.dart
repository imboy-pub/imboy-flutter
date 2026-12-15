import 'dart:convert';

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/message_type_normalizer.dart';
import 'package:imboy/service/protocol/outbound_message.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/message_columns.dart';

// enum MsgType { custom, file, image, text, unsupported }

/// ImBoy 消息状态定义
///
/// 完整的状态定义文档：doc/message_status_definition.md
///
/// ## 状态码分类
/// - **10-19**: 发送状态（消息正在发送、已发送）
/// - **20-29**: 投递/阅读状态（已投递、已读）
/// - **30-39**: 撤回状态（对方撤回、自己撤回）
/// - **40-49**: 错误状态（发送失败）
///
/// ## 重要说明
/// - `sent (11)`: 只表示客户端已成功通过 WebSocket 发送消息
///   - ⚠️ 不保证服务端已接收或投递
///   - ⚠️ 真正的投递确认需要 ACK 机制
/// - `delivered (20)`: 服务端已成功投递（需要接收方 ACK 确认）
/// - `seen (21)`: 接收方已阅读
///
/// ## 后端协议对齐
/// - ACK 确认机制：../imboy/doc/api/websocket-api-2.md
/// - WebSocket API v2.0：../imboy/doc/api/websocket-api-2.md
class IMBoyMessageStatus {
  // ==================== 发送状态 (10-19) ====================

  /// 发送中
  ///
  /// 含义：消息正在通过 WebSocket 发送到服务端
  /// 触发时机：用户点击发送按钮，消息进入发送队列
  /// UI 表现：显示发送中图标（转圈或单勾）
  /// 流转：→ sent (11) 或 error (41)
  static const int sending = 10;

  /// 已发送
  ///
  /// 含义：客户端已成功通过 WebSocket 发送消息
  /// 重要说明：
  ///   - ⚠️ 只表示客户端发送成功
  ///   - ⚠️ 不保证服务端已接收或投递
  ///   - 服务端确认需要 ACK 机制
  /// 触发时机：WebSocket sink.add() 成功执行
  /// UI 表现：显示单勾图标
  /// 流转：→ delivered (20) / seen (21) / error (41) / 撤回状态
  static const int sent = 11;

  /// 待重试（pending_retry）
  ///
  /// 含义：消息发送失败后已入队、等待自动重试（尚未彻底失败）
  /// 触发时机：发送失败但连接可恢复 / 离线入队，等待重连后自动重发
  /// 重要说明：
  ///   - ⚠️ 区别于 error(41)：error 是已放弃（达重试上限/不可恢复）
  ///   - 落在 sending band(10-19)，故 isSendingStatus 视其为进行中（UI 显示发送中）
  /// UI 表现：发送中图标（可附"排队中"提示）
  /// 流转：→ sending (10) 重发 / sent (11) / error (41) 达上限
  static const int pendingRetry = 12;

  // ==================== 投递/阅读状态 (20-29) ====================

  /// 已投递
  ///
  /// 含义：服务端已成功投递消息给接收方
  /// 确认机制：
  ///   - 接收方发送 ACK（CLIENT_ACK,C2C,msg_id,did）
  ///   - 服务端返回确认（CLIENT_ACK_CONFIRM）
  ///   - 发送方收到服务端通知
  /// 触发时机：收到服务端的投递确认
  /// UI 表现：显示双勾图标（灰色）
  /// 流转：→ seen (21) 或撤回状态
  static const int delivered = 20;

  /// 已读
  ///
  /// 含义：接收方已阅读消息
  /// 触发时机：
  ///   - 接收方打开聊天界面
  ///   - 接收方长时间停留在消息上
  /// UI 表现：显示双勾图标（蓝色）
  /// 流转：→ 撤回状态（终态）
  static const int seen = 21;

  // ==================== 撤回状态 (30-39) ====================

  /// 对方撤回（peer_revoked）
  ///
  /// 含义：消息被对方撤回
  /// 触发时机：对方执行撤回操作，收到服务端的 C2C_REVOKE S2C 消息
  /// UI 表现：显示"对方撤回"文字，原消息内容不可见
  /// 状态码：30 表示对方撤回
  /// 流转：终态
  static const int peerRevoked = 30;

  /// 自己撤回（my_revoked）
  ///
  /// 含义：消息被自己撤回
  /// 触发时机：用户执行撤回操作（2分钟内）
  /// 约束条件：只能撤回 2 分钟内发送的消息
  /// UI 表现：显示"已撤回"文字，原消息内容不可见
  /// 状态码：31 表示自己撤回
  /// 流转：终态
  static const int myRevoked = 31;

  // ==================== 错误状态 (40-49) ====================

  /// 错误（发送失败）
  ///
  /// 含义：消息发送失败
  /// 触发时机：
  ///   - WebSocket 连接断开
  ///   - 网络不可用
  ///   - 服务端返回错误
  ///   - 超时未投递
  /// UI 表现：显示红色感叹号，提供"重新发送"按钮
  /// 流转：→ sending (10)（用户重试时）
  static const int error = 41;

  /// The latest attempt was rejected; an earlier attempt may have committed.
  static const int outcomeUnknown = 42;

  static const String localStatusMetadataKey = '_imboy_local_status';

  // ==================== 辅助方法 ====================

  /// 判断是否为发送状态（10-19）
  static bool isSendingStatus(int? status) {
    return status != null && status >= 10 && status < 20;
  }

  /// 判断是否为待重试状态（pending_retry）
  static bool isPendingRetryStatus(int? status) {
    return status == pendingRetry;
  }

  /// 判断消息是否"在制中"（未终结，仍可能转 sent/error）
  ///
  /// 仅含 sending / pendingRetry；sent 已视为客户端发送完成，不算在制中。
  static bool isInFlightStatus(int? status) {
    return status == sending || status == pendingRetry;
  }

  /// 判断是否为撤回状态（30-39）
  static bool isRevokedStatus(int? status) {
    return status != null && status >= 30 && status < 40;
  }

  /// 判断是否为错误状态（40-49）
  static bool isErrorStatus(int? status) {
    return status != null && status >= 40;
  }

  /// 判断消息是否显示为撤回状态
  ///
  /// WebSocket API v2.0: 检查 status 字段（30=peer_revoked, 31=my_revoked）
  static bool isRevoked(MessageModel msg) {
    return isRevokedStatus(msg.status);
  }

  /// 获取撤回状态的文本描述
  static String getRevokedStatusText(int? status) {
    switch (status) {
      case peerRevoked:
        return '对方撤回';
      case myRevoked:
        return '已撤回';
      default:
        return '已撤回';
    }
  }

  /// 判断是否为对方撤回
  static bool isPeerRevoked(int? status) {
    return status == peerRevoked;
  }

  /// 判断是否为自己撤回
  static bool isMyRevoked(int? status) {
    return status == myRevoked;
  }
}

class ReEditMessage {
  final String text;
  final String? messageId; // 添加消息ID字段，用于编辑消息

  ReEditMessage({required this.text, this.messageId});
}

class MessageModel {
  static const localSenderDidKey = OutboundMessage.localSenderDidKey;

  static String outboundJson(String message) =>
      OutboundMessage.parse(message).wire;

  int autoId;
  // String 类型对齐 backend `binary()` msg_id 契约（imboy/src/ds/message_ds.erl:566
  // is_non_empty_binary 校验）。Xid 等 base32hex 字符串 ID 在 SQLite INTEGER 列上
  // 通过 type affinity 直接落库（接收侧 batchInsertOfflineMessages 已是该模式）。
  String id;
  String? type; // 等价于 msg type: C2C C2G S2C 等等，根据type显示item
  String fromId; // 等价于数据库的 from
  String toId; // 等价于数据库的 to

  // WebSocket API v2.0 新增字段
  // 根据 type 决定是否存在：
  // - C2C/C2G/C2S: msgType 有值，action 为 null
  // - S2C: action 有值，msgType 为 null
  String? msgType; // 仅 C2C/C2G/C2S 消息有值, S2C 可能有值
  String? action; // 仅 S2C 消息有值
  Map<String, dynamic>? e2ee; // 仅 C2C/C2G 加密时有值

  /// 发送方设备 ID —— 服务端在 WebSocket 认证态注入的信封顶层字段，客户端不可伪造。
  ///
  /// PFv3 接收侧 context binding 第 6 项（ADR 15 §3.3）拿它与受认证的
  /// `protected_header.sender_did` 硬比对。实时路径在内存帧里就有；
  /// **离线（decrypt-on-read）路径必须持久化**，否则重连拉取的 v3 消息
  /// 永久判 `context_mismatch_sender_did` 不可读。
  ///
  /// 迁移 v25 之前落库的旧行为 null —— 此时**不得伪造空串**，
  /// 让 context binding 如实失配（fail-closed）。
  String? senderDid;

  // payload 类型改为 dynamic，支持 Map 或 String（加密后的 JSON 字符串）
  dynamic payload;
  int createdAt; // 消息创建时间 毫秒时间戳
  // type_userId_peerId
  String conversationUk3;

  // from id is author bool true | false
  int isAuthor;
  int topicId;

  // enum Status { delivered, error, seen, sending, sent }
  // MessageStatus status;
  // 10 发送中 sending;  11 已发送 send; 20 (未读 已投递) delivered;  21 已读 seen; 41 错误（发送失败） error;
  int? status;

  /// 服务端权威会话内序号（v35 事实列 `conv_seq`，排序基建见
  /// message_order.dart / MessageColumns.convSeq）。
  ///
  /// 来源：live 投递帧信封顶层 `conv_seq`（msg_c2c_logic.erl:480，
  /// duplicate 分支 SERVER_ACK 同样携带）或本地行 `conv_seq` 列
  /// （两者 wire 键与列名同串，fromJson 一并覆盖）。
  /// NULL=服务端尚未给出（出站待 ACK / 存量旧行），**绝不本地伪造**。
  /// 落库仅 insert 新行随行写入；权威值只增不改——backfillServerOrderFacts
  /// 依 COALESCE 仅补 NULL，save→update 路径的 toJson 不携带本字段，
  /// 天然不触碰该列。
  int? convSeq;

  MessageModel(
    this.id, {
    required this.autoId,
    required this.type,
    required this.status,
    required Object fromId,
    required Object toId,
    required this.payload,
    required this.isAuthor,
    required this.conversationUk3,
    this.topicId = 0,
    this.createdAt = 0,
    this.msgType,
    this.action,
    this.e2ee,
    this.senderDid,
    this.convSeq,
  }) : fromId = channelDecimalId(fromId, allowZero: true) ?? '0',
       toId = type?.toUpperCase() == 'C2S'
           ? parseModelString(toId, defaultValue: '0')
           : channelDecimalId(toId, allowZero: true) ?? '0';

  /// 解析 wire 帧顶层 / 本地行的 conv_seq（服务端权威会话内序号）。
  ///
  /// TSID/int64 语义保真（safeParseBigIntJson 族口径，与既有同字段实现
  /// OfflineMessageWriter.parseServerOrderFacts 的 conv_seq 分支同款）：
  /// - int 直取（native jsonDecode 64-bit 无损）；
  /// - 非整数 double（如 1.5）拒绝截断——不静默变 1；
  /// - 整值 double / 数字串经精确转换或 int.tryParse 解析（后端若
  ///   字符串化大整数不丢精度）；
  /// - 仅接受 >0；缺字段/无法解析一律返回 null（=无该事实，调用方
  ///   不落列），绝不本地伪造序号。
  static int? parseConvSeq(dynamic raw) {
    if (raw is int) return raw > 0 ? raw : null;
    if (raw is num) {
      final asInt = raw.toInt();
      return (raw == asInt && asInt > 0) ? asInt : null;
    }
    if (raw is String) {
      final asInt = int.tryParse(raw.trim());
      return (asInt != null && asInt > 0) ? asInt : null;
    }
    return null;
  }

  factory MessageModel.fromJson(
    Map<String, dynamic> data, {
    bool fromLocalStore = false,
  }) {
    final type = parseModelString(
      data[MessageColumns.type],
      defaultValue: 'C2C',
    );
    final fromRaw = data[MessageColumns.from] ?? data['from'];
    final toRaw = data[MessageColumns.to] ?? data['to'];

    // WebSocket API v2.0: 从顶层读取 msg_type、action、e2ee
    // 所有消息类型都可能包含这三个字段
    final msgType = parseModelNullableString(data['msg_type']);
    final action = parseModelNullableString(data['action']); // ✅ 所有类型都读取 action

    Map<String, dynamic>? e2eeData;
    if (type != 'S2C' && data['e2ee'] != null) {
      if (data['e2ee'] is String) {
        final e2eeStr = data['e2ee'] as String;
        if (e2eeStr.isNotEmpty) {
          try {
            e2eeData = jsonDecode(e2eeStr) as Map<String, dynamic>?;
          } catch (_) {
            // e2ee 字段格式无效，忽略
          }
        }
      } else if (data['e2ee'] is Map) {
        e2eeData = parseModelJsonMap(data['e2ee']);
      }
    }

    final localSenderDid = e2eeData?[localSenderDidKey];
    if (e2eeData != null && e2eeData.containsKey(localSenderDidKey)) {
      e2eeData = Map<String, dynamic>.from(e2eeData)..remove(localSenderDidKey);
    }

    // 解析 payload - 支持 Map 或 String。
    // PFv3 的密文在 e2ee.devices 中，外层 payload 按协议固定为空串；
    // 只要 e2ee 存在，就必须保留这个空串，交给 decryptInboundV3 分流，
    // 不能把它改成空 Map，否则读取路径会误判为明文消息。
    dynamic p;
    final rawPayload = data[MessageColumns.payload];
    if (rawPayload == null || rawPayload == '') {
      p = e2eeData?.isNotEmpty == true
          ? (rawPayload ?? '')
          : <String, dynamic>{};
    } else if (rawPayload is String) {
      try {
        p = jsonDecode(
          type == 'C2G' && msgType == 'quote'
              ? rewriteChannelIds(
                  rawPayload,
                  ChannelResponseShape.groupQuotePayload,
                )
              : rawPayload,
        );
      } catch (e) {
        // 如果解析失败，保持为 String（可能是加密数据）
        p = rawPayload;
      }
    } else {
      p = rawPayload;
    }

    return MessageModel(
      parseModelString(data[MessageColumns.id]),
      autoId: parseModelInt(data[MessageColumns.autoId]),
      type: type,
      status: parseModelInt(data[MessageColumns.status]),
      fromId: (fromRaw ?? 0) as Object,
      toId: (toRaw ?? 0) as Object,
      payload: p,
      createdAt: DateTimeHelper.parseTimestamp(
        data[MessageColumns.createdAt],
        defaultValue: 0,
      ),
      isAuthor: parseModelInt(data[MessageColumns.isAuthor]),
      topicId: parseModelInt(data[MessageColumns.topicId]),
      conversationUk3: parseModelString(data[MessageColumns.conversationUk3]),
      msgType: msgType,
      action: action,
      e2ee: e2eeData,
      senderDid:
          parseModelNullableString(data[MessageColumns.senderDid]) ??
          (fromLocalStore ? parseModelNullableString(localSenderDid) : null),
      // DEF-SYN01-ORDER-NOCONV-1（选项B切片）：wire 键与 v35 列名同为
      // 'conv_seq'（MessageColumns.convSeq），live 帧与本地行一体解析；
      // 经 parseConvSeq 保真守卫，无事实时为 null（不落列）。
      convSeq: parseConvSeq(data[MessageColumns.convSeq]),
    );
  }

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = <String, dynamic>{};
    data[MessageColumns.id] = id;
    data[MessageColumns.autoId] = autoId;
    data[MessageColumns.type] = type;
    data[MessageColumns.status] = status;
    data[MessageColumns.from] = fromId;
    data[MessageColumns.to] = toId;
    data[MessageColumns.createdAt] = createdAt;
    data[MessageColumns.isAuthor] = isAuthor;
    data[MessageColumns.topicId] = topicId;
    data[MessageColumns.conversationUk3] = conversationUk3;

    // WebSocket API v2.0: 根据 type 写入对应字段到顶层
    final currentType = type ?? 'C2C';

    // C2C/C2G/C2S 消息：写入 msg_type、action、e2ee
    // S2C 消息：写入 msg_type、action（不需要 e2ee）
    if (currentType != 'S2C') {
      // C2C/C2G/C2S: 写入 msg_type（非空检查）
      final msgTypeValue = msgType;
      if (msgTypeValue != null && msgTypeValue.isNotEmpty) {
        data['msg_type'] = msgTypeValue;
      }
      // C2C/C2G/C2S: 写入 action（默认为空字符串）
      data['action'] = action ?? '';
      // C2C/C2G/C2S: 写入 e2ee（必须是 Map 类型，不能是 JSON 字符串）
      if (e2ee != null && e2ee!.isNotEmpty) {
        data['e2ee'] = e2ee; // ✅ 修复：直接使用 Map，不要 json.encode()
      }
      // A2-b：null 时不写该键 —— 空串会让 context binding 把「没提供」
      // 误判成「设备 ID 是空串」，两者失败语义不同
      final senderDidValue = senderDid;
      if (senderDidValue != null && senderDidValue.isNotEmpty) {
        data[MessageColumns.senderDid] = senderDidValue;
      }
    } else {
      // S2C: 写入 msg_type 和 action（非空检查）
      final msgTypeValue = msgType;
      if (msgTypeValue != null && msgTypeValue.isNotEmpty) {
        data['msg_type'] = msgTypeValue;
      }
      if (action != null) {
        data['action'] = action;
      }
    }

    // payload 序列化
    if (payload is Map) {
      data[MessageColumns.payload] = json.encode(payload);
    } else if (payload is String) {
      data[MessageColumns.payload] = payload;
    } else {
      data[MessageColumns.payload] = json.encode(payload);
    }

    // debugPrint("> on MessageModel toMap $data");
    return data;
  }

  /// 获取有效的消息类型（归一化后）
  ///
  /// 自动处理以下情况：
  /// 1. 去除首尾空白
  /// 2. custom → 保持 custom（不再依赖 payload 子类型字段）
  /// 3. 无效类型 → 'unsupported'
  ///
  /// ## 使用示例
  /// ```dart
  /// final msg = MessageModel(...);
  /// if (msg.effectiveMsgType == 'voice') {
  ///   // 处理语音消息
  /// }
  /// ```
  /// payload 的安全 Map 访问。
  ///
  /// `payload` 为 dynamic（Map 或 String），E2EE PFv3 消息外层 payload
  /// 固定为空串 String。使用此 getter 替代 `payload as Map` 裸 cast，
  /// 防止 TypeError 崩溃。
  Map<String, dynamic> get payloadMap => payload is Map<String, dynamic>
      ? payload as Map<String, dynamic>
      : <String, dynamic>{};

  /// Older plaintext Journal group messages stored the body as content.
  /// Derive display text without changing the persisted or outbound payload.
  String? legacyGroupTextFrom(Map<String, dynamic> fields) {
    if (type != 'C2G' ||
        msgType != MessageType.text ||
        e2ee?.isNotEmpty == true ||
        action?.isNotEmpty == true ||
        fields.containsKey('action') ||
        IMBoyMessageStatus.isRevokedStatus(status)) {
      return null;
    }
    final text = fields['text'];
    final content = fields['content'];
    return (text == null || text == '') &&
            content is String &&
            content.isNotEmpty
        ? content
        : null;
  }

  String get effectiveMsgType {
    // 使用 MessageTypeNormalizer 进行类型归一化
    return MessageTypeNormalizer.normalize(
      msgType: msgType,
      payload: payload is Map<String, dynamic>
          ? payload as Map<String, dynamic>
          : null,
    );
  }

  /// 10 发送中 sending;  11 已发送 sent;  12 待重试 pendingRetry;
  /// 20 未读 delivered;  21 已读 seen;
  /// 41 错误（发送失败） error;
  ///  enum MessageStatus { delivered, error, seen, sending, sent }
  ///
  /// pendingRetry 属于"在制中"（已入队等待自动重试），chat 库枚举无独立
  /// 中间态，归入 sending（时钟图标）而非 error（红叉），避免误报失败。
  MessageStatus get typesStatus {
    if (IMBoyMessageStatus.isInFlightStatus(status)) {
      return MessageStatus.sending;
    } else if (status == IMBoyMessageStatus.sent) {
      return MessageStatus.sent;
    } else if (status == IMBoyMessageStatus.delivered) {
      return MessageStatus.delivered;
    } else if (status == IMBoyMessageStatus.seen) {
      return MessageStatus.seen;
    } else if (status == IMBoyMessageStatus.error) {
      return MessageStatus.error;
    }
    return MessageStatus.error;
  }

  /// 获取消息类型枚举
  ///
  /// WebSocket API v2.0: 仅使用顶层的 msgType 字段
  /// 返回 MsgTypeEnum 用于 UI 类型判断
  MsgTypeEnum get customMsgType {
    final typeValue = msgType;
    if (typeValue == null || typeValue.isEmpty) {
      return MsgTypeEnum.unsupported;
    }

    // 使用 MsgTypeEnumExtension.fromValue 进行转换
    return MsgTypeEnumExtension.fromValue(typeValue) ?? MsgTypeEnum.unsupported;
  }

  /// 获取会话列表中显示的消息类型（MessageModel 版本）
  ///
  /// 直接从数据库字段读取，不依赖 metadata
  ///
  /// ## 返回值说明
  /// - 基础类型：text, image, file, voice, video, location, quote
  /// - 撤回消息：保留原始类型（如 text），UI 根据 action 判断撤回状态
  static String conversationMsgTypeFromModel(MessageModel model) {
    // 直接从数据库字段读取（v2.0 规范）
    final msgType = model.msgType;
    if (msgType != null && msgType.isNotEmpty) {
      return msgType;
    }
    return MessageType.unsupported;
  }

  /// 获取会话列表中显示的消息类型（flutter_chat_core Message 版本）
  ///
  /// 从 metadata 读取（兼容 flutter_chat_core）
  ///
  /// ## 返回值说明
  /// - 基础类型：text, image, file, voice, video, location, quote
  /// - 撤回消息：保留原始类型（如 text），UI 根据 action 判断撤回状态
  static String conversationMsgType(Message message) {
    // 1. 优先从顶层 metadata 获取 msg_type（v2.0 规范）
    final topMsgType = message.metadata?['msg_type'];
    if (topMsgType is String && topMsgType.isNotEmpty) {
      return topMsgType;
    }

    // 2. 兼容 flutter_chat_core 的 Message 子类型
    if (message is TextMessage) {
      return MessageType.text;
    } else if (message is ImageMessage) {
      return MessageType.image;
    } else if (message is FileMessage) {
      return MessageType.file;
    } else if (message is VideoMessage) {
      // BUG#70：漏了视频/语音/流式三种，会话列表把它们全渲染成「未知消息」。
      // 同文件 `toPayload` 的类型链早就写全了，这里是少写的那一份。
      return MessageType.video;
    } else if (message is AudioMessage) {
      return MessageType.voice;
    } else if (message is TextStreamMessage) {
      return MessageType.textStream;
    } else if (message is CustomMessage) {
      // CustomMessage 也可能包含 msg_type
      final customMsgType = message.metadata?['msg_type'];
      if (customMsgType is String && customMsgType.isNotEmpty) {
        return customMsgType;
      }
      // 不再从 payload 子类型字段推断
      return MessageType.unsupported;
    }

    return MessageType.unsupported;
  }

  /// 获取会话副标题（MessageModel 版本）
  ///
  /// 直接从 MessageModel 读取，避免 toTypeMessage 转换
  ///
  /// ## 规则
  /// - text: 显示文本内容
  /// - image: [图片]
  /// - video: [视频]
  /// - voice: [语音]
  /// - file: [文件] 或文件名
  /// - quote: 引用的文本内容
  /// - location: 位置标题
  static String conversationSubtitleFromModel(MessageModel model) {
    // WebSocket API v2.0: 优先检查 status 字段（撤回状态 30-39）
    if (IMBoyMessageStatus.isRevokedStatus(model.status)) {
      // 撤回消息的预览由 conversationModel 另外处理
      return '';
    }

    final msgType = model.msgType ?? MessageType.unsupported;
    final payload = model.payload is Map
        ? model.payload as Map<String, dynamic>
        : <String, dynamic>{};

    switch (msgType) {
      case MessageType.text:
        // 文本消息：直接返回文本
        return model.legacyGroupTextFrom(payload) ??
            payload['text']?.toString() ??
            '';

      case MessageType.image:
        return '[图片]';

      case MessageType.video:
        return '[视频]';

      case MessageType.voice:
        return '[语音]';

      case MessageType.file:
        // 文件消息：显示文件名或 [文件]
        final filename =
            payload['filename']?.toString() ??
            payload['name']?.toString() ??
            '';
        return filename.isNotEmpty ? '📄 $filename' : '[文件]';

      case MessageType.quote:
        // 引用消息：显示引用的文本
        return payload['quote_text']?.toString() ?? '[引用]';

      case MessageType.location:
        // 位置消息：显示位置标题
        return payload['title']?.toString() ?? '[位置]';

      case MessageType.expression:
        return '[表情]';

      case MessageType.custom:
        // 自定义消息不再通过 payload 子类型字段解析
        return '';

      default:
        // 其他类型不显示副标题
        return '';
    }
  }

  /// 获取会话副标题（flutter_chat_core Message 版本）
  ///
  /// 从 metadata 读取（兼容 flutter_chat_core）
  ///
  /// ## 规则
  /// - text: 显示文本内容
  /// - image: [图片]
  /// - video: [视频]
  /// - voice: [语音]
  /// - file: [文件] 或文件名
  /// - quote: 引用的文本内容
  /// - location: 位置标题
  static String conversationSubtitle(Message message) {
    final metadata = message.metadata ?? {};

    // WebSocket API v2.0: 优先检查 status 字段（撤回状态 30-39）
    final statusValue = metadata['status'];
    final status = statusValue == null ? null : parseModelInt(statusValue);
    if (IMBoyMessageStatus.isRevokedStatus(status)) {
      // 撤回消息的预览由 conversationModel 另外处理
      return '';
    }

    final msgType = conversationMsgType(message);

    switch (msgType) {
      case MessageType.text:
        // 文本消息：直接返回文本
        if (message is TextMessage) {
          return message.text;
        }
        return metadata['text']?.toString() ?? '';

      case MessageType.image:
        return '[图片]';

      case MessageType.video:
        return '[视频]';

      case MessageType.voice:
        return '[语音]';

      case MessageType.file:
        // 文件消息：显示文件名或 [文件]
        final filename =
            metadata['filename']?.toString() ??
            metadata['name']?.toString() ??
            '';
        return filename.isNotEmpty ? '📄 $filename' : '[文件]';

      case MessageType.quote:
        // 引用消息：显示引用的文本
        return metadata['quote_text']?.toString() ?? '[引用]';

      case MessageType.location:
        // 位置消息：显示位置标题
        return metadata['title']?.toString() ?? '[位置]';

      case MessageType.expression:
        return '[表情]';

      case MessageType.custom:
        // 自定义消息不再通过 payload 子类型字段解析
        return '';

      default:
        // 其他类型不显示副标题
        return '';
    }
  }

  int toStatus(MessageStatus status) {
    if (status == MessageStatus.sending) {
      return IMBoyMessageStatus.sending;
    } else if (status == MessageStatus.sent) {
      return IMBoyMessageStatus.sent;
    } else if (status == MessageStatus.delivered) {
      return IMBoyMessageStatus.delivered;
    } else if (status == MessageStatus.seen) {
      return IMBoyMessageStatus.seen;
    } else if (status == MessageStatus.error) {
      return IMBoyMessageStatus.error;
    }
    return IMBoyMessageStatus.error;
  }

  static MessageModel fromMessage(
    Message message, {
    required String currentUid,
  }) {
    final Map<String, dynamic> payload = {};

    // WebSocket API v2.0: 提取 msg_type 到顶层字段
    String? msgType;

    // 根据不同类型的消息提取特定字段
    if (message is TextMessage) {
      msgType = 'text';
      payload['msg_type'] = 'text';
      payload['text'] = message.text;
      payload.addAll(message.metadata ?? {});
    } else if (message is TextStreamMessage) {
      msgType = 'textStream';
      payload['msg_type'] = 'textStream';
      payload['stream_id'] = message.streamId;
      payload.addAll(message.metadata ?? {});
    } else if (message is ImageMessage) {
      msgType = 'image';
      payload['msg_type'] = 'image';
      payload['name'] = message.text;
      payload['size'] = message.size;
      payload['uri'] = message.source;
      payload['width'] = message.width;
      payload['height'] = message.height;
      payload.addAll(message.metadata ?? {});
    } else if (message is FileMessage) {
      msgType = 'file';
      payload['msg_type'] = 'file';
      payload['name'] = message.name;
      payload['size'] = message.size;
      payload['uri'] = message.source;
      payload.addAll(message.metadata ?? {});
    } else if (message is VideoMessage) {
      msgType = 'video';
      payload['msg_type'] = 'video';
      payload['name'] = message.name ?? message.text;
      payload['size'] = message.size;
      payload['uri'] = message.source;
      payload['width'] = message.width;
      payload['height'] = message.height;
      payload.addAll(message.metadata ?? {});
    } else if (message is TextStreamMessage) {
      msgType = 'textStream';
      payload['msg_type'] = 'textStream';
      payload['stream_id'] = message.streamId;
      payload.addAll(message.metadata ?? {});
    } else if (message is AudioMessage) {
      msgType = 'voice'; // WebSocket API v2.0 使用 'voice'
      payload['msg_type'] = 'voice';
      payload['name'] = message.text;
      payload['size'] = message.size;
      payload['uri'] = message.source;
      payload['duration_ms'] = message.duration.inMilliseconds;
      if (message.waveform != null) {
        payload['waveform'] = message.waveform;
      }
      payload.addAll(message.metadata ?? {});
    } else if (message is SystemMessage) {
      msgType = 'system';
      payload['msg_type'] = 'system';
      payload.addAll(message.metadata ?? {});
    } else if (message is CustomMessage) {
      final customMsgType = parseModelNullableString(
        message.metadata?['msg_type'],
      );
      msgType = (customMsgType != null && customMsgType.isNotEmpty)
          ? customMsgType
          : 'custom';
      payload['msg_type'] = msgType;
      payload.addAll(message.metadata ?? {});
    }

    // 从metadata中提取可能存在的额外字段
    final metadata = message.metadata ?? {};
    // final sysPrompt = metadata['sys_prompt'] ?? '';
    final peerId = metadata['peer_id'] ?? '';
    final conversationUk3 = metadata['conversation_uk3'] ?? '';
    final type = payload['type'] ?? 'C2C';

    final uid = currentUid;
    return MessageModel(
      message.id,
      autoId: 0,
      type: type as String?,
      fromId: message.authorId,
      toId: peerId as Object,
      payload: payload,
      createdAt: message.createdAt!.millisecondsSinceEpoch,
      isAuthor: message.authorId == uid ? 1 : 0,
      topicId: (payload['topic_id'] ?? 0) as int,
      conversationUk3: conversationUk3 as String,
      status: 0,
      // WebSocket API v2.0: 设置顶层字段
      msgType: type == 'S2C' ? null : msgType,
      action: type == 'S2C'
          ? parseModelNullableString(metadata['action'])
          : null,
      e2ee: type == 'S2C' ? null : parseModelJsonMap(metadata['e2ee']),
    );
  }
}
