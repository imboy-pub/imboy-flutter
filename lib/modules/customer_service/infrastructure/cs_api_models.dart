part of 'cs_api.dart';

/// 客服 API 失败。
class CsApiException implements Exception {
  final int code;
  final String message;

  const CsApiException(this.code, this.message);

  bool get isUnauthorized => code == 401;

  /// 403：无权限 / 坐席被 suspend（降级只读）。
  bool get isForbidden => code == 403;

  /// 409：并发/状态竞争（CAS mismatch、not_claimable、invalid_transition 等，
  /// 见 cs_http:classify 的 409 段）。
  bool get isConflict => code == 409;

  /// 409 的 offboarding 降级子语义（APP-M02-A05 与普通 409 分类分离：
  /// 服务端 envelope msg 携带 `offboarding_required`；普通 409 是 CAS
  /// 竞争、可刷新重试，offboarding 是终态降级、不可重试）。
  bool get isOffboardingRequired =>
      code == 409 && message.toLowerCase().contains('offboarding');

  /// 409 的席位容量满子语义（联调实证 2026-10-02：坐席 active 会话数达
  /// `max_concurrent` 时 claim/append 返回 409 + msg `seat_at_capacity`，
  /// 与 CAS 竞争同码不同因——刷新重试无效，必须先关闭会话或调容量）。
  bool get isSeatAtCapacity =>
      code == 409 && message.toLowerCase().contains('seat_at_capacity');

  @override
  String toString() => 'CsApiException($code): $message';
}

/// 历史消息附件投影（CSX-01 冻结契约，后端 CS-BE-01 已交付）。
///
/// 读面（GET 坐席消息历史 / POST 回显）逐消息携带
/// `assets:[{id,mime,size_bytes,file_name,status}]`（**五键白名单**，
/// 无 object_key/upload_url/token）；纯文本 `assets: []`。旧 flat
/// `asset_ids` 键真实响应不存在（历史断链形状，已废）。
///
/// `id` 是 TSID（后端 encode_entity 出站为十进制字符串；[entityIdOf]
/// 对 int/string 两形均安全）。查看只经授权 content 代理，客户端不持有
/// object key / storage URL。
class CsMessageAsset {
  final String id;
  final String mime;

  /// 字节数（服务端权威；UI 展示格式化）。
  final int sizeBytes;

  /// 展示文件名（可空——未在 presign 声明时后端为 null）。
  final String fileName;

  /// 资产状态（active=已确认可见）。
  final String status;

  const CsMessageAsset({
    required this.id,
    this.mime = '',
    this.sizeBytes = 0,
    this.fileName = '',
    this.status = '',
  });

  bool get isImage => mime.startsWith('image/');

  bool get isActive => status.isEmpty || status == 'active';

  factory CsMessageAsset.fromJson(Map<String, dynamic> json) {
    return CsMessageAsset(
      id: entityIdOf(json['id']),
      mime: parseModelString(json['mime']),
      sizeBytes: parseModelInt(json['size_bytes']),
      fileName: parseModelString(json['file_name']),
      status: parseModelString(json['status']),
    );
  }
}

/// 解析历史消息 `assets` 投影（五键白名单；缺键/类型漂移宽容降级为空，
/// 单行 id 为空的残行丢弃——不因投影残缺炸整页历史）。
List<CsMessageAsset> csMessageAssets(Map<dynamic, dynamic> raw) {
  final list = raw['assets'];
  if (list is! List) return const <CsMessageAsset>[];
  final out = <CsMessageAsset>[];
  for (final e in list) {
    if (e is! Map) continue;
    final asset = CsMessageAsset.fromJson(Map<String, dynamic>.from(e));
    if (asset.id.isNotEmpty) out.add(asset);
  }
  return List.unmodifiable(out);
}

/// 会话消息（坐席侧读面）：EB 真源消息 + 该消息绑定的 assets 投影
///（§3.7 原子绑定回显；查看只经授权 content 代理，客户端不持有
/// object key / storage URL）。
class CsConversationMessage {
  final EnterpriseMessage message;

