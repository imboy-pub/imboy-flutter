part of 'attachment_upload_task_repo_sqlite.dart';

extension _AttachmentUploadRecoveryQueries on AttachmentUploadTaskRepo {
  Future<List<AttachmentUploadTask>> _listRecoveryRequired(
    String userId,
  ) async {
    final db = await _boundDb;
    if (db == null) throw StateError('upload journal database unavailable');
    final rows = await db.query(
      AttachmentUploadTaskRepo.tableName,
      where: 'user_id = ? AND stage IN (?, ?, ?, ?) AND last_error IN (?, ?, ?, ?, ?, ?)',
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
      ],
      orderBy: 'created_at DESC, rowid DESC',
    );
    return rows.map(AttachmentUploadTask.fromMap).toList();
  }
}
