part of 'attachment_handler.dart';

extension _DirectChatUploadRecovery on ChatAttachmentHandler {
  bool _offerSelectedDirectUpload(BuildContext context, int generation) {
    if (type != 'C2C' || GoRouter.maybeOf(context) == null) return false;
    final taskId = GoRouterState.of(context)
        .uri
        .queryParameters['upload_recovery_task'];
    final route = ModalRoute.of(context);
    if (taskId == null || taskId.isEmpty || route == null) return false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) return;
      unawaited(
        _recoverSelectedDirectUpload(context, taskId, generation, route),
      );
    });
    return true;
  }

  Future<void> _recoverSelectedDirectUpload(
    BuildContext context,
    String taskId,
    int generation,
    ModalRoute<dynamic> route,
  ) async {
    final actor = UserRepoLocal.to;
    final uid = actor.currentUid;
    bool isCurrent() =>
        context.mounted &&
        route.isCurrent &&
        !actor.isAuthTransitioning &&
        uid == actor.currentUid &&
        actor.isCurrentSession(generation);
    if (!context.mounted || !isCurrent()) return;
    final labels = context.t.common;
    final uploader = ResumableAttachmentUploader(
      requireCurrent: () {
        if (!isCurrent()) throw StateError('chat recovery target changed');
      },
    );
    final repo = uploader.repo;
    try {
      final task = await repo.find(taskId);
      final anchor = task?.anchorMsgId;
      if (!isCurrent() ||
          task == null ||
          anchor == null ||
          !_matchesDirectUpload(task, uid, anchor)) {
        return;
      }
      final selected = await repo.findByAnchor(anchor, uid);
      if (!context.mounted ||
          !isCurrent() ||
          selected.isEmpty ||
          selected.any((row) => !_matchesDirectUpload(row, uid, anchor))) {
        return;
      }
      if (task.stage != AttachmentUploadStage.confirmed) {
        if (!await _confirmAttachmentAction(
              context,
              labels.attachmentRecoveryContinue,
              task.fileName,
            ) ||
            !isCurrent()) {
          return;
        }
        await uploader.resumeSelectedDirectChat(uid, anchor);
      }
      final group = await repo.findByAnchor(anchor, uid);
      if (!context.mounted || !isCurrent()) return;
      if (group.isEmpty ||
          group.any(
            (row) =>
                row.stage != AttachmentUploadStage.confirmed ||
                !_matchesDirectUpload(row, uid, anchor),
          )) {
        AppLoading.showError(labels.attachmentRecoveryUnavailable);
        return;
      }
      if (await _confirmAttachmentAction(
            context,
            labels.buttonSend,
            task.fileName,
          ) &&
          isCurrent()) {
        final sent = await uploader.submitSelectedDirectChat(uid, anchor);
        if (!sent && isCurrent()) {
          AppLoading.showError(labels.attachmentRecoveryUnavailable);
        }
      }
    } on Object {
      if (isCurrent()) {
        AppLoading.showError(labels.attachmentRecoveryUnavailable);
      }
    }
  }

  bool _matchesDirectUpload(
    AttachmentUploadTask row,
    String uid,
    String anchor,
  ) {
    if (!isDirectChatRecovery(row) ||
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
        intent['chat_type'] == 'c2c' &&
        intent['conversation_uk3'] == conversationUk3 &&
        (intent['state'] == 'uploading' ||
            (row.hasVerifiedLegacyDirectChatIdentity &&
                {
                  'outbox_ready',
                  'dispatch_reserved_v2',
                }.contains(intent['state']) &&
                intent[AttachmentUploadTask.legacyDirectSendApproval] != true));
  }

  Future<bool> _confirmAttachmentAction(
    BuildContext context,
    String label,
    String name,
  ) async =>
      await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(label),
          content: Text(name),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(context.t.common.buttonCancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(label),
            ),
          ],
        ),
      ) ??
      false;
}
