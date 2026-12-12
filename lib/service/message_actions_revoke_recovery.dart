part of 'message_actions.dart';

/// A live action alone cannot authorize a write when its original is absent.
/// Use the authenticated archive's terminal projection and the same durable
/// write path as history sync. Keep the transport pending if it is unavailable.
Future<void> _recoverMissingRevoke(
  MessageRepo repo, {
  required String chatType,
  required String messageId,
  required String sender,
  required String recipient,
  required AccountLocalTaskOwner owner,
  required void Function() requireSession,
}) async {
  final group = chatType == 'C2G';
  final actor = BigInt.tryParse(sender);
  final target = BigInt.tryParse(recipient);
  if ((!group && chatType != 'C2C') ||
      messageId.isEmpty ||
      actor == null ||
      actor <= BigInt.zero ||
      target == null ||
      target <= BigInt.zero ||
      (!group &&
          (sender == recipient || !{sender, recipient}.contains(owner.uid)))) {
    throw StateError('Invalid revoke recovery scope');
  }

  final peer = group || sender == owner.uid ? recipient : sender;
  final conversationKey = group
      ? 'c2g:$target'
      : actor < target
      ? 'c2c:$actor:$target'
      : 'c2c:$target:$actor';
  final client = HttpClient.client;
  final baseUrl = client.dio.options.baseUrl;
  void requireCurrent() {
    requireSession();
    if (AccountLocalTaskOwner.capture() != owner ||
        !identical(HttpClient.client, client) ||
        client.dio.options.baseUrl != baseUrl) {
      throw StateError('Revoke recovery session changed');
    }
  }

  final conversation = group
      ? await ConversationRepo().findByPeerId('C2G', peer)
      : null;
  requireCurrent();
  final cancellation = CancelToken();
  const timeout = Duration(seconds: 5);
  final response =
      await MsgApi.fetchHistoryContext(
        client,
        chatType: chatType.toLowerCase(),
        peerId: peer,
        targetMsgId: messageId,
        limit: 1,
        requireCurrent: requireCurrent,
        cancelToken: cancellation,
      ).timeout(
        timeout,
        onTimeout: () {
          cancellation.cancel('Revoke recovery timed out');
          throw StateError('Revoke recovery timed out');
        },
      );
  requireCurrent();
  final context = IMBoyHttpResponse.payloadAsMap(response.payload);
  final rows = context['messages'];
  if (!response.ok ||
      context['context_msg_id'] != messageId ||
      context['conv_key'] != conversationKey ||
      rows is! List ||
      rows.length != 1 ||
      rows.single is! Map<String, dynamic>) {
    throw StateError('Revoke recovery context unavailable');
  }
  final row = rows.single as Map<String, dynamic>;
  if (row['msg_id'] != messageId ||
      row['chat_type'] != chatType.toLowerCase() ||
      row['history_action'] != 'revoke' ||
      row['from'] != sender ||
      (group ? row['group_id'] : row['to']) != recipient) {
    throw StateError('Revoke recovery projection unavailable');
  }

  final projected = archiveRowToOfflineShape(row);
  final body = parseModelJsonMap(projected['payload']);
  if (projected['action'] != C2SAction.messageRevokeAck ||
      projected['msg_type'] != 'custom' ||
      body?['original_msg_id'] != messageId ||
      body?['content'] != '' ||
      parseModelInt(body?['revoked_at']) <= 0) {
    throw StateError('Invalid revoke recovery projection');
  }
  final persisted = await repo.batchInsertOfflineMessages(
    [projected],
    trustedArchive: true,
    groupArchive: group
        ? (
            groupId: peer,
            memberGenerationId: conversation?.payload?['member_generation_id']
                ?.toString(),
            requireCurrent: requireCurrent,
          )
        : null,
  );
  requireCurrent();
  final original = await repo.find(messageId);
  requireCurrent();
  if (persisted == null || !persisted.contains(messageId)) {
    throw StateError('Revoke recovery was not committed');
  }
  if (original != null) {
    if (!IMBoyMessageStatus.isRevokedStatus(original.status)) {
      throw StateError('Revoke recovery row is not terminal');
    }
    return;
  }

  final hidden = await repo.localHideRequiresPfv3(
    messageId,
    peer: peer,
    author: sender,
  );
  requireCurrent();
  if (hidden == null) throw StateError('Missing revoke recovery terminal');
  if (group) {
    final db = await SqliteService.to.db;
    requireCurrent();
    if (db == null ||
        await GroupRevokeFacts.read(
              db,
              ownerDigest: owner.storageDigest,
              groupId: peer,
              sourceId: messageId,
              sender: sender,
            ) ==
            null) {
      throw StateError('Missing hidden group revoke fact');
    }
    requireCurrent();
  }
}

Future<void> _confirmMessageActionDurable(
  String uid,
  void Function() requireCurrent,
) async {
  requireCurrent();
  if (kIsWeb) {
    final database = await SqliteService.to.db;
    requireCurrent();
    if (database == null) {
      throw StateError('Message action database unavailable');
    }
    await durableBrowserAccountDatabase(
      database,
      databaseName: SqliteService.databaseNameForUid(uid),
    );
    requireCurrent();
  }
}
