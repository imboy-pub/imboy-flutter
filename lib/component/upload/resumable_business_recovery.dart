part of 'resumable_attachment_uploader.dart';

/// 恢复源校验失败原因：
/// - [cancelled]：用户取消选择；
/// - [mismatch]：所选文件与原文件字节不一致（无法证明是同一份源文件）；
/// - [cacheLost]：本地暂存已丢失，且该来源无法重新选取文件校验（如视频对）。
enum BusinessRecoverySourceError implements Exception {
  cancelled,
  mismatch,
  cacheLost,
}

String? chatRecoveryOrigin(String scope, Map<String, dynamic>? intent) {
  if (intent?['requires_recovery_confirmation'] != true) return null;
  final surface = switch (scope) {
    'c2c' => AttachmentRecoverySurface.directChat,
    'group' => AttachmentRecoverySurface.groupChat,
    _ => null,
  };
  return surface == null ? null : AttachmentRecoveryOrigin(surface).encode();
}

bool isExplicitChatRecovery(AttachmentUploadTask row) =>
    row.hasVerifiedChatRecoveryIdentity;

String? profileRecoveryCheckpoint(String? encodedOrigin) =>
    AttachmentRecoveryOrigin.decode(encodedOrigin)?.surface.profileField == null
    ? null
    : attachmentRecoveryDraft;

final _activeBusinessAttachments = <(String, String)>{};

Future<T> _withBusinessAttachments<T>(
  String uid,
  Iterable<String> taskIds,
  Future<T> Function() operation,
) async {
  final keys = taskIds.map((id) => (uid, id)).toList();
  if (keys.any(_activeBusinessAttachments.contains)) {
    throw StateError('upload task is already running');
  }
  _activeBusinessAttachments.addAll(keys);
  try {
    return await operation();
  } finally {
    _activeBusinessAttachments.removeAll(keys);
  }
}

bool _isPreDispatchIntent(Map<String, dynamic> intent) =>
    intent['state'] == 'outbox_ready' ||
    intent['state'] == 'dispatch_reserved_v2';

enum RecoveredChatSendOutcome {
  blocked,
  permissionDenied,
  scheduled,
  committed;

  bool get canPresent => this == scheduled || this == committed;
}