  /// 服务端回显的附件绑定投影（空 = 纯文本消息）。
  final List<CsMessageAsset> assets;

  const CsConversationMessage({
    required this.message,
    this.assets = const <CsMessageAsset>[],
  });

  /// 附件 id 列表（发送/绑定面复用同组 id）。
  List<String> get assetIds => assets.map((a) => a.id).toList(growable: false);

  factory CsConversationMessage.fromJson(Map<String, dynamic> json) =>
      CsConversationMessage(
        message: EnterpriseMessage.fromJson(json),
        assets: csMessageAssets(json),
      );
}

/// 客服排队会话条目。
class CsQueueItem {
  final String sessionId;
  final String contactId;
  final String contactName;

  /// 排队起始（毫秒时间戳字符串；由服务端 epoch 秒规范化，缺省为空）。
  final String waitingSince;

  /// 服务端会话乐观锁版本（claim 的 `expected_version` 来源；
  /// SESSION_LIST_PROJECTION 的 `version` 投影，缺省 0 表示服务端未给出，
  /// 此时调用方不得发起 CAS claim）。
  final int version;

  /// 会话状态 wire 值（queued/active/...，服务端缺省为空）。
  final String status;

  /// 来源渠道（widget 直访 / 其它接入面；服务端缺省为空则 UI 隐藏渠道标识）。
  final String source;

  /// 服务端只下发末条消息元数据；[lastMessagePreview] 是服务端解密后的
  /// 正文摘要（CS-BE-02，Unicode 码点截断 64 字符）；附件-only（空正文）
  /// 与解密失败行 preview 为 null → 空串（UI 不渲染加密占位——产品裁决
  /// 2026-10-02：队列预览不再展示「[加密消息]」）。
  final bool hasLastMessage;

  /// 末条消息正文摘要（服务端已解密；空串 = 无消息或摘要不可用）。
  final String lastMessagePreview;

  /// 租户与会话绑定（A0 投影含 organization_id；conversation_id 服务端
  /// 给出即用——缺省时由会话详情补齐，禁止任何个人 IM fallback）。
  final String organizationId;
  final String conversationId;

  /// 经办坐席业务身份（服务端投影 `business_identity_id`；queued 视图
  /// 接单前可能为空——claim 回显 / detail 回显为准）。
  final String assigneeIdentityId;

  const CsQueueItem({
    required this.sessionId,
    required this.contactId,
    this.contactName = '',
    this.waitingSince = '',
    this.version = 0,
    this.status = '',
    this.source = '',
    this.hasLastMessage = false,
    this.lastMessagePreview = '',
    this.organizationId = '',
    this.conversationId = '',
    this.assigneeIdentityId = '',
  });

  factory CsQueueItem.fromJson(Map<String, dynamic> json) {
    final contact = json['contact'];
    final lastMessage = json['last_message'];
    return CsQueueItem(
      // 后端 seat 队列投影主键为 `id`（seat_session_view 白名单）；
      // `session_id` 仅 widget 建会话响应有别名——`id` 优先，避免接单
      // URL 拼空（历史漂移：曾只读 session_id 致 /sessions//claim）。
      sessionId: entityIdOf(json['id'] ?? json['session_id']),
      contactId: entityIdOf(json['contact_id']),
      contactName: contact is Map
          ? parseModelString(contact['masked_name'])
          : '',
      waitingSince: _epochSecondsToMilliseconds(json['queued_at']),
      version: parseModelInt(json['version']),
      status: parseModelString(json['status']),
      source: parseModelString(json['source']),
      hasLastMessage:
          lastMessage is Map && entityIdOf(lastMessage['id']).isNotEmpty,
      lastMessagePreview: lastMessage is Map
          ? parseModelString(lastMessage['preview'])
          : '',
      organizationId: entityIdOf(json['organization_id']),
      conversationId: entityIdOf(json['conversation_id']),
      assigneeIdentityId: entityIdOf(json['business_identity_id']),
    );
  }
}

