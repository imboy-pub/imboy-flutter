part of 'attachment_upload_task_repo_sqlite.dart';

/// UP-02 重选恢复的直接入口：本地文件丢失的旧任务，用户重选同长度同哈希的
/// 文件后就地重置原任务行——沿用原任务 id、业务意图与消息锚点（消息标识
/// 不换新），仅作废旧密文材料并刷新展示名/类型/绑定（新密钥材料由续传管道
/// 在 sealed 检查点以新 ref 重新登记）。
///
/// 行已漂移、终态、带迁移标记时返回 null；会话失效或 outbox 非空时抛
/// [LegacyOutboxConflict]——两种情况都不就地替换，由调用方维持原
/// fail-closed 行为。库内私有协作实现，与迁移路径共用同一套
/// outbox/行一致性检查（[AttachmentUploadTaskRepo._requireLegacyOutboxEmpty]）。
Future<AttachmentUploadTask?> resetAttachmentUploadTaskForLegacyReselect(
  AttachmentUploadTaskRepo repo,
  AttachmentUploadTask observed, {
  required String fileName,
  required String mime,

  /// 本次重选尝试的加密声明（与调用方 seal 一致）：非 null 时
  /// [cipher] 为受支持的 AEAD 套件名、[bindingHash] 为绑定值 hex；
  /// null 时两者清空（明文重试）。无条件整行对齐，避免 E2EE 模式
  /// 在原失败与重选之间翻转后留下混合声明。
  String? cipher,
  String? bindingHash,
  required bool Function() isCurrent,
}) async {
  final db = await repo._boundDb;
  if (db == null) throw StateError('upload journal database unavailable');
  return db.transaction((tx) async {
    if (!isCurrent()) throw LegacyOutboxConflict();
    final rows = await tx.query(
      AttachmentUploadTaskRepo.tableName,
      where: 'id = ? AND user_id = ?',
      whereArgs: [observed.id, observed.userId],
      limit: 1,
    );
    if (rows.length != 1) return null;
    final current = AttachmentUploadTask.fromMap(rows.single);
    final marker = current.lastError ?? '';
    final drifted =
        current.stage.isTerminal ||
        marker.startsWith('legacy_migrating:') ||
        marker.startsWith('legacy_migrated:') ||
        current.stage != observed.stage ||
        current.objectKey != observed.objectKey ||
        current.keyRef != observed.keyRef ||
        current.uploadPath != observed.uploadPath ||
        current.ciphertextSha256 != observed.ciphertextSha256 ||
        current.businessIntent != observed.businessIntent;
    if (drifted) return null;
    await repo._requireLegacyOutboxEmpty(tx, current);
    final now = DateTime.now().millisecondsSinceEpoch;
    final updates = <String, Object?>{
      'stage': AttachmentUploadStage.pending.value,
      'object_key': null,
      'upload_path': null,
      'ciphertext_sha256': null,
      'cipher': cipher,
      'binding_hash': bindingHash,
      'file_name': fileName,
      'mime': mime,
      'last_error': null,
      'updated_at': now,
    };
    final updated = await tx.update(
      AttachmentUploadTaskRepo.tableName,
      updates,
      where: 'id = ? AND user_id = ? AND stage = ?',
      whereArgs: [observed.id, observed.userId, observed.stage.value],
    );
    if (updated != 1) return null;
    if (!isCurrent()) throw const LegacyOutboxConflict();
    return AttachmentUploadTask.fromMap({...current.toMap(), ...updates});
  });
}
