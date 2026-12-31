part of 'offline_message_writer.dart';

bool _hasGroupArchiveControl(Map<String, dynamic> row) => const {
  'group_revoke_action',
  'group_revoke_skipped',
}.contains(row['history_action']);

/// Validate the whole page before any terminal facts are written.
(Map<String, _C2gArchiveRevoke>, Set<String>) _validateGroupArchiveRevokes(
  List<Map<String, dynamic>> rows,
  String owner,
  GroupArchiveScope? scope, {
  required bool offline,
}) {
  final revokes = <String, _C2gArchiveRevoke>{};
  final skipped = <String>{};
  final plainIds = <String>{};
  for (final row in rows) {
    final id = (row['msg_id'] ?? row['id']).toString();
    final marker = row['history_action'];
    final archiveControl = _hasGroupArchiveControl(row);
    if (offline && archiveControl) {
      throw const FormatException('Unexpected group archive control');
    }
    final isProjection = offline
        ? row.containsKey('offline_terminal')
        : archiveControl ||
              (row['type']?.toString().toUpperCase() == 'C2G' &&
                  marker == 'revoke');
    if (!isProjection) {
      plainIds.add(id);
      continue;
    }
    if (revokes.containsKey(id) || skipped.contains(id)) {
      throw const FormatException('Duplicate group terminal delivery');
    }
    if (marker == 'group_revoke_skipped') {
      _validateSkippedGroupRevoke(row, scope);
      skipped.add(id);
    } else {
      revokes[id] = _C2gArchiveRevoke.parse(
        row,
        id,
        owner,
        scope,
        offline: offline,
      );
    }
  }
  if (plainIds.any((id) => revokes.containsKey(id) || skipped.contains(id))) {
    throw const FormatException('Conflicting group terminal delivery');
  }
  return (revokes, skipped);
}

void _validateSkippedGroupRevoke(
  Map<String, dynamic> row,
  GroupArchiveScope? scope,
) {
  final id = row['msg_id'];
  if (scope == null ||
      row['type'] != 'C2G' ||
      row['to']?.toString() != scope.groupId ||
      id is! String ||
      id.isEmpty ||
      MessageModel.parseConvSeq(row['conv_seq']) == null ||
      row['msg_type'] != 'custom' ||
      !_isPlainArchiveEnvelope(row['e2ee']) ||
      _archivePayload(row['payload'])?.isEmpty != true) {
    throw const FormatException('Invalid skipped group revoke');
  }
}

/// Keep the page's order when otherwise tied on the conversation head time.
List<InsertedOfflineMessage> _archivePageArrivals(
  List<Map<String, dynamic>> rows,
  List<InsertedOfflineMessage> regular,
  List<InsertedOfflineMessage> terminal,
) {
  if (terminal.isEmpty) return regular;
  final pending = {
    for (final message in regular.followedBy(terminal)) message.id: message,
  };
  return [
    for (final row in rows)
      ?pending.remove((row['msg_id'] ?? row['id']).toString()),
  ];
}

Future<void> _saveGroupRevokeFacts(
  Transaction txn,
  String owner,
  Map<String, _C2gArchiveRevoke> deliveries,
  Map<String, String> updatedArchive,
) async {
  for (final entry in deliveries.entries) {
    final revoke = entry.value;
    await GroupRevokeFacts.record(
      txn,
      ownerDigest: owner,
      groupId: revoke.groupId,
      sourceId: revoke.sourceId,
      sender: revoke.from,
      revokedAt: revoke.revokedAt,
      actionId: revoke.isActionOnly ? entry.key : null,
    );
    await GroupEditVersions.discardPending(txn, (
      owner: owner,
      group: revoke.groupId,
      sender: revoke.from,
      source: revoke.sourceId,
    ));
    final replies = await OfflineMessagePayload.redactStoredGroupQuotes(
      txn,
      revoke.sourceId,
      revoke.conversationKey,
    );
    for (final reply in replies) {
      updatedArchive[reply] = revoke.conversationKey;
    }
  }
}

