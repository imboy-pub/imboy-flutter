import 'package:imboy/component/helper/func.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/message_preview_text.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/group_collaboration_summary.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/utils/conversation_uk3_generator.dart';
import 'package:imboy/utils/chat_draft_keys.dart';

/// 会话数据模型
/// 纯数据模型，不包含响应式状态
class ConversationModel {
  int id;
  // 等价于 msg type: C2C C2G S2C 等等，根据type显示item
  final String type;
  // CREATE UNIQUE INDEX uk_cv_Type_From_To ON conversation ("type",user_id,peer_id)
  final String peerId;
  String avatar;
  String title; // peerTitle
  String subtitle;
  String region;
  String sign;
  int lastTime;

  // Presentation only. The persisted value still controls inbox pagination.
  int? acceptedImageAt;
  static const authoritativeEmptyPreviewHeadKey = 'empty_preview_head_id';

  bool get hasAuthoritativelyEmptyPreview =>
      type == 'C2C' &&
      lastMsgId.isNotEmpty &&
      parseModelJsonMap(
            payload?['authoritative'],
          )?[authoritativeEmptyPreviewHeadKey] ==
          lastMsgId;

  int get displayLastTime => acceptedImageAt ?? lastTime;

  void inheritAcceptedImageTime(ConversationModel previous) {
    if (type == 'C2C' &&
        uk3 == previous.uk3 &&
        lastMsgId.isNotEmpty &&
        lastMsgId == previous.lastMsgId &&
        !hasAuthoritativelyEmptyPreview &&
        subtitle.isNotEmpty &&
        !IMBoyMessageStatus.isRevokedStatus(lastMsgStatus) &&
        (msgType == MessageType.image || msgType == MessageType.imageMulti)) {
      acceptedImageAt ??= previous.acceptedImageAt;
    }
  }

  /// 最后消息 ID（Xid 字符串，与 MessageModel.id 同契约）。
  /// 空串表示无最后消息；历史 int 值（旧契约）读时归一为 ''。
  String lastMsgId;

  // 消息原数据
  Map<String, dynamic>? payload;

  // lastMsgStatus 10 发送中 sending;  11 已发送 send;
  final int? lastMsgStatus;
  int unreadNum;

  /// C7-β 独立 @ 未读计数。消息入库时若当前用户被 @
  /// （mention_ids 含 currentUid 或 'all'）则 +1；进入聊天页时同步清零。
  int mentionUnread;

  /// C7-α-1 本地群免打扰（DND）。1 = 用户已静音本会话的通知；0 = 默认。
  /// 与 chat_input.isMuted（admin 群禁言）语义不同；此处是用户个人静音。
  /// 当 DND 开启：unread 仍计数（方案 X），NotificationService 层过滤弹窗。
  int isMuted;

  //
  String msgType;
  int isShow;

  // 如果需要选中状态，应在 UI 层使用 Set 或 State 管理
  // bool selected = false;

  // 如果 title 为空，零时计算title
  String computeTitle = '';

  /// 已确认可用的会话名；拿不到就返回空串，**刻意不兜底**。
  ///
  /// 传给下游（聊天页 `peerTitle` 等）时用它 —— 下游还要基于「名字缺失」
  /// 继续查群详情/成员名，传兜底后的「未命名」会把那条查找链直接堵死。
  ///
  /// 存量脏值：修复前 `_getGroupTitle` / `_getContactTitle` 缺名时返回 peerId
  /// 并被持久化进 `title`。这类值「非空」，纯兜底链救不回来，
  /// 必须在这里显式判定为缺失（读时纠正，不写库，对老会话立即生效）。
  String get resolvedTitle {
    final raw = title.trim();
    if (raw.isNotEmpty && raw != peerId.toString()) return raw;
    return computeTitle.trim();
  }

  /// 展示用会话名，**任何 UI 都应该用它，不要自己写 title/computeTitle 三元表达式**。
  ///
  /// 与 `GroupModel.displayTitle` 同一条约定：缺名一律「未命名」，
  /// 且 **TSID 在任何情况下都不进 UI**。
  String get displayTitle {
    final resolved = resolvedTitle;
    return resolved.isNotEmpty ? resolved : t.main.unnamed;
  }

  bool get isPinned {
    final authoritative =
        parseModelJsonMap(payload?['authoritative']) ?? <String, dynamic>{};
    if (authoritative.containsKey('is_pinned')) {
      return parseModelBool(authoritative['is_pinned']);
    }
    return parseModelBool(payload?['is_pinned']);
  }

  ConversationModel({
    required this.id,
    required Object peerId,
    required this.avatar,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.msgType,
    this.region = '',
    this.sign = '',
    this.lastTime = 0,
    this.lastMsgId = '',
    this.lastMsgStatus,
    required this.unreadNum,
    this.mentionUnread = 0,
    this.isMuted = 0,
    this.isShow = 1,
    this.payload, // 消息原数据
  }) : peerId = channelDecimalId(peerId, allowZero: true) ?? '0';