extension BusinessAttachmentRecovery on ResumableAttachmentUploader {
  Future<RecoveredChatSendOutcome> recoverBusinessOutbox(
    String uid, {
    String? anchorMsgId,
    bool explicitChat = false,
    MsgApi? resultApi,
    Future<bool> Function()? verifyGroupSend,
    Future<MessageModel> Function(Map<String, dynamic>, Message)?
    prepareMessage,
    void Function(String, String)? notifyRetry,
    void Function(Message)? notifyEcho,
  }) => _runOwned(uid, () async {
    var outcome = RecoveredChatSendOutcome.blocked;
    final verify = verifyGroupSend == null
        ? null
        : () async {
            try {
              final allowed = await verifyGroupSend();
              if (!allowed) outcome = RecoveredChatSendOutcome.permissionDenied;
              return allowed;
            } on Object {
              outcome = RecoveredChatSendOutcome.permissionDenied;
              rethrow;
            }
          };
    final seen = <String>{};
    for (final row in await _repo.listBusinessPending(uid)) {
      if (anchorMsgId != null && row.anchorMsgId != anchorMsgId) continue;
      if (_usesBrowserMaterials && !await _browserOwnsBusinessRow(row, uid)) {
        continue; // 未证明归属的旧/其他 endpoint 任务保持只读，不发消息。
      }
      _requireSession(uid);
      if (row.hasUnverifiedChatRecoveryIdentity) {
        continue;
      }
      if (row.anchorMsgId == null || !seen.add(row.anchorMsgId!)) continue;
      final intent = jsonDecode(row.businessIntent!) as Map<String, dynamic>;
      if (intent['author_id'] != uid ||
          !{
            'uploading',
            'outbox_ready',
            'dispatch_reserved_v2',
          }.contains(intent['state'])) {
        continue;
      }
      try {
        if (verify != null && !await verify()) continue;
        if (!await _allowLegacyChatDispatch(
          row,
          intent,
          uid,
          explicitChat && anchorMsgId == row.anchorMsgId,
          resultApi,
          verify,
        )) {
          continue;
        }
        if (intent['state'] == 'uploading' &&
            isExplicitChatRecovery(row) &&
            (!explicitChat || row.anchorMsgId != anchorMsgId)) {
          continue;
        }
        MessageModel? queued;
        Message? localMessage;
        if (intent['state'] == 'uploading') {
          final message =
              ResumableAttachmentUploader.messageFromPendingTemplate(
                await restoreMessageTemplate(row),
              );
          _requireSession(uid);
          final model =
              await (prepareMessage?.call(intent, message) ??
                  const ChatNetworkService().prepareAttachmentOutboxMessage(
                    type: intent['chat_type'].toString().toUpperCase(),
                    conversationUk3: intent['conversation_uk3'].toString(),
                    message: message,
                    requireCurrent: () => _requireSession(uid),
                    verifyDispatch: verify,
                  ));
          _requireSession(uid);
          if (prepareMessage != null && verify != null && !await verify()) {
            continue;
          }
          if (!await _repo.enqueueBusinessOutbox(
            model,
            userId: uid,
            isCurrent: () => _isSessionCurrent(uid),
            projectionTemplate: message.toJson(),
            explicitChat: explicitChat,
          )) {
            continue;
          }
          queued = model;
          localMessage = message;
        }
        _requireSession(uid);
        try {
          if (queued != null && localMessage != null) {
            final echo = MessageModel.fromMessage(localMessage, currentUid: uid)
              ..type = queued.type
              ..toId = queued.toId
              ..conversationUk3 = queued.conversationUk3
              ..status = queued.status
              ..e2ee = null;
            final projected = await echo.toTypeMessage();
            _requireSession(uid);
            (notifyEcho ?? (m) => AppEventBus.fireData(m, 'Message'))(
              projected,
            );
          }
        } on Object {
          debugPrint('[attachment_upload] local echo unavailable');
        }
        _requireSession(uid);
        (notifyRetry ?? MessageRetry.instance.addToRetryQueue)(
          row.anchorMsgId!,
          intent['chat_type'].toString(),
        );
        outcome = RecoveredChatSendOutcome.scheduled;
      } on Object {
        debugPrint(
          '[attachment_upload] business outbox blocked; original template retained',
        );
      }
    }
    return outcome;
  });

  Future<Map<String, String>?> _loadMaterials(AttachmentUploadTask task) async {
    if (task.cipher == null) return null;
    final material = await _keys.read(task.keyRef ?? task.id);
    if (material != null) return material;
    final marker = task.lastError;
    if (marker == null || !marker.startsWith('legacy_migrated:')) return null;
    try {
      final encoded = marker.substring('legacy_migrated:'.length);
      final decoded = jsonDecode(utf8.decode(base64Url.decode(encoded)));
      if (decoded is! Map ||
          decoded['key_ref'] is! String ||
          decoded['id'] is! String) {
        return null;
      }
      final old = await _keys.read(decoded['key_ref'] as String);
      if (old == null || old['content_key'] == null) return null;
      final effective = task.mime.startsWith('video/')
          ? {...old, 'thumb': await _videoThumbDescriptor(task)}
          : old;
      return _derivedMigrationMaterial(
        task,
        task.id,
        effective,
        finalObjectKey: task.objectKey,
      );
    } on Object {
      return null;
    }
  }

