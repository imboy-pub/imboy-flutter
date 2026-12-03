part of 'web_attachment_input.dart';

extension _WebAttachmentRecovery on _WebAttachmentInputState {
  Future<bool> _recoverConfirmedUpload(
    ChatAttachmentHandler handler,
    String anchor,
  ) async {
    if (handler.type == 'C2G') {
      if (!await handler.resumeUploadForReview(anchor) || !mounted) {
        return false;
      }
      handler.requireCurrent?.call();
      final confirmed = await confirmChatAttachmentAction(
        context,
        t.common.buttonSend,
        _files.firstOrNull?.name ?? t.chat.image,
      );
      handler.requireCurrent?.call();
      if (!confirmed) return false;
      final outcome = await handler.submitRecoveredUpload(anchor);
      if (!outcome.canPresent) return false;
    } else if (!await handler.recoverUpload(anchor)) {
      return false;
    }
    handler.requireCurrent?.call();
    return const ChatNetworkService().presentAttachmentOutbox(
      type: handler.type,
      peerId: handler.peerId,
      conversationUk3: handler.conversationUk3,
      messageId: anchor,
      isCurrent: () {
        handler.requireCurrent?.call();
        return _active && _ready;
      },
      present: handler.onMessagePersisted!,
    );
  }
}