  // CREATE UNIQUE INDEX uk_cv_Type_From_To ON conversation ("type",user_id,peer_id)
  String get uk3 {
    return ConversationUk3Generator.generateSmart(
      type: type,
      currentUserId: UserRepoLocal.to.currentUid,
      peerId: peerId.toString(),
    );
  }

  /// 会话内容计算
  String get content {
    // iPrint("ConversationModel_content msgType $msgType;  ${payload.toString()}");
    // 处理系统提示信息
    String sysPrompt = _parseSysPrompt(
      (payload?['sys_prompt'] ?? '') as String,
    );
    if (strNoEmpty(sysPrompt)) {
      return sysPrompt;
    }
    final keys = chatDraftKeys(
      UserRepoLocal.to.currentUid,
      type,
      peerId.toString(),
    );
    final draft = keys == null ? '' : StorageService.to.getString(keys.text);
    if (strNoEmpty(draft)) {
      // 草稿显示：使用占位符格式，避免字符串拼接
      // 翻译键需要支持参数，例如：[{draft}]_color_red_{content}
      // 这里暂时保持原格式，因为涉及特殊的颜色标记语法
      return "[${t.common.tipDraft}]_color_red_$draft";
    }

    // 方案 D: 优先检查 lastMsgStatus 字段（撤回状态 30-39）
    if (lastMsgStatus != null) {
      if (lastMsgStatus == IMBoyMessageStatus.peerRevoked) {
        // 对方撤回 (status=30)
        if (title.isEmpty) {
          title = payload?['peer_name'] as String? ?? '';
        }
        String suffix = '';
        if (title.length > 12) {
          title = title.substring(0, 12);
          suffix = '...';
        }
        String displayName = '"$title$suffix"';
        return t.chat.messageWasWithdrawnWithTitle(param: displayName);
      } else if (lastMsgStatus == IMBoyMessageStatus.myRevoked) {
        // 自己撤回 (status=31)
        return t.chat.youWithdrewAMessage;
      }
    }
    if (hasAuthoritativelyEmptyPreview) return '';
    // 不在日志中输出 title/subtitle（含用户隐私数据）
    final collaboration = groupCollaborationSummary(
      msgType,
      payload ?? {},
      includeLabel: true,
      fallbackTitle: subtitle,
    );
    if (collaboration != null) return collaboration;
    // 普通消息类型：全类型收口到共享预览（与工作台会话列表、通知同一条链，
    // messagePreviewText 内覆盖 expression/textStream/imageMulti/channelCard
    // 等曾落「[未知消息]」的类型）。text/quote 沿用库内 subtitle——它是
    // 编辑/撤回后仍被同步维护的权威摘要；subtitle 缺失时 helper 自会
    // 从 payload 提取并兜底，不再出现「[]」「[未知消息]」。
    if (msgType == MessageType.text || msgType == '') {
      return subtitle;
    } else if (msgType == MessageType.quote) {
      return subtitle;
    } else if (msgType == 'empty') {
      return '';
    } else if (msgType == MessageType.custom && subtitle.trim().isNotEmpty) {
      return subtitle;
    }
    return messagePreviewText(
      msgType,
      payload ?? const <String, dynamic>{},
      fallbackSubtitle: subtitle,
    );
  }

