/// Organization direct conversation client models and domain keys (T23/T22).
///
/// Local scoping: organization direct messages use a conversation_uk3 with the
/// [kOrganizationDirectUk3Prefix] prefix (`ORG_DM:<orgId>:<convId>`), which is
/// disjoint from personal C2C/S2C conversation keys. E2EE PFv3 frames bind
/// their protected header conversation_id to `organization_direct:<convId>`.
library;

import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/workspace_model.dart'
    show EntityId, entityIdOf;

const String kOrganizationDirectKind = 'organization_direct';
const String kOrganizationDirectUk3Prefix = 'ORG_DM:';
const String kOrganizationDirectCryptoPrefix = 'organization_direct:';

String organizationDirectUk3(String organizationId, String conversationId) =>
    '$kOrganizationDirectUk3Prefix$organizationId:$conversationId';

({String organizationId, String conversationId})? parseOrganizationDirectUk3(
  String uk3,
) {
  if (!uk3.startsWith(kOrganizationDirectUk3Prefix)) return null;
  final rest = uk3.substring(kOrganizationDirectUk3Prefix.length);
  final split = rest.indexOf(':');
  if (split <= 0 || split != rest.lastIndexOf(':')) return null;
  final orgId = rest.substring(0, split);
  final convId = rest.substring(split + 1);
  if (!_digits.hasMatch(orgId) || !_digits.hasMatch(convId)) return null;
  return (organizationId: orgId, conversationId: convId);
}

String organizationDirectAttachmentScopeRef(
  String organizationId,
  String conversationId,
) => 'org_dm:$organizationId:$conversationId';

/// 组织单聊域附件上传 scope（uk3 前缀优先于 type 判定）。
///
/// 企业附件必须落 org_dm 组织授权域，不得按个人 c2c 会话键存储或授权；
/// [conversationUk3] 非 ORG_DM 前缀时返回 null，由调用方回退个人/群会话判定。
/// 2026-12-22 从 attachment_handler.dart 的内联分支收口为域函数（文件尺寸
/// 棘轮拆分），判定逻辑逐行等价。
({String scope, String? scopeRef})? organizationDirectUploadScope(
  String conversationUk3,
) {
  final orgDirect = parseOrganizationDirectUk3(conversationUk3.trim());
  if (orgDirect == null) return null;
  return (
    scope: 'org_dm',
    scopeRef: organizationDirectAttachmentScopeRef(
      orgDirect.organizationId,
      orgDirect.conversationId,
    ),
  );
}

final RegExp _digits = RegExp(r'^[0-9]{1,19}$');

String organizationDirectCryptoConversationId(String conversationId) =>
    '$kOrganizationDirectCryptoPrefix$conversationId';

/// Returns the numerical conversation id when [conversationId] is a
/// domain-bound organization direct PFv3 conversation id.
String? organizationDirectConversationIdFromCrypto(String conversationId) {
  if (!conversationId.startsWith(kOrganizationDirectCryptoPrefix)) return null;
  final id = conversationId.substring(kOrganizationDirectCryptoPrefix.length);
  return _digits.hasMatch(id) ? id : null;
}

bool isOrganizationDirectFrameKeys(Map<String, dynamic> data) =>
    data.containsKey('conversation_kind') ||
    data.containsKey('conversation_id');

class OrganizationDirectConversation {
  const OrganizationDirectConversation({
    required this.id,
    required this.organizationId,
    required this.peerUserId,
    this.peerNickname = '',
    this.peerAvatar = '',
    this.unreadCount = 0,
  });

  final EntityId id;
  final EntityId organizationId;
  final EntityId peerUserId;
  final String peerNickname;
  final String peerAvatar;
  final int unreadCount;