  Future<void> _reconcileLegacyChatReservation(
    AttachmentUploadTask task,
    Map<String, dynamic> intent,
    String uid,
    MsgApi? api,
  ) async {
    if (!task.isLegacyChatIntent ||
        !task.hasVerifiedChatRecoveryIdentity ||
        intent[AttachmentUploadTask.legacyDirectSendApproval] == true) {
      return;
    }
    final anchor = task.anchorMsgId!;
    final committed = await (api ?? MsgApi()).isCommitted(
      chatType: intent['chat_type'] as String,
      peerId: intent['peer_id'] as String,
      messageId: anchor,
    );
    _requireSession(uid);
    if (committed) {
      await repo.reconcileOutboxCommitted(
        anchor,
        uid,
        isCurrent: () => _isSessionCurrent(uid),
      );
    }
  }

  Future<bool> _allowLegacyChatDispatch(
    AttachmentUploadTask task,
    Map<String, dynamic> intent,
    String uid,
    bool explicitChat,
    MsgApi? resultApi,
    Future<bool> Function()? verifyGroupSend,
  ) async {
    if (!task.isLegacyChatIntent) return true;
    if (!task.hasVerifiedChatRecoveryIdentity) return false;
    if (intent[AttachmentUploadTask.legacyDirectSendApproval] == true) {
      return true;
    }
    if (!explicitChat) return false;
    if (intent['state'] == 'uploading') {
      return !await repo.legacyOutboxMayExist(task);
    }
    if (!_isPreDispatchIntent(intent)) return false;
    final anchor = task.anchorMsgId!;
    final peer = intent['peer_id'] as String;
    final result = await (resultApi ?? MsgApi()).legacyAttachmentDispatchResult(
      chatType: intent['chat_type'] as String,
      peerId: peer,
      messageId: anchor,
      requireCurrent: () => _requireSession(uid),
    );
    _requireSession(uid);
    if (result == 'committed') {
      await repo.reconcileOutboxCommitted(
        anchor,
        uid,
        isCurrent: () => _isSessionCurrent(uid),
      );
      return false;
    }
    return result == 'unknown' &&
        (verifyGroupSend == null || await verifyGroupSend()) &&
        await repo.authorizeLegacyChatOutbox(
          anchor,
          uid,
          peer,
          isCurrent: () => _isSessionCurrent(uid),
        );
  }

  Future<List<AttachmentUploadTask>> _resumableRows(
    String userId,
    String? anchor,
    bool explicitChat,
  ) async {
    return (await repo.listResumable(userId)).where((row) {
      if (anchor != null && row.anchorMsgId != anchor) return false;
      if (row.recoveryOrigin == null && !row.isLegacyChatIntent) {
        return true;
      }
      return explicitChat && anchor != null && isExplicitChatRecovery(row);
    }).toList();
  }

  Future<List<AttachmentUploadTask>> _selectedChatRows(
    String uid,
    String anchor,
    String conversationUk3,
  ) async {
    _requireSession(uid);
    final rows = await repo.findByAnchor(anchor, uid);
    _requireSession(uid);
    if (rows.isEmpty ||
        rows.any(
          (row) =>
              !isExplicitChatRecovery(row) ||
              (jsonDecode(row.businessIntent!) as Map)['conversation_uk3'] !=
                  conversationUk3,
        )) {
      throw StateError('chat upload source changed');
    }
    return rows;
  }

  Future<List<String>> resumeSelectedChatAttachment(
    String uid,
    String anchor,
    String conversationUk3,
  ) async {
    final group = await _selectedChatRows(uid, anchor, conversationUk3);
    return _withBusinessAttachments(
      uid,
      group.map((row) => row.id),
      () => resumeAll(uid, anchorMsgId: anchor, explicitChat: true),
    );
  }

