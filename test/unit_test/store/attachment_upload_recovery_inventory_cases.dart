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

  _registerChatAttachmentRecoveryTests(repository, keyStore, fakes);

  test(
    'business recovery restores only the selected original upload',
    () async {
      final repo = repository();
      final keys = keyStore();
      final f = fakes();
      final bytes = _testBytes();
      final racedRepo = _RecoveryRereadRepo();
      final up = ResumableAttachmentUploader(
        repo: racedRepo,
        keyStore: keys,
        encrypt: false,
        sessionGuard: (_) => true,
        cacheDirectory: _uploadCache,
        cacheWriter: (write, _) => write(),
      );
      const id = 'channel-corresponding-upload';
      const scopeRef = '77';
      const source = AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelEdit,
      );
      await up.upload(
        idempotencyKey: id,
        userId: _uidA,
        bytes: bytes,
        fileName: 'avatar.png',
        mime: 'image/png',
        bindingHashHex: '',
        scope: 'channel',
        scopeRef: scopeRef,
        recoveryOrigin: source.encode(),
        prepareOnly: true,
      );
      final before = (await repo.find(id))!;
      expect(before.businessIntent, isNull);
      expect(before.recoveryOrigin, source.encode());
      expect((await repo.listRecoveryRequired(_uidA)).map((row) => row.id), [
        id,
      ]);
      expect(
        await up.resumeAll(
          _uidA,
          presignFn: f.presign,
          putFn: f.put,
          confirmFn: f.confirm,
        ),
        isEmpty,
      );

      Future<RecoveredBusinessAttachment> recover({
        String uid = _uidA,
        String channel = scopeRef,
        AttachmentRecoverySurface surface =
            AttachmentRecoverySurface.channelEdit,
        Future<Uint8List?> Function()? pickSource,
      }) => up.recoverBusinessAttachment(
        taskId: id,
        userId: uid,
        surface: surface,
        scopeRef: channel,
        pickSource: pickSource,
        presignFn: f.presign,
        putFn: f.put,
        confirmFn: f.confirm,
      );
      await expectLater(recover(uid: _uidB), throwsStateError);
      await expectLater(recover(channel: '88'), throwsStateError);
      await expectLater(
        recover(surface: AttachmentRecoverySurface.channelCompose),
        throwsStateError,
      );
      await File(before.uploadPath!).delete();
      await expectLater(
        recover(pickSource: () async => null),
        throwsA(BusinessRecoverySourceError.cancelled),
      );
      await expectLater(
        recover(pickSource: () async => Uint8List(bytes.length)),
        throwsA(BusinessRecoverySourceError.mismatch),
      );
      expect(f.presignCalls, isEmpty);
      expect(f.putBodies, isEmpty);
      expect(f.confirmBodies, isEmpty);
      expect((await repo.find(id))!.stage, AttachmentUploadStage.pending);

      final recovered = await recover(pickSource: () async => bytes);
      expect(recovered.task.id, id);
      expect(recovered.objectKey, f.objectKey);
      expect(recovered.previewBytes, bytes);
      expect(f.putBodies.single, bytes);
      final done = (await repo.find(id))!;
      expect(done.stage, AttachmentUploadStage.confirmed);
      expect(done.recoveryOrigin, source.encode());
      expect((await repo.listRecoveryRequired(_uidA)).map((row) => row.id), [
        id,
      ]);
      final reapplied =
          await recover(); // Simulate reopening before applying the UI draft.
      expect(reapplied.objectKey, recovered.objectKey);
      expect(reapplied.previewBytes, bytes);
      expect(f.confirmBodies, hasLength(1));

      Future<SettleAttachmentRecoveryDispatch> reserve() =>
          repo.reserveRecoveryDispatch(
            userId: _uidA,
            surface: AttachmentRecoverySurface.channelEdit,
            scopeRef: scopeRef,
            keys: [recovered.objectKey],
            isCurrent: () => true,
          );
      SettleAttachmentRecoveryDispatch? release;
      racedRepo.onReread = () async => release = await reserve();
      await expectLater(recover(), throwsStateError);
      expect(release, isNotNull);
      await expectLater(reserve(), throwsStateError);
      await expectLater(recover(), throwsStateError);
      final pending = (await repo.listRecoveryRequired(_uidA)).single;
      expect(pending.lastError, attachmentRecoveryDispatching);
      expect(
        await repo.setRecoveryReason(done, attachmentRecoveryDraft),
        isFalse,
      );
      await release!(submitted: false);
      expect((await recover()).objectKey, recovered.objectKey);
      final receipt = await reserve();
      await release!(submitted: false);
      expect((await repo.find(id))!.lastError, attachmentRecoveryDispatching);
      await receipt(submitted: true);
      expect(f.confirmBodies, hasLength(1));
      expect(await repo.listRecoveryRequired(_uidA), isEmpty);
    },
  );

  for (final exhaustServerBudget in [false, true]) {
    test(
      exhaustServerBudget
          ? 'exhausted business direct upload keeps the terminal task for reselection'
          : 'business outage leaves a grant for explicit same-key recovery',
      () async {
        final repo = repository();
        final bytes = _testBytes();
        final hash = sha256.convert(bytes);
        const object = 'moment/recover-key';
        const origin = AttachmentRecoveryOrigin(
          AttachmentRecoverySurface.momentCreate,
        );
        var available = false;
        var attempts = 0;
        var putCalls = 0;
        var finalizeCalls = 0;
        final registrationIds = <Object?>[];
        IMBoyHttpResponse grant() => IMBoyHttpResponse.success({
          'attempt_id': ++attempts,
          'grant': {
            'transport': 's3_put',
            'method': 'PUT',
            'url': 'https://s3.example/recover-key',
            'required_headers': [
              ['Content-Type', 'image/png'],
              ['x-amz-checksum-sha256', base64Encode(hash.bytes)],
            ],
          },
        });
        final up = ResumableAttachmentUploader(
          repo: repo,
          encrypt: false,
          process: false,
          sessionGuard: (_) => true,
          cacheDirectory: _uploadCache,
          cacheWriter: (write, _) => write(),
          directSessionFn: (path, {body}) async {
            switch (path.split('/').last) {
              case 'register':
                registrationIds.add(body!['client_upload_id']);
                return IMBoyHttpResponse.success({
                  'object_key': object,
                  'state': attempts == 0 ? 'RESERVED' : 'GRANTED',
                });
              case 'declare':
                return IMBoyHttpResponse.success({'state': 'DECLARED'});
              case 'status':
                return IMBoyHttpResponse.success({
                  'object_key': object,
                  'state': 'GRANTED',
                  'attempts': List.filled(attempts, <String, dynamic>{}),
                  'expected': {
                    'sha256': hash.toString(),
                    'size_bytes': bytes.length,
                    'mime': 'image/png',
                  },
                });
              case 'grant':
              case 'renew':
                return grant();
              case 'finalize':
                finalizeCalls++;
                return IMBoyHttpResponse.success({'state': 'CONFIRMED'});
              default:
                throw StateError(path);
            }
          },
          directSourcePutFn:
              (_, source, _, _, {cancelToken, onProgress}) async {
                putCalls++;
                if (!available) {
                  throw StateError('synthetic object store outage');
                }
                expect(
                  await source.openRead().expand((chunk) => chunk).toList(),
                  bytes,
                );
              },
        );
        await expectLater(
          up.uploadProduction(
            userId: _uidA,
            bytes: bytes,
            fileName: 'draft.png',
            mime: 'image/png',
            scope: 'moment',
            recoveryOrigin: origin.encode(),
          ),
          throwsA(isA<StateError>()),
        );
        expect(attempts, 1);
        expect(putCalls, 1);
        expect(finalizeCalls, 0);

        final task = (await repo.listRecoveryRequired(_uidA)).single;
        expect(task.stage, AttachmentUploadStage.presigned);
        expect(task.plainSha256, hash.toString());
        expect(task.objectKey, object);
        if (exhaustServerBudget) attempts = DirectAttachmentApi.maxAttempts;
        available = true;
        final recovery = up.recoverBusinessAttachment(
          taskId: task.id,
          userId: _uidA,
          surface: AttachmentRecoverySurface.momentCreate,
          scopeRef: null,
          pickSource: () async => fail('valid persistent image must be reused'),
        );
        if (exhaustServerBudget) {
          await expectLater(recovery, throwsA(isA<UploadSessionRejected>()));
          final retained = (await repo.listRecoveryRequired(_uidA)).single;
          expect(retained.stage, AttachmentUploadStage.abandoned);
          expect(retained.id, task.id);
          expect(putCalls, 1);
          expect(finalizeCalls, 0);
        } else {
          final recovered = await recovery;
          expect(recovered.objectKey, object);
          expect(recovered.previewBytes, bytes);
          expect(
            (await repo.find(task.id))!.stage,
            AttachmentUploadStage.confirmed,
          );
          final db = (await SqliteService.to.db)!;
          SqliteService.setDbForTest(_StringOnlyAttachmentDatabase(db));
          try {
            expect((await repo.recoveryGroup(task)).single.id, task.id);
            final receipt = await repo.reserveRecoveryDispatch(
              userId: _uidA,
              surface: AttachmentRecoverySurface.momentCreate,
              scopeRef: null,
              keys: [recovered.objectKey],
              isCurrent: () => true,
            );
            expect(
              (await repo.listRecoveryRequired(_uidA)).single.lastError,
              attachmentRecoveryDispatching,
            );
            await receipt(submitted: true);
            expect(await repo.listRecoveryRequired(_uidA), isEmpty);
          } finally {
            SqliteService.setDbForTest(db);
          }
          expect(attempts, 2);
          expect(putCalls, 2);
          expect(finalizeCalls, 1);
        }
        expect(registrationIds.toSet(), {task.id});
      },
    );
  }

  test(
    'video recovery verifies both prepared sources before resuming either',
    () async {
      final repo = repository();
      final keys = keyStore();
      final f = fakes();
      final bytes = _testBytes();
      final origin = const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.momentCreate,
      ).forVideo('video-pair-1', 320, 180, 2000);
      final up = ResumableAttachmentUploader(
        repo: repo,
        keyStore: keys,
        encrypt: false,
        sessionGuard: (_) => true,
        cacheDirectory: _uploadCache,
        cacheWriter: (write, _) => write(),
      );
      for (final (id, mime) in [
        ('video-id', 'video/mp4'),
        ('thumb-id', 'image/jpeg'),
      ]) {
        await up.upload(
          idempotencyKey: id,
          userId: _uidA,
          bytes: bytes,
          fileName: id,
          mime: mime,
          bindingHashHex: '',
          scope: 'moment',
          recoveryOrigin: origin.encode(),
          prepareOnly: true,
        );
      }
      final row = (await repo.find('video-id'))!;
      final videoSource = File(row.uploadPath!);
      await videoSource.delete();
      Future<RecoveredBusinessAttachment> recover() =>
          up.recoverBusinessAttachment(
            taskId: 'thumb-id',
            userId: _uidA,
            surface: AttachmentRecoverySurface.momentCreate,
            scopeRef: null,
            presignFn: (name, mime) async {
              f.objectKey = 'moment-upload/$name';
              return f.presign(name, mime);
            },
            putFn: f.put,
            confirmFn: f.confirm,
          );
      await expectLater(
        recover(),
        throwsA(BusinessRecoverySourceError.cacheLost),
      );
      expect(f.presignCalls, isEmpty);
      expect(
        (await repo.find('thumb-id'))!.stage,
        AttachmentUploadStage.pending,
      );
      await videoSource.writeAsBytes(bytes);
      final restored = await recover();
      expect(restored.task.id, 'video-id');
      expect(restored.objectKey, 'moment-upload/video-id');
      expect(restored.thumbnail, 'moment-upload/thumb-id');
      expect(f.presignCalls, ['thumb-id', 'video-id']);
      final reopened = await recover();
      expect(reopened.objectKey, restored.objectKey);
      expect(f.confirmBodies, hasLength(2));
    },
  );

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

  test('新附件仅在声明和文件内容均匹配时复用恢复任务', () async {
    final repo = repository();
    final root = await Directory.systemTemp.createTemp('imboy-match-');
    addTearDown(() => root.delete(recursive: true));
    final uploader = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keyStore(),
      encrypt: false,
      sessionGuard: (_) => true,
      supportDirectory: () async => root,
      cacheWriter: (write, _) => write(),
    );
    Future<String> prepare(Uint8List data, String anchor) =>
        uploader.uploadProduction(
          userId: _uidA,
          bytes: data,
          fileName: 'sample.bin',
          mime: 'application/octet-stream',
          scope: 'channel',
          scopeRef: '77',
          anchorMsgId: anchor,
          prepareOnly: true,
        );

    final original = await prepare(_testBytes(), 'first');
    expect(await prepare(_testBytes(), 'first'), original);
    expect(await prepare(_testBytes(), 'second'), isNot(original));
    final changed = Uint8List.fromList(_testBytes())..[0] ^= 1;
    expect(await prepare(changed, 'first'), isNot(original));
    expect(await prepare(_testBytes(), 'first'), original);
    expect(await repo.listResumable(_uidA), hasLength(3));
  });

  test('上传源文件落在持久 outbox（Application Support），不再写入 Caches', () async {
    final repo = repository();
    final keys = keyStore();
    final supportRoot = await Directory.systemTemp.createTemp(
      'imboy-outbox-support-',
    );
    final cacheRoot = await Directory.systemTemp.createTemp(
      'imboy-outbox-cache-',
    );
    addTearDown(() async {
      await supportRoot.delete(recursive: true);
      await cacheRoot.delete(recursive: true);
    });
    final up = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      encrypt: false,
      sessionGuard: (_) => true,
      supportDirectory: () async => supportRoot,
      legacyCacheDirectory: () async => cacheRoot,
      cacheWriter: (write, _) => write(),
    );
    const id = 'outbox-durable-upload';
    const origin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelEdit,
    );
    await up.upload(
      idempotencyKey: id,
      userId: _uidA,
      bytes: _testBytes(),
      fileName: 'avatar.png',
      mime: 'image/png',
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: '77',
      recoveryOrigin: origin.encode(),
      prepareOnly: true,
    );
    final row = (await repo.find(id))!;
    expect(
      row.uploadPath,
      startsWith('${supportRoot.path}/attachment_outbox/'),
    );
    expect(await File(row.uploadPath!).exists(), isTrue);
    expect(
      Directory('${cacheRoot.path}/attachment_uploads').existsSync(),
      isFalse,
      reason: '新的上传暂存不得再写入会被系统清理的 Caches 目录',
    );
  });

  test('恢复后的业务附件保留原始展示名与宽高（用于重建消息 payload）', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final up = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      encrypt: false,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
    );
    const id = 'named-photo-upload';
    const origin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelPublish,
      name: '海边日落.jpg',
      width: 640,
      height: 480,
    );
    await up.upload(
      idempotencyKey: id,
      userId: _uidA,
      bytes: bytes,
      fileName: 'a1b2c3_exif.jpg',
      mime: 'image/jpeg',
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: '77',
      recoveryOrigin: origin.encode(),
      prepareOnly: true,
    );
    final row = (await repo.find(id))!;
    await File(row.uploadPath!).delete();
    final recovered = await up.recoverBusinessAttachment(
      taskId: id,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelPublish,
      scopeRef: '77',
      pickSource: () async => bytes,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(recovered.origin.name, '海边日落.jpg');
    expect(recovered.origin.width, 640);
    expect(recovered.origin.height, 480);
    expect(recovered.task.plainSize, bytes.length);
    expect(f.putBodies.single, bytes);
  });

  test('已确认上传无需源文件即可重新应用，不重复上传', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final up = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      encrypt: false,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
    );
    const id = 'confirmed-reapply-upload';
    const origin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelEdit,
    );
    await up.upload(
      idempotencyKey: id,
      userId: _uidA,
      bytes: bytes,
      fileName: 'avatar.png',
      mime: 'image/png',
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: '77',
      recoveryOrigin: origin.encode(),
      prepareOnly: true,
    );
    final first = await up.recoverBusinessAttachment(
      taskId: id,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelEdit,
      scopeRef: '77',
      pickSource: () async => bytes,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(first.objectKey, f.objectKey);
    expect(f.putBodies, hasLength(1));
    final confirmed = (await repo.find(id))!;
    expect(confirmed.stage, AttachmentUploadStage.confirmed);
    expect(
      await repo.setRecoveryReason(confirmed, 'legacy_return_page'),
      isTrue,
    );
    final uploadPath = confirmed.uploadPath;
    if (uploadPath != null && await File(uploadPath).exists()) {
      await File(uploadPath).delete();
    }
    final reapplied = await up.recoverBusinessAttachment(
      taskId: id,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelEdit,
      scopeRef: '77',
      pickSource: () async => throw StateError('must not pick source'),
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(reapplied.objectKey, f.objectKey);
    expect(reapplied.previewBytes, isNull);
    expect(f.putBodies, hasLength(1), reason: '已确认上传不得再次 PUT');
    expect(f.confirmBodies, hasLength(1), reason: '已确认上传不得再次 finalize');
    expect((await repo.find(id))!.lastError, attachmentRecoveryDraft);
  });

  test('暂存丢失时以服务端 CONFIRMED 状态收敛任务，无需重新选文件', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final now = DateTime.now().millisecondsSinceEpoch;
    const origin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelEdit,
    );
    final up = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      encrypt: false,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
    );
    Future<AttachmentUploadTask> seed(String id, String stage) async {
      final row = AttachmentUploadTask(
        id: id,
        userId: _uidA,
        scope: 'channel',
        scopeRef: '77',
        fileName: 'photo.jpg',
        mime: 'image/jpeg',
        plainSize: bytes.length,
        plainSha256: sha256.convert(bytes).toString(),
        objectKey: 'server-key-$id',
        uploadPath: '/nonexistent/cache/$id.bin',
        recoveryOrigin: origin.encode(),
        stage: AttachmentUploadStage.fromValue(stage),
        cipher: null,
        bindingHash: '',
        keyRef: null,
        ciphertextSha256: null,
        anchorMsgId: null,
        lastError: null,
        createdAt: now,
        updatedAt: now,
      );
      expect(await repo.insert(row), isTrue);
      return row;
    }

    await seed('server-confirmed', 'put_done');
    final reconciled = await up.recoverBusinessAttachment(
      taskId: 'server-confirmed',
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelEdit,
      scopeRef: '77',
      statusFn: (key) async {
        expect(key, 'server-key-server-confirmed');
        return DirectAttachmentApi.stateConfirmed;
      },
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(reconciled.objectKey, 'server-key-server-confirmed');
    expect(reconciled.previewBytes, isNull);
    final done = (await repo.find('server-confirmed'))!;
    expect(done.stage, AttachmentUploadStage.confirmed);
    expect(done.lastError, attachmentRecoveryDraft);
    expect(f.putBodies, isEmpty);
    expect(f.confirmBodies, isEmpty);

    await seed('server-granted', 'presigned');
    await expectLater(
      up.recoverBusinessAttachment(
        taskId: 'server-granted',
        userId: _uidA,
        surface: AttachmentRecoverySurface.channelEdit,
        scopeRef: '77',
        statusFn: (_) async => 'GRANTED',
        presignFn: f.presign,
        putFn: f.put,
        confirmFn: f.confirm,
      ),
      throwsA(BusinessRecoverySourceError.cacheLost),
    );
    expect(
      (await repo.find('server-granted'))!.stage,
      AttachmentUploadStage.presigned,
    );
  });

  test('升级前落在旧 Caches 的源文件仍可恢复，并在恢复时迁入持久 outbox', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final up = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      encrypt: false,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
    );
    const id = 'legacy-cache-upload';
    const origin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelEdit,
    );
    await up.upload(
      idempotencyKey: id,
      userId: _uidA,
      bytes: bytes,
      fileName: 'avatar.png',
      mime: 'image/png',
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: '77',
      recoveryOrigin: origin.encode(),
      prepareOnly: true,
    );
    final row = (await repo.find(id))!;
    final legacyPath = row.uploadPath!.replaceFirst(
      '/attachment_outbox/',
      '/attachment_uploads/',
    );
    final legacyFile = File(legacyPath);
    await legacyFile.parent.create(recursive: true);
    await File(row.uploadPath!).rename(legacyPath);
    final database = (await SqliteService.to.db)!;
    await database.update(
      'attachment_upload_task',
      {'upload_path': legacyPath},
      where: 'id = ?',
      whereArgs: [id],
    );
    final recovered = await up.recoverBusinessAttachment(
      taskId: id,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelEdit,
      scopeRef: '77',
      pickSource: () async => throw StateError('must read legacy cache'),
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(recovered.objectKey, f.objectKey);
    expect(recovered.previewBytes, bytes);
    final done = (await repo.find(id))!;
    expect(done.stage, AttachmentUploadStage.confirmed);
    expect(f.putBodies.single, bytes);
  });

  test('会话恢复对账把缓存丢失的业务任务分流为服务端收敛或显式 cache-lost', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final now = DateTime.now().millisecondsSinceEpoch;
    final up = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      encrypt: false,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
    );
    const publishOrigin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelPublish,
    );
    const editOrigin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelEdit,
    );
    const momentOrigin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.momentCreate,
    );
    Future<AttachmentUploadTask> seed({
      required String id,
      required AttachmentUploadStage stage,
      required AttachmentRecoveryOrigin origin,
      String? objectKey,
      String? uploadPath,
      String? lastError,
      String scope = 'channel',
      String? scopeRef = '77',
    }) async {
      final row = AttachmentUploadTask(
        id: id,
        userId: _uidA,
        scope: scope,
        scopeRef: scopeRef,
        fileName: 'photo.jpg',
        mime: 'image/jpeg',
        plainSize: bytes.length,
        plainSha256: sha256.convert(bytes).toString(),
        objectKey: objectKey,
        uploadPath: uploadPath,
        recoveryOrigin: origin.encode(),
        stage: stage,
        cipher: null,
        bindingHash: '',
        keyRef: null,
        ciphertextSha256: null,
        anchorMsgId: null,
        lastError: lastError,
        createdAt: now,
        updatedAt: now,
      );
      expect(await repo.insert(row), isTrue);
      return row;
    }

    // 1) pending + 暂存丢失 → 显式 cache-lost
    await seed(
      id: 'reconcile-pending',
      stage: AttachmentUploadStage.pending,
      origin: publishOrigin,
      uploadPath: '/nonexistent/reconcile-pending.bin',
    );
    // 2) put_done + 暂存丢失 + 服务端 CONFIRMED → 收敛为 confirmed
    await seed(
      id: 'reconcile-confirmed',
      stage: AttachmentUploadStage.putDone,
      origin: editOrigin,
      objectKey: 'server-confirmed-key',
      uploadPath: '/nonexistent/reconcile-confirmed.bin',
    );
    // 3) presigned + 暂存丢失 + 服务端 GRANTED → 显式 cache-lost
    await seed(
      id: 'reconcile-granted',
      stage: AttachmentUploadStage.presigned,
      origin: momentOrigin,
      scope: 'moment',
      scopeRef: null,
      objectKey: 'server-granted-key',
      uploadPath: '/nonexistent/reconcile-granted.bin',
    );
    // 4) 暂存有效 → 不标记、不查询服务端
    await up.upload(
      idempotencyKey: 'reconcile-cached',
      userId: _uidA,
      bytes: bytes,
      fileName: 'cached.jpg',
      mime: 'image/jpeg',
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: '77',
      recoveryOrigin: editOrigin.encode(),
      prepareOnly: true,
    );
    // 5) confirmed + draft、6) 派发中 → 不触碰
    await seed(
      id: 'reconcile-draft',
      stage: AttachmentUploadStage.confirmed,
      origin: editOrigin,
      objectKey: 'draft-key',
      lastError: attachmentRecoveryDraft,
      uploadPath: '/nonexistent/reconcile-draft.bin',
    );
    await seed(
      id: 'reconcile-dispatching',
      stage: AttachmentUploadStage.confirmed,
      origin: editOrigin,
      objectKey: 'dispatch-key',
      lastError: attachmentRecoveryDispatching,
      uploadPath: '/nonexistent/reconcile-dispatching.bin',
    );

    final queried = <String>[];
    await up.reconcileBusinessRecovery(
      _uidA,
      statusFn: (key) async {
        queried.add(key);
        return key == 'server-confirmed-key'
            ? DirectAttachmentApi.stateConfirmed
            : 'GRANTED';
      },
    );
    expect(
      queried,
      unorderedEquals(['server-confirmed-key', 'server-granted-key']),
    );
    expect(
      (await repo.find('reconcile-pending'))!.lastError,
      attachmentCacheLostReason,
    );
    expect(
      (await repo.find('reconcile-granted'))!.lastError,
      attachmentCacheLostReason,
    );
    final confirmed = (await repo.find('reconcile-confirmed'))!;
    expect(confirmed.stage, AttachmentUploadStage.confirmed);
    expect(confirmed.lastError, attachmentRecoveryDraft);
    // 收敛后无源文件即可直接重应用，产出同一 objectKey。
    final reapplied = await up.recoverBusinessAttachment(
      taskId: 'reconcile-confirmed',
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelEdit,
      scopeRef: '77',
      pickSource: () async => throw StateError('must not pick source'),
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(reapplied.objectKey, 'server-confirmed-key');
    expect(f.presignCalls, isEmpty);
    expect(f.putBodies, isEmpty);
    expect(f.confirmBodies, isEmpty);
    expect((await repo.find('reconcile-cached'))!.lastError, isNull);
    expect(
      (await repo.find('reconcile-draft'))!.lastError,
      attachmentRecoveryDraft,
    );
    expect(
      (await repo.find('reconcile-dispatching'))!.lastError,
      attachmentRecoveryDispatching,
    );
    expect(
      (await repo.listRecoveryRequired(_uidA)).map((row) => row.id).toSet(),
      containsAll([
        'reconcile-pending',
        'reconcile-confirmed',
        'reconcile-granted',
        'reconcile-cached',
        'reconcile-draft',
        'reconcile-dispatching',
      ]),
    );

    // 幂等：已显式标记 cache-lost 的行不重复查询、不重复写入。
    queried.clear();
    await up.reconcileBusinessRecovery(
      _uidA,
      statusFn: (key) async => throw StateError('should not query again'),
    );
    expect(queried, isEmpty);
  });
  _registerSourceRestoreTests(repository, keyStore, fakes);
  _registerDefaultChannelSourceRestoreTest(repository, keyStore, fakes);
}

class _RecoveryRereadRepo extends AttachmentUploadTaskRepo {
  Future<void> Function()? onReread;
  int _reads = 0;

  @override
  Future<AttachmentUploadTask?> find(String id) async {
    if (onReread != null && ++_reads == 2) {
      final action = onReread!;
      onReread = null;
      await action();
    }
    return super.find(id);
  }
}

/// Model the native Android SQLCipher rawQuery String[] binding restriction
/// while executing the repository's SQL against a real SQLite database.
class _StringOnlyAttachmentDatabase extends Fake
    implements Database, Transaction {
  _StringOnlyAttachmentDatabase(this.delegate);
  final DatabaseExecutor delegate;

  @override
  bool get isOpen => (delegate as Database).isOpen;

  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction) action, {
    bool? exclusive,
  }) => (delegate as Database).transaction(
    (tx) => action(_StringOnlyAttachmentDatabase(tx)),
    exclusive: exclusive,
  );

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) {
    if (whereArgs?.contains(null) == true) {
      throw ArgumentError('Android SQLCipher selection argument is null');
    }
    return delegate.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  @override
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
  }) => delegate.update(
    table,
    values,
    where: where,
    whereArgs: whereArgs,
    conflictAlgorithm: conflictAlgorithm,
  );
}
