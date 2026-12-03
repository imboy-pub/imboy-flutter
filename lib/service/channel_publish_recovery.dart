part of 'channel_service.dart';

extension _ChannelPublishRecovery on ChannelService {
  Future<ChannelMessageModel?> _publishMessage({
    required String channelId,
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    String? requestId,
    bool Function()? isTargetCurrent,
    ReserveAttachmentRecoveryDispatch? reserve,
  }) async {
    final user = UserRepoLocal.to;
    if (user.isAuthTransitioning) return null;
    final session = user.sessionGeneration;
    bool isCurrentSession() =>
        user.isCurrentSession(session) &&
        !user.isAuthTransitioning &&
        (sessionValidForTest?.call() ?? true);
    final effectiveRequestId =
        requestId ?? ChannelService._issuePublishRequestId();
    final db = bindPublishDatabase ? await SqliteService.to.db : null;
    if ((bindPublishDatabase && db == null) || !isCurrentSession()) return null;
    SettleAttachmentRecoveryDispatch? settle;
    if (reserve != null && isTargetCurrent != null) {
      bool canSend() => isCurrentSession() && isTargetCurrent();
      if (!canSend()) return null;
      settle = await reserve(canSend, effectiveRequestId);
      if (!canSend()) {
        await settle(submitted: false);
        return null;
      }
    }
    if (db != null) {
      return _publishBound(
        db: db,
        isCurrent: isCurrentSession,
        requestId: effectiveRequestId,
        channelId: channelId,
        content: content,
        msgType: msgType,
        payload: payload,
        settle: settle,
      );
    }
    try {
      final message = await api.publishMessage(
        channelId: channelId,
        content: content,
        msgType: msgType,
        payload: payload,
        requestId: effectiveRequestId,
      );
      if (message != null) await _settleRecoveredMessage(settle);
      if (!isCurrentSession()) return null;
      if (message == null) {
        throw StateError('publish response message is null');
      }
      await _publishOutboxRepo.remove(effectiveRequestId);
      if (!isCurrentSession()) return null;
      // shortcut: 仓储尚未绑定账号数据库，W02 需完成事务级隔离。
      await _cacheOrEnqueue(message, isCurrent: isCurrentSession);
      if (!isCurrentSession()) return null;
      return message;
    } catch (e) {
      if (!isCurrentSession()) return null;
      try {
        await _publishOutboxRepo.enqueue(
          requestId: effectiveRequestId,
          channelId: channelId,
          content: content,
          msgType: msgType,
          payload: payload,
          error: e.toString(),
        );
        iPrint(
          'ChannelService: 发布频道消息失败，已进入发布 outbox - '
          '$effectiveRequestId: $e',
        );
      } catch (outboxError) {
        iPrint('ChannelService: 发布失败且 outbox 写入失败 - $outboxError');
      }
      return null;
    }
  }

  Future<void> _settleRecoveredMessage(
    SettleAttachmentRecoveryDispatch? settle,
  ) async {
    if (settle == null) return;
    try {
      await settle(submitted: true);
    } on Object catch (error) {
      iPrint('ChannelService: upload recovery receipt not saved - $error');
    }
  }
}