  Future<RecoveredChatSendOutcome> submitSelectedChatAttachment(
    String uid,
    String anchor,
    String conversationUk3, {
    Future<bool> Function()? verifyGroupSend,
    void Function(String, String)? notifyRetry,
  }) async {
    final group = await _selectedChatRows(uid, anchor, conversationUk3);
    if (group.any((row) => row.stage != AttachmentUploadStage.confirmed)) {
      return RecoveredChatSendOutcome.blocked;
    }
    return _withBusinessAttachments(uid, group.map((row) => row.id), () async {
      if (group.first.scope == 'group' && verifyGroupSend == null) {
        return RecoveredChatSendOutcome.permissionDenied;
      }
      final outcome = await recoverBusinessOutbox(
        uid,
        anchorMsgId: anchor,
        explicitChat: true,
        verifyGroupSend: verifyGroupSend,
        notifyRetry: notifyRetry,
      );
      final current = await _selectedChatRows(uid, anchor, conversationUk3);
      final selectedIds = group.map((row) => row.id).toSet();
      if (current.length != selectedIds.length ||
          current.any((row) => !selectedIds.contains(row.id))) {
        return RecoveredChatSendOutcome.blocked;
      }
      if (current.every(
        (row) =>
            (jsonDecode(row.businessIntent!) as Map)['state'] == 'committed',
      )) {
        return RecoveredChatSendOutcome.committed;
      }
      return outcome;
    });
  }

  /// 会话恢复阶段对业务附件的历史暂存做一次幂等对账：
  /// - `confirmed`：无需源文件，保持可由用户重新发布；
  /// - `presigned/put_done` 且本地暂存缺失：以服务端状态为权威，CONFIRMED 时
  ///   收敛本地阶段，其余标记显式 cache-lost；
  /// - `pending` 且本地暂存缺失：标记显式 cache-lost，收件箱给出重选指引。
  ///
  /// 已显式标记 cache-lost、已确认、派发中或迁移中的行不重复处理。
  Future<void> reconcileBusinessRecovery(
    String uid, {
    Future<String?> Function(String objectKey)? statusFn,
  }) => _runOwned(uid, () async {
    final rows = await repo.listRecoveryRequired(uid);
    final seen = <String>{};
    for (final row in rows) {
      _requireSession(uid);
      if (!seen.add(row.id)) continue;
      final origin = AttachmentRecoveryOrigin.decode(row.recoveryOrigin);
      if (origin == null ||
          origin.surface == AttachmentRecoverySurface.directChat ||
          origin.surface == AttachmentRecoverySurface.groupChat ||
          row.stage == AttachmentUploadStage.abandoned ||
          row.stage == AttachmentUploadStage.confirmed ||
          row.lastError == attachmentRecoveryDraft ||
          row.lastError == attachmentCacheLostReason ||
          isAttachmentRecoveryDispatching(row.lastError) ||
          (row.lastError?.startsWith('legacy_migrating:') ?? false) ||
          (row.lastError?.startsWith('legacy_migrated:') ?? false)) {
        continue;
      }
      try {
        if (await _recoveryCachePresent(row)) continue;
        final reconciled = await _confirmFromServerIfNeeded(row, statusFn);
        if (reconciled.stage == AttachmentUploadStage.confirmed) {
          // 服务端已确认但尚未提交发布：保留草稿入口，用户可直接复用 objectKey。
          if (reconciled.lastError != attachmentRecoveryDraft &&
              !isAttachmentRecoveryDispatching(reconciled.lastError)) {
            await repo.setRecoveryReason(reconciled, attachmentRecoveryDraft);
          }
          continue;
        }
        await repo.setRecoveryReason(row, attachmentCacheLostReason);
      } on Object {
        _requireSession(uid);
        // 单行对账失败不阻塞其它任务的显式状态标记。
        debugPrint('[attachment_upload] business reconciliation row blocked');
      }
    }
  });