String _epochSecondsToMilliseconds(dynamic value) {
  final seconds = int.tryParse(parseModelString(value));
  return seconds == null || seconds <= 0 ? '' : '${seconds * 1000}';
}

/// queue 列表页（键集分页 + 服务端计数元数据）。
///
/// 计数纪律（§12.5.1）：徽标计数只取服务端键（`total` / `total_by_status`）；
/// 服务端未给出的计数一律为 null（UI 隐藏数字），**禁止**用已加载行数、
/// 全表行数差或本地累加推断。
class CsQueuePage {
  final List<CsQueueItem> items;

  /// 下一页游标（TSID string）。空 = 服务端 `next_after_id` 为 null/缺失，
  /// 即没有更多页（page_view 语义：返回行数 < limit 时为 null）。
  final String nextAfterId;

  /// 服务端总计数（缺省 null = 服务端未提供，不得本地推断）。
  final int? total;

  /// 服务端按状态计数（如 `{queued: 3, active: 1}`；缺省 null = 未提供）。
  final Map<String, int>? totalByStatus;

  const CsQueuePage({
    required this.items,
    this.nextAfterId = '',
    this.total,
    this.totalByStatus,
  });

  bool get hasMore => nextAfterId.isNotEmpty;

  /// 指定状态的徽标计数：只信服务端键，未提供返回 null。
  int? countOf(String status) {
    if (totalByStatus != null) {
      return totalByStatus![status];
    }
    return null;
  }

  /// payload 列表键：A0 真源 `page_view` 输出 `{sessions: [...]}`（键 = 资源
  /// 名复数）；W2 冻结契约测试与既有客户端使用 `list`。两者同为服务端下发，
  /// 取 `sessions` 优先、`list` 兜底，均缺失视为空页（不抛错，分页语义）。
  static List<dynamic> _listOf(dynamic payload) {
    if (payload is! Map) return const [];
    final sessions = payload['sessions'];
    if (sessions is List) return sessions;
    final list = payload['list'];
    if (list is List) return list;
    return const [];
  }

  factory CsQueuePage.fromJson(dynamic payload) {
    final items = _listOf(payload)
        .whereType<Map<dynamic, dynamic>>()
        .map((m) => CsQueueItem.fromJson(Map<String, dynamic>.from(m)))
        .toList(growable: false);
    final meta = payload is Map ? payload : const <String, dynamic>{};
    final nextRaw = meta['next_after_id'];
    final next = nextRaw == null ? '' : nextRaw.toString();
    final byStatusRaw = meta['total_by_status'];
    Map<String, int>? byStatus;
    if (byStatusRaw is Map) {
      byStatus = byStatusRaw.map(
        (k, v) => MapEntry(k.toString(), parseModelInt(v)),
      );
    }
    final totalRaw = meta['total'];
    return CsQueuePage(
      items: items,
      nextAfterId: next,
      total: totalRaw == null ? null : parseModelInt(totalRaw),
      totalByStatus: byStatus,
    );
  }
}

/// claim 成功结果（服务端回显的会话投影，宽容解析）。
class CsClaimResult {
  final String sessionId;
  final String status;

  /// claim 后的会话版本（后续 transfer/close 的 expected_version 基数）。
  final int version;

  /// 经办坐席业务身份（服务端派生，客户端不可自报）。
  final String assigneeIdentityId;

  const CsClaimResult({
    required this.sessionId,
    this.status = '',
    this.version = 0,
    this.assigneeIdentityId = '',
  });

  factory CsClaimResult.fromJson(String sessionId, dynamic payload) {
    final map = payload is Map ? payload : const <String, dynamic>{};
    return CsClaimResult(
      sessionId: entityIdOf(map['session_id'] ?? map['id'] ?? sessionId),
      status: parseModelString(map['status']),
      version: parseModelInt(map['version']),
      assigneeIdentityId: entityIdOf(map['business_identity_id']),
    );
  }
}

