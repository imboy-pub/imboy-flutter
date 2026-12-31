part of 'conversation_provider.dart';

typedef _PendingConversationProjection = ({
  ConversationModel conversation,
  String uid,
  int generation,
  int visibilityRevision,
});

extension ConversationProjection on ConversationNotifier {
  bool _canPublishProjection(_PendingConversationProjection pending) =>
      _isCurrentSession(pending.uid, pending.generation) &&
      ConversationRepo.canApplyVisibilityProjection(
        pending.visibilityRevision,
        pending.uid,
        pending.conversation.type,
        pending.conversation.peerId,
      );

  Future<void> applyConversationEvent(ConversationModel obj) async {
    if (obj.isShow != 1) return;
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    final revision = ConversationRepo.visibilityRevision;
    final previousRevision = _conversationKeyRevisions[obj.uk3];
    final current = await ConversationRepo().findByPeerId(obj.type, obj.peerId);
    if (current == null ||
        current.isShow != 1 ||
        current.id != obj.id ||
        !_isCurrentSession(uid, generation)) {
      return;
    }
    final title = await computeTitle(current);
    if (_isCurrentSession(uid, generation) &&
        _conversationKeyRevisions[obj.uk3] == previousRevision &&
        ConversationRepo.canApplyVisibilityProjection(
          revision,
          uid,
          current.type,
          current.peerId,
        )) {
      current.title = title;
      applyConversationSnapshot(current);
    }
  }

  // Null also discards raw head content from the authoritative payload.
  Future<String?> _mergeAuthoritativeSubtitle({
    required ConversationModel existing,
    required String incomingId,
    required Map<String, dynamic> lastMsg,
    required String subtitle,
    required String ownerUid,
    required Transaction txn,
  }) async {
    if (existing.type != 'C2C' ||
        existing.isShow != 1 ||
        incomingId.isEmpty ||
        incomingId != existing.lastMsgId) {
      return subtitle;
    }
    if (IMBoyMessageStatus.isRevokedStatus(existing.lastMsgStatus) ||
        (subtitle.trim().isEmpty && _hasExplicitEmptyPreview(lastMsg))) {
      return null;
    }
    // An authority refresh of the same head cannot restore a locally hidden
    // or expired message. Protected heads may also omit decrypted content.
    final owner = AccountLocalTaskOwner.capture(uid: ownerUid);
    const table = MessageRepo.c2cTable;
    if (await LocalMessageHide.tableExists(txn) &&
        await LocalMessageHide.read(
              txn,
              owner.storageDigest,
              table,
              incomingId,
              peer: existing.peerId,
              author: lastMsg['from']?.toString(),
            ) !=
            null) {
      return null;
    }
    final message = await MessageRepo(tableName: table)
        .find(incomingId, txn: txn);
    if (message == null) return subtitle;
    if (!_matchesLocalC2cHead(message, existing, ownerUid)) return null;
    if (subtitle.trim().isNotEmpty) return subtitle;
    if (existing.subtitle.trim().isNotEmpty) return existing.subtitle;

    const committed = {
      IMBoyMessageStatus.sent,
      IMBoyMessageStatus.delivered,
      IMBoyMessageStatus.seen,
    };
    if (!committed.contains(message.status)) return '';
    return messagePreviewText(
      message.msgType ?? existing.msgType,
      message.payloadMap,
      fallback: '',
    );
  }

  bool _matchesLocalC2cHead(
    MessageModel message,
    ConversationModel existing,
    String ownerUid,
  ) {
    final peer = existing.peerId;
    final matchesPair =
        (message.fromId == ownerUid && message.toId == peer) ||
        (message.fromId == peer && message.toId == ownerUid);
    final payload = message.payloadMap;
    return matchesPair &&
        message.type == 'C2C' &&
        message.conversationUk3 == existing.uk3 &&
        !IMBoyMessageStatus.isRevokedStatus(message.status) &&
        message.msgType != 'revoked' &&
        message.msgType != 'empty' &&
        payload['burn_deleted'] != true &&
        !isBurnExpiredPayload(payload) &&
        !isBurnExpiredAt(
          payload,
          DateTimeHelper.millisecond(),
          fallbackStartMs: message.fromId == ownerUid ? message.createdAt : 0,
        );
  }

