part of 'offline_message_writer.dart';

const c2cHistoryActionCursorTable = 'c2c_history_action_cursor';
const _c2cArchiveEditTable = 'c2c_archive_edit_version';

Set<String> _legacyOfflineBurnIds() => LocalMessageHide.retainedLegacyBurnIds(
  AccountPreferences.capture().readList(LocalMessageHide.legacyBurnIdsKey),
  DateTimeHelper.millisecond(),
);

Future<bool> _promoteOfflineBurn(
  Transaction txn,
  String owner,
  String table,
  String id,
  Object? envelope,
) async {
  final requiresPfv3 = _archivePayload(envelope)?['meta_version'] == 3;
  await LocalMessageHide.record(
    txn,
    owner,
    table,
    id,
    requiresPfv3: requiresPfv3,
  );
  return requiresPfv3;
}

Future<void> _ensureC2cArchiveEditTable(Transaction txn) => txn.execute(
  'CREATE TABLE IF NOT EXISTS $_c2cArchiveEditTable '
  '(owner TEXT NOT NULL, message_id TEXT NOT NULL, edit_stamp INTEGER NOT NULL, '
  'PRIMARY KEY (owner, message_id))',
);

Future<int> readC2cArchiveEdit(Transaction txn, String owner, String id) async {
  await _ensureC2cArchiveEditTable(txn);
  final rows = await txn.query(
    _c2cArchiveEditTable,
    columns: ['edit_stamp'],
    where: 'owner = ? AND message_id = ?',
    whereArgs: [owner, id],
  );
  return rows.firstOrNull?['edit_stamp'] as int? ?? 0;
}

