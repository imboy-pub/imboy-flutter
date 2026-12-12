part of 'offline_message_writer.dart';

bool _isPlainStoredGroupEditTarget(Object? value) {
  if (_isPlainArchiveEnvelope(value)) return true;
  final metadata = _archivePayload(value);
  // C2G stores a local sender-device marker in the e2ee database column.
  final senderDevice = metadata?[MessageModel.localSenderDidKey];
  return metadata?.length == 1 &&
      senderDevice is String &&
      senderDevice.isNotEmpty;
}

extension OfflineGroupEdits on OfflineMessageWriter {
  Future<Set<String>> _stageOfflineGroupEdits(
    Transaction txn,
    List<Map<String, dynamic>> rows,
    AccountLocalTaskOwner owner,
    Set<String> legacyHidden,
    Map<String, String> updated,
    List<ConversationModel> conversations, {
    GroupArchiveScope? archiveScope,
  }) async {
    final consumed = <String>{};
    final edits =
        rows
            .where(
              (row) =>
                  row.containsKey('offline_edit') &&
                  row['offline_edit'] != 'pending',
            )
            .toList()
          ..sort(
            (a, b) => (a['offline_edit'] == 'revoked' ? 0 : 1).compareTo(
              b['offline_edit'] == 'revoked' ? 0 : 1,
            ),
          );
    for (final row in edits) {
      final id = row['msg_id']?.toString() ?? '';
      final body = _archivePayload(row['payload']);
      final group = row['to']?.toString() ?? '';
      final sender = row['from']?.toString() ?? '';
      final source = body?['original_msg_id']?.toString() ?? '';
      final sequence = MessageModel.parseConvSeq(row['conv_seq']);
      final marker = row['offline_edit'];
      if (row['type'] != 'C2G' ||
          row['action'] != 'message_edit_ack' ||
          id.isEmpty ||
          group.isEmpty ||
          sequence == null ||
          !_isPlainArchiveEnvelope(row['e2ee']) ||
          (archiveScope != null && archiveScope.groupId != group)) {
        throw const FormatException('Invalid authenticated group edit');
      }
      if (!consumed.add(id)) {
        throw const FormatException('Repeated group edit delivery ID');
      }
      if (marker == 'skipped') {
        if (archiveScope == null || body?.isEmpty != true) {
          throw const FormatException('Invalid skipped group edit');
        }
        continue;
      }
      if (sender.isEmpty ||
          source.isEmpty ||
          source == id ||
          (marker != true && marker != 'revoked')) {
        throw const FormatException('Invalid group edit source');
      }
      final key = (
        owner: owner.storageDigest,
        group: group,
        sender: sender,
        source: source,
      );
      if (marker == 'revoked') {
        final revokedAt = _archiveStamp(body?['revoked_at']);
        if (body!.containsKey('content') || revokedAt == null) {
          throw const FormatException('Invalid withdrawn group edit');
        }
        final snapshot = await _persistWithdrawnGroupEdit(
          txn,
          key,
          owner.uid,
          revokedAt,
          updated,
        );
        if (snapshot != null) conversations.add(snapshot);
      } else {
        final text = body?['content'];
        final stamp = _archiveStamp(body?['edited_at']);
        if (text is! String || stamp == null) {
          throw const FormatException('Invalid group edit body');
        }
        if (legacyHidden.contains(key.source)) {
          await GroupEditVersions.discardPending(txn, key);
        } else {
          final snapshot = await _stageGroupEdit(
            txn,
            key,
            sequence,
            text,
            stamp,
            updated,
          );
          if (snapshot != null) conversations.add(snapshot);
        }
      }
    }
    if (rows.any(
      (row) =>
          !row.containsKey('offline_edit') &&
          consumed.contains(row['msg_id']?.toString()),
    )) {
      throw const FormatException('Conflicting group edit delivery ID');
    }
    return consumed;
  }

  Future<ConversationModel?> _persistWithdrawnGroupEdit(
    Transaction txn,
    GroupEditKey key,
    String ownerUid,
    int revokedAt,
    Map<String, String> updated,
  ) async {
    await GroupRevokeFacts.record(
      txn,
      ownerDigest: key.owner,
      groupId: key.group,
      sourceId: key.source,
      sender: key.sender,
      revokedAt: revokedAt,
      actionId: null,
    );
    await GroupEditVersions.discardPending(txn, key);
    final conversation = ConversationUk3Generator.generateSmart(
      type: 'C2G',
      currentUserId: ownerUid,
      peerId: key.group,
    );
    final replies = await OfflineMessagePayload.redactStoredGroupQuotes(
      txn,
      key.source,
      conversation,
    );
    for (final id in replies) {
      updated[id] = conversation;
    }
    return _C2gArchiveRevoke(
      sourceId: key.source,
      from: key.sender,
      groupId: key.group,
      conversationKey: conversation,
      sequence: null,
      createdAt: 0,
      acceptedAt: null,
      revokedAt: revokedAt,
      isAuthor: key.sender == ownerUid,
    ).persist(txn, resolveTable('C2G'), clearArchiveIndex, [], updated);
  }

