part of 'conversation_provider.dart';

typedef _PendingConversationProjection = ({
  ConversationModel conversation,
  String uid,
  int generation,
  int visibilityRevision,
});

extension ConversationProjection on ConversationNotifier {
  bool _canPublishProjection(_PendingConversationProjection pending) =>
      _isCurrentSession(pending.uid, pending.generation) &&
      ConversationRepo.canApplyVisibilityProjection(
        pending.visibilityRevision,
        pending.uid,
        pending.conversation.type,
        pending.conversation.peerId,
      );

  Future<void> applyConversationEvent(ConversationModel obj) async {
    if (obj.isShow != 1) return;
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    final revision = ConversationRepo.visibilityRevision;
    final current = await ConversationRepo().findByPeerId(obj.type, obj.peerId);
    if (current == null ||
        current.isShow != 1 ||
        current.id != obj.id ||
        !_isCurrentSession(uid, generation)) {
      return;
    }
    final title = await computeTitle(current);
    if (_isCurrentSession(uid, generation) &&
        ConversationRepo.canApplyVisibilityProjection(
          revision,
          uid,
          current.type,
          current.peerId,
        )) {
      current.title = title;
      replaceConversation(current);
    }
  }
}
