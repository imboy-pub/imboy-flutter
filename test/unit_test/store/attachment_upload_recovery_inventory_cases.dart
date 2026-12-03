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

  for (final legacy in [false, true]) {
    test(
      'private chat recovery (legacy=$legacy) waits for explicit send and preserves the journal identity',
      () async {
        final repo = repository();
        final db = (await SqliteService.to.db)!;
        await _createMessageOutboxTables(db);
        final f = fakes();
        final bytes = _testBytes();
        const anchor = 'explicit-c2c-anchor';
        const id = 'explicit-c2c-task';
        final handler = ChatAttachmentHandler(
          peerId: _uidB,
          conversationUk3: 'C2C_101_202',
          type: 'C2C',
          currentUserOverride: const User(id: _uidA),
          onMessageCreated: (_) async => true,
        );
        final intent = handler.pendingMessageIntent(
          anchor,
          'image',
          size: bytes.length,
        );
        if (legacy) intent.remove('requires_recovery_confirmation');
        final origin = chatRecoveryOrigin('c2c', intent);
        expect(origin == null, legacy);
        final uploader = ResumableAttachmentUploader(
          repo: repo,
          encrypt: false,
          sessionGuard: (_) => true,
          cacheDirectory: _uploadCache,
          cacheWriter: (write, _) => write(),
        );
        await uploader.upload(
          idempotencyKey: id,
          userId: _uidA,
          bytes: bytes,
          fileName: 'explicit.png',
          mime: 'image/png',
          bindingHashHex: '',
          scope: 'c2c',
          scopeRef: 'c2c:101:202',
          anchorMsgId: anchor,
          messageIntent: intent,
          recoveryOrigin: origin,
          prepareOnly: true,
        );
        final task = (await repo.listRecoveryRequired(_uidA)).single;
        expect(task.id, id);
        expect(task.plainSize, bytes.length);
        expect(task.plainSha256, sha256.convert(bytes).toString());
        expect(await repo.listRecoveryRequired(_uidB), isEmpty);
        expect(
          await uploader.resumeAll(
            _uidA,
            presignFn: f.presign,
            putFn: f.put,
            confirmFn: f.confirm,
          ),
          isEmpty,
        );
        expect(f.presignCalls, isEmpty);
        expect(
          await uploader.resumeAll(
            _uidA,
            anchorMsgId: anchor,
            explicitDirectChat: true,
            presignFn: f.presign,
            putFn: f.put,
            confirmFn: f.confirm,
          ),
          [f.objectKey],
        );
        expect(f.putBodies.single, bytes);
        expect((await repo.listRecoveryRequired(_uidA)).single.id, id);
        final prepared = <String>[];
        Future<MessageModel> prepare(
          Map<String, dynamic> saved,
          Message message,
        ) async {
          prepared.add(message.id);
          return MessageModel(
            message.id,
            autoId: 0,
            type: 'C2C',
            status: IMBoyMessageStatus.sending,
            fromId: 101,
            toId: 202,
            payload: '',
            e2ee: {'protocol': 'olm', 'meta_version': 3},
            isAuthor: 1,
            conversationUk3: 'C2C_101_202',
            msgType: 'image',
            createdAt: DateTime.now().millisecondsSinceEpoch,
          );
        }

        await uploader.recoverBusinessOutbox(_uidA, prepareMessage: prepare);
        expect(prepared, isEmpty);
        expect(await db.rawQuery('SELECT id FROM msg_c2c'), isEmpty);
        for (var i = 0; i < 2; i++) {
          await uploader.recoverBusinessOutbox(
            _uidA,
            anchorMsgId: anchor,
            explicitDirectChat: true,
            prepareMessage: prepare,
            notifyEcho: (_) {},
            notifyRetry: (_, _) {},
          );
        }
        expect(prepared, [anchor]);
        expect(await db.rawQuery('SELECT id FROM msg_c2c'), [
          {'id': anchor},
        ]);
        expect(await repo.listRecoveryRequired(_uidA), isEmpty);
        if (legacy) {
          final current = (await repo.find(id))!;
          final saved =
              jsonDecode(current.businessIntent!) as Map<String, dynamic>
                ..remove(AttachmentUploadTask.legacyDirectSendApproval);
          final generated = <String>[];
          for (final stage in [
            'outbox_ready',
            'dispatch_reserved_v2',
            'commit_unknown',
          ]) {
            await repo.saveBusinessIntent(
              anchor,
              _uidA,
              jsonEncode({...saved, 'state': stage}),
            );
            const currentSession = true;
            await uploader.recoverBusinessOutbox(
              _uidA,
              notifyRetry: (id, _) => generated.add(id),
            );
            expect(generated, isEmpty);
            expect(
              await repo.claimOutboxDispatch(
                anchor,
                _uidA,
                isCurrent: () => currentSession,
              ),
              isFalse,
            );
            expect(
              await repo.beginOutboxSend(
                anchor,
                _uidA,
                isCurrent: () => currentSession,
              ),
              isFalse,
            );
            if (stage == 'commit_unknown') {
              expect(
                await repo.authorizeLegacyDirectOutbox(
                  anchor,
                  _uidA,
                  _uidB,
                  isCurrent: () => currentSession,
                ),
                isFalse,
              );
            }
          }
          await repo.saveBusinessIntent(
            anchor,
            _uidA,
            jsonEncode({...saved, 'state': 'dispatch_reserved_v2'}),
          );
          expect(
            await repo.authorizeLegacyDirectOutbox(
              anchor,
              _uidA,
              '999',
              isCurrent: () => true,
            ),
            isFalse,
          );
          final reply = {
            'state': 'unknown',
            'chat_type': 'c2c',
            'peer_id': _uidB,
            'message_id': anchor,
          };
          await uploader.recoverBusinessOutbox(
            _uidA,
            anchorMsgId: anchor,
            explicitDirectChat: true,
            resultApi: _ResultApi({...reply, 'peer_id': '999'}),
            notifyRetry: (id, _) => generated.add(id),
          );
          expect(generated, isEmpty);
          final resultApi = _ResultApi(reply);
          await uploader.recoverBusinessOutbox(
            _uidA,
            anchorMsgId: anchor,
            explicitDirectChat: true,
            resultApi: resultApi,
            notifyRetry: (id, _) => generated.add(id),
          );
          expect(resultApi.queries.single['message_id'], anchor);
          expect(generated, [anchor]);
          expect(
            await repo.claimOutboxDispatch(
              anchor,
              _uidA,
              isCurrent: () => true,
            ),
            isTrue,
          );
          expect(
            await repo.beginOutboxSend(anchor, _uidA, isCurrent: () => true),
            isTrue,
          );
          expect(
            await repo.beginOutboxSend(anchor, _uidA, isCurrent: () => true),
            isFalse,
          );
          expect(await db.rawQuery('SELECT id FROM msg_c2c'), [
            {'id': anchor},
          ]);
        }
      },
    );
  }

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
        recover(pickSource: () async => Uint8List(bytes.length)),
        throwsStateError,
      );
      expect(f.presignCalls, isEmpty);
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
      await expectLater(recover(), throwsStateError);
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