  factory ConversationModel.fromJson(Map<String, dynamic> json) {
    // iPrint("ConversationModel_payload 1 $payload");
    dynamic payload = json[ConversationRepo.payload];

    // Handle payload parsing
    if (payload is String || payload is Map) {
      payload = parseModelJsonMap(payload);
    } else if (payload != null && payload is! Map<String, dynamic>) {
      payload = null;
    }

    // 处理 last_time（可以是 DateTime、int 或 ISO8601 字符串）
    final rawLastTime = json['last_time'] ?? json[ConversationRepo.lastTime];
    final lastTime =
        parseModelNullableDateTime(rawLastTime)?.millisecondsSinceEpoch ?? 0;

    final avatarRaw = json[ConversationRepo.avatar];
    final avatarValue = parseModelString(avatarRaw);
    final msgTypeRaw = json[ConversationRepo.msgType];
    final lastMsgIdRaw = json[ConversationRepo.lastMsgId];

    // iPrint("ConversationModel_payload 2 $payload");
    return ConversationModel(
      id: parseModelInt(json[ConversationRepo.id]),
      peerId: (json[ConversationRepo.peerId] ?? 0) as Object,
      avatar: avatarValue,
      title: parseModelString(json[ConversationRepo.title]),
      region: parseModelString(json[ConversationRepo.region]),
      sign: parseModelString(json[ConversationRepo.sign]),
      subtitle: parseModelString(json[ConversationRepo.subtitle]),
      lastTime: lastTime,
      // 旧数值 0 是空会话哨兵；其它旧整数与所有字符串保留其 ID 值。
      lastMsgId: lastMsgIdRaw is int && lastMsgIdRaw == 0
          ? ''
          : parseModelString(lastMsgIdRaw),
      lastMsgStatus: parseModelInt(
        json[ConversationRepo.lastMsgStatus],
        defaultValue: 11,
      ),
      unreadNum: parseModelInt(json[ConversationRepo.unreadNum]),
      mentionUnread: parseModelInt(json[ConversationRepo.mentionUnread]),
      isMuted: parseModelInt(json[ConversationRepo.isMuted]),
      type: parseModelString(json[ConversationRepo.type]),
      msgType: parseModelString(msgTypeRaw),
      isShow: parseModelInt(json[ConversationRepo.isShow], defaultValue: 1),
      payload: payload is Map<String, dynamic>
          ? Map<String, dynamic>.from(payload)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    ConversationRepo.id: id,
    ConversationRepo.peerId: peerId,
    ConversationRepo.avatar: avatar,
    ConversationRepo.title: title,
    ConversationRepo.region: region,
    ConversationRepo.sign: sign,
    ConversationRepo.subtitle: subtitle,
    ConversationRepo.lastTime: lastTime,
    ConversationRepo.lastMsgId: lastMsgId,
    ConversationRepo.lastMsgStatus: lastMsgStatus,
    ConversationRepo.unreadNum: unreadNum,
    ConversationRepo.mentionUnread: mentionUnread,
    ConversationRepo.isMuted: isMuted,
    ConversationRepo.type: type,
    ConversationRepo.msgType: msgType,
    ConversationRepo.isShow: isShow,
    ConversationRepo.payload: payload,
  };

  factory ConversationModel.empty() => ConversationModel(
    id: 0,
    peerId: 0,
    avatar: "",
    title: "",
    region: "",
    sign: "",
    subtitle: "",
    lastTime: 0,
    lastMsgId: '',
    lastMsgStatus: 11,
    unreadNum: 0,
    mentionUnread: 0,
    isMuted: 0,
    type: "C2C",
    msgType: "empty",
    isShow: 1,
    payload: null,
  );

  ConversationModel copyWith({
    int? id,
    Object? peerId,
    String? avatar,
    String? title,
    String? subtitle,
    String? region,
    String? sign,
    int? lastTime,
    String? lastMsgId,
    int? lastMsgStatus,
    int? unreadNum,
    int? mentionUnread,
    int? isMuted,
    String? type,
    String? msgType,
    int? isShow,
    Map<String, dynamic>? payload,
  }) {
    final next = ConversationModel.fromJson({
      ConversationRepo.id: id ?? this.id,
      ConversationRepo.peerId: peerId ?? this.peerId,
      ConversationRepo.avatar: avatar ?? this.avatar,
      ConversationRepo.title: title ?? this.title,
      ConversationRepo.subtitle: subtitle ?? this.subtitle,
      ConversationRepo.region: region ?? this.region,
      ConversationRepo.sign: sign ?? this.sign,
      ConversationRepo.lastTime: lastTime ?? this.lastTime,
      ConversationRepo.lastMsgId: lastMsgId ?? this.lastMsgId,
      ConversationRepo.lastMsgStatus: lastMsgStatus ?? this.lastMsgStatus,
      ConversationRepo.unreadNum: unreadNum ?? this.unreadNum,
      ConversationRepo.mentionUnread: mentionUnread ?? this.mentionUnread,
      ConversationRepo.isMuted: isMuted ?? this.isMuted,
      ConversationRepo.type: type ?? this.type,
      ConversationRepo.msgType: msgType ?? this.msgType,
      ConversationRepo.isShow: isShow ?? this.isShow,
      ConversationRepo.payload: payload ?? this.payload,
    });
    // computeTitle 是**只活在内存里**的派生名（无名群回落到成员昵称，刻意不落库），
    // fromJson 认不出它。不在这里搬过去，任何一次 copyWith 都会把它抹成空 ——
    // 真机实证：会话列表算出「IMBoy」后，未读数防抖回写走
    // setConversationRemind → copyWith(unreadNum:) 重建模型，
    // 500ms 后标题就变回「未命名」。
    next.computeTitle = computeTitle;
    next.inheritAcceptedImageTime(this);
    return next;
  }

  /// 解析系统提示信息（静态方法，避免依赖 Get.find）
  static String _parseSysPrompt(String sysPrompt) {
    if (sysPrompt == 'in_denylist') {
      return t.chat.sendMsgRejected;
    } else if (sysPrompt == 'not_a_friend') {
      return t.common.sendMsgNotFriendTips;
    }
    return sysPrompt;
  }
}