  /// Called only after the target page's explicit recovery action.
  Future<RecoveredBusinessAttachment> recoverBusinessAttachment({
    required String taskId,
    required String userId,
    required AttachmentRecoverySurface surface,
    required String? scopeRef,
    Future<Uint8List?> Function()? pickSource,
    AssetRecoveryBytesLoader? assetBytesLoader,
    Future<String?> Function(String objectKey)? statusFn,
    PresignFn? presignFn,
    PutFn? putFn,
    ConfirmFn? confirmFn,
  }) => _runOwned(userId, () async {
    final selected = await repo.find(taskId);
    _requireSession(userId);
    final origin = AttachmentRecoveryOrigin.decode(selected?.recoveryOrigin);
    if (selected == null ||
        origin?.surface != surface ||
        selected.userId != userId ||
        selected.scope != surface.scope ||
        selected.scopeRef != scopeRef ||
        (surface.scope == 'channel' &&
            (scopeRef == null || scopeRef.isEmpty)) ||
        !_validRecoveryMime(surface, selected.mime) ||
        selected.stage == AttachmentUploadStage.abandoned ||
        selected.lastError == attachmentRecoveryDispatching) {
      throw StateError('upload recovery source changed');
    }
    Future<String> finish(AttachmentUploadTask task, Uint8List? bytes) =>
        _finishRecovery(task, bytes, presignFn, putFn, confirmFn);
    // 已确认上传（服务端对象已落定、只差重新提交发布）可直接复用 objectKey，
    // 无需本地源文件；只有已处于派发中或已放弃的任务才拒绝重复恢复。
    bool alreadyRecovered(AttachmentUploadTask row) =>
        row.stage.isTerminal &&
        row.lastError != attachmentRecoveryDraft &&
        !(row.stage == AttachmentUploadStage.confirmed &&
            !isAttachmentRecoveryDispatching(row.lastError));
    if (origin!.videoPair == null) {
      if (alreadyRecovered(selected)) {
        throw StateError('upload already recovered');
      }
      return _withBusinessAttachments(userId, [selected.id], () async {
        final active = await _confirmFromServerIfNeeded(selected, statusFn);
        final bytes = await _verifiedRecoveryBytes(
          active,
          pickSource,
          assetBytesLoader,
        );
        return (
          task: active,
          origin: origin,
          objectKey: await finish(active, bytes),
          thumbnail: null,
          previewBytes: bytes,
        );
      });
    }
    final pair = await repo.recoveryGroup(selected);
    _requireSession(userId);
    final videos = pair.where((row) => row.mime.startsWith('video/')).toList();
    final thumbs = pair.where((row) => row.mime.startsWith('image/')).toList();
    if (pair.length != 2 ||
        videos.length != 1 ||
        thumbs.length != 1 ||
        pair.any(
          (row) =>
              row.stage == AttachmentUploadStage.abandoned ||
              row.lastError == attachmentRecoveryDispatching,
        ) ||
        pair.every(alreadyRecovered)) {
      throw StateError('upload recovery video pair unavailable');
    }
    final video = videos.single;
    final thumb = thumbs.single;
    return _withBusinessAttachments(userId, [thumb.id, video.id], () async {
      final activeVideo = await _confirmFromServerIfNeeded(video, statusFn);
      final activeThumb = await _confirmFromServerIfNeeded(thumb, statusFn);
      // Check all outstanding files before sending either part.
      final videoBytes = await _verifiedRecoveryBytes(activeVideo, null);
      final thumbBytes = await _verifiedRecoveryBytes(activeThumb, null);
      return (
        task: activeVideo,
        origin: origin,
        thumbnail: await finish(activeThumb, thumbBytes),
        objectKey: await finish(activeVideo, videoBytes),
        previewBytes: thumbBytes,
      );
    });
  });

  /// 本地暂存丢失时向服务端确认对象是否已 CONFIRMED；确认则推进本地阶段，
  /// 让后续恢复直接复用 objectKey，不再要求用户重新选文件。
  Future<AttachmentUploadTask> _confirmFromServerIfNeeded(
    AttachmentUploadTask task,
    Future<String?> Function(String objectKey)? statusFn,
  ) async {
    final key = task.objectKey;
    if ((task.stage != AttachmentUploadStage.presigned &&
            task.stage != AttachmentUploadStage.putDone) ||
        key == null ||
        key.isEmpty ||
        await _recoveryCachePresent(task)) {
      return task;
    }
    String? state;
    try {
      state = await (statusFn != null
          ? statusFn(key)
          : DirectAttachmentApi.strictStatus(
              objectKey: key,
              cancelToken: _cancel,
            ));
    } on Object {
      // 状态不可得时保留原状态，交由后续校验给出明确错误。
      return task;
    }
    _requireSession(task.userId);
    if (state != DirectAttachmentApi.stateConfirmed) return task;
    if (!await repo.confirmFromServer(task.id, task.userId, key)) {
      throw StateError('upload recovery task changed');
    }
    final updated = await repo.find(task.id);
    _requireSession(task.userId);
    return updated ?? task;
  }