Future<void> recordC2cArchiveEdit(
  Transaction txn,
  String owner,
  String id,
  int stamp,
) async {
  await _ensureC2cArchiveEditTable(txn);
  await txn.insert(_c2cArchiveEditTable, {
    'owner': owner,
    'message_id': id,
    'edit_stamp': stamp,
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

Future<void> _saveC2cHistoryActionCursor(
  Transaction txn,
  String owner,
  String after,
  String next,
) async {
  await txn.execute(
    'CREATE TABLE IF NOT EXISTS $c2cHistoryActionCursorTable '
    '(owner TEXT PRIMARY KEY, cursor TEXT NOT NULL)',
  );
  final rows = await txn.query(
    c2cHistoryActionCursorTable,
    where: 'owner = ?',
    whereArgs: [owner],
  );
  if ((rows.firstOrNull?['cursor'] ?? '0') != after) {
    throw StateError('History action cursor changed');
  }
  await txn.insert(c2cHistoryActionCursorTable, {
    'owner': owner,
    'cursor': next,
  }, conflictAlgorithm: ConflictAlgorithm.replace);
}

/// Isolate a control-frame failure without acknowledging its side effects.
Future<void> _replayOfflineControlMessages(
  List<Map<String, dynamic>> s2cMessages,
  Future<void> Function(Map<String, dynamic>) onS2CMessage,
  void Function() requireCurrent,
  void Function(String) addAckId,
) async {
  for (final msgData in s2cMessages) {
    requireCurrent();
    final id = (msgData['msg_id'] ?? msgData['id']).toString();
    try {
      await onS2CMessage(msgData);
      requireCurrent();
      addAckId(id);
    } on Object catch (error) {
      // Keep a failed control frame pending on the server, but return
      // ACKs for committed messages and continue processing its peers.
      // A session change still invalidates the entire response.
      requireCurrent();
      AppLogger.warning(
        'Offline S2C frame deferred id=$id errType=${error.runtimeType}',
      );
    }
  }
}

void _requireC2cActionPage(
  List<Map<String, dynamic>> rows,
  String ownerUid,
  bool trustedArchive,
) {
  for (final row in rows) {
    final id = row['msg_id'];
    if (!trustedArchive ||
        (row['type'] ?? 'C2C') != 'C2C' ||
        id is! String ||
        id.isEmpty ||
        _C2cArchiveProjection.parse(row, id, ownerUid) == null) {
      throw const FormatException('Invalid history action message');
    }
  }
}

Future<void> _requireGroupArchive(
  Transaction txn,
  GroupArchiveScope scope,
) async {
  final conversation = await ConversationRepo().findByPeerId(
    'C2G',
    scope.groupId,
    txn: txn,
  );
  // Cold clients may have no local generation. Membership authorization
  // always comes from the history endpoint.
  if (conversation?.payload?['member_generation_id']?.toString() !=
      scope.memberGenerationId) {
    throw StateError('Archive session changed');
  }
}

/// A trusted archive carries the original id and sequence, not a new message.
final class _C2cArchiveProjection {
  const _C2cArchiveProjection({
    required this.from,
    required this.to,
    required this.peer,
    required this.sequence,
    required this.stamp,
    required this.text,
    this.revokeStatus,
  });

  final String from;
  final String to;
  final String peer;
  final int sequence;
  final int stamp;
  final String text;
  final int? revokeStatus;

  static _C2cArchiveProjection? parse(
    Map<String, dynamic> row,
    String id,
    String owner,
  ) {
    final from = row['from']?.toString() ?? '';
    final to = row['to']?.toString() ?? '';
    final sequence = MessageModel.parseConvSeq(row['conv_seq']);
    if (owner.isEmpty ||
        from.isEmpty ||
        to.isEmpty ||
        from == to ||
        (from != owner && to != owner) ||
        sequence == null) {
      return null;
    }
    final body = _archivePayload(row['payload']);
    if (body == null || !_isPlainArchiveEnvelope(row['e2ee'])) return null;
    final peer = from == owner ? to : from;
    final action = row['action']?.toString() ?? '';
    final authority = row['history_action'];
    if (authority == 'revoke' &&
        row['msg_type'] == 'custom' &&
        action == 'message_revoke_ack' &&
        body['original_msg_id']?.toString() == id &&
        body['content'] == '') {
      final stamp = _archiveStamp(body['revoked_at']);
      if (stamp == null) return null;
      return _C2cArchiveProjection(
        from: from,
        to: to,
        peer: peer,
        sequence: sequence,
        stamp: stamp,
        text: '',
        revokeStatus: from == owner
            ? IMBoyMessageStatus.myRevoked
            : IMBoyMessageStatus.peerRevoked,
      );
    }
    final stamp = _archiveStamp(body['edited_at']);
    final text = body['text'];
    if (authority != 'edit' ||
        row['msg_type'] != 'text' ||
        (action.isNotEmpty && action != 'message') ||
        stamp == null ||
        text is! String) {
      return null;
    }
    return _C2cArchiveProjection(
      from: from,
      to: to,
      peer: peer,
      sequence: sequence,
      stamp: stamp,
      text: text,
    );
  }

  Map<String, dynamic> replacement(Map<String, dynamic>? previous) {
    if (revokeStatus != null) {
      return {'text': '', 'revoke_time': stamp, 'revoke_user': from};
    }
    return {...?previous, 'text': text, 'edited_at': stamp, 'is_edited': true};
  }
}

(List<Map<String, dynamic>>, List<Map<String, dynamic>>) _partitionOfflineRows(
  List<Map<String, dynamic>> rows,
) {
  final systemRows = <Map<String, dynamic>>[];
  final messageRows = <Map<String, dynamic>>[];
  for (final row in rows) {
    final id = (row['msg_id'] ?? row['id'])?.toString() ?? '';
    final type = (row['type'] ?? 'C2C').toString().toUpperCase();
    if (id.isEmpty) {
      func_helper.iPrint('离线消息缺少id，跳过');
    } else if (type == 'S2C' || type == 'S2C_SERVER_ACK') {
      systemRows.add(row);
    } else {
      messageRows.add(row);
    }
  }
  return (systemRows, messageRows);
}

Future<bool> _isRevokedGroupOriginal(
  Transaction txn,
  String owner,
  String id,
  Map<String, dynamic> row,
) async {
  var group = row['to']?.toString() ?? '';
  if (group.isEmpty) {
    final body = _archivePayload(row['payload']);
    group = (body?['group_id'] ?? body?['groupId'] ?? '').toString();
  }
  final sender = row['from']?.toString() ?? '';
  if (group.isEmpty || sender.isEmpty) return false;
  final stamp = await GroupRevokeFacts.read(
    txn,
    ownerDigest: owner,
    groupId: group,
    sourceId: id,
    sender: sender,
  );
  return stamp != null;
}

Future<Map<String, dynamic>> _prepareOfflineQuote(
  Transaction txn,
  String type,
  Map<String, dynamic> payload,
  Map<String, dynamic> envelope,
  String conversationUk3,
  String owner,
  String peerId,
) async {
  final checked = type == 'C2C'
      ? OfflineMessagePayload.checkReplySource(
          payload,
          envelope,
          OfflineMessagePayload.replySourceWireKey,
        )
      : payload;
  return OfflineMessagePayload.redactQuoteForStoredSource(
    txn,
    checked,
    conversationUk3,
    group: type == 'C2G',
    ownerDigest: owner,
    groupId: peerId,
  );
}

/// The terminal projection uses the original message's server identity.
final class _C2gArchiveRevoke {
  const _C2gArchiveRevoke({
    required this.sourceId,
    required this.from,
    required this.groupId,
    required this.conversationKey,
    required this.sequence,
    required this.createdAt,
    required this.acceptedAt,
    required this.revokedAt,
    required this.isAuthor,
  });

  final String sourceId;
  final String from;
  final String groupId;
  final String conversationKey;
  final int? sequence;
  bool get isActionOnly => sequence == null;
  final int createdAt;
  final int? acceptedAt;
  final int revokedAt;
  final bool isAuthor;

  static _C2gArchiveRevoke parse(
    Map<String, dynamic> row,
    String id,
    String owner,
    GroupArchiveScope? scope, {
    required bool offline,
  }) {
    final from = row['from']?.toString() ?? '';
    final group = row['to']?.toString() ?? '';
    final body = _archivePayload(row['payload']);
    final sourceId = body?['original_msg_id']?.toString() ?? '';
    final revokedAt = _archiveStamp(body?['revoked_at']);
    final marker = offline ? row['offline_terminal'] : row['history_action'];
    final actionOnly =
        marker == (offline ? 'revoke_action' : 'group_revoke_action');
    final authorized =
        (marker == 'revoke' || actionOnly) &&
        (offline || scope?.groupId == group);
    final facts = OfflineMessageWriter.parseServerOrderFacts(row);
    final sequence = facts.convSeq;
    final createdAt = OfflineMessageWriter.parseCreatedAt(row['created_at']);
    if (!authorized ||
        row['type']?.toString().toUpperCase() != 'C2G' ||
        id.isEmpty ||
        sourceId.isEmpty ||
        owner.isEmpty ||
        from.isEmpty ||
        group.isEmpty ||
        (actionOnly ? sourceId == id : sourceId != id) ||
        row['msg_id']?.toString() != id ||
        row['msg_type'] != 'custom' ||
        row['action'] != 'message_revoke_ack' ||
        !_isPlainArchiveEnvelope(row['e2ee']) ||
        body?['content'] != '' ||
        revokedAt == null ||
        sequence == null ||
        createdAt <= 0) {
      throw const FormatException('Invalid group archive revoke');
    }
    return _C2gArchiveRevoke(
      sourceId: sourceId,
      from: from,
      groupId: group,
      conversationKey: ConversationUk3Generator.generateSmart(
        type: 'C2G',
        currentUserId: owner,
        peerId: group,
      ),
      sequence: actionOnly ? null : sequence,
      createdAt: actionOnly ? 0 : createdAt,
      acceptedAt: actionOnly ? null : facts.acceptedAt,
      revokedAt: revokedAt,
      isAuthor: from == owner,
    );
  }

  Future<ConversationModel?> persist(
    Transaction txn,
    String table,
    Future<void> Function(Transaction, String)? clearIndex,
    List<InsertedOfflineMessage> coldArchive,
    Map<String, String> updatedArchive,
  ) async {
    final id = sourceId;
    final rows = await txn.rawQuery(
      'SELECT CAST(${MessageColumns.from} AS TEXT) AS ${MessageColumns.from}, '
      'CAST(${MessageColumns.to} AS TEXT) AS ${MessageColumns.to}, '
      '${MessageColumns.type}, ${MessageColumns.conversationUk3}, '
      '${MessageColumns.convSeq}, ${MessageColumns.acceptedAt}, ${MessageColumns.msgType}, '
      '${MessageColumns.payload}, ${MessageColumns.status}, ${MessageColumns.e2ee} '
      'FROM $table WHERE ${MessageColumns.id} = ?',
      [id],
    );
    final current = rows.singleOrNull;
    final msgType = current?[MessageColumns.msgType] as String? ?? 'custom';
    final status = isAuthor
        ? IMBoyMessageStatus.myRevoked
        : IMBoyMessageStatus.peerRevoked;
    final payload = {'text': '', 'revoke_time': revokedAt, 'revoke_user': from};
    final encoded = jsonEncode(payload);
    if (current == null && isActionOnly) return null;
    if (current == null) {
      await txn.insert(table, {
        MessageColumns.id: id,
        MessageColumns.type: 'C2G',
        MessageColumns.from: from,
        MessageColumns.to: groupId,
        MessageColumns.payload: encoded,
        MessageColumns.createdAt: createdAt,
        MessageColumns.isAuthor: isAuthor ? 1 : 0,
        MessageColumns.topicId: 0,
        MessageColumns.conversationUk3: conversationKey,
        MessageColumns.status: status,
        MessageColumns.msgType: msgType,
        MessageColumns.action: 'message_revoke_ack',
        MessageColumns.convSeq: sequence,
        MessageColumns.acceptedAt: acceptedAt,
      });
      coldArchive.add(
        InsertedOfflineMessage(
          id: id,
          type: 'C2G',
          fromId: from,
          toId: groupId,
          payload: payload,
          createdAt: createdAt,
          isAuthor: isAuthor ? 1 : 0,
          topicId: 0,
          conversationUk3: conversationKey,
          status: status,
          peerId: groupId,
          msgType: msgType,
        ),
      );
    } else {
      await _mergeExisting(
        txn,
        table,
        id,
        current,
        status,
        encoded,
        clearIndex,
      );
    }
    updatedArchive[id] = conversationKey;
    return _updateArchiveHead(
      txn,
      'C2G',
      groupId,
      id,
      msgType,
      status,
      payload,
      revoked: true,
      removedText: _archivePayload(current?[MessageColumns.payload])?['text'],
    );
  }

  Future<void> _mergeExisting(
    Transaction txn,
    String table,
    String id,
    Map<String, Object?> current,
    int status,
    String payload,
    Future<void> Function(Transaction, String)? clearIndex,
  ) async {
    final existingSeq = current[MessageColumns.convSeq];
    final backfillAcceptedAt =
        current[MessageColumns.acceptedAt] == null && acceptedAt != null;
    if (current[MessageColumns.from] != from ||
        current[MessageColumns.to] != groupId ||
        current[MessageColumns.type] != 'C2G' ||
        current[MessageColumns.conversationUk3] != conversationKey ||
        (sequence != null && existingSeq != null && existingSeq != sequence)) {
      throw StateError('Group archive mutation target changed');
    }
    if ((sequence == null || existingSeq == sequence) &&
        !backfillAcceptedAt &&
        current[MessageColumns.status] == status &&
        current[MessageColumns.payload] == payload &&
        current[MessageColumns.e2ee] == null) {
      return;
    }
    await clearIndex?.call(txn, id);
    final affected = await txn.update(
      table,
      {
        MessageColumns.payload: payload,
        MessageColumns.status: status,
        MessageColumns.e2ee: null,
        if (existingSeq == null && sequence != null)
          MessageColumns.convSeq: sequence,
        if (backfillAcceptedAt) MessageColumns.acceptedAt: acceptedAt,
      },
      where: '${MessageColumns.id} = ?',
      whereArgs: [id],
    );
    if (affected != 1) {
      throw StateError('Group archive mutation target changed');
    }
  }
}

int? _archiveStamp(Object? value) => value is int && value > 0 ? value : null;

bool _isPlainArchiveEnvelope(Object? value) =>
    value == null ||
    (value is Map && value.isEmpty) ||
    (value is String && const {'', '{}', 'null'}.contains(value.trim()));

Map<String, dynamic>? _archivePayload(Object? value) {
  if (value is Map<String, dynamic>) return value;
  if (value is! String || value.isEmpty) return null;
  try {
    final decoded = jsonDecode(value);
    return decoded is Map<String, dynamic> ? decoded : null;
  } on FormatException {
    return null;
  }
}

Future<({String conversationKey, ConversationModel? conversation})?>
_applyC2cArchiveProjection(
  Transaction txn,
  String tableName,
  String owner,
  String id,
  Map<String, Object?> current,
  _C2cArchiveProjection projection,
  Future<void> Function(Transaction, String)? clearIndex,
  Future<void> Function(Transaction, String, String)? redactQuotes,
) async {
  final conversationKey = current[MessageColumns.conversationUk3];
  final status = current[MessageColumns.status];
  final msgType = current[MessageColumns.msgType];
  if (current[MessageColumns.from]?.toString() != projection.from ||
      current[MessageColumns.to]?.toString() != projection.to ||
      current[MessageColumns.type] != 'C2C' ||
      MessageModel.parseConvSeq(current[MessageColumns.convSeq]) !=
          projection.sequence ||
      conversationKey is! String ||
      conversationKey.isEmpty ||
      status is! int ||
      msgType is! String) {
    return null;
  }

  final previous = _archivePayload(current[MessageColumns.payload]);
  final revokeStatus = projection.revokeStatus;
  if (revokeStatus == null) {
    if (msgType != 'text' ||
        !_isPlainArchiveEnvelope(current[MessageColumns.e2ee]) ||
        IMBoyMessageStatus.isRevokedStatus(status) ||
        previous == null ||
        previous['burn_deleted'] == true ||
        isBurnExpiredAt(
          previous,
          DateTimeHelper.millisecond(),
          fallbackStartMs: projection.from != projection.peer
              ? (_archiveStamp(current[MessageColumns.createdAt]) ?? 0)
              : 0,
        ) ||
        projection.stamp <= await readC2cArchiveEdit(txn, owner, id)) {
      return null;
    }
  }

  final payload = projection.replacement(previous);
  if (status == revokeStatus && mapEquals(previous, payload)) return null;

  await clearIndex?.call(txn, id);
  final affected = await txn.update(
    tableName,
    {
      MessageColumns.payload: jsonEncode(payload),
      MessageColumns.status: ?revokeStatus,
      if (revokeStatus != null) MessageColumns.e2ee: null,
    },
    where: '${MessageColumns.id} = ?',
    whereArgs: [id],
  );
  if (affected != 1) throw StateError('Archive mutation target changed');
  if (revokeStatus == null) {
    await recordC2cArchiveEdit(txn, owner, id, projection.stamp);
  }
  if (revokeStatus != null) await redactQuotes?.call(txn, id, conversationKey);

  return (
    conversationKey: conversationKey,
    conversation: await _updateArchiveHead(
      txn,
      'C2C',
      projection.peer,
      id,
      msgType,
      revokeStatus ?? status,
      payload,
      revoked: revokeStatus != null,
      removedText: previous?['text'],
    ),
  );
}

Future<ConversationModel?> _updateArchiveHead(
  Transaction txn,
  String type,
  String peer,
  String id,
  String msgType,
  int status,
  Map<String, dynamic> payload, {
  required bool revoked,
  Object? removedText,
}) async {
  final repo = ConversationRepo();
  final conversation = await repo.findByPeerId(type, peer, txn: txn);
  if (conversation == null || conversation.lastMsgId != id) return null;
  final preview = _derivePreview(msgType, status, payload);
  await repo.updateById(conversation.id, {
    ConversationRepo.subtitle: preview.subtitle,
    ConversationRepo.msgType: preview.msgType,
    if (revoked) ConversationRepo.lastMsgStatus: status,
    if (revoked)
      ConversationRepo.payload: _redactRevokedConversationPreview(
        conversation.payload,
        id,
        removedText,
      ),
  }, txn: txn);
  return repo.findById(conversation.id, txn: txn);
}

/// Retain the read watermark and conversation settings when clearing a preview.
Map<String, dynamic> _redactRevokedConversationPreview(
  Map<String, dynamic>? previous,
  String id,
  Object? removedText,
) {
  final retained = <String, dynamic>{...?previous}
    ..remove('text')
    ..remove('content')
    ..remove('quote_msg')
    ..remove('quote_text')
    ..remove('quote_msg_author_name');
  final authority = _archivePayload(retained['authoritative']);
  final last = _archivePayload(authority?['last_msg']);
  final lastId = (last?['msg_id'] ?? last?['id'])?.toString();
  final lastBody = _archivePayload(last?['payload']);
  final lastText =
      last?['text'] ??
      last?['content'] ??
      lastBody?['text'] ??
      lastBody?['content'];
  // Legacy conversation summaries can omit the nested id. In that case
  // discard the exact revoked text, without touching a newer identified head.
  final matched =
      lastId == id ||
      (lastId == null &&
          removedText is String &&
          removedText.isNotEmpty &&
          lastText == removedText);
  if (authority != null && last != null && matched) {
    final safeHead = Map<String, dynamic>.of(last)
      ..remove('text')
      ..remove('content')
      ..remove('payload');
    retained['authoritative'] = {...authority, 'last_msg': safeHead};
  }
  return retained;
}

extension on OfflineMessageWriter {
  Future<({String conversationKey, ConversationModel? conversation})?>
  _mergeExistingC2cArchive(
    Transaction txn,
    String tableName,
    String owner,
    String id,
    Map<String, Object?> current,
    _C2cArchiveProjection projection,
    bool actionPage,
  ) async {
    if (actionPage &&
        current[MessageColumns.from] == projection.from &&
        current[MessageColumns.to] == projection.to &&
        current[MessageColumns.type] == 'C2C' &&
        current[MessageColumns.convSeq] == null) {
      await backfillServerOrderFacts(
        id,
        convSeq: projection.sequence,
        txn: txn,
      );
      current = {...current, MessageColumns.convSeq: projection.sequence};
    }
    return _applyC2cArchiveProjection(
      txn,
      tableName,
      owner,
      id,
      current,
      projection,
      clearArchiveIndex,
      redactC2cQuotes,
    );
  }

  Future<void> _publishArchiveMutations(
    Map<String, String> updated,
    void Function() requireCurrent, {
    required bool group,
  }) async {
    if (updated.isEmpty) return;
    db.clearQueryCache(resolveTable(group ? 'C2G' : 'C2C'));
    db.clearQueryCache(ConversationRepo.tableName);
    for (final item in updated.entries) {
      requireCurrent();
      indexArchiveMutation?.call(item.key);
      if (activeConversation() != item.value) continue;
      final model = await readArchiveMutation?.call(item.key);
      requireCurrent();
      if (model == null) continue;
      final message = await model.toTypeMessage();
      requireCurrent();
      final latest = await readArchiveMutation?.call(item.key);
      requireCurrent();
      if (latest != null &&
          latest.status == model.status &&
          latest.payloadMap['edited_at'] == model.payloadMap['edited_at'] &&
          activeConversation() == item.value) {
        AppEventBus.fireData([message], 'List<Message>');
      }
    }
  }
}