/// 离线会话落库（自 OfflineMessageWriter 抽出的扩展，行为与调用方零变更）
extension OfflineMessageWriterPersist on OfflineMessageWriter {
  Future<List<ConversationModel>> _persistOfflineConversations(
    List<InsertedOfflineMessage> inserted,
    Transaction txn, {
    required bool historyImport,
    required bool actionRecovery,
  }) async {
    final conversations = <ConversationModel>[];
    final conversationRepo = ConversationRepo();
    final contactRepo = ContactRepo();
    final groupRepo = GroupRepo();

    // 获取当前会话 ID - 使用静态字段跟踪当前活动会话
    // 注意：如果没有打开的聊天页面，currentConversationUk3 将为空
    final String currentConversationUk3 = activeConversation() ?? '';

    final Map<String, OfflineConversationAgg> convAgg = {};
    final currentUid = UserRepoLocal.to.currentUid; // C7-β
    for (final msg in inserted) {
      final key = '${msg.type}::${msg.peerId}';
      final agg = convAgg.putIfAbsent(
        key,
        () => OfflineConversationAgg(
          type: msg.type,
          peerId: msg.peerId,
          currentUid: currentUid,
        ),
      );
      agg.observe(
        msg,
        currentConversationUk3,
        trackUnread:
            msg.status != IMBoyMessageStatus.seen &&
            !(msg.type == 'C2G' &&
                IMBoyMessageStatus.isRevokedStatus(msg.status)),
      );
    }

    for (final agg in convAgg.values) {
      final latest = agg.latest;
      if (latest == null) continue;

      String avatar = '';
      String title = '';
      try {
        if (agg.type == 'C2G') {
          final g = await groupRepo.findById(agg.peerId, txn: txn);
          avatar = g?.avatar ?? '';
          title = g?.title ?? '';
        } else {
          final ct = await contactRepo.findByUid(
            agg.peerId,
            autoFetch: false,
            txn: txn,
          );
          avatar = ct?.avatar ?? '';
          title = ct?.title ?? '';
        }
      } on Object catch (e, s) {
        AppLogger.error('[message_repo_sqlite] findByUid error', e, s);
      }

      final previewPayload = latest.payload is Map<String, dynamic>
          ? latest.payload as Map<String, dynamic>
          : <String, dynamic>{};

      // WebSocket API v2.0: 从顶层字段读取 msg_type 和 status
      if (kDebugMode) {
        func_helper.iPrint(
          '🔍 [DEBUG 会话同步] latest.msgType="${latest.msgType}", latest.status=${latest.status}, payload keys=${previewPayload.keys.toList()}',
        );
      }
      final preview = _derivePreview(
        latest.msgType,
        latest.status,
        previewPayload,
      );
      final existing = await conversationRepo.findByPeerId(
        agg.type,
        agg.peerId,
        txn: txn,
      );

      ConversationModel conv;
      if (existing == null) {
        // 创建新会话时确保设置所有必要字段
        conv = ConversationModel(
          id: 0,
          peerId: agg.peerId,
          avatar: avatar,
          title: title,
          subtitle: preview.subtitle,
          type: agg.type,
          msgType: preview.msgType,
          lastMsgId: latest.id,
          lastTime: latest.createdAt,
          lastMsgStatus: latest.status, // 传递消息状态
          unreadNum: actionRecovery ? 0 : agg.unreadDelta,
          mentionUnread: actionRecovery ? 0 : agg.mentionDelta,
          payload: {},
          isShow: 1,
        );
        conv.id = await conversationRepo.insert(conv, txn: txn);
        func_helper.iPrint('创建新会话: type=${conv.type}, 未读数: ${agg.unreadDelta}');
      } else if (latest.createdAt < existing.lastTime) {
        // R06：本批最新比会话头更旧——典型为历史回填（trustedArchive）晚于
        // 实时/更晚批次到达。投影不做时间比较外的猜测：更旧的批次不得把
        // 会话头拉回过去，直接保持现有头（与去重跳过路径同一保护语义）。
        // W8-B2（审查 P2）：实时批次（historyImport=false）乱序投递时消息
        // 行是**新落库的未读消息**——会话头可以不回退，但未读/mention
        // 必须照常累加，否则乱序到达的新消息永久丢失角标。归档批次维持
        // 现状（历史导入是补齐过去，不重复计未读）。
        var head = existing;
        if (!historyImport && (agg.unreadDelta > 0 || agg.mentionDelta > 0)) {
          await conversationRepo.incrementUnread(
            existing.id,
            txn: txn,
            unreadDelta: agg.unreadDelta,
            mentionDelta: agg.mentionDelta,
          );
          head =
              await conversationRepo.findById(existing.id, txn: txn) ??
              existing;
        }
        conversations.add(head);
        func_helper.iPrint(
          '历史批次早于会话头，保持会话头不变: type=${existing.type}, '
          'batchLatest=${latest.createdAt}, headLastTime=${existing.lastTime}'
          '${historyImport ? '' : '（实时乱序批次：未读照常累加）'}',
        );
        continue;
      } else {
        // R06：更新现有会话。投影只在「本批最新不旧于会话头」时推进
        //（上面分支已拦截更旧批次），不能用"本批最新"无条件覆盖
        // "整个会话最新"——历史导入与新投递共用这一时间比较，而非用
        // trustedArchive 标志混控投影。
        // 未读/mention 语义按批次来源区分：历史导入是补齐过去消息，
        // 不是新投递，不重复累加（R06）；新投递照旧累加。
        final unreadDelta = historyImport ? 0 : agg.unreadDelta;
        final mentionDelta = historyImport ? 0 : agg.mentionDelta;
        int newUnreadNum = existing.unreadNum + unreadDelta;
        int newMentionUnread = existing.mentionUnread + mentionDelta; // C7-β
        await conversationRepo.updateById(existing.id, {
          ConversationRepo.avatar: avatar.isNotEmpty ? avatar : existing.avatar,
          ConversationRepo.title: title.isNotEmpty ? title : existing.title,
          ConversationRepo.subtitle: preview.subtitle,
          ConversationRepo.msgType: preview.msgType,
          ConversationRepo.lastMsgId: latest.id,
          ConversationRepo.lastTime: latest.createdAt,
          ConversationRepo.lastMsgStatus: latest.status, // 传递消息状态
          ConversationRepo.unreadNum: newUnreadNum,
          ConversationRepo.mentionUnread: newMentionUnread, // C7-β
          ConversationRepo.isShow: 1,
        }, txn: txn);

        // 重新获取更新后的会话
        conv =
            (await conversationRepo.findById(existing.id, txn: txn)) ??
            existing;
        func_helper.iPrint(
          '更新会话: type=${conv.type}, '
          '新增未读数: $unreadDelta, 总未读数: $newUnreadNum',
        );
      }

      conversations.add(conv);
    }
    return conversations;
  }