/// 坐席上下文内的 Workspace 引用（BE-S01a 投影 `#{id, name}`）。
class CsSeatWorkspaceRef {
  final String id;
  final String name;

  const CsSeatWorkspaceRef({required this.id, this.name = ''});
}

/// 坐席上下文（BE-S01a：GET /api/v1/cs/me/seat-contexts 每 Org 一行）。
///
/// 服务端已按四张事实表聚合过滤（active member + active workspace +
/// active customer_service assignment + seat），但**行内仍以字段为准**：
/// `businessIdentityId` 非空 = active assignment；`seatEnabled` = enabled
/// seat。两者同时成立才是可用坐席上下文（入口/组织选择器唯一口径）。
class CsSeatContext implements CsSeatContextLike {
  final String organizationId;
  final String organizationName;
  final List<CsSeatWorkspaceRef> workspaces;

  /// 服务端派生的经办业务身份（客户端不可自报；claim/detail 以服务端
  /// 回显为准）。
  final String businessIdentityId;
  final bool seatEnabled;
  final List<String> capabilities;

  const CsSeatContext({
    required this.organizationId,
    this.organizationName = '',
    this.workspaces = const <CsSeatWorkspaceRef>[],
    this.businessIdentityId = '',
    this.seatEnabled = false,
    this.capabilities = const <String>[],
  });

  /// 可用坐席上下文：active assignment（身份非空）+ enabled seat 同时成立。
  @override
  bool get isEligible => seatEnabled && businessIdentityId.isNotEmpty;

  factory CsSeatContext.fromJson(dynamic raw) {
    final map = raw is Map ? raw : const <String, dynamic>{};
    final workspacesRaw = map['workspaces'];
    final workspaces = workspacesRaw is List
        ? workspacesRaw
              .whereType<Map<dynamic, dynamic>>()
              .map(
                (m) => CsSeatWorkspaceRef(
                  id: entityIdOf(m['id']),
                  name: parseModelString(m['name']),
                ),
              )
              .toList(growable: false)
        : const <CsSeatWorkspaceRef>[];
    final capabilitiesRaw = map['capabilities'];
    final capabilities = capabilitiesRaw is List
        ? capabilitiesRaw.map(parseModelString).toList(growable: false)
        : const <String>[];
    return CsSeatContext(
      organizationId: entityIdOf(map['organization_id']),
      organizationName: parseModelString(map['organization_name']),
      workspaces: workspaces,
      businessIdentityId: entityIdOf(map['business_identity_id']),
      seatEnabled: map['seat_enabled'] == true,
      capabilities: capabilities,
    );
  }
}

/// seat-contexts 响应（`{contexts: [...], user_id}`）。
class CsSeatContexts {
  final List<CsSeatContext> contexts;
  final String userId;

  const CsSeatContexts({required this.contexts, this.userId = ''});

  factory CsSeatContexts.fromJson(dynamic payload) {
    final map = payload is Map ? payload : const <String, dynamic>{};
    final raw = map['contexts'];
    final contexts = raw is List
        ? raw.map(CsSeatContext.fromJson).toList(growable: false)
        : const <CsSeatContext>[];
    return CsSeatContexts(
      contexts: contexts,
      userId: entityIdOf(map['user_id']),
    );
  }
}

/// 转接目标（BE-S01a：GET .../transfer-targets 行投影）。
///
/// 服务端已排除调用者本人（认证派生 business_identity_id）；
/// `available` = active 会话数未达 max_concurrent（store 同语句计数）。
/// CS-APP-02（CS-DEC-02）：坐席运行态（服务端派生值，客户端只读展示）。
enum CsPresenceStatus { online, away, busy, offline }

