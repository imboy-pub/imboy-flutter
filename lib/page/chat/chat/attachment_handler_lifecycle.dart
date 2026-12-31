part of 'attachment_handler.dart';

extension _ChatAttachmentLifecycle on ChatAttachmentHandler {
  /// Recovery uses the original conversation, template and sending callback.
  Future<void> _recoverPendingMessages({BuildContext? context}) async {
    final actor = UserRepoLocal.to;
    final uid = actor.currentUid;
    final generation = ownerGeneration ?? actor.sessionGeneration;
    if (!actor.isCurrentSession(generation)) return;
    await ResumableAttachmentUploader.recoverCurrentSession();
    if (!actor.isCurrentSession(generation)) return;
    final uploader = ResumableAttachmentUploader();

    if (context != null &&
        context.mounted &&
        _offerSelectedChatUpload(context, generation)) {
      return;
    }

    // Show failures from other surfaces as a list with an explicit destination.
    // The current conversation keeps its existing task-specific recovery dialog below.
    if (context != null && context.mounted) {
      List<AttachmentUploadTask> recoveryRows;
      try {
        recoveryRows = await uploader.repo.listRecoveryRequired(uid);
      } on Object {
        recoveryRows = const [];
      }
      if (!actor.isCurrentSession(generation) || !context.mounted) return;
      final otherSurfaces = recoveryRows.where((row) {
        if (isExplicitChatRecovery(row)) return true;
        final raw = row.businessIntent;
        if (raw == null) return true;
        try {
          final intent = jsonDecode(raw) as Map<String, dynamic>;
          return intent['peer_id']?.toString() != peerId ||
              intent['chat_type']?.toString().toLowerCase() !=
                  type.toLowerCase();
        } on Object {
          return true;
        }
      }).toList();
      if (otherSurfaces.isNotEmpty) {
        final navigated = await showLegacyUploadRecoveryInbox(
          context,
          otherSurfaces,
          isCurrent: () => actor.isCurrentSession(generation),
        );
        if (navigated ||
            !context.mounted ||
            !actor.isCurrentSession(generation)) {
          return;
        }
      }
    }

    final seen = <String>{};
    for (final row in await uploader.repo.listBusinessPending(uid)) {
      if (!actor.isCurrentSession(generation)) return;
      if (isExplicitChatRecovery(row) ||
          row.anchorMsgId == null ||
          !seen.add(row.anchorMsgId!)) {
        continue;
      }
      final intent = jsonDecode(row.businessIntent!) as Map<String, dynamic>;
      if (intent['peer_id'] != peerId ||
          intent['chat_type'] != type.toLowerCase()) {
        continue;
      }
      if (intent['state'] == 'committed' || intent['state'] == 'outbox_ready') {
        continue;
      }
      final group = await uploader.repo.findByAnchor(row.anchorMsgId!, uid);
      if (group.any((r) => r.stage != AttachmentUploadStage.confirmed)) {
        final actionable = group
            .where(
              (r) => {
                'legacy_reselect',
                'legacy_outbox_check',
                attachmentCacheLostReason,
                'cipher material lost; new task and key required',
              }.contains(r.lastError),
            )
            .toList();
        if (context != null && context.mounted && actionable.isNotEmpty) {
          final task = actionable.first;
          final outboxMayExist = await uploader.repo.legacyOutboxMayExist(task);
          if (!context.mounted || !actor.isCurrentSession(generation)) return;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!context.mounted || !actor.isCurrentSession(generation)) return;
            unawaited(
              showLegacyUploadRecovery(
                context,
                task,
                outboxMayExist: outboxMayExist,
                selectAndSend: () async {
                  if (!actor.isCurrentSession(generation) ||
                      await uploader.repo.legacyOutboxMayExist(task)) {
                    throw const LegacyOutboxConflict();
                  }
                  if (!context.mounted) return;
                  await handleFileSelection(
                    context,
                    legacyTask: task,
                    legacySessionCurrent: () =>
                        actor.isCurrentSession(generation),
                  );
                },
              ),
            );
          });
          return;
        }
        AppLoading.showError('附件恢复未完成，原上传记录已保留；请保留原文件，联网后重新打开会话恢复');
        continue;
      }
      if (intent['state'] != 'uploading' ||
          intent['message_template'] == null) {
        AppLoading.showError('附件消息提交结果未知，已保留原消息，请联网后重新打开会话核对；不会重复发送');
        continue;
      }
      if (intent['state'] == 'uploading') {
        AppLoading.showError('附件消息暂未进入发送队列，上传记录已保留；请联网后重试恢复');
      }
    }
  }

  Future<void> _runOwned(
    Future<void> Function(void Function() check) work,
  ) async {
    final actor = UserRepoLocal.to;
    final generation = ownerGeneration ?? actor.sessionGeneration;
    final uid = currentUserOverride?.id ?? actor.currentUid;
    if (uid.isEmpty) return;
    final owner = AccountLocalTaskOwner.capture(uid: uid);
    try {
      await AccountLocalTaskRegistry.instance.run<void>(
        owner,
        operation: (task) async {
          void check() {
            task.throwIfCancelled();
            requireCurrent?.call();
            if (!actor.isCurrentSession(generation) ||
                (currentUserOverride == null &&
                    (actor.isAuthTransitioning || actor.currentUid != uid)) ||
                (currentEnv.isEmpty ? 'pro' : currentEnv) !=
                    owner.environment ||
                Env().apiBaseUrl != owner.endpoint) {
              throw const AccountLocalTaskCancelledException();
            }
          }

          check();
          await work(check);
          check();
        },
      );
    } on AccountLocalTaskCancelledException {
      // The old account no longer owns this preparation or its callback.
    }
  }

  /// 安全拦截：如果用户被禁言，直接拦截消息创建与发送，并弹出 EasyLoading 提示 (C13)
  Future<bool> _sendMessage(Message message) async {
    final ready = await _sendCurrentMessage(message);
    requireCurrent?.call();
    onUploadResult?.call(ready, null);
    return ready;
  }

  Future<bool> _sendCurrentMessage(Message message) async {
    requireCurrent?.call();
    if (isMutedCheck != null && isMutedCheck!()) {
      AppLoading.showError(t.chat.youAreMuted);
      return false;
    }
    if (currentUserOverride == null && (type == 'C2C' || type == 'C2G')) {
      final actor = UserRepoLocal.to;
      final generation = actor.sessionGeneration;
      final uid = actor.currentUid;
      if (message.authorId != uid ||
          actor.isAuthTransitioning ||
          (ownerGeneration != null &&
              !actor.isCurrentSession(ownerGeneration!))) {
        return false;
      }
      _registerOutgoingAttachmentOpenSpec(message);
      final repo = MessageRepo(tableName: MessageRepo.getTableName(type));
      final existing = await repo.find(message.id);
      final tasks = await AttachmentUploadTaskRepo().findByAnchor(
        message.id,
        uid,
      );
      final uncertain = tasks.any(
        (row) =>
            row.businessIntent != null &&
            (jsonDecode(row.businessIntent!) as Map)['state'] != 'uploading',
      );
      final ready =
          tasks.isNotEmpty &&
          tasks.every(
            (row) =>
                (jsonDecode(row.businessIntent!) as Map)['state'] ==
                'outbox_ready',
          );
      if (ready) return _presentPersisted(message, uid, generation);
      if (existing != null || uncertain) {
        final committed = await MsgApi().isCommitted(
          chatType: type.toLowerCase(),
          peerId: peerId,
          messageId: message.id,
        );
        if (!actor.isCurrentSession(generation) ||
            actor.currentUid != uid ||
            !committed) {
          return false;
        }
        return _presentPersisted(message, uid, generation);
      }
      if (tasks.isNotEmpty) {
        final uploader = _uploader(requireSendPermission: true);
        // Publish the persisted echo before the first write can advance its
        // state. Background recovery and existing reservations keep their timer.
        var scheduled = false;
        await uploader.recoverBusinessOutbox(
          uid,
          anchorMsgId: message.id,
          explicitChat: true,
          notifyRetry: (id, chatType) {
            scheduled = id == message.id && chatType.toUpperCase() == type;
          },
        );
        final refreshed = await uploader.repo.findByAnchor(message.id, uid);
        final ready =
            actor.isCurrentSession(generation) &&
            refreshed.isNotEmpty &&
            refreshed.every(
              (r) =>
                  (jsonDecode(r.businessIntent!) as Map)['state'] ==
                  'outbox_ready',
            );
        if (!ready || !scheduled || actor.currentUid != uid) return false;
        try {
          return await _presentPersisted(message, uid, generation);
        } finally {
          if (actor.currentUid == uid && actor.isCurrentSession(generation)) {
            requireCurrent?.call();
            await MessageRetry.instance.dispatchQueuedAttachment(
              message.id,
              type,
            );
          }
        }
      }
    }
    if (currentUserOverride != null || (type != 'C2C' && type != 'C2G')) {
      _registerOutgoingAttachmentOpenSpec(message);
    }
    return await onMessageCreated(message);
  }

  void _registerOutgoingAttachmentOpenSpec(Message message) {
    final metadata = message.metadata;
    if (metadata == null || metadata.isEmpty) return;
    // Direct upload callbacks construct UI messages without passing through the
    // mapper. Register before that first render; durable outbox/history reads
    // restore their own descriptors through MessageModel.toTypeMessage().
    AttachmentOpenRegistry.registerFromMessage(
      payload: metadata,
      messageId: message.id,
      chatType: type,
      fromUid: message.authorId,
      toUid: peerId,
    );
  }

  Future<bool> _presentPersisted(
    Message message,
    String uid,
    int generation,
  ) async {
    final present = onMessagePersisted;
    if (present == null) return true;
    return const ChatNetworkService().presentAttachmentOutbox(
      type: type,
      peerId: peerId,
      conversationUk3: conversationUk3,
      messageId: message.id,
      isCurrent: () {
        requireCurrent?.call();
        return UserRepoLocal.to.currentUid == uid &&
            UserRepoLocal.to.isCurrentSession(generation) &&
            (ownerGeneration == null || ownerGeneration == generation);
      },
      present: (canonical) async {
        requireCurrent?.call();
        return present(canonical);
      },
    );
  }
}