  factory OrganizationDirectConversation.fromJson(Map<String, dynamic> json) =>
      OrganizationDirectConversation(
        id: entityIdOf(json['id']),
        organizationId: entityIdOf(json['organization_id']),
        peerUserId: entityIdOf(json['peer_user_id']),
        peerNickname: parseModelString(json['peer_nickname']),
        peerAvatar: parseModelString(json['peer_avatar']),
        unreadCount: parseModelInt(json['unread_count']),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'organization_id': organizationId,
    'peer_user_id': peerUserId,
    'peer_nickname': peerNickname,
    'peer_avatar': peerAvatar,
    'unread_count': unreadCount,
  };

  OrganizationDirectConversation copyWith({int? unreadCount}) =>
      OrganizationDirectConversation(
        id: id,
        organizationId: organizationId,
        peerUserId: peerUserId,
        peerNickname: peerNickname,
        peerAvatar: peerAvatar,
        unreadCount: unreadCount ?? this.unreadCount,
      );

  String get displayTitle {
    final nick = peerNickname.trim();
    return nick.isNotEmpty ? nick : peerUserId;
  }
}

class OrganizationDirectConversationPage {
  const OrganizationDirectConversationPage({
    this.list = const [],
    this.hasMore = false,
    this.cursor = '',
  });

  final List<OrganizationDirectConversation> list;
  final bool hasMore;
  final String cursor;

  factory OrganizationDirectConversationPage.fromJson(
    Map<String, dynamic> json,
  ) {
    final raw = json['list'];
    final rows = raw is List
        ? raw
              .whereType<Map<String, dynamic>>()
              .map(OrganizationDirectConversation.fromJson)
              .where((row) => row.id.isNotEmpty)
              .toList(growable: false)
        : const <OrganizationDirectConversation>[];
    final rawCursor = json['cursor'];
    return OrganizationDirectConversationPage(
      list: rows,
      hasMore: json['has_more'] == true,
      cursor: rawCursor == null ? '' : rawCursor.toString(),
    );
  }
}

class OrganizationDirectEnsureResult {
  const OrganizationDirectEnsureResult({
    required this.id,
    required this.organizationId,
    required this.peerUserId,
  });

  final EntityId id;
  final EntityId organizationId;
  final EntityId peerUserId;

  factory OrganizationDirectEnsureResult.fromJson(Map<String, dynamic> json) =>
      OrganizationDirectEnsureResult(
        id: entityIdOf(json['id']),
        organizationId: entityIdOf(json['organization_id']),
        peerUserId: entityIdOf(json['peer_user_id']),
      );
}

class OrganizationDirectHistoryMessage {
  const OrganizationDirectHistoryMessage({
    required this.msgId,
    required this.conversationId,
    this.conversationKind = kOrganizationDirectKind,
    this.from = '',
    this.to = '',
    this.msgType = 'text',
    this.e2ee,
    this.payload,
    this.createdAt = 0,
    this.serverTs,
    this.acceptedAt,
    this.convSeq = 0,
    this.senderDid,
    this.historyAction = '',
    this.action = '',
  });

  final String msgId;
  final String conversationId;
  final String conversationKind;
  final String from;
  final String to;
  final String msgType;
  final dynamic e2ee;
  final dynamic payload;
  final int createdAt;
  final int? serverTs;
  final int? acceptedAt;
  final int convSeq;
  final String? senderDid;
  final String historyAction;
  final String action;

  bool get isEncrypted {
    final value = e2ee;
    if (value == null) return false;
    if (value is Map) return value.isNotEmpty;
    if (value is String) return value.isNotEmpty;
    return false;
  }

  factory OrganizationDirectHistoryMessage.fromJson(
    Map<String, dynamic> json,
  ) => OrganizationDirectHistoryMessage(
    msgId: parseModelString(json['msg_id'] ?? json['id']),
    conversationId: entityIdOf(json['conversation_id']),
    conversationKind: parseModelString(
      json['conversation_kind'],
      defaultValue: kOrganizationDirectKind,
    ),
    from: entityIdOf(json['from']),
    to: entityIdOf(json['to']),
    msgType: parseModelString(json['msg_type'], defaultValue: 'text'),
    e2ee: json['e2ee'],
    payload: json['payload'],
    createdAt: parseModelInt(json['created_at']),
    serverTs: _intOrNull(json['server_ts']),
    acceptedAt: _intOrNull(json['accepted_at']),
    convSeq: parseModelInt(json['conv_seq']),
    senderDid: json['sender_did']?.toString(),
    historyAction: parseModelString(json['history_action']),
    action: parseModelString(json['action']),
  );

