part of 'attachment_handler.dart';

extension _ChatUploadRecovery on ChatAttachmentHandler {
  bool _offerSelectedChatUpload(BuildContext context, int generation) {
    if (!{'C2C', 'C2G'}.contains(type) || GoRouter.maybeOf(context) == null) {
      return false;
    }
    final taskId = GoRouterState.of(context)
        .uri
        .queryParameters['upload_recovery_task'];
    final route = ModalRoute.of(context);
    if (taskId == null || taskId.isEmpty || route == null) return false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      unawaited(_recoverSelectedChatUpload(context, taskId, generation, route));
    });
    return true;
  }

  Future<void> _recoverSelectedChatUpload(
    BuildContext context,
    String taskId,
    int generation,
    ModalRoute<dynamic> route,
  ) async {
    final actor = UserRepoLocal.to;
    final uid = actor.currentUid;
    final owner = AccountLocalTaskOwner.capture(uid: uid);
    bool isCurrent() =>
        context.mounted &&
        route.isCurrent &&
        !actor.isAuthTransitioning &&
        uid == actor.currentUid &&
        owner == AccountLocalTaskOwner.capture(uid: uid) &&
        actor.isCurrentSession(generation);
    if (!context.mounted || !isCurrent()) return;
    final labels = context.t.common;
    final membership = type == 'C2G'
        ? GroupUploadRecoveryMembership(peerId, uid)
        : null;
    void checkTarget() {
      if (!isCurrent()) throw StateError('chat recovery target changed');
      membership?.requireCurrent();
    }

    final uploader = _uploader(checkTarget: checkTarget);
    final repo = uploader.repo;
    try {
      final task = await repo.find(taskId);
      final anchor = task?.anchorMsgId;
      if (!isCurrent() ||
          task == null ||
          anchor == null ||
          !_matchesChatUpload(task, uid, anchor)) {
        return;
      }
      final selected = await repo.findByAnchor(anchor, uid);
      if (!context.mounted ||
          !isCurrent() ||
          selected.isEmpty ||
          selected.any((row) => !_matchesChatUpload(row, uid, anchor))) {
        return;
      }
      if (selected.any((row) => row.stage != AttachmentUploadStage.confirmed)) {
        if (!await confirmChatAttachmentAction(
              context,
              labels.attachmentRecoveryContinue,
              task.fileName,
            ) ||
            !isCurrent()) {
          return;
        }
        await uploader.resumeSelectedChatAttachment(
          uid,
          anchor,
          conversationUk3,
        );
      }
      final group = await repo.findByAnchor(anchor, uid);
      if (!context.mounted || !isCurrent()) return;
      if (group.isEmpty ||
          group.any(
            (row) =>
                row.stage != AttachmentUploadStage.confirmed ||
                !_matchesChatUpload(row, uid, anchor),
          )) {
        AppLoading.showError(labels.attachmentRecoveryUnavailable);
        return;
      }
      if (!await _canSubmitRecoveredUpload()) {
        if (!context.mounted || !isCurrent()) return;
        AppLoading.showError(context.t.chat.youAreMuted);
        return;
      }
      if (!context.mounted || !isCurrent()) return;
      checkTarget();
      if (await confirmChatAttachmentAction(
            context,
            labels.buttonSend,
            task.fileName,
          ) &&
          isCurrent()) {
        final sent = await submitRecoveredUpload(
          anchor,
          checkTarget: checkTarget,
        );
        if (!sent.canPresent && isCurrent()) {
          AppLoading.showError(labels.attachmentRecoveryUnavailable);
        }
      }
    } on Object {
      if (isCurrent()) {
        AppLoading.showError(labels.attachmentRecoveryUnavailable);
      }
    } finally {
      await membership?.dispose();
    }
  }

  bool _matchesChatUpload(AttachmentUploadTask row, String uid, String anchor) {
    if (!isExplicitChatRecovery(row) ||
        row.userId != uid ||
        row.anchorMsgId != anchor ||
        row.scope != _uploadScope.scope ||
        row.scopeRef != _uploadScope.scopeRef ||
        row.businessIntent == null) {
      return false;
    }
    final intent = jsonDecode(row.businessIntent!) as Map;
    return intent['author_id'] == uid &&
        intent['message_id'] == anchor &&
        intent['peer_id'].toString() == peerId &&
        intent['chat_type'] == type.toLowerCase() &&
        intent['conversation_uk3'] == conversationUk3 &&
        (intent['state'] == 'uploading' ||
            (row.isLegacyChatIntent &&
                {
                  'outbox_ready',
                  'dispatch_reserved_v2',
                }.contains(intent['state']) &&
                intent[AttachmentUploadTask.legacyDirectSendApproval] != true));
  }
}

extension ChatAttachmentRecovery on ChatAttachmentHandler {
  Future<bool> _canSubmitRecoveredUpload() async {
    if (!_canSendRecoveredUpload) return false;
    final check = checkRecoveredGroupSend;
    if (type != 'C2G' || check == null) return true;
    return await check() && _canSendRecoveredUpload;
  }

  /// Resume the original upload without creating or dispatching a message.
  Future<bool> resumeUploadForReview(String anchor) async {
    requireCurrent?.call();
    final uid = UserRepoLocal.to.currentUid;
    final uploader = _uploader();
    await uploader.resumeSelectedChatAttachment(uid, anchor, conversationUk3);
    requireCurrent?.call();
    final rows = await uploader.repo.findByAnchor(anchor, uid);
    requireCurrent?.call();
    return rows.isNotEmpty &&
        rows.every((row) => row.stage == AttachmentUploadStage.confirmed);
  }

  /// Called after the user has accepted sending the recovered message.
  Future<RecoveredChatSendOutcome> submitRecoveredUpload(
    String anchor, {
    void Function()? checkTarget,
  }) async {
    requireCurrent?.call();
    checkTarget?.call();
    if (!await _canSubmitRecoveredUpload()) {
      return RecoveredChatSendOutcome.permissionDenied;
    }
    final uid = UserRepoLocal.to.currentUid;
    final uploader = _uploader(
      checkTarget: checkTarget,
      requireSendPermission: true,
    );
    void requireSendCurrent() {
      requireCurrent?.call();
      checkTarget?.call();
      if (!_canSendRecoveredUpload) {
        throw StateError('chat attachment send permission changed');
      }
    }

    return uploader.submitSelectedChatAttachment(
      uid,
      anchor,
      conversationUk3,
      verifyGroupSend: type == 'C2G'
          ? () => GroupApi().canSendRecoveredAttachment(
              gid: peerId,
              uid: uid,
              requireCurrent: requireSendCurrent,
            )
          : null,
    );
  }
}

/// Once revoked, even a later rejoin requires a fresh recovery confirmation.
class GroupUploadRecoveryMembership {
  GroupUploadRecoveryMembership(String groupId, String userId) {
    _updates = AppEventBus.on<GroupMemberUpdateEvent>().listen((event) {
      if (event.groupId == groupId &&
          (event.changeType == 'dissolve' ||
              (event.userId == userId &&
                  {'leave', 'kick'}.contains(event.changeType)))) {
        _revoked = true;
      }
    });
  }

  late final StreamSubscription<GroupMemberUpdateEvent> _updates;
  bool _revoked = false;

  void requireCurrent() {
    if (_revoked) throw StateError('group upload membership revoked');
  }

  Future<void> dispose() => _updates.cancel();
}
