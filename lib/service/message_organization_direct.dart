part of 'message.dart';

/// 组织单聊（organization direct）入站解析与落库门。
///
/// 2026-12-22 从 message.dart 原样拆出（文件尺寸棘轮：lib/service/message.dart
/// 触顶其 ceiling 1900，CI run 51006761281）。判定顺序与行为保持逐行等价，
/// 不引入新的状态或副作用。
({String organizationId, String conversationId})?
_organizationDirectInboundKeys(Map<String, dynamic> data) {
  final kind = data['conversation_kind']?.toString() ?? '';
  if (kind != kOrganizationDirectKind) return null;
  final rawConv = data['conversation_id'];
  final conv = rawConv is int
      ? rawConv.toString()
      : (rawConv?.toString() ?? '');
  if (!RegExp(r'^[0-9]{1,19}$').hasMatch(conv)) return null;
  final orgId = const OrganizationDirectConversationCache()
      .readOrganizationForConversation(UserRepoLocal.to.currentUid, conv);
  if (orgId.isEmpty) return null;
  return (organizationId: orgId, conversationId: conv);
}

Future<bool> _persistOrganizationDirectInbound({
  required Map<String, dynamic> data,
  required Map<String, dynamic> payload,
  required Map<String, dynamic> e2ee,
  required String organizationId,
  required String conversationId,
}) async {
  final session = authSessionReader.current;
  final owner = AccountLocalTaskOwner.capture(uid: session.uid);
  if (!_ownsMessageSession(session, owner)) return false;
  if (!await SqliteService.to.waitUntilReady(
    MessageService._dbReadyWaitTimeout,
  )) {
    return false;
  }
  final sessionAfter = authSessionReader.current;
  if (!_ownsMessageSession(sessionAfter, owner)) return false;
  final uid = UserRepoLocal.to.currentUid;
  final msgId = parseModelString(data['id']);
  final from = parseModelString(data['from']);
  final model = MessageModel(
    msgId,
    autoId: 0,
    type: 'C2C',
    fromId: from,
    toId: parseModelString(data['to']),
    payload: payload,
    createdAt: parseModelInt(data['created_at']),
    isAuthor: from == uid ? 1 : 0,
    conversationUk3: organizationDirectUk3(organizationId, conversationId),
    status: IMBoyMessageStatus.delivered,
    msgType: parseModelNullableString(data['msg_type']),
    action: data['action']?.toString(),
    e2ee: e2ee.isEmpty ? null : Map<String, dynamic>.from(e2ee),
    senderDid: data['sender_did']?.toString(),
    convSeq: MessageModel.parseConvSeq(data['conv_seq']),
  );
  final repo = MessageRepo(tableName: MessageRepo.c2cTable);
  await repo.insert(model);
  AppEventBus.fireData(<String, dynamic>{
    'organization_id': organizationId,
    'conversation_id': conversationId,
    'msg_id': msgId,
  }, 'OrganizationDirectSaved');
  return true;
}