  Future<ConversationModel?> _stageGroupEdit(
    Transaction txn,
    GroupEditKey key,
    int sequence,
    String text,
    int stamp,
    Map<String, String> updated,
  ) async {
    final table = resolveTable('C2G');
    if ((await GroupRevokeFacts.read(
              txn,
              ownerDigest: key.owner,
              groupId: key.group,
              sourceId: key.source,
              sender: key.sender,
            )) !=
            null ||
        (await LocalMessageHide.tableExists(txn) &&
            await LocalMessageHide.read(
                  txn,
                  key.owner,
                  table,
                  key.source,
                  peer: key.group,
                  author: key.sender,
                ) !=
                null)) {
      await GroupEditVersions.discardPending(txn, key);
      return null;
    }
    final rows = await txn.rawQuery(
      'SELECT CAST(from_id AS TEXT) AS from_id, CAST(to_id AS TEXT) AS to_id, '
      'conversation_uk3, type, msg_type, status, e2ee, conv_seq, payload '
      'FROM $table WHERE id = ?',
      [key.source],
    );
    final row = rows.singleOrNull;
    if (row != null) {
      if (row['type'] != 'C2G' || row['msg_type'] != 'text') {
        throw const FormatException('Group edit target type mismatch');
      }
      if (row['from_id'] != key.sender) {
        throw const FormatException('Group edit target sender mismatch');
      }
      if (row['to_id'] != key.group) {
        throw const FormatException('Group edit target group mismatch');
      }
      if (!_isPlainStoredGroupEditTarget(row['e2ee'])) {
        throw const FormatException('Group edit target encryption mismatch');
      }
    }
    if (row != null &&
        IMBoyMessageStatus.isRevokedStatus(row['status'] as int?)) {
      await GroupEditVersions.discardPending(txn, key);
      return null;
    }
    final originalSequence = MessageModel.parseConvSeq(row?['conv_seq']);
    if (originalSequence != null && sequence <= originalSequence) {
      throw const FormatException('Group edit does not follow its target');
    }
    await GroupEditVersions.record(
      txn,
      owner: key.owner,
      group: key.group,
      sender: key.sender,
      source: key.source,
      sequence: sequence,
      pendingText: text,
      pendingAt: stamp,
    );
    if (row == null) return null;

    final edit = await GroupEditVersions.takePending(
      txn,
      key,
      originalSequence: originalSequence,
    );
    if (edit == null) return null;
    final payload = _archivePayload(row['payload']);
    if (payload == null) {
      throw const FormatException('Invalid group edit target body');
    }
    await clearArchiveIndex?.call(txn, key.source);
    final changed = await txn.update(
      table,
      {
        MessageColumns.payload: jsonEncode(
          GroupEditVersions.applyPendingPayload(payload, edit),
        ),
      },
      where: 'id = ?',
      whereArgs: [key.source],
    );
    if (changed != 1) throw StateError('Offline group edit update failed');
    await _writeCurrentGroupEditIndex(txn, table, key.source);
    final conversation = row[MessageColumns.conversationUk3] as String;
    updated[key.source] = conversation;
    return _updateGroupEditPreview(txn, key, edit.text);
  }

  Future<void> _writeCurrentGroupEditIndex(
    Transaction txn,
    String table,
    String source,
  ) async {
    if (await txn.getVersion() < 40) return;
    final text = messageFtsCurrentTextSql('');
    await txn.rawInsert(
      'INSERT INTO ${table}_fts(rowid, id, conversation_uk3, text_content) '
      'SELECT auto_id, id, conversation_uk3, $text FROM $table '
      "WHERE id = ? AND $text != ''",
      [source],
    );
  }

  Future<ConversationModel?> _updateGroupEditPreview(
    Transaction txn,
    GroupEditKey key,
    String text,
  ) async {
    final repo = ConversationRepo();
    final existing = await repo.findByPeerId('C2G', key.group, txn: txn);
    if (existing == null || existing.lastMsgId != key.source) return null;
    final changed = await repo.updateById(existing.id, {
      ConversationRepo.msgType: 'text',
      ConversationRepo.subtitle: text,
    }, txn: txn);
    if (changed != 1) {
      throw StateError('Offline group edit preview update failed');
    }
    return repo.findById(existing.id, txn: txn);
  }
}
