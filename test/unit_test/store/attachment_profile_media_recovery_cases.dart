part of 'attachment_upload_task_recovery_test.dart';

void _registerProfileMediaRecoveryTests(
  AttachmentUploadTaskRepo Function() repository,
  _Fakes Function() fakes,
) {
  test('profile media reselects exact bytes on the original task and preserves field ownership', () async {
    final repo = repository();
    final f = fakes();
    final bytes = _testBytes();
    final up = ResumableAttachmentUploader(
      repo: repo,
      encrypt: false,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
    );
    const avatar = AttachmentRecoverySurface.profileAvatar;
    const background = AttachmentRecoverySurface.profileBackground;
    for (final surface in [avatar, background]) {
      await up.upload(
        idempotencyKey: surface.name,
        userId: _uidA,
        bytes: bytes,
        fileName: 'same.png',
        mime: 'image/png',
        bindingHashHex: '',
        scope: 'public',
        recoveryOrigin: AttachmentRecoveryOrigin(surface).encode(),
        prepareOnly: true,
      );
    }
    Future<RecoveredBusinessAttachment> recover(
      AttachmentRecoverySurface surface,
      String uid, {
      Future<Uint8List?> Function()? pickSource,
    }) => up.recoverBusinessAttachment(
      taskId: avatar.name,
      userId: uid,
      surface: surface,
      scopeRef: null,
      pickSource: pickSource,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    await expectLater(recover(background, _uidA), throwsStateError);
    await expectLater(recover(avatar, _uidB), throwsStateError);
    expect(f.presignCalls, isEmpty);
    final pending = (await repo.find(avatar.name))!;
    expect(pending.lastError, attachmentRecoveryDraft);
    await File(pending.uploadPath!).delete();
    final mismatched = Uint8List.fromList(bytes)..[0] ^= 1;
    await expectLater(
      recover(avatar, _uidA, pickSource: () async => mismatched),
      throwsA(BusinessRecoverySourceError.mismatch),
    );
    expect(f.presignCalls, isEmpty);
    final recovered = await recover(
      avatar,
      _uidA,
      pickSource: () async => bytes,
    );
    expect(recovered.task.id, avatar.name);
    expect(recovered.previewBytes, bytes);
    expect(f.presignCalls, hasLength(1));
    expect(f.putBodies, hasLength(1));
    expect(f.confirmBodies, hasLength(1));
    expect((await repo.find(avatar.name))!.lastError, attachmentRecoveryDraft);
    Future<SettleAttachmentRecoveryDispatch> reserve() =>
        repo.reserveRecoveryDispatch(
          userId: _uidA,
          surface: avatar,
          scopeRef: null,
          keys: [recovered.objectKey],
          isCurrent: () => true,
        );
    expect(
      await submitReservedProfileMedia(
        settle: await reserve(),
        bind: () async => false,
      ),
      isFalse,
    );
    expect((await repo.find(avatar.name))!.lastError, attachmentRecoveryDraft);
    await expectLater(
      submitReservedProfileMedia(
        settle: await reserve(),
        bind: () async => throw StateError('profile update failed'),
      ),
      throwsStateError,
    );
    expect((await repo.find(avatar.name))!.lastError, attachmentRecoveryDraft);

    final retried = await recover(avatar, _uidA);
    expect(retried.task.id, recovered.task.id);
    expect(retried.objectKey, recovered.objectKey);
    expect(f.presignCalls, hasLength(1));
    expect(f.putBodies, hasLength(1));
    expect(f.confirmBodies, hasLength(1));
    expect(
      await submitReservedProfileMedia(
        settle: await reserve(),
        bind: () async => true,
      ),
      isTrue,
    );
    expect((await repo.find(avatar.name))!.lastError, isNull);
    expect(
      (await repo.find(background.name))!.stage,
      AttachmentUploadStage.pending,
    );
  });
}
