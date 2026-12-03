part of 'attachment_upload_task_repo_sqlite.dart';

const _legacyDirectUnsent = {'outbox_ready', 'dispatch_reserved_v2'};

bool _legacyDirectCanDispatch(
  Map<String, Object?> row, {
  bool allowApproval = false,
}) {
  if (row['scope'] != 'c2c' ||
      row['recovery_origin'] != null ||
      row['business_intent'] == null) {
    return true;
  }
  final task = AttachmentUploadTask.fromMap(row);
  if (!task.hasVerifiedLegacyDirectChatIdentity) return false;
  final intent = jsonDecode(task.businessIntent!) as Map<String, dynamic>;
  return allowApproval ||
      intent[AttachmentUploadTask.legacyDirectSendApproval] == true;
}

extension LegacyDirectOutboxRecovery on AttachmentUploadTaskRepo {
  /// Explicit user confirmation of an old reservation that never began I/O.
  /// Previously unknown outcomes cannot use this transition.
  Future<bool> authorizeLegacyDirectOutbox(
    String anchor,
    String userId,
    String peerId, {
    required bool Function() isCurrent,
  }) async {
    final db = await _boundDb;
    if (db == null || !isCurrent()) return false;

    return db.transaction((tx) async {
      if (!isCurrent()) throw StateError('outbox account changed');
      final managed = (await tx.query(
        AttachmentUploadTaskRepo.tableName,
        where: 'anchor_msg_id = ? AND user_id = ?',
        whereArgs: [anchor, userId],
      )).where(AttachmentUploadTaskRepo._isOutboxManaged).toList();
      if (managed.isEmpty) return false;
      final intents = <Map<String, dynamic>>[];
      for (final row in managed) {
        final task = AttachmentUploadTask.fromMap(row);
        if (!task.hasVerifiedLegacyDirectChatIdentity ||
            task.stage != AttachmentUploadStage.confirmed ||
            task.lastError?.startsWith('legacy_migrating:') == true) {
          return false;
        }
        final intent = jsonDecode(task.businessIntent!) as Map<String, dynamic>;
        if (intent['peer_id'] != peerId ||
            !_legacyDirectUnsent.contains(intent['state']) ||
            intent['expected_objects'] != managed.length) {
          return false;
        }
        intents.add(intent);
      }
      if (intents.any((intent) => intent['state'] != intents.first['state'])) {
        return false;
      }
      final sent = await MessageRepo(tableName: MessageRepo.c2cTable)
          .find(anchor, txn: tx);
      if (sent == null ||
          sent.type != 'C2C' ||
          sent.fromId != userId ||
          sent.toId != peerId ||
          sent.conversationUk3 != intents.first['conversation_uk3'] ||
          !{
            IMBoyMessageStatus.sending,
            IMBoyMessageStatus.pendingRetry,
            IMBoyMessageStatus.error,
          }.contains(sent.status)) {
        return false;
      }
      for (var i = 0; i < managed.length; i++) {
        await tx.update(
          AttachmentUploadTaskRepo.tableName,
          {
            'business_intent': jsonEncode({
              ...intents[i],
              AttachmentUploadTask.legacyDirectSendApproval: true,
            }),
          },
          where: 'id = ? AND user_id = ?',
          whereArgs: [managed[i]['id'], userId],
        );
      }
      if (!isCurrent()) throw StateError('outbox account changed');
      return true;
    });
  }
}
