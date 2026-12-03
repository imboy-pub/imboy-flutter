part of 'attachment_upload_task_recovery_test.dart';

/// UP-02 重选恢复：同长度同哈希的重选文件必须继续使用原任务与消息标识；
/// 行漂移或 outbox 非空时不得就地替换（fail-closed）。真实服务器发送
/// 计数另验，这里以注入 seam 的 wire 调用数计「仅提交一次」。
void _registerLegacyReselectTests(
  Database Function() database,
  AttachmentUploadTaskRepo Function() repository,
  _MemKeyStore Function() keyStore,
  _Fakes Function() fakes,
) {
  test('legacy_reselect_reset: 匹配重选就地重置并沿用原任务与消息锚点', () async {
    final db = database();
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    await _createMessageOutboxTables(db);
    const id = 'reselect-row';
    const anchor = 'reselect-anchor';
    final seeded = await _seedRow(
      id,
      uid: _uidA,
      stage: AttachmentUploadStage.putDone,
      objectKey: 'old/reselect-key',
    );
    final observed = AttachmentUploadTask.fromMap({
      ...seeded.toMap(),
      'anchor_msg_id': anchor,
      'business_intent': jsonEncode({
        'state': 'uploading',
        'author_id': _uidA,
        'chat_type': 'c2c',
        'peer_id': 'u202',
        'message_id': anchor,
      }),
      'last_error': 'legacy_reselect',
      'upload_path': '/lost/cache/source.enc',
    });
    expect(await repo.insert(observed), isTrue);
    final reset = await resetAttachmentUploadTaskForLegacyReselect(
      repo,
      observed,
      fileName: 'renamed.bin',
      mime: 'application/octet-stream',
      cipher: AttachmentDescriptor.supportedCipher,
      bindingHash: _binding,
      isCurrent: () => true,
    );
    expect(reset, isNotNull);
    expect(reset!.id, id);
    expect(reset.userId, _uidA);
    expect(reset.anchorMsgId, anchor);
    expect(reset.businessIntent, observed.businessIntent);
    expect(reset.stage, AttachmentUploadStage.pending);
    expect(reset.objectKey, isNull);
    expect(reset.uploadPath, isNull);
    expect(reset.ciphertextSha256, isNull);
    expect(reset.cipher, AttachmentDescriptor.supportedCipher);
    expect(reset.bindingHash, _binding);
    expect(reset.fileName, 'renamed.bin');
    expect(reset.lastError, isNull);
    // 同 id 续传落在同一行：wire 仅提交一次，anchor 组保持单行。
    // （resume 路径返回 objectKey，身份以 repo 行状态断言。）
    final objectKey = await _uploader(repo, keys).upload(
      idempotencyKey: id,
      userId: _uidA,
      bytes: _testBytes(),
      fileName: 'renamed.bin',
      mime: 'application/octet-stream',
      bindingHashHex: _binding,
      anchorMsgId: anchor,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(objectKey, isNotNull);
    expect(f.presignCalls, hasLength(1));
    expect(f.putBodies, hasLength(1));
    expect(f.confirmBodies, hasLength(1));
    final group = await repo.findByAnchor(anchor, _uidA);
    expect(group, hasLength(1));
    expect(group.single.id, id);
    expect(group.single.anchorMsgId, anchor);
    expect(group.single.stage, AttachmentUploadStage.confirmed);
    // 旧密文材料作废：sealed 检查点以新 ref 重新登记密钥材料。
    expect(group.single.keyRef, isNot(id));
    expect(keys.store[group.single.keyRef], isNotNull);
  });

  test('legacy_reselect_reset: 行漂移拒绝重置且不就地替换', () async {
    final db = database();
    final repo = repository();
    await _createMessageOutboxTables(db);
    const id = 'reselect-drift';
    final seeded = await _seedRow(
      id,
      uid: _uidA,
      stage: AttachmentUploadStage.putDone,
      objectKey: 'old/drift-key',
    );
    final observed = AttachmentUploadTask.fromMap({
      ...seeded.toMap(),
      'anchor_msg_id': 'drift-anchor',
      'business_intent': jsonEncode({
        'state': 'uploading',
        'author_id': _uidA,
        'chat_type': 'c2c',
      }),
      'last_error': 'legacy_reselect',
    });
    expect(await repo.insert(observed), isTrue);
    // 观察后行被推进：object_key 漂移（模拟另一路续传写入）。
    await db.update(
      'attachment_upload_task',
      {'object_key': 'other/writer-key'},
      where: 'id = ?',
      whereArgs: [id],
    );
    final reset = await resetAttachmentUploadTaskForLegacyReselect(
      repo,
      observed,
      fileName: 'drift.bin',
      mime: 'application/octet-stream',
      cipher: AttachmentDescriptor.supportedCipher,
      bindingHash: _binding,
      isCurrent: () => true,
    );
    expect(reset, isNull);
    final row = await repo.find(id);
    expect(row, isNotNull);
    expect(row!.objectKey, 'other/writer-key');
    expect(row.stage, AttachmentUploadStage.putDone);
    expect(row.lastError, 'legacy_reselect');
    expect(row.fileName, seeded.fileName);
  });

  test('legacy_reselect_reset: outbox 非空 fail-closed 不重置', () async {
    final db = database();
    final repo = repository();
    await _createMessageOutboxTables(db);
    const id = 'reselect-outbox';
    const anchor = 'outbox-anchor';
    final seeded = await _seedRow(
      id,
      uid: _uidA,
      stage: AttachmentUploadStage.putDone,
      objectKey: 'old/outbox-key',
    );
    final observed = AttachmentUploadTask.fromMap({
      ...seeded.toMap(),
      'anchor_msg_id': anchor,
      'business_intent': jsonEncode({
        'state': 'uploading',
        'author_id': _uidA,
        'chat_type': 'c2c',
      }),
      'last_error': 'legacy_reselect',
    });
    expect(await repo.insert(observed), isTrue);
    await db.insert('msg_c2c', {'id': anchor});
    await expectLater(
      resetAttachmentUploadTaskForLegacyReselect(
        repo,
        observed,
        fileName: 'x.bin',
        mime: 'application/octet-stream',
        cipher: AttachmentDescriptor.supportedCipher,
        bindingHash: _binding,
        isCurrent: () => true,
      ),
      throwsA(isA<LegacyOutboxConflict>()),
    );
    final row = await repo.find(id);
    expect(row!.stage, AttachmentUploadStage.putDone);
    expect(row.lastError, 'legacy_reselect');
    expect(row.objectKey, 'old/outbox-key');
  });

  test('legacy_reselect_reset: UPDATE 后会话失效回滚原任务整行', () async {
    final db = database();
    final repo = repository();
    await _createMessageOutboxTables(db);
    const id = 'reselect-session-changed';
    const anchor = 'session-changed-anchor';
    final seeded = await _seedRow(
      id,
      uid: _uidA,
      stage: AttachmentUploadStage.putDone,
      objectKey: 'old/session-changed-key',
    );
    final observed = AttachmentUploadTask.fromMap({
      ...seeded.toMap(),
      'anchor_msg_id': anchor,
      'business_intent': jsonEncode({
        'state': 'uploading',
        'author_id': _uidA,
        'chat_type': 'c2c',
        'message_id': anchor,
      }),
      'last_error': 'legacy_reselect',
      'upload_path': '/lost/cache/source.enc',
      'ciphertext_sha256': sha256.convert([1, 2, 3]).toString(),
    });
    expect(await repo.insert(observed), isTrue);
    const table = AttachmentUploadTaskRepo.tableName;
    final before = await db.query(table);
    expect(before, hasLength(1));
    var sessionChecks = 0;
    LegacyOutboxConflict? conflict;
    try {
      await resetAttachmentUploadTaskForLegacyReselect(
        repo,
        observed,
        fileName: 'renamed.bin',
        mime: 'application/octet-stream',
        // The first check is at transaction entry, the second after UPDATE.
        isCurrent: () => ++sessionChecks == 1,
      );
    } on LegacyOutboxConflict catch (error) {
      conflict = error;
    }
    expect(sessionChecks, 2);
    expect(await db.query(table), equals(before));
    expect(conflict, isNotNull);
  });

  test('legacy_reselect_reset: 明文重试整行对齐加密声明', () async {
    final db = database();
    final repo = repository();
    await _createMessageOutboxTables(db);
    const id = 'reselect-plain';
    final seeded = await _seedRow(
      id,
      uid: _uidA,
      stage: AttachmentUploadStage.putDone,
      objectKey: 'old/plain-key',
    );
    final observed = AttachmentUploadTask.fromMap({
      ...seeded.toMap(),
      'anchor_msg_id': 'plain-anchor',
      'business_intent': jsonEncode({
        'state': 'uploading',
        'author_id': _uidA,
        'chat_type': 'c2c',
      }),
      'last_error': 'legacy_reselect',
    });
    expect(await repo.insert(observed), isTrue);
    final reset = await resetAttachmentUploadTaskForLegacyReselect(
      repo,
      observed,
      fileName: 'plain.bin',
      mime: 'application/octet-stream',
      cipher: null,
      bindingHash: '',
      isCurrent: () => true,
    );
    expect(reset, isNotNull);
    expect(reset!.cipher, isNull);
    expect(reset.bindingHash, '');
    final row = await repo.find(id);
    expect(row!.cipher, isNull);
    expect(row.bindingHash, '');
    expect(row.stage, AttachmentUploadStage.pending);
  });
}
