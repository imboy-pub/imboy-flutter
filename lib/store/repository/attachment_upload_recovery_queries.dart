part of 'attachment_upload_task_repo_sqlite.dart';

extension _AttachmentUploadRecoveryQueries on AttachmentUploadTaskRepo {
  Future<List<AttachmentUploadTask>> _listRecoveryRequired(
    String userId,
  ) async {
    final db = await _boundDb;
    if (db == null) throw StateError('upload journal database unavailable');
    final rows = await db.query(
      AttachmentUploadTaskRepo.tableName,
      where:
          'user_id = ? AND ((stage IN (?, ?, ?, ?) AND '
          '(recovery_origin IS NOT NULL OR last_error IN (?, ?, ?, ?, ?, ?))) '
          "OR (scope IN ('c2c', 'group') AND recovery_origin IS NULL "
          "AND stage IN ('pending', 'presigned', 'put_done', 'confirmed') "
          "AND CASE WHEN json_valid(business_intent) "
          "THEN json_extract(business_intent, '\$.state') IN "
          "('uploading', 'outbox_ready', 'dispatch_reserved_v2') "
          "AND COALESCE(json_extract(business_intent, "
          "'\$.legacy_direct_send_approved_v1'), 0) != 1 ELSE 0 END) "
          'OR (stage = ? AND (last_error IN (?, ?) OR last_error GLOB ? OR '
          '(recovery_origin IN (?, ?) AND CASE WHEN json_valid(business_intent) '
          "THEN json_extract(business_intent, '\$.state') = 'uploading' ELSE 0 END))))",
      whereArgs: [
        userId,
        AttachmentUploadStage.pending.value,
        AttachmentUploadStage.presigned.value,
        AttachmentUploadStage.putDone.value,
        AttachmentUploadStage.abandoned.value,
        'legacy_return_page',
        'legacy_reselect',
        'legacy_outbox_check',
        'upload cache lost; new task and key required',
        'cipher material lost; new task and key required',
        'upload session rejected; new task required',
        AttachmentUploadStage.confirmed.value,
        attachmentRecoveryDraft,
        attachmentRecoveryDispatching,
        '$attachmentRecoveryDispatchPrefix*',
        const AttachmentRecoveryOrigin(AttachmentRecoverySurface.directChat)
            .encode(),
        const AttachmentRecoveryOrigin(AttachmentRecoverySurface.groupChat)
            .encode(),
      ],
      orderBy: 'created_at DESC, rowid DESC',
    );
    return rows
        .map(AttachmentUploadTask.fromMap)
        .where((row) => !row.hasUnverifiedChatRecoveryIdentity)
        .toList();
  }
}

extension AttachmentRecoveryOriginQueries on AttachmentUploadTaskRepo {
  Future<SettleAttachmentRecoveryDispatch> reserveRecoveryDispatch({
    required String userId,
    required AttachmentRecoverySurface surface,
    required String? scopeRef,
    required Iterable<String> keys,
    required bool Function() isCurrent,
    String? requestId,
  }) async {
    final uniqueKeys = keys.where((key) => key.isNotEmpty).toSet();
    if (uniqueKeys.isEmpty) throw ArgumentError.value(keys);
    final db = await _boundDb;
    if (db == null || !isCurrent()) {
      throw StateError('upload recovery account unavailable');
    }
    // Android SQLCipher rawQuery binds a String[] and rejects a null element.
    final scopePredicate = scopeRef == null
        ? 'scope_ref IS NULL'
        : 'scope_ref = ?';
    final reservation = requestId == null
        ? attachmentRecoveryDispatching
        : '$attachmentRecoveryDispatchPrefix$requestId';
    final ids = await db.transaction((tx) async {
      if (!isCurrent()) throw StateError('upload recovery account changed');
      final rows = await tx.query(
        AttachmentUploadTaskRepo.tableName,
        where:
            'user_id = ? AND scope = ? AND $scopePredicate AND object_key IN '
            '(${List.filled(uniqueKeys.length, '?').join(',')}) AND last_error = ?',
        whereArgs: [
          userId,
          surface.scope,
          ?scopeRef,
          ...uniqueKeys,
          attachmentRecoveryDraft,
        ],
      );
      if (rows.length != uniqueKeys.length ||
          rows.map((row) => row['object_key']).toSet().length !=
              uniqueKeys.length) {
        throw StateError('upload recovery dispatch tasks missing');
      }
      for (final row in rows) {
        final origin = row['recovery_origin'] as String?;
        final task = AttachmentUploadTask.fromMap(row);
        if (task.stage != AttachmentUploadStage.confirmed ||
            task.lastError != attachmentRecoveryDraft ||
            AttachmentRecoveryOrigin.decode(origin)?.surface != surface) {
          throw StateError('upload recovery dispatch is already reserved');
        }
      }
      for (final row in rows) {
        await tx.update(
          AttachmentUploadTaskRepo.tableName,
          {'last_error': reservation},
          where: 'id = ? AND user_id = ?',
          whereArgs: [row['id'], userId],
        );
      }
      if (!isCurrent()) throw StateError('upload recovery account changed');
      return rows.map((row) => row['id']).toList();
    });
    var settled = false;
    return ({required bool submitted}) async {
      if (settled) return;
      settled = true;
      await db.update(
        AttachmentUploadTaskRepo.tableName,
        {'last_error': submitted ? null : attachmentRecoveryDraft},
        where:
            'user_id = ? AND stage = ? AND last_error = ? AND id IN '
            '(${List.filled(ids.length, '?').join(',')})',
        whereArgs: [
          userId,
          AttachmentUploadStage.confirmed.value,
          reservation,
          ...ids,
        ],
      );
    };
  }

  Future<void> recordChannelRecoverySubmission({
    required Transaction txn,
    required String userId,
    required String requestId,
  }) async {
    if (userId.isEmpty || requestId.isEmpty) return;
    await txn.update(
      AttachmentUploadTaskRepo.tableName,
      {'last_error': null},
      where: 'user_id = ? AND scope = ? AND stage = ? AND last_error = ?',
      whereArgs: [
        userId,
        'channel',
        AttachmentUploadStage.confirmed.value,
        '$attachmentRecoveryDispatchPrefix$requestId',
      ],
    );
  }

  Future<List<AttachmentUploadTask>> recoveryGroup(
    AttachmentUploadTask selected,
  ) async {
    final db = await _boundDb;
    if (db == null) throw StateError('upload journal database unavailable');
    final scopeRef = selected.scopeRef;
    final scopePredicate = scopeRef == null
        ? 'scope_ref IS NULL'
        : 'scope_ref = ?';
    final rows = await db.query(
      AttachmentUploadTaskRepo.tableName,
      where:
          'user_id = ? AND scope = ? AND $scopePredicate AND recovery_origin = ?',
      whereArgs: [
        selected.userId,
        selected.scope,
        ?scopeRef,
        selected.recoveryOrigin,
      ],
    );
    return rows.map(AttachmentUploadTask.fromMap).toList();
  }
}