CsPresenceStatus csPresenceStatusFromWire(String raw) {
  switch (raw) {
    case 'online':
      return CsPresenceStatus.online;
    case 'away':
      return CsPresenceStatus.away;
    case 'busy':
      return CsPresenceStatus.busy;
    case 'offline':
      return CsPresenceStatus.offline;
    default:
      throw CsApiException(0, 'presence-status-invalid');
  }
}

/// presence 视图（heartbeat/presence 返回；fail-closed 解析）。
class CsPresence {
  CsPresence({
    required this.status,
    this.lastHeartbeatAt,
    this.manualStatus,
    required this.enabled,
    required this.maxConcurrent,
    required this.activeCount,
  });

  factory CsPresence.fromJson(Map<dynamic, dynamic> json) {
    final rawStatus = json['status'];
    if (rawStatus is! String) {
      throw CsApiException(0, 'presence-status-invalid');
    }
    return CsPresence(
      status: csPresenceStatusFromWire(rawStatus),
      lastHeartbeatAt: json['last_heartbeat_at'] is int
          ? json['last_heartbeat_at'] as int
          : null,
      manualStatus: json['manual_status'] == 'away' ? 'away' : null,
      enabled: json['enabled'] == true,
      maxConcurrent: json['max_concurrent'] is int
          ? json['max_concurrent'] as int
          : 0,
      activeCount: json['active_count'] is int
          ? json['active_count'] as int
          : 0,
    );
  }

  final CsPresenceStatus status;
  final int? lastHeartbeatAt;
  final String? manualStatus;
  final bool enabled;
  final int maxConcurrent;
  final int activeCount;
}

/// 会话读状态（游标 + 未读数；未读 badge 数据源）。
///
/// fail-closed 投影（对齐 Web `toSeatReadState`）：session_id /
/// last_read_message_id / unread_count 任一缺失或类型漂移即 throw
/// （后端 read_state 出站恒携带三键，TSID 已编码为十进制字符串——
/// [entityIdOf] 对 int/string 两形均安全），不猜不垫。
class CsReadState {
  CsReadState({
    required this.sessionId,
    required this.lastReadMessageId,
    required this.unreadCount,
  });

  factory CsReadState.fromJson(Map<dynamic, dynamic> json) {
    final sid = entityIdOf(json['session_id']);
    final cursor = entityIdOf(json['last_read_message_id']);
    final unread = json['unread_count'];
    if (sid.isEmpty || cursor.isEmpty || unread is! int) {
      throw const CsApiException(0, 'read-state-invalid');
    }
    return CsReadState(
      sessionId: sid,
      lastReadMessageId: cursor,
      unreadCount: unread,
    );
  }

  final String sessionId;
  final String lastReadMessageId;
  final int unreadCount;
}

class CsTransferTarget {
  final String identityId;
  final String displayName;
  final bool available;

  const CsTransferTarget({
    required this.identityId,
    this.displayName = '',
    this.available = false,
  });

  factory CsTransferTarget.fromJson(dynamic raw) {
    final map = raw is Map ? raw : const <String, dynamic>{};
    return CsTransferTarget(
      identityId: entityIdOf(map['business_identity_id']),
      displayName: parseModelString(map['display_name']),
      available: map['available'] == true,
    );
  }
}

/// transfer-targets 页（键集分页；列表键 `targets`）。
class CsTransferTargetPage {
  final List<CsTransferTarget> items;

  /// 下一页游标；空 = 无更多页。
  final String nextAfterId;

  const CsTransferTargetPage({required this.items, this.nextAfterId = ''});

  bool get hasMore => nextAfterId.isNotEmpty;

  factory CsTransferTargetPage.fromJson(dynamic payload) {
    final map = payload is Map ? payload : const <String, dynamic>{};
    final raw = map['targets'];
    final items = raw is List
        ? raw.map(CsTransferTarget.fromJson).toList(growable: false)
        : const <CsTransferTarget>[];
    final nextRaw = map['next_after_id'];
    return CsTransferTargetPage(
      items: items,
      nextAfterId: nextRaw == null ? '' : nextRaw.toString(),
    );
  }
}
