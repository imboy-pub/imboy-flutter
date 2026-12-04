part of 'attachment_upload_task_repo_sqlite.dart';

extension _AttachmentOutboxReconcile on AttachmentUploadTaskRepo {
  Future<bool> _reconcileOutboxCommitted(
    String anchor,
    String userId, {
    required bool Function() isCurrent,
  }) async {
    final db = await _boundDb;
    if (db == null) throw StateError('outbox database unavailable');
    return db.transaction((tx) async {
      if (!isCurrent()) throw StateError('outbox account changed');
      final rows = await tx.query(
        AttachmentUploadTaskRepo.tableName,
        where: 'anchor_msg_id = ? AND user_id = ?',
        whereArgs: [anchor, userId],
      );
      if (rows.isEmpty) return false;
      final managed = rows
          .where(AttachmentUploadTaskRepo._isOutboxManaged)
          .toList();
      if (managed.isEmpty) return false;
      String? chatType;
      String? legacyPeer;
      String? legacyUk3;
      for (final row in managed) {
        final intent = jsonDecode(
          row['business_intent'] as String,
        ) as Map<String, dynamic>;
        final type = intent['chat_type']?.toString().toUpperCase();
        // Same NULL-scope guard as _legacyChatCanDispatch: fromMap casts
        // scope non-null, so pre-scope rows must be classified on the raw
        // row; they cannot prove a verified chat identity, so they fail
        // reconciliation and stay queued.
        final rawScope = row['scope'];
        final task = rawScope is String
            ? AttachmentUploadTask.fromMap(row)
            : null;
        final legacy = task?.isLegacyChatIntent ?? true;
        if (legacy && !(task?.hasVerifiedChatRecoveryIdentity ?? false)) {
          return false;
        }
        if (legacy) {
          final peer = intent['peer_id'] as String;
          final uk3 = intent['conversation_uk3'] as String;
          if (legacyPeer != null && (legacyPeer != peer || legacyUk3 != uk3)) {
            return false;
          }
          legacyPeer = peer;
          legacyUk3 = uk3;
        }
        if (row['stage'] != 'confirmed' ||
            intent['author_id']?.toString() != userId ||
            !{'C2C', 'C2G'}.contains(type) ||
            (chatType != null && chatType != type) ||
            !{
              'dispatch_intent',
              'commit_unknown',
              'committed',
              if (legacy) ...{'outbox_ready', 'dispatch_reserved_v2'},
            }.contains(intent['state'])) {
          return false;
        }
        chatType = type;
      }
      final messageTable = MessageRepo.getTableName(chatType!);
      final messages = await tx.query(
        messageTable,
        columns: [
          'id',
          'type',
          'from_id',
          if (chatType == 'C2G' || legacyPeer != null) 'to_id',
          'is_author',
          'status',
          'conversation_uk3',
        ],
        where: 'id = ?',
        whereArgs: [anchor],
        limit: 1,
      );
      if (messages.length != 1) return false;
      final message = messages.single;
      if (message['type'] != chatType ||
          message['from_id'].toString() != userId ||
          message['is_author'] != 1 ||
          (legacyPeer != null &&
              (message['to_id'].toString() != legacyPeer ||
                  message['conversation_uk3'] != legacyUk3)) ||
          (message['conversation_uk3']?.toString().isEmpty ?? true) ||
          (!{
                IMBoyMessageStatus.sending,
                IMBoyMessageStatus.pendingRetry,
                IMBoyMessageStatus.error,
                IMBoyMessageStatus.sent,
              }.contains(message['status']) &&
              !(chatType == 'C2G' &&
                  message['status'] == IMBoyMessageStatus.outcomeUnknown))) {
        return false;
      }
      for (final row in managed) {
        final intent = jsonDecode(
          row['business_intent'] as String,
        ) as Map<String, dynamic>;
        await tx.update(
          AttachmentUploadTaskRepo.tableName,
          {
            'business_intent': jsonEncode({...intent, 'state': 'committed'}),
          },
          where: 'id = ? AND user_id = ?',
          whereArgs: [row['id'], userId],
        );
      }
      await tx.update(
        messageTable,
        {'status': IMBoyMessageStatus.sent},
        where: 'id = ? AND from_id = ?',
        whereArgs: [anchor, userId],
      );
      if (chatType == 'C2G' &&
          message['status'] == IMBoyMessageStatus.outcomeUnknown) {
        final tables = await tx.rawQuery(
          "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
          ['conversation'],
        );
        if (tables.isNotEmpty) {
          await tx.update(
            'conversation',
            {'last_msg_status': IMBoyMessageStatus.sent},
            where:
                'user_id = ? AND peer_id = ? AND type = ? AND last_msg_id = ? '
                'AND last_msg_status = ?',
            whereArgs: [
              userId,
              message['to_id'],
              'C2G',
              anchor,
              IMBoyMessageStatus.outcomeUnknown,
            ],
          );
        }
      }
      final tables = await tx.rawQuery(
        "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
        ['crypto_outbox'],
      );
      if (tables.isNotEmpty) {
        await tx.rawUpdate(
          "UPDATE crypto_outbox SET status = 'sent', sent_at = ? WHERE id = ? AND status = 'pending'",
          [DateTime.now().millisecondsSinceEpoch, anchor],
        );
      }
      await ServerAckReceipts.persistReceipt(
        tx,
        userId,
        anchor,
        chatType,
        message['conversation_uk3'] as String,
      );
      if (!isCurrent()) throw StateError('outbox account changed');
      return true;
    });
  }
}
