part of 'attachment_upload_task_recovery_test.dart';

void _registerRecoveryInventoryTests(
  AttachmentUploadTaskRepo Function() repository,
  _MemKeyStore Function() keyStore,
  _Fakes Function() fakes,
) {
  test('无业务意图的旧任务保留并提示返回原页面', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    const id = 'legacy-no-intent';
    await expectLater(
      _uploader(repo, keys).upload(
        idempotencyKey: id,
        userId: _uidA,
        bytes: _testBytes(),
        fileName: 'resume.bin',
        mime: 'application/octet-stream',
        bindingHashHex: _binding,
        presignFn: f.presign,
        putFn: f.put,
        confirmFn: f.confirm,
        checkpoint: (event) async {
          if (event.stage == UploadCheckpointStage.presigned) {
            throw _KillSignal('presigned');
          }
        },
      ),
      throwsA(isA<_KillSignal>()),
    );
    final before = (await repo.find(id))!;
    final resumed = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
      directSessionFn: (_, {body}) async =>
          IMBoyHttpResponse.failure(errMsg: 'legacy_session_conflict'),
    );
    expect(await resumed.resumeAll(_uidA), isEmpty);
    final old = (await repo.find(id))!;
    expect(old.stage, AttachmentUploadStage.presigned);
    expect(old.lastError, 'legacy_return_page');
    expect(old.objectKey, before.objectKey);
    expect(
      (await repo.listRecoveryRequired(_uidA)).map((row) => row.id),
      contains(id),
    );
    expect(await File(old.uploadPath!).exists(), isTrue);
    expect(keys.store[id], isNotNull);
  });

  test(
    'recovery inventory returns actionable failed uploads from every surface',
    () async {
      final repo = repository();
      final rows = <AttachmentUploadTask>[
        (await _seedRow(
          'recover-channel',
          uid: _uidA,
          stage: AttachmentUploadStage.putDone,
          objectKey: 'channel-object',
        )).copyWith(lastError: 'legacy_return_page'),
        (await _seedRow(
          'recover-chat',
          uid: _uidA,
          stage: AttachmentUploadStage.pending,
          objectKey: '',
        )).copyWith(lastError: 'legacy_reselect'),
        (await _seedRow(
          'recover-abandoned',
          uid: _uidA,
          stage: AttachmentUploadStage.abandoned,
          objectKey: '',
        )).copyWith(lastError: 'upload cache lost; new task and key required'),
        (await _seedRow(
          'recover-rejected-session',
          uid: _uidA,
          stage: AttachmentUploadStage.abandoned,
          objectKey: 'rejected-session-object',
        )).copyWith(lastError: 'upload session rejected; new task required'),
        (await _seedRow(
          'recover-done',
          uid: _uidA,
          stage: AttachmentUploadStage.confirmed,
          objectKey: 'done-object',
        )).copyWith(lastError: 'legacy_return_page'),
        (await _seedRow(
          'recover-other-user',
          uid: _uidB,
          stage: AttachmentUploadStage.pending,
          objectKey: '',
        )).copyWith(lastError: 'legacy_return_page'),
      ];
      for (final row in rows) {
        await repo.insert(row);
      }
      expect(
        (await repo.listRecoveryRequired(_uidA)).map((row) => row.id).toSet(),
        {
          'recover-channel',
          'recover-chat',
          'recover-abandoned',
          'recover-rejected-session',
        },
      );
    },
  );
}