  Future<void> _publishOfflineConversations(
    List<InsertedOfflineMessage> inserted,
    List<ConversationModel> conversations,
    void Function() requireCurrent,
  ) async {
    requireCurrent();
    final conversationNotifier = getContainer().read(
      conversationProvider.notifier,
    );
    // The batch committed before this callback. Publish the row as it exists
    // now, with visibility changes serialized against the publication.
    final (visibleKeys, visibilityRevision) = await db.transaction((txn) async {
      final repo = ConversationRepo();
      final visible = <String>{};
      for (final snapshot in conversations) {
        requireCurrent();
        if (visible.contains(snapshot.uk3)) continue;
        final current = await repo.findByPeerId(
          snapshot.type,
          snapshot.peerId,
          txn: txn,
        );
        requireCurrent();
        if (current == null || current.isShow != 1) continue;
        visible.add(current.uk3);
        AppEventBus.fireData(current);
        conversationNotifier.applyConversationSnapshot(current);
      }
      return (visible, ConversationRepo.visibilityRevision);
    });
    requireCurrent();
    final currentConversationUk3 = activeConversation() ?? '';

    if (visibleKeys.contains(currentConversationUk3)) {
      for (final msg in inserted) {
        if (msg.conversationUk3 != currentConversationUk3) continue;
        requireCurrent();
        try {
          final message = await msg.toMessageModel().toTypeMessage();
          requireCurrent();
          if (ConversationRepo.canApplyVisibilityProjection(
            visibilityRevision,
            UserRepoLocal.to.currentUid,
            msg.type,
            msg.peerId,
          )) {
            AppEventBus.fireData(message, 'Message');
          }
        } on Object catch (e, s) {
          requireCurrent();
          AppLogger.error('[message_repo_sqlite] toMessageModel error', e, s);
        }
      }
    }
  }
}

