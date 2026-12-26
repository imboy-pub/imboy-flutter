part of 'attachment_upload_task_recovery_test.dart';

void _registerSourceRestoreTests(
  AttachmentUploadTaskRepo Function() repository,
  _MemKeyStore Function() keyStore,
  _Fakes Function() fakes,
) {
  const scopeRef = '77';

  ResumableAttachmentUploader uploaderFor(
    AttachmentUploadTaskRepo repo,
    _MemKeyStore keys,
  ) => ResumableAttachmentUploader(
    repo: repo,
    keyStore: keys,
    encrypt: false,
    sessionGuard: (_) => true,
    cacheDirectory: _uploadCache,
    cacheWriter: (write, _) => write(),
  );

  Future<AttachmentUploadTask> seedTask(
    ResumableAttachmentUploader up,
    _Fakes f, {
    required String id,
    required AttachmentRecoveryOrigin origin,
    Uint8List? bytes,
    String fileName = 'IMG_6033.PNG',
    String mime = 'image/png',
  }) async {
    final data = bytes ?? _testBytes();
    await up.upload(
      idempotencyKey: id,
      userId: _uidA,
      bytes: data,
      fileName: fileName,
      mime: mime,
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: scopeRef,
      recoveryOrigin: origin.encode(),
      prepareOnly: true,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    f.presignCalls.clear();
    f.putBodies.clear();
    f.confirmBodies.clear();
    return (await repository().find(id))!;
  }

  test('缓存丢失后按 assetId 自动复现原字节并完成恢复，无需用户重选文件', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    var loaderCalls = 0;
    String? loadedAssetId;
    final up = uploaderFor(repo, keys);
    const taskId = 'restore-by-asset-id';
    await seedTask(
      up,
      f,
      id: taskId,
      origin: const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        name: 'IMG_6033.PNG',
        assetId: 'PH-LOCAL-ID-123',
      ),
      bytes: bytes,
    );
    final seeded = (await repo.find(taskId))!;
    await File(seeded.uploadPath!).delete();

    var pickCalls = 0;
    final recovered = await up.recoverBusinessAttachment(
      taskId: taskId,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelPublish,
      scopeRef: scopeRef,
      assetBytesLoader: (assetId, {required origin}) async {
        loaderCalls++;
        loadedAssetId = assetId;
        return bytes;
      },
      pickSource: () async {
        pickCalls++;
        return null;
      },
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );

    expect(recovered.task.id, taskId);
    expect(recovered.previewBytes, bytes);
    expect(recovered.objectKey, f.objectKey);
    expect(loadedAssetId, 'PH-LOCAL-ID-123');
    expect(pickCalls, 0);
    expect(loaderCalls, 1);
    expect(f.putBodies.single, bytes);
  });

  test('本地缓存仍匹配时不访问相册源', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    var loaderCalls = 0;
    final up = uploaderFor(repo, keys);
    const taskId = 'restore-cache-hit';
    await seedTask(
      up,
      f,
      id: taskId,
      origin: const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        assetId: 'PH-LOCAL-ID-999',
      ),
      bytes: bytes,
    );

    final recovered = await up.recoverBusinessAttachment(
      taskId: taskId,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelPublish,
      scopeRef: scopeRef,
      assetBytesLoader: (assetId, {required origin}) async {
        loaderCalls++;
        return bytes;
      },
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );

    expect(recovered.objectKey, f.objectKey);
    expect(loaderCalls, 0);
  });

  test('相册复现字节与原哈希不一致时不采用，继续走用户重选且不触发上传', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final up = uploaderFor(repo, keys);
    const taskId = 'restore-mismatch-ignored';
    await seedTask(
      up,
      f,
      id: taskId,
      origin: const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        assetId: 'PH-LOCAL-ID-404',
      ),
      bytes: bytes,
    );
    final seeded = (await repo.find(taskId))!;
    await File(seeded.uploadPath!).delete();

    await expectLater(
      up.recoverBusinessAttachment(
        taskId: taskId,
        userId: _uidA,
        surface: AttachmentRecoverySurface.channelPublish,
        scopeRef: scopeRef,
        assetBytesLoader: (assetId, {required origin}) async =>
            Uint8List(bytes.length),
        pickSource: () async => null,
        presignFn: f.presign,
        putFn: f.put,
        confirmFn: f.confirm,
      ),
      throwsA(BusinessRecoverySourceError.cancelled),
    );
    expect(f.presignCalls, isEmpty);
    expect(f.putBodies, isEmpty);
    expect(f.confirmBodies, isEmpty);
  });

  test('相册资产不可获取（如已删除或权限受限）时安全降级到重选流程', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final up = uploaderFor(repo, keys);
    const taskId = 'restore-loader-error';
    await seedTask(
      up,
      f,
      id: taskId,
      origin: const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        assetId: 'PH-LOCAL-ID-ERR',
      ),
      bytes: bytes,
    );
    final seeded = (await repo.find(taskId))!;
    await File(seeded.uploadPath!).delete();

    final recovered = await up.recoverBusinessAttachment(
      taskId: taskId,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelPublish,
      scopeRef: scopeRef,
      assetBytesLoader: (assetId, {required origin}) async =>
          throw StateError('PHPhotosErrorAccessRestricted'),
      pickSource: () async => bytes,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    expect(recovered.objectKey, f.objectKey);
  });

  test('缓存丢失后优先按持久化的 sourcePath 复现原文件字节', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final sourceFile = File('${_uploadCache.path}/source_picked.pdf')
      ..writeAsBytesSync(bytes);
    final up = uploaderFor(repo, keys);
    const taskId = 'restore-by-source-path';
    await up.upload(
      idempotencyKey: taskId,
      userId: _uidA,
      bytes: bytes,
      fileName: 'source_picked.pdf',
      mime: 'application/pdf',
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: scopeRef,
      recoveryOrigin: AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        name: 'source_picked.pdf',
        sourcePath: sourceFile.path,
      ).encode(),
      prepareOnly: true,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    final seeded = (await repo.find(taskId))!;
    await File(seeded.uploadPath!).delete();
    f.presignCalls.clear();
    f.putBodies.clear();

    final recovered = await up.recoverBusinessAttachment(
      taskId: taskId,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelPublish,
      scopeRef: scopeRef,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );

    expect(recovered.previewBytes, bytes);
    expect(f.putBodies.single, bytes);
  });

  test('视频对派生任务不按原资产标识复现，避免误读整段视频', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final up = uploaderFor(repo, keys);
    const pairOrigin = AttachmentRecoveryOrigin(
      AttachmentRecoverySurface.channelPublish,
      name: 'clip.mp4',
      assetId: 'PH-VIDEO-001',
      videoPair: 'pair-1',
    );
    final channelCalls = <String>[];
    const channel = MethodChannel('com.fluttercandies/photo_manager');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          channelCalls.add(call.method);
          return null;
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    await seedTask(
      up,
      f,
      id: 'restore-video-pair-video',
      origin: pairOrigin,
      bytes: bytes,
      fileName: 'clip.mp4',
      mime: 'video/mp4',
    );
    await seedTask(
      up,
      f,
      id: 'restore-video-pair-thumb',
      origin: pairOrigin,
      bytes: bytes,
      fileName: 'thumb.jpg',
      mime: 'image/jpeg',
    );
    for (final id in ['restore-video-pair-video', 'restore-video-pair-thumb']) {
      final seeded = (await repo.find(id))!;
      await File(seeded.uploadPath!).delete();
    }

    await expectLater(
      up.recoverBusinessAttachment(
        taskId: 'restore-video-pair-video',
        userId: _uidA,
        surface: AttachmentRecoverySurface.channelPublish,
        scopeRef: scopeRef,
        presignFn: f.presign,
        putFn: f.put,
        confirmFn: f.confirm,
      ),
      throwsA(BusinessRecoverySourceError.cacheLost),
    );
    expect(channelCalls, isEmpty);
    expect(f.putBodies, isEmpty);
  });
}