  Future<bool> _recoveryCachePresent(AttachmentUploadTask task) async {
    if (_usesBrowserMaterials) {
      return (await _readRecoveryCache(task)) != null;
    }
    final path = task.uploadPath;
    if (path == null) return false;
    final bases = [
      (await _cacheFile(task)).path,
      (await _legacyCacheFile(task)).path,
    ];
    if (!bases.any((base) => _isUnderCacheBase(path, base))) return false;
    try {
      final file = File(path);
      return await file.exists() && await file.length() > 0;
    } on FileSystemException {
      return false;
    }
  }

  bool _validRecoveryMime(AttachmentRecoverySurface surface, String mime) =>
      switch (surface) {
        AttachmentRecoverySurface.channelCompose ||
        AttachmentRecoverySurface.channelEdit ||
        AttachmentRecoverySurface.profileAvatar ||
        AttachmentRecoverySurface.profileBackground => mime.startsWith(
          'image/',
        ),
        AttachmentRecoverySurface.momentCreate =>
          mime.startsWith('image/') || mime.startsWith('video/'),
        AttachmentRecoverySurface.channelPublish => mime.isNotEmpty,
        AttachmentRecoverySurface.directChat ||
        AttachmentRecoverySurface.groupChat => false,
      };

  Future<Uint8List?> _verifiedRecoveryBytes(
    AttachmentUploadTask task,
    Future<Uint8List?> Function()? pickSource, [
    AssetRecoveryBytesLoader? assetBytesLoader,
  ]) async {
    if (task.cipher != null ||
        task.plainSize <= 0 ||
        task.plainSize > AttachmentApi.maxUploadBytes) {
      throw StateError('unsupported upload recovery source');
    }
    final confirmed = task.stage == AttachmentUploadStage.confirmed;
    if (confirmed && !task.mime.startsWith('image/')) return null;
    bool matches(Uint8List? candidate) =>
        candidate != null &&
        candidate.length == task.plainSize &&
        sha256.convert(candidate).toString() == task.plainSha256;

    final cached = await _readRecoveryCache(task);
    _requireSession(task.userId);
    if (matches(cached)) return cached;
    if (confirmed) return null;
    final restored = await _restoreFromPersistedSource(task, assetBytesLoader);
    _requireSession(task.userId);
    if (restored != null) return restored;
    if (pickSource == null) {
      // 暂存缺失且无法重新选取（如视频对）：明确告知需要重新发起上传。
      throw BusinessRecoverySourceError.cacheLost;
    }
    final picked = await pickSource();
    _requireSession(task.userId);
    if (picked == null) throw BusinessRecoverySourceError.cancelled;
    if (!matches(picked)) {
      throw BusinessRecoverySourceError.mismatch;
    }
    return picked;
  }