Future<ConversationModel?> _existingOfflineConversation(
  Transaction txn,
  Map<String, Object?> row,
) async {
  // 从已持久化的信封确定会话，重投数据不能覆盖原消息的会话归属。
  final type = row[MessageColumns.type]?.toString() ?? '';
  final sender = row[MessageColumns.from]?.toString() ?? '';
  final recipient = row[MessageColumns.to]?.toString() ?? '';
  final peer = type == 'C2G' || sender == UserRepoLocal.to.currentUid
      ? recipient
      : sender;
  if (peer.isEmpty) return null;
  return ConversationRepo().findByPeerId(type, peer, txn: txn);
}

Future<bool> _upgradeFailedMegolmArchive(
  Transaction txn,
  String tableName,
  String msgId,
  Map<String, Object?> existing,
  Map<String, dynamic> incoming,
) async {
  Map<String, dynamic>? decodeMap(dynamic raw) {
    if (raw is Map) return Map<String, dynamic>.from(raw);
    if (raw is! String || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map ? Map<String, dynamic>.from(decoded) : null;
    } on FormatException {
      return null;
    }
  }

  final placeholder = decodeMap(existing[MessageColumns.payload]);
  final raw = placeholder?['_e2ee_raw'];
  final original = raw is Map ? Map<String, dynamic>.from(raw) : null;
  final originalE2ee = decodeMap(original?['e2ee']);
  final incomingE2ee = decodeMap(incoming['e2ee']);
  if (placeholder?['_e2ee_failed'] != true ||
      original == null ||
      originalE2ee?['protocol'] != 'megolm' ||
      incomingE2ee?['protocol'] != 'megolm') {
    return false;
  }
  final originalMetadata = originalE2ee!;
  final incomingMetadata = incomingE2ee!;

  bool same(dynamic a, dynamic b) => a?.toString() == b?.toString();
  final immutableMatch =
      same(original['id'] ?? original['msg_id'], msgId) &&
      same(original['from'], incoming['from']) &&
      same(original['to'], incoming['to']) &&
      same(original['type'], incoming['type']) &&
      same(original['msg_type'], incoming['msg_type']) &&
      same(original['payload'], incoming['payload']) &&
      same(originalMetadata['gid'], incomingMetadata['gid']) &&
      same(originalMetadata['session_id'], incomingMetadata['session_id']);
  final rawSeq = incoming['conv_seq'];
  final convSeq = rawSeq is int
      ? rawSeq
      : int.tryParse(rawSeq?.toString() ?? '');
  if (!immutableMatch || convSeq == null || convSeq <= 0) return false;

  incomingMetadata.remove('_archive_conv_seq');
  incomingMetadata['_archive_conv_seq'] = convSeq;
  final updated = await txn.update(
    tableName,
    {
      MessageColumns.payload: incoming['payload'],
      MessageColumns.e2ee: jsonEncode(incomingMetadata),
    },
    where: '${MessageColumns.id} = ?',
    whereArgs: [msgId],
  );
  return updated == 1;
}
