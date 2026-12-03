part of 'resumable_attachment_uploader.dart';

String? chatRecoveryOrigin(String scope, Map<String, dynamic>? intent) =>
    scope == 'c2c' && intent?['requires_recovery_confirmation'] == true
    ? const AttachmentRecoveryOrigin(AttachmentRecoverySurface.directChat)
          .encode()
    : null;

bool isDirectChatRecovery(AttachmentUploadTask row) =>
    row.hasVerifiedLegacyDirectChatIdentity ||
    AttachmentRecoveryOrigin.decode(row.recoveryOrigin)?.surface ==
        AttachmentRecoverySurface.directChat;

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

extension BusinessAttachmentRecovery on ResumableAttachmentUploader {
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

  Future<void> _reconcileLegacyDirectReservation(
    AttachmentUploadTask task,
    Map<String, dynamic> intent,
    String uid,
    MsgApi? api,
  ) async {
    if (!task.hasVerifiedLegacyDirectChatIdentity ||
        intent[AttachmentUploadTask.legacyDirectSendApproval] == true) {
      return;
    }
    final anchor = task.anchorMsgId!;
    final committed = await (api ?? MsgApi()).isCommitted(
      chatType: 'c2c',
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

  Future<bool> _allowLegacyDirectDispatch(
    AttachmentUploadTask task,
    Map<String, dynamic> intent,
    String uid,
    bool explicitDirectChat,
    MsgApi? resultApi,
  ) async {
    if (!task.isLegacyDirectChatIntent) return true;
    if (!task.hasVerifiedLegacyDirectChatIdentity) return false;
    if (intent[AttachmentUploadTask.legacyDirectSendApproval] == true) {
      return true;
    }
    if (!explicitDirectChat) return false;
    if (intent['state'] == 'uploading') {
      return !await repo.legacyOutboxMayExist(task);
    }
    if (!_isPreDispatchIntent(intent)) return false;
    final anchor = task.anchorMsgId!;
    final peer = intent['peer_id'] as String;
    final result = await (resultApi ?? MsgApi()).legacyDirectDispatchResult(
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
        await repo.authorizeLegacyDirectOutbox(
          anchor,
          uid,
          peer,
          isCurrent: () => _isSessionCurrent(uid),
        );
  }

  Future<List<AttachmentUploadTask>> _resumableRows(
    String userId,
    String? anchor,
    bool explicitDirectChat,
  ) async {
    return (await repo.listResumable(userId)).where((row) {
      if (anchor != null && row.anchorMsgId != anchor) return false;
      if (row.recoveryOrigin == null && !row.isLegacyDirectChatIntent) {
        return true;
      }
      return explicitDirectChat && anchor != null && isDirectChatRecovery(row);
    }).toList();
  }

  Future<List<String>> resumeSelectedDirectChat(
    String uid,
    String anchor,
  ) async {
    _requireSession(uid);
    final group = await repo.findByAnchor(anchor, uid);
    _requireSession(uid);
    if (group.isEmpty || group.any((row) => !isDirectChatRecovery(row))) {
      throw StateError('direct chat upload source changed');
    }
    return _withBusinessAttachments(
      uid,
      group.map((row) => row.id),
      () => resumeAll(uid, anchorMsgId: anchor, explicitDirectChat: true),
    );
  }

  Future<bool> submitSelectedDirectChat(String uid, String anchor) async {
    _requireSession(uid);
    final group = await repo.findByAnchor(anchor, uid);
    _requireSession(uid);
    if (group.isEmpty ||
        group.any(
          (row) =>
              !isDirectChatRecovery(row) ||
              row.stage != AttachmentUploadStage.confirmed,
        )) {
      return false;
    }
    return _withBusinessAttachments(uid, group.map((row) => row.id), () async {
      await recoverBusinessOutbox(
        uid,
        anchorMsgId: anchor,
        explicitDirectChat: true,
      );
      final current = await repo.findByAnchor(anchor, uid);
      _requireSession(uid);
      return current.length == group.length &&
          current.every((row) {
            final intent = jsonDecode(row.businessIntent!) as Map;
            if (intent['state'] == 'committed') return true;
            return {
                  'outbox_ready',
                  'dispatch_reserved_v2',
                }.contains(intent['state']) &&
                (!row.isLegacyDirectChatIntent ||
                    intent[AttachmentUploadTask.legacyDirectSendApproval] ==
                        true);
          });
    });
  }

  /// Called only after the target page's explicit recovery action.
  Future<RecoveredBusinessAttachment> recoverBusinessAttachment({
    required String taskId,
    required String userId,
    required AttachmentRecoverySurface surface,
    required String? scopeRef,
    Future<Uint8List?> Function()? pickSource,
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
    if (origin!.videoPair == null) {
      if (selected.stage.isTerminal &&
          selected.lastError != attachmentRecoveryDraft) {
        throw StateError('upload already recovered');
      }
      return _withBusinessAttachments(userId, [selected.id], () async {
        final bytes = await _verifiedRecoveryBytes(selected, pickSource);
        return (
          task: selected,
          origin: origin,
          objectKey: await finish(selected, bytes),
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
        pair.every(
          (row) =>
              row.stage.isTerminal && row.lastError != attachmentRecoveryDraft,
        )) {
      throw StateError('upload recovery video pair unavailable');
    }
    final video = videos.single;
    final thumb = thumbs.single;
    return _withBusinessAttachments(userId, [thumb.id, video.id], () async {
      // Check all outstanding files before sending either part.
      final videoBytes = await _verifiedRecoveryBytes(video, null);
      final thumbBytes = await _verifiedRecoveryBytes(thumb, null);
      return (
        task: video,
        origin: origin,
        thumbnail: await finish(thumb, thumbBytes),
        objectKey: await finish(video, videoBytes),
        previewBytes: thumbBytes,
      );
    });
  });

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
        AttachmentRecoverySurface.directChat => false,
      };

  Future<Uint8List?> _verifiedRecoveryBytes(
    AttachmentUploadTask task,
    Future<Uint8List?> Function()? pickSource,
  ) async {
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
    final picked = await pickSource?.call();
    _requireSession(task.userId);
    if (!matches(picked)) {
      throw StateError('upload recovery file does not match');
    }
    return picked;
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
      final base = (await _cacheFile(task)).path;
      final path = task.uploadPath;
      if (path == null ||
          (path != '$base.source' &&
              path != base &&
              !path.startsWith('$base.material-'))) {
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
