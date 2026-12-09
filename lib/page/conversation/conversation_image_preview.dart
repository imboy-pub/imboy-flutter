part of 'conversation_provider.dart';

bool _isImagePreviewType(String? type) =>
    type == MessageType.image || type == MessageType.imageMulti;

final _imageFilename = RegExp(
  r'\.(?:jpe?g|png|webp|gif|bmp|heic|heif|avif)$',
  caseSensitive: false,
);

bool _isLegacyImagePreview(Map<String, dynamic> body) =>
    parseModelString(body['uri']).isNotEmpty &&
    parseModelString(body['thumbhash']).isNotEmpty &&
    parseModelInt(body['width']) > 0 &&
    parseModelInt(body['height']) > 0 &&
    _imageFilename.hasMatch(parseModelString(body['name']));

bool _isConversationReadReceipt(Map<String, dynamic> lastMsg) {
  final payload = parseModelJsonMap(lastMsg['payload']);
  final body = payload ?? lastMsg;
  if (payload != null &&
      lastMsg.keys.any((key) => key != 'payload' && key != 'msg_type')) {
    return false;
  }
  bool isCustomOrLegacy(Object? type) =>
      type == null || type == MessageType.custom;
  return isCustomOrLegacy(lastMsg['msg_type']) &&
      isCustomOrLegacy(body['msg_type']) &&
      body['action'] == C2SAction.messageRead &&
      body['read_at'] is int &&
      body.keys.every(
        (key) => key == 'action' || key == 'read_at' || key == 'msg_type',
      );
}

void _applyDirectPreviewVisibility({
  required Map<String, dynamic> authority,
  required String headId,
  required Map<String, dynamic> incoming,
  required String? mergedSubtitle,
}) {
  const key = ConversationModel.authoritativeEmptyPreviewHeadKey;
  if ((mergedSubtitle == null || mergedSubtitle.trim().isEmpty) &&
      _hasExplicitEmptyPreview(incoming)) {
    authority[key] = headId;
    return;
  }
  final body = parseModelJsonMap(incoming['payload']) ?? incoming;
  final hasContent = [
    'text',
    'content',
  ].any((field) => parseModelString(body[field]).trim().isNotEmpty);
  if (authority[key] != headId || (mergedSubtitle != null && hasContent)) {
    authority.remove(key);
  }
}

extension _ConversationImagePreview on ConversationNotifier {
  Future<ConversationModel> _reconcileDirectImagePreview(
    ConversationModel head,
    MessageModel message,
  ) async {
    final uid = UserRepoLocal.to.currentUid;
    final generation = UserRepoLocal.to.sessionGeneration;
    final type = message.msgType;
    if (uid.isEmpty ||
        head.type != 'C2C' ||
        head.isShow != 1 ||
        head.hasAuthoritativelyEmptyPreview ||
        !_isImagePreviewType(type) ||
        IMBoyMessageStatus.isRevokedStatus(head.lastMsgStatus) ||
        !_matchesLocalC2cHead(message, head, uid)) {
      return head;
    }
    final shouldRepair =
        head.msgType.isEmpty || head.msgType == MessageType.text;
    if (!shouldRepair && !_isImagePreviewType(head.msgType)) return head;

    final result = await SqliteService.to.transaction((txn) async {
      final owner = AccountLocalTaskOwner.capture(uid: uid);
      const table = MessageRepo.c2cTable;
      if (!_isCurrentSession(uid, generation) ||
          (await LocalMessageHide.tableExists(txn) &&
              await LocalMessageHide.read(
                    txn,
                    owner.storageDigest,
                    table,
                    head.lastMsgId,
                    peer: head.peerId,
                    author: message.fromId.toString(),
                  ) !=
                  null)) {
        return null;
      }
      final current = await ConversationRepo().findByPeerId(
        head.type,
        head.peerId,
        txn: txn,
      );
      if (current == null ||
          current.id != head.id ||
          current.isShow != 1 ||
          current.lastMsgId != head.lastMsgId ||
          current.hasAuthoritativelyEmptyPreview ||
          IMBoyMessageStatus.isRevokedStatus(current.lastMsgStatus) ||
          _projectAuthorityHead(
            type: current.type,
            existing: current,
            incomingId: head.lastMsgId,
            incomingTerminal: false,
            shouldAdvance: false,
          ).suppressed) {
        return null;
      }
      final rows = await txn.query(
        table,
        where: '${MessageRepo.id} = ? AND ${MessageRepo.conversationUk3} = ?',
        whereArgs: [head.lastMsgId, head.uk3],
        limit: 1,
      );
      if (rows.isEmpty) return null;
      final fresh = MessageModel.fromJson(rows.single, fromLocalStore: true);
      if (fresh.msgType != type ||
          !_matchesLocalC2cHead(fresh, head, uid) ||
          !_isCurrentSession(uid, generation)) {
        return null;
      }

      var next = head;
      if (shouldRepair) {
        final subtitle = messagePreviewText(type!, fresh.payloadMap);
        final updated = await txn.update(
          ConversationRepo.tableName,
          {ConversationRepo.msgType: type, ConversationRepo.subtitle: subtitle},
          where:
              '${ConversationRepo.id} = ? AND ${ConversationRepo.userId} = ? '
              'AND ${ConversationRepo.isShow} = 1 AND ${ConversationRepo.type} = ? '
              'AND ${ConversationRepo.peerId} = ? AND ${ConversationRepo.lastMsgId} = ? '
              'AND ${ConversationRepo.msgType} = ? AND ${ConversationRepo.lastTime} = ?',
          whereArgs: [
            head.id,
            uid,
            head.type,
            head.peerId,
            head.lastMsgId,
            head.msgType,
            head.lastTime,
          ],
        );
        if (updated != 1) return null;
        next = head.copyWith(msgType: type, subtitle: subtitle);
      }

      final accepted = rows.single['accepted_at'];
      if (accepted is int && accepted > 0) {
        next.acceptedImageAt = accepted;
      }
      return next;
    });
    if (!_isCurrentSession(uid, generation) || result == null) return head;
    if (shouldRepair) {
      SqliteService.to.clearQueryCache(ConversationRepo.tableName);
    }
    return result;
  }
}