  /// 缓存丢失时按持久化的源标识（sourcePath 或相册 assetId）复现原字节；
  /// 仅当字节大小与 plainSha256 均匹配时返回，否则返回 null 交由重选流程兜底。
  Future<Uint8List?> _restoreFromPersistedSource(
    AttachmentUploadTask task,
    AssetRecoveryBytesLoader? assetBytesLoader,
  ) async {
    final origin = AttachmentRecoveryOrigin.decode(task.recoveryOrigin);
    // 视频对的缩略图与压缩视频均为派生文件，不能按原资产标识复现。
    if (origin == null || origin.videoPair != null) return null;
    bool matches(Uint8List? candidate) =>
        candidate != null &&
        candidate.length == task.plainSize &&
        sha256.convert(candidate).toString() == task.plainSha256;

    final sourcePath = origin.sourcePath;
    if (sourcePath != null && sourcePath.isNotEmpty) {
      try {
        final file = File(sourcePath);
        // 大小已不符时跳过整文件读取，继续尝试相册来源。
        if (await file.length() == task.plainSize) {
          final bytes = await file.readAsBytes();
          _requireSession(task.userId);
          if (matches(bytes)) return bytes;
        }
      } on Object {
        // 原路径不可读时继续尝试相册来源。
      }
    }

    final assetId = origin.assetId;
    if (assetId != null && assetId.isNotEmpty) {
      final loader = assetBytesLoader ?? defaultAssetRecoveryBytes;
      for (final fromOrigin in const [true, false]) {
        Uint8List? bytes;
        try {
          bytes = await loader(assetId, origin: fromOrigin);
        } on Object {
          bytes = null;
        }
        _requireSession(task.userId);
        if (matches(bytes)) return bytes;
      }
    }
    return null;
  }

  Future<Uint8List?> _readRecoveryCache(AttachmentUploadTask task) async {
    if (_usesBrowserMaterials) {
      try {
        final material = await _browserStore.read(
          task,
          _browserOwner(task.userId),
          () => _browserCurrent(task.userId),
        );
        return material.bytes;
      } on BrowserMaterialException {
        return null;
      }
    }
    try {
      final path = task.uploadPath;
      if (path == null) return null;
      final bases = [
        (await _cacheFile(task)).path,
        (await _legacyCacheFile(task)).path,
      ];
      if (!bases.any((base) => _isUnderCacheBase(path, base))) {
        return null;
      }
      final file = File(path);
      if (await file.length() != task.plainSize) return null;
      return await file.readAsBytes();
    } on FileSystemException {
      return null;
    }
  }

  Future<String> _finishRecovery(
    AttachmentUploadTask task,
    Uint8List? bytes,
    PresignFn? presignFn,
    PutFn? putFn,
    ConfirmFn? confirmFn,
  ) async {
    final current = await repo.find(task.id);
    _requireSession(task.userId);
    if (current == null ||
        current.userId != task.userId ||
        current.recoveryOrigin != task.recoveryOrigin ||
        current.stage != task.stage ||
        current.objectKey != task.objectKey ||
        current.plainSha256 != task.plainSha256) {
      throw StateError('upload recovery task changed');
    }
    if (current.lastError != attachmentRecoveryDraft &&
        !await repo.setRecoveryReason(task, attachmentRecoveryDraft)) {
      throw StateError('upload recovery task changed before checkpoint');
    }
    _requireSession(task.userId);
    if (current.stage == AttachmentUploadStage.confirmed) {
      final key = current.objectKey;
      if (key != null && key.isNotEmpty) return key;
      throw StateError('confirmed upload is missing its key');
    }
    if (bytes == null) {
      throw StateError('upload recovery requires verified source');
    }
    try {
      return await resume(
        task,
        bytes,
        fileName: current.fileName,
        mime: current.mime,
        scope: current.scope,
        scopeRef: current.scopeRef,
        presignFn: presignFn,
        putFn: putFn,
        confirmFn: confirmFn,
      );
    } on DirectAttemptBudgetExhausted {
      _requireSession(task.userId);
      await repo.abandon(
        task.id,
        task.userId,
        'upload session rejected; new task required',
      );
      throw UploadSessionRejected('direct attempt budget exhausted');
    } on UploadSessionRejected {
      _requireSession(task.userId);
      await repo.abandon(
        task.id,
        task.userId,
        'upload session rejected; new task required',
      );
      rethrow;
    }
  }
}

typedef RecoveredBusinessAttachment = ({
  AttachmentUploadTask task,
  AttachmentRecoveryOrigin origin,
  String objectKey,
  String? thumbnail,
  Uint8List? previewBytes,
});