  ({String? terminalId, bool suppressed}) _projectAuthorityHead({
    required String type,
    required ConversationModel? existing,
    required String incomingId,
    required bool incomingTerminal,
    required bool shouldAdvance,
  }) {
    if (type != 'C2C') return (terminalId: null, suppressed: false);

    final authority = parseModelJsonMap(existing?.payload?['authoritative']);
    var terminalId = parseModelString(authority?[_terminalHeadIdKey]);
    final currentHeadId = existing?.lastMsgId ?? '';
    if (terminalId.isEmpty && currentHeadId.isNotEmpty) {
      final cachedHead = parseModelJsonMap(authority?['last_msg']);
      if (cachedHead != null &&
          parseModelString(cachedHead['msg_id'] ?? cachedHead['id']) ==
              currentHeadId &&
          _isAuthoritativeTerminal(
            cachedHead,
            _resolveAuthoritativeMsgType(cachedHead),
          )) {
        terminalId = currentHeadId;
      }
    }

    final replacesHead = shouldAdvance && incomingId.isNotEmpty;
    final matchesCurrentHead =
        currentHeadId.isNotEmpty && incomingId == currentHeadId;
    if (incomingTerminal && (replacesHead || matchesCurrentHead)) {
      terminalId = incomingId;
    } else if (replacesHead && incomingId != terminalId) {
      terminalId = '';
    }
    return (
      terminalId: terminalId,
      suppressed:
          incomingTerminal ||
          (terminalId.isNotEmpty &&
              (terminalId == incomingId ||
                  (!replacesHead && terminalId == currentHeadId))),
    );
  }
}

const _terminalHeadIdKey = 'terminal_head_id';

Map<String, dynamic> _mergeAuthoritativePayload({
  required Map<String, dynamic>? existingPayload,
  required int serverTs,
  required bool isPinned,
  required Map<String, dynamic> lastMsg,
  String? terminalHeadId,
}) {
  final merged = <String, dynamic>{...?existingPayload};
  final authority =
      parseModelJsonMap(merged['authoritative']) ?? <String, dynamic>{};
  authority['server_ts'] = serverTs;
  authority['is_pinned'] = isPinned;
  authority['last_msg'] = lastMsg;
  if (terminalHeadId != null) {
    if (terminalHeadId.isEmpty) {
      authority.remove(_terminalHeadIdKey);
    } else {
      authority[_terminalHeadIdKey] = terminalHeadId;
    }
  }
  merged['authoritative'] = authority;
  return merged;
}

bool _isAuthoritativeTerminal(Map<String, dynamic> lastMsg, String msgType) {
  if (msgType == 'revoked' || msgType == 'empty') return true;
  const revokeActions = {
    C2SAction.messageRevoke,
    C2SAction.messageRevokeAck,
    S2CAction.c2cRevoke,
  };
  final payload = parseModelJsonMap(lastMsg['payload']);
  return [lastMsg, ?payload].any(
    (fields) =>
        revokeActions.contains(fields['action']) ||
        IMBoyMessageStatus.isRevokedStatus(parseModelInt(fields['status'])),
  );
}

bool _hasExplicitEmptyPreview(Map<String, dynamic> lastMsg) {
  final payload = parseModelJsonMap(lastMsg['payload']);
  return [lastMsg, ?payload].any(
    (fields) => ['text', 'content'].any(
      (key) =>
          fields.containsKey(key) &&
          parseModelString(fields[key]).trim().isEmpty,
    ),
  );
}