  Map<String, dynamic> toJson() => {
    'msg_id': msgId,
    'conversation_kind': conversationKind,
    'conversation_id': conversationId,
    'from': from,
    'to': to,
    'msg_type': msgType,
    'e2ee': e2ee,
    'payload': payload,
    'created_at': createdAt,
    'server_ts': serverTs,
    'accepted_at': acceptedAt,
    'conv_seq': convSeq,
    'sender_did': senderDid,
    if (historyAction.isNotEmpty) 'history_action': historyAction,
    if (action.isNotEmpty) 'action': action,
  };

  static int? _intOrNull(dynamic raw) {
    if (raw == null) return null;
    if (raw is int) return raw;
    return int.tryParse(raw.toString());
  }
}

class OrganizationDirectHistoryPage {
  const OrganizationDirectHistoryPage({
    this.messages = const [],
    this.nextSeq = 0,
    this.hasMore = false,
  });

  final List<OrganizationDirectHistoryMessage> messages;
  final int nextSeq;
  final bool hasMore;

  factory OrganizationDirectHistoryPage.fromJson(Map<String, dynamic> json) {
    final raw = json['messages'];
    final messages = raw is List
        ? raw
              .whereType<Map<String, dynamic>>()
              .map(OrganizationDirectHistoryMessage.fromJson)
              .where((row) => row.msgId.isNotEmpty)
              .toList(growable: false)
        : const <OrganizationDirectHistoryMessage>[];
    return OrganizationDirectHistoryPage(
      messages: messages,
      nextSeq: parseModelInt(json['next_seq']),
      hasMore: json['has_more'] == true,
    );
  }
}

class OrganizationDirectReadResult {
  const OrganizationDirectReadResult({
    required this.organizationId,
    required this.conversationId,
    required this.msgIds,
    required this.readAt,
  });

  final String organizationId;
  final String conversationId;
  final List<String> msgIds;
  final int readAt;

  factory OrganizationDirectReadResult.fromJson(Map<String, dynamic> json) {
    final raw = json['msg_ids'];
    return OrganizationDirectReadResult(
      organizationId: entityIdOf(json['organization_id']),
      conversationId: entityIdOf(json['conversation_id']),
      msgIds: raw is List
          ? raw.map((e) => e.toString()).toList(growable: false)
          : const <String>[],
      readAt: parseModelInt(json['read_at']),
    );
  }
}

class OrganizationDirectSearchPage {
  const OrganizationDirectSearchPage({
    this.messages = const [],
    this.total = 0,
    this.limit = 20,
    this.offset = 0,
    this.hasMore = false,
  });

  final List<OrganizationDirectHistoryMessage> messages;
  final int total;
  final int limit;
  final int offset;
  final bool hasMore;

  factory OrganizationDirectSearchPage.fromJson(Map<String, dynamic> json) {
    final raw = json['messages'];
    final messages = raw is List
        ? raw
              .whereType<Map<String, dynamic>>()
              .map(OrganizationDirectHistoryMessage.fromJson)
              .where((row) => row.msgId.isNotEmpty)
              .toList(growable: false)
        : const <OrganizationDirectHistoryMessage>[];
    return OrganizationDirectSearchPage(
      messages: messages,
      total: parseModelInt(json['total']),
      limit: parseModelInt(json['limit'], defaultValue: 20),
      offset: parseModelInt(json['offset']),
      hasMore: json['has_more'] == true,
    );
  }
}
