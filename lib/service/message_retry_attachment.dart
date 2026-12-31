part of 'message_retry.dart';

/// 附件出站重试闸门
extension MessageRetryAttachmentGate on MessageRetry {
  // A missing server result is not proof that an attachment message was unsent.
  bool _isAttachmentMessage(MessageModel message) => {
    'file',
    'image',
    'image_multi',
    'video',
    'audio',
    'voice',
    'location',
    'custom',
  }.contains(message.msgType);

  Future<bool> _claimAttachmentDispatch(
    MessageModel message,
    bool Function() isCurrent,
  ) => AttachmentUploadTaskRepo().claimOutboxDispatch(
    message.id,
    UserRepoLocal.to.currentUid,
    isCurrent: isCurrent,
  );

  // Only null permits a new dispatch. Reconciliation never resends.
  Future<ManualRetryResult?> _attachmentRetryResult(
    MessageModel message,
    bool Function() sessionValid, {
    MsgApi? api,
  }) async {
    if (!_isAttachmentMessage(message)) return null;
    final actor = UserRepoLocal.to;
    final uid = actor.currentUid;
    final uploads = AttachmentUploadTaskRepo();
    final rows = await uploads.findByAnchor(message.id, uid);
    if (!sessionValid()) return ManualRetryResult.failed;
    // V5 日志行的 business_intent 可为 NULL（纯上传 journal，如转发的明文
    // 附件重上传）——不属于 outbox 协议，与「无 V5 上传任务」同判，不阻断
    // 派发，也不走 isCommitted 复原（复原只对受协议管理的行有意义）。
    final managed = rows.where((row) => row.businessIntent != null).toList();
    if (managed.isEmpty) {
      return null; // Historical/plain-journal attachments have no V5 intent.
    }
    if (managed.every(
      (row) =>
          row.stage == AttachmentUploadStage.confirmed &&
          {
            'outbox_ready',
            'dispatch_reserved_v2',
          }.contains((jsonDecode(row.businessIntent!) as Map)['state']),
    )) {
      return null;
    }
    final committed = await (api ?? MsgApi()).isCommitted(
      chatType: _normalizeMessageType(message.type ?? '').toLowerCase(),
      peerId: message.toId.toString(),
      messageId: message.id,
    );
    if (!sessionValid() || actor.currentUid != uid) {
      return ManualRetryResult.failed;
    }
    final chatType = _normalizeMessageType(message.type ?? '').toLowerCase();
    Future<ManualRetryResult> reconcile() async {
      if (!sessionValid() || actor.currentUid != uid) {
        return ManualRetryResult.failed;
      }
      final changed = committed
          ? await uploads.reconcileOutboxCommitted(
              message.id,
              uid,
              isCurrent: sessionValid,
            )
          : await uploads.markOutboxUnknown(
              message.id,
              uid,
              chatType,
              isCurrent: sessionValid,
            );
      if (!sessionValid()) return ManualRetryResult.failed;

      final messages = getMessageRepo(message.type ?? '');
      if (!sessionValid()) return ManualRetryResult.failed;
      final updated = await messages.find(message.id);
      if (updated == null ||
          !sessionValid() ||
          actor.currentUid != uid ||
          updated.status == IMBoyMessageStatus.peerRevoked ||
          updated.status == IMBoyMessageStatus.myRevoked) {
        return ManualRetryResult.failed;
      }
      final confirmed =
          updated.status == IMBoyMessageStatus.sent ||
          updated.status == IMBoyMessageStatus.delivered ||
          updated.status == IMBoyMessageStatus.seen;
      if (changed) {
        try {
          if (committed) {
            ServerAckReceipts.announceVerified(
              message: updated,
              ownerUid: uid,
              generation: actor.sessionGeneration,
              isCurrent: sessionValid,
            );
          }
          final display = await updated.toTypeMessage();
          if (!sessionValid()) return ManualRetryResult.failed;
          AppEventBus.fireData([display], 'List<Message>');
        } catch (error) {
          iPrint('[RETRY] UI refresh failed: ${error.runtimeType}');
        }
      }
      if (!sessionValid()) return ManualRetryResult.failed;
      return confirmed || (changed && committed)
          ? ManualRetryResult.confirmed
          : ManualRetryResult.unconfirmed;
    }

    return chatType == 'c2g'
        ? C2gSendGate.run(uid, message.id, reconcile)
        : reconcile();
  }
}