void _registerDefaultChannelSourceRestoreTest(
  AttachmentUploadTaskRepo Function() repository,
  _MemKeyStore Function() keyStore,
  _Fakes Function() fakes,
) {
  // photo_manager 3.12 的 _platformMatched 仅含 iOS/macOS/Android/Ohos：
  // Linux/Windows 上 getFile() 被 assert 短路（defaultAssetRecoveryBytes 的
  // on Object 吞为 null）。平台合同：不支持平台的恢复链路明确报 cacheLost
  // 要求重新发起上传；支持平台才验证取原图→派生回退的完整链路。
  // 两个分支都是真实断言（execution 合同 zero-skip，不做平台 skip）。
  final bool photoManagerPlatformSupported =
      Platform.isIOS || Platform.isMacOS || Platform.isAndroid;
  test('默认 photo_manager 加载器按 assetId 取原图与派生文件并回退匹配哈希', () async {
    final repo = repository();
    final keys = keyStore();
    final f = fakes();
    final bytes = _testBytes();
    final wrongOriginFile = File('${_uploadCache.path}/origin_wrong.jpg')
      ..writeAsBytesSync(Uint8List(bytes.length - 10));
    final derivedFile = File('${_uploadCache.path}/derived_match.jpg')
      ..writeAsBytesSync(bytes);
    final originRequested = <bool>[];
    const channel = MethodChannel('com.fluttercandies/photo_manager');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method == 'fetchEntityProperties') {
            final args = call.arguments as Map<Object?, Object?>;
            return {
              'id': args['id'],
              'width': 100,
              'height': 100,
              'duration': 0,
              'type': 1,
            };
          }
          if (call.method == 'getFullFile') {
            final args = call.arguments as Map<Object?, Object?>;
            final isOrigin = args['isOrigin'] == true;
            originRequested.add(isOrigin);
            return isOrigin ? wrongOriginFile.path : derivedFile.path;
          }
          return null;
        });
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
    });

    final up = ResumableAttachmentUploader(
      repo: repo,
      keyStore: keys,
      encrypt: false,
      sessionGuard: (_) => true,
      cacheDirectory: _uploadCache,
      cacheWriter: (write, _) => write(),
    );
    const taskId = 'restore-default-channel';
    await up.upload(
      idempotencyKey: taskId,
      userId: _uidA,
      bytes: bytes,
      fileName: 'IMG_6033.PNG',
      mime: 'image/png',
      bindingHashHex: '',
      scope: 'channel',
      scopeRef: '77',
      recoveryOrigin: const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        name: 'IMG_6033.PNG',
        assetId: 'PH-DEFAULT-001',
      ).encode(),
      prepareOnly: true,
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );
    final seeded = (await repo.find(taskId))!;
    await File(seeded.uploadPath!).delete();
    f.presignCalls.clear();
    f.putBodies.clear();

    if (!photoManagerPlatformSupported) {
      // photo_manager 短路平台的合同行为：恢复链路明确报 cacheLost
      // （要求重新发起上传），不得静默错误恢复。
      await expectLater(
        up.recoverBusinessAttachment(
          taskId: taskId,
          userId: _uidA,
          surface: AttachmentRecoverySurface.channelPublish,
          scopeRef: '77',
          presignFn: f.presign,
          putFn: f.put,
          confirmFn: f.confirm,
        ),
        throwsA(BusinessRecoverySourceError.cacheLost),
      );
      return;
    }

    final recovered = await up.recoverBusinessAttachment(
      taskId: taskId,
      userId: _uidA,
      surface: AttachmentRecoverySurface.channelPublish,
      scopeRef: '77',
      presignFn: f.presign,
      putFn: f.put,
      confirmFn: f.confirm,
    );

    expect(recovered.previewBytes, bytes);
    expect(originRequested, [true, false]);
    expect(f.putBodies.single, bytes);
  });
}
