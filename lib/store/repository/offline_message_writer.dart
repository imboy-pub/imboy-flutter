import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:imboy/store/repository/group_revoke_facts.dart';
import 'package:imboy/store/repository/group_edit_versions.dart';
import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:imboy/store/repository/offline_message_payload.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';
import 'package:imboy/modules/messaging/infrastructure/message_repository.dart';
import 'package:imboy/modules/messaging/domain/policy/burn_expiry_rules.dart';

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:imboy/component/helper/func.dart' as func_helper;
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/message_events.dart';
import 'package:imboy/service/message_preview_text.dart';
import 'package:imboy/service/message_type_normalizer.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/migrations/upgrade_edges_v40.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/group_repo_sqlite.dart';
import 'package:imboy/store/model/message_columns.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/utils/conversation_uk3_generator.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';
import 'package:imboy/service/app_logger.dart';
import 'package:imboy/store/repository/message_repo_types.dart';

part 'offline_message_preview.dart';
part 'offline_message_replay.dart';

part 'offline_message_persist.dart';
part 'offline_group_edits.dart';

/// 离线批量写入：消息/会话事务提交、重投快照恢复与提交后通知。
class OfflineMessageWriter {
  final SqliteService db;
  final ProviderContainer Function() getContainer;
  final String? Function() activeConversation;
  final String Function(String) resolveTable;
  final Future<void> Function(InsertedOfflineMessage) indexMessage;
  final Future<void> Function(Future<void> Function(Transaction))?
  runArchiveTransaction;
  final Future<void> Function(Transaction, String)? clearArchiveIndex;
  final Future<void> Function(Transaction, String, String)? redactC2cQuotes;
  final void Function(String)? indexArchiveMutation;
  final Future<MessageModel?> Function(String)? readArchiveMutation;

  final Future<void> Function(
    String msgId, {
    int? convSeq,
    int? acceptedAt,
    Transaction? txn,
  })
  backfillServerOrderFacts;

  const OfflineMessageWriter({
    required this.db,
    required this.getContainer,
    required this.activeConversation,
    required this.resolveTable,
    required this.indexMessage,
    required this.backfillServerOrderFacts,
    this.runArchiveTransaction,
    this.clearArchiveIndex,
    this.redactC2cQuotes,
    this.indexArchiveMutation,
    this.readArchiveMutation,
  });

  /// 批量插入离线消息
  Future<List<String>?> write(
    List<Map<String, dynamic>> messages, {
    Future<void> Function(Map<String, dynamic>)? onS2CMessage,
    bool trustedC2cOffline = false,
    bool trustedArchive = false,
    GroupArchiveScope? groupArchive,
    void Function()? requireGroupOfflineCurrent,
    ({
      String after,
      String next,
      void Function() requireCurrent,
      Future<void> Function() afterCommit,
    })?
    actionPage,
    Future<void> Function(Transaction txn, List<String> acknowledgedIds)?
    onTransactionTail,
  }) async {
    if (messages.isEmpty && actionPage == null) return null;
    final user = UserRepoLocal.to;
    final ownerUid = user.currentUid;
    final owner = AccountLocalTaskOwner.capture(uid: ownerUid);
    final ownerDigest = owner.storageDigest;
    final generation = user.sessionGeneration;
    final session = trustedArchive ? authSessionReader.current : null;
    final endpoint = trustedArchive ? Env().apiBaseUrl : null;
    void requireCurrent() {
      actionPage?.requireCurrent();
      groupArchive?.requireCurrent();
      requireGroupOfflineCurrent?.call();
      if (AccountLocalTaskOwner.capture() != owner ||
          !user.isCurrentSession(generation) ||
          user.isAuthTransitioning) {
        throw StateError('Offline session changed');
      }
      if (session != null &&
          (!authSessionReader.isCurrent(session) ||
              Env().apiBaseUrl != endpoint)) {
        throw StateError('Archive session changed');
      }
    }

    requireCurrent();
    if (actionPage != null) {
      _requireC2cActionPage(messages, ownerUid, trustedArchive);
    }

    final List<String> ackMsgIds = [];
    final Set<String> ackIdSet = <String>{};
    void addAckId(String id) {
      if (id.isEmpty) return;
      if (ackIdSet.add(id)) {
        ackMsgIds.add(id);
      }
    }

    final List<InsertedOfflineMessage> inserted = [];
    final coldGroupArchive = <InsertedOfflineMessage>[];
    final conversations = <ConversationModel>[];
    final hiddenQuotes = <String, String>{};
    final updatedArchive = <String, String>{};
    try {
      final (s2cMessages, normalMessages) = _partitionOfflineRows(messages);
      final groupOffline = requireGroupOfflineCurrent != null;
      final runTransaction =
          (trustedArchive || groupOffline) && runArchiveTransaction != null
          ? runArchiveTransaction!
          : db.transaction<void>;
      await runTransaction((txn) async {
        if (groupArchive != null) await _requireGroupArchive(txn, groupArchive);
        requireCurrent();
        if (!trustedArchive && messages.any(_hasGroupArchiveControl)) {
          throw const FormatException('Unexpected group archive control');
        }
        final (
          groupRevokes,
          skippedGroupRevokes,
        ) = trustedArchive || groupOffline
            ? _validateGroupArchiveRevokes(
                messages,
                ownerUid,
                groupArchive,
                offline: groupOffline,
              )
            : (const <String, _C2gArchiveRevoke>{}, const <String>{});
        await _saveGroupRevokeFacts(
          txn,
          ownerDigest,
          groupRevokes,
          updatedArchive,
        );
        final legacyBurnIds = _legacyOfflineBurnIds();
        final groupEdits = groupOffline || groupArchive != null
            ? await _stageOfflineGroupEdits(
                txn,
                normalMessages,
                owner,
                legacyBurnIds,
                updatedArchive,
                conversations,
                archiveScope: groupArchive,
              )
            : const <String>{};
        final deferredGroupActions = <String, _C2gArchiveRevoke>{};
        Future<void> persistGroupRevoke(
          String deliveryId,
          _C2gArchiveRevoke revoke,
        ) async {
          final result = await revoke.persist(
            txn,
            resolveTable('C2G'),
            clearArchiveIndex,
            coldGroupArchive,
            updatedArchive,
          );
          requireCurrent();
          if (result != null) conversations.add(result);
          addAckId(deliveryId);
        }

        bool? hasHiddenMessages;
        for (final msgData in normalMessages) {
          requireCurrent();
          final rawMsgId = msgData['msg_id'] ?? msgData['id'];
          final msgId = rawMsgId?.toString() ?? '';
          String type = (msgData['type'] ?? 'C2C').toString().toUpperCase();

          final tableName = resolveTable(type);
          if (tableName.isEmpty) {
            func_helper.iPrint("离线消息type不支持，跳过: $type");
            continue;
          }

          if (groupOffline && msgData['offline_edit'] == 'pending') {
            continue; // Leave unverified controls unacknowledged and invisible.
          }
          if (groupEdits.contains(msgId) ||
              skippedGroupRevokes.contains(msgId)) {
            addAckId(msgId);
            continue;
          }
          final groupRevoke = groupRevokes[msgId];
          if (groupRevoke != null && groupRevoke.isActionOnly) {
            deferredGroupActions[msgId] = groupRevoke;
            continue;
          }
          if (groupOffline &&
              type == 'C2G' &&
              groupRevoke == null &&
              GroupJournalTenureStore.hasMessageTenure(msgData) &&
              !await GroupJournalTenureStore.recordMessage(
                txn,
                ownerUid,
                msgData,
              )) {
            continue;
          }

          if (LocalMessageHide.tracks(tableName)) {
            hasHiddenMessages ??= await LocalMessageHide.tableExists(txn);
            var hidden = hasHiddenMessages
                ? await LocalMessageHide.read(
                    txn,
                    ownerDigest,
                    tableName,
                    msgId,
                    peer: LocalMessageHide.peerForFrame(
                      tableName,
                      ownerUid,
                      msgData,
                    ),
                    author: msgData['from']?.toString(),
                  )
                : null;
            if (hidden == null && legacyBurnIds.contains(msgId)) {
              hidden = await _promoteOfflineBurn(
                txn,
                ownerDigest,
                tableName,
                msgId,
                msgData['e2ee'],
              );
              hasHiddenMessages = true;
            }
            if (hidden != null) {
              requireCurrent();
              final e2ee = msgData['e2ee'];
              final encrypted =
                  (e2ee is Map && e2ee.isNotEmpty) ||
                  (e2ee is String && e2ee.isNotEmpty);
              // Authenticated history pages advance their cursor. Live/offline
              // encrypted delivery must verify through the secure receive path.
              if (trustedArchive || (!hidden && !encrypted)) addAckId(msgId);
              continue;
            }
          }

          if (groupRevoke != null) {
            await persistGroupRevoke(msgId, groupRevoke);
            continue;
          }

          if (type == 'C2G' &&
              await _isRevokedGroupOriginal(txn, ownerDigest, msgId, msgData)) {
            requireCurrent();
            if (trustedArchive || _isPlainArchiveEnvelope(msgData['e2ee'])) {
              addAckId(msgId);
            }
            continue;
          }

          final projection = trustedArchive && type == 'C2C'
              ? _C2cArchiveProjection.parse(msgData, msgId, ownerUid)
              : null;
          // 检查消息是否已存在
          final List<Map<String, Object?>> existing = await txn.rawQuery(
            'SELECT ${MessageColumns.payload}, ${MessageColumns.e2ee}, '
            'CAST(${MessageColumns.from} AS TEXT) AS ${MessageColumns.from}, '
            'CAST(${MessageColumns.to} AS TEXT) AS ${MessageColumns.to}, ${MessageColumns.type}, '
            '${MessageColumns.msgType}, ${MessageColumns.conversationUk3} '
            '${projection == null ? '' : ', ${MessageColumns.convSeq}, ${MessageColumns.createdAt}, ${MessageColumns.status} '}'
            'FROM $tableName WHERE id = ?',
            [msgId],
          );
          requireCurrent();
          if (existing.isNotEmpty) {
            if (projection != null) {
              final changed = await _mergeExistingC2cArchive(
                txn,
                tableName,
                ownerDigest,
                msgId,
                existing.single,
                projection,
                actionPage != null,
              );
              requireCurrent();
              if (changed != null) {
                updatedArchive[msgId] = changed.conversationKey;
                if (changed.conversation != null) {
                  conversations.add(changed.conversation!);
                }
              }
              addAckId(msgId);
              continue;
            }

            final upgraded =
                trustedArchive &&
                await _upgradeFailedMegolmArchive(
                  txn,
                  tableName,
                  msgId,
                  existing.single,
                  msgData,
                );
            if (type == 'C2C') {
              final denied = OfflineMessagePayload.deniedReplyUpdate(
                existing.single,
                msgData,
              );
              if (denied.isNotEmpty) {
                await txn.update(
                  tableName,
                  denied,
                  where: '${MessageColumns.id} = ?',
                  whereArgs: [msgId],
                );
                requireCurrent();
                final conversation =
                    existing.single[MessageColumns.conversationUk3];
                if (conversation is String && conversation.isNotEmpty) {
                  hiddenQuotes[msgId] = conversation;
                }
              }
            }
            // R07-phase2 去重分支：已有 msg_id 收到带权威序号/接受时间的
            // 可信 offline/archive/ACK 数据时，调 backfillServerOrderFacts
            // 补齐缺失的 conv_seq/accepted_at（COALESCE 仅写 NULL 列，
            // 幂等），不能因去重直接 continue 丢掉权威字段。
            // SERVER_ACK 复用本分支：只补权威列，绝不覆盖原始 created_at。
            final facts = parseServerOrderFacts(msgData);
            requireCurrent();
            if (facts.convSeq != null || facts.acceptedAt != null) {
              try {
                await backfillServerOrderFacts(
                  msgId,
                  convSeq: facts.convSeq,
                  acceptedAt: facts.acceptedAt,
                  txn: txn,
                );
              } on Object catch (e) {
                if (trustedArchive) rethrow;
                // 补齐失败不阻断批量写入主流程（权威字段可在后续批次
                // 再次补齐）；与 upgraded 失败同样只记录。
                func_helper.iPrint(
                  'backfillServerOrderFacts 失败: $msgId, '
                  '${e.runtimeType}: $e',
                );
              }
            }
            final snapshot = await _existingOfflineConversation(
              txn,
              existing.single,
            );
            requireCurrent();
            if (snapshot != null) conversations.add(snapshot);
            addAckId(msgId);
            func_helper.iPrint(
              upgraded ? "历史密文已修复失败占位: $msgId" : "离线消息已存在，跳过: $msgId",
            );
            continue;
          }

          final decoded = OfflineMessagePayload.decode(
            msgData,
            trustedArchive: trustedArchive,
          );
          var payload = decoded.payload;
          final rawPayloadCipher = decoded.rawCipher;
          final e2ee = decoded.encryption;

          // WebSocket API v2.0: msg_type/action/e2ee 在顶层，不在 payload 内
          // 获取顶层字段
          var msgType = (msgData['msg_type'] ?? '').toString();

          if (kDebugMode) {
            func_helper.iPrint(
              '🔍 [DEBUG 离线消息] 原始数据: msgId=$msgId, msgData[\'msg_type\']="${msgData['msg_type']}", payload keys=${payload.keys.toList()}',
            );
          }

          // 【重构】使用 MessageTypeNormalizer 做类型合法性校验
          msgType = MessageTypeNormalizer.normalize(
            msgType: msgType,
            payload: payload,
          );

          if (kDebugMode) {
            func_helper.iPrint('🔍 [DEBUG 离线消息] 归一化后: msgType="$msgType"');
          }
          final action = (msgData['action'] ?? '').toString();

          final fromId = (msgData['from'] ?? '').toString();
          final toId = (msgData['to'] ?? '').toString();
          final createdAt = parseCreatedAt(msgData['created_at']);
          final topicId =
              int.tryParse((msgData['topic_id'] ?? 0).toString()) ?? 0;

          // 确定消息方向（是否为作者）
          String currentUid = session?.uid ?? ownerUid;
          bool isAuthor = fromId == currentUid;

          // 构建会话UK3
          String peerId = '';
          if (type == 'C2G') {
            peerId = toId;
            if (peerId.isEmpty) {
              peerId = (payload['group_id'] ?? payload['groupId'] ?? '')
                  .toString();
            }
          } else if (type == 'S2C') {
            peerId = fromId;
          } else {
            peerId = isAuthor ? toId : fromId;
          }

          if (peerId.isEmpty) {
            func_helper.iPrint("离线消息缺少peerId，跳过: $msgId, type: $type");
            continue;
          }

          String conversationUk3 = ConversationUk3Generator.generateSmart(
            type: type,
            currentUserId: currentUid,
            peerId: peerId,
          );

          if (msgType == 'quote' &&
              rawPayloadCipher == null &&
              (type == 'C2C' || type == 'C2G')) {
            payload = await _prepareOfflineQuote(
              txn,
              type,
              payload,
              msgData,
              conversationUk3,
              ownerDigest,
              peerId,
            );
          }

          if (type == 'C2G' &&
              msgType == 'text' &&
              rawPayloadCipher == null &&
              _isPlainArchiveEnvelope(e2ee)) {
            final edit = await GroupEditVersions.takePending(
              txn,
              (
                owner: ownerDigest,
                group: peerId,
                sender: fromId,
                source: msgId,
              ),
              originalSequence: MessageModel.parseConvSeq(msgData['conv_seq']),
            );
            if (edit != null) {
              payload = GroupEditVersions.applyPendingPayload(payload, edit);
            }
          }

          final revokeStatus = projection?.revokeStatus;
          if (revokeStatus != null) {
            payload = projection!.replacement(null);
          } else if (projection != null) {
            payload = projection.replacement(payload);
          }
          // Only server projections may attest a read, never a message body.
          final archiveRead =
              type == 'C2C' &&
              msgData['c2c_read'] == true &&
              ((trustedArchive &&
                      msgData['chat_type'] == 'c2c' &&
                      (isAuthor || toId == currentUid)) ||
                  (trustedC2cOffline && !isAuthor && toId == currentUid));
          final status =
              revokeStatus ??
              (archiveRead
                  ? IMBoyMessageStatus.seen
                  : IMBoyMessageStatus.delivered);

          Map<String, dynamic> insertData = {
            MessageColumns.id: msgId,
            MessageColumns.type: type,
            MessageColumns.from: fromId,
            MessageColumns.to: toId,
            MessageColumns.payload: rawPayloadCipher ?? json.encode(payload),
            MessageColumns.createdAt: createdAt,
            MessageColumns.isAuthor: isAuthor ? 1 : 0,
            MessageColumns.topicId: topicId,
            MessageColumns.conversationUk3: conversationUk3,
            MessageColumns.status: status,
            // v2.0 新增字段 - 从消息顶层获取（不在 payload 内）
            // 所有消息类型都应包含这三个字段
            MessageColumns.msgType: msgType,
            MessageColumns.action: action, // ✅ 修复：所有类型都写入 action
            MessageColumns.e2ee: e2ee != null ? json.encode(e2ee) : '',
          };

          // R07-phase2 权威顺序事实随插入一并落列（实时 / 离线 / 归档
          // 三路径共用本写入点）：conv_seq/accepted_at 仅在服务端提供时
          // 写入；本地待发无序号消息两列保持 NULL，确认（SERVER_ACK）
          // 后由去重分支的 backfillServerOrderFacts 按 conv_seq 收敛，
          // 绝不用收到时刻伪造。收敛规则：NULL→补权威值；已有值不覆盖；
          // created_at（原始发送时间）任何路径都不改写。
          final facts = parseServerOrderFacts(msgData);
          if (facts.convSeq != null) {
            insertData[MessageColumns.convSeq] = facts.convSeq;
          }
          if (facts.acceptedAt != null) {
            insertData[MessageColumns.acceptedAt] = facts.acceptedAt;
          }

          // A2-b：服务端在信封顶层注入的发送方设备 ID（认证态，客户端不可伪造）。
          // PFv3 接收侧 context binding 第 6 项要用；离线行读取时才解密
          // （decrypt-on-read），此刻不存 = v3 消息永久不可读。
          // 缺失时**不写空串**：让 context binding 如实失配（fail-closed），
          // 运维据 context_mismatch_sender_did 可区分「旧行」与「真篡改」。
          // C2G 无独立列，仅由认证顶层身份生成本地保留字段。
          final senderDid = msgData[MessageColumns.senderDid]?.toString() ?? '';
          if (e2ee is Map) {
            final localMetadata = Map<String, dynamic>.from(e2ee)
              ..remove(MessageModel.localSenderDidKey);
            if (type == 'C2G' && senderDid.isNotEmpty) {
              localMetadata[MessageModel.localSenderDidKey] = senderDid;
            }
            insertData[MessageColumns.e2ee] = jsonEncode(localMetadata);
          }
          if (type == 'C2C' && senderDid.isNotEmpty) {
            insertData[MessageColumns.senderDid] = senderDid;
          }

          await txn.insert(tableName, insertData);
          if (projection != null && revokeStatus == null) {
            await recordC2cArchiveEdit(
              txn,
              ownerDigest,
              msgId,
              projection.stamp,
            );
          }
          if (revokeStatus != null) {
            await redactC2cQuotes?.call(txn, msgId, conversationUk3);
          }

          inserted.add(
            InsertedOfflineMessage(
              id: msgId,
              type: type,
              fromId: fromId,
              toId: toId,
              payload: rawPayloadCipher ?? payload,
              createdAt: createdAt,
              isAuthor: isAuthor ? 1 : 0,
              topicId: topicId,
              conversationUk3: conversationUk3,
              status: status,
              peerId: peerId,
              msgType: msgType, // WebSocket API v2.0: 从顶层字段读取
              e2ee: e2ee is Map ? Map<String, dynamic>.from(e2ee) : null,
              senderDid: senderDid.isNotEmpty ? senderDid : null,
            ),
          );

          addAckId(msgId);

          func_helper.iPrint(
            "离线消息插入成功: $msgId, type: $type, conversation: $conversationUk3",
          );
        }
        // An action can follow its independently delivered original row.
        for (final entry in deferredGroupActions.entries) {
          requireCurrent();
          await persistGroupRevoke(entry.key, entry.value);
        }
        conversations.addAll(
          await _persistOfflineConversations(
            _archivePageArrivals(messages, inserted, coldGroupArchive),
            txn,
            historyImport: trustedArchive,
            actionRecovery: actionPage != null,
          ),
        );
        if (actionPage != null) {
          await _saveC2cHistoryActionCursor(
            txn,
            ownerDigest,
            actionPage.after,
            actionPage.next,
          );
        }
        if (groupArchive != null) await _requireGroupArchive(txn, groupArchive);
        requireCurrent();
        // M08A（T08 G2）：调用方的同事务尾钩（设备游标 applied 持久化）。
        // 在闭包末尾执行：失败随本事务整体回滚，绝不半提交。
        if (onTransactionTail != null) {
          await onTransactionTail(txn, List<String>.from(ackMsgIds));
        }
      });
      if (actionPage != null) await actionPage.afterCommit();
      requireCurrent();

      await _publishArchiveMutations(
        updatedArchive,
        requireCurrent,
        group: groupArchive != null || groupOffline,
      );
      if (hiddenQuotes.isNotEmpty) {
        db.clearQueryCache(resolveTable('C2C'));
        for (final entry in hiddenQuotes.entries) {
          requireCurrent();
          AppEventBus.fire(
            StoredQuoteHiddenEvent(entry.key, entry.value, (
              uid: ownerUid,
              generation: generation,
              transitioning: false,
            )),
          );
        }
      }

      if (inserted.isNotEmpty) {
        db.clearQueryCache(ConversationRepo.tableName);
        for (final type in inserted.map((msg) => msg.type).toSet()) {
          db.clearQueryCache(resolveTable(type));
        }
        // 批量写入 FTS 索引（异步，不阻塞离线消息处理）
        for (final msg in inserted) {
          unawaited(indexMessage(msg));
        }
      }
      if (conversations.isNotEmpty) {
        await _syncOfflineConversationsAndNotify(
          inserted,
          conversations,
          requireCurrent,
        );
        requireCurrent();
      }
      // 处理 S2C 消息（在事务外）
      if (s2cMessages.isNotEmpty) {
        if (onS2CMessage == null) {
          throw StateError('offline S2C messages require a handler');
        }
        await _replayOfflineControlMessages(
          s2cMessages,
          onS2CMessage,
          requireCurrent,
          addAckId,
        );
      }
    } on Object catch (e, s) {
      final reason =
          e is FormatException &&
              const {
                'Invalid group archive revoke',
                'Invalid authenticated group edit',
                'Invalid group edit source',
                'Invalid group edit body',
                'Invalid group edit target body',
                'Group edit target type mismatch',
                'Group edit target sender mismatch',
                'Group edit target group mismatch',
                'Group edit target encryption mismatch',
                'Group edit does not follow its target',
                'Unexpected group archive control',
                'Duplicate group terminal delivery',
                'Conflicting group terminal delivery',
                'Repeated group edit delivery ID',
                'Conflicting group edit delivery ID',
              }.contains(e.message)
          ? e.message
          : e.runtimeType;
      func_helper.iPrint('批量插入离线消息失败: $reason');
      Error.throwWithStackTrace(e, s);
    }
    return ackMsgIds;
  }

  /// created_at（客户端原始发送时间，不改写）→ 毫秒。
  ///
  /// W8-A2：String 形态仅接受带显式 zone 的 ISO/RFC3339
  /// （[ApiTime.parseIsoZoned]），无 zone 串不猜设备本地时区、紧凑数字
  /// 形态不误入 ISO 分支——解析失败返回 0（"无 created_at"既有哨兵，
  /// 落库为 0 而非伪造时间），与实时接收侧 message.dart 同一口径。
  /// 纯函数，@visibleForTesting 公开供单测钉住口径。
  @visibleForTesting
  static int parseCreatedAt(dynamic raw) {
    if (raw == null) return 0;
    if (raw is int) return raw;
    final s = raw.toString();
    final asInt = int.tryParse(s);
    if (asInt != null) return asInt;
    return ApiTime.parseIsoZoned(s)?.millisecondsSinceEpoch ?? 0;
  }

  /// R07-phase2：从服务端消息数据顶层提取权威顺序事实。
  ///
  /// - `conv_seq`：服务端会话内序号（history 归档行 / 带序号的投递信封），
  ///   仅接受正整数；无序号的旧消息返回 null（**绝不本地伪造序号**）。
  /// - `accepted_at`：首次服务端接受时刻，统一归一为毫秒（int 原样、
  ///   毫秒数字串经 [ApiTime.parseEpochMillis] 直取、带 zone 的 RFC3339
  ///   经 [ApiTime.parseIsoZoned] 严格归一）。无 zone 串不猜设备本地时区
  ///   （紧凑形态也不静默接受）——一律返回 null 落 accepted_at=NULL，
  ///   由下游按低可信降级处理，与 ApiTime 单位合同一致。
  ///
  /// 纯函数（公开供测试守护）；返回 null 表示无该事实，调用方不写列。
  static ({int? convSeq, int? acceptedAt}) parseServerOrderFacts(
    Map<String, dynamic> msgData,
  ) {
    int? convSeq;
    final rawSeq = msgData['conv_seq'];
    if (rawSeq is int && rawSeq > 0) {
      convSeq = rawSeq;
    } else if (rawSeq is num) {
      // W8-C2：非整数 double（如 1.5）不得截断成 1 静默接受——与
      // ApiTime._parseIntLike"可无损转 int 才收"口径一致，截断即拒。
      if (rawSeq == rawSeq.truncateToDouble()) {
        final asInt = rawSeq.toInt();
        if (asInt > 0) convSeq = asInt;
      }
    } else if (rawSeq != null) {
      final asInt = int.tryParse(rawSeq.toString());
      if (asInt != null && asInt > 0) convSeq = asInt;
    }
    int? acceptedAt;
    final rawAccepted = msgData['accepted_at'];
    if (rawAccepted != null) {
      // 毫秒 int / 整数字符串直取；带 zone 的 RFC3339（BE jsone timestamp
      // 输出形态）经 ApiTime.parseIsoZoned 严格归一为毫秒；无 zone 串不猜
      // 本地时区、紧凑形态不静默接受——返回 null 落 accepted_at=NULL，
      // 走低可信降级；无法解析同样返回 null 不落列。
      // W8-C3：accepted_at 毫秒 0（=1970-01-01T00:00:00Z）不是合理的
      // 服务端接受时刻，负值同理——与 conv_seq 的 >0 守卫对称，一律拒绝。
      if (rawAccepted is int) {
        if (rawAccepted > 0) acceptedAt = rawAccepted;
      } else if (rawAccepted is String &&
          RegExp(r'^\d+$').hasMatch(rawAccepted.trim())) {
        final parsed = int.tryParse(rawAccepted.trim());
        if (parsed != null && parsed > 0) acceptedAt = parsed;
      } else {
        acceptedAt = ApiTime.parseEpochMillis(rawAccepted);
        if (acceptedAt == null &&
            rawAccepted is String &&
            rawAccepted.isNotEmpty) {
          acceptedAt = ApiTime.parseIsoZoned(rawAccepted)
              ?.millisecondsSinceEpoch;
        }
      }
      // W8-C3/P2 终端兜底：无论经哪个来源得出（int/纯数字串直取、
      // parseEpochMillis、parseIsoZoned），<= 0 一律置 null——
      // parseEpochMillis 接受带符号串（'-5'）与可整转 double（0.0），
      // parseIsoZoned 可产出 1970 前负毫秒，均在此收口，与上方声明
      // 及 conv_seq 的 >0 守卫口径统一。
      if (acceptedAt != null && acceptedAt <= 0) acceptedAt = null;
    }
    return (convSeq: convSeq, acceptedAt: acceptedAt);
  }

  Future<void> _syncOfflineConversationsAndNotify(
    List<InsertedOfflineMessage> inserted,
    List<ConversationModel> conversations,
    void Function() requireCurrent,
  ) async {
    // 后台入库没有页面监听；跨数据库等待时保留自动释放的会话状态。
    final container = getContainer();
    final subscription = container.listen(conversationProvider, (_, _) {});
    try {
      await _publishOfflineConversations(
        inserted,
        conversations,
        requireCurrent,
      );
    } finally {
      subscription.close();
    }
  }

  /// R06：已回退会话头的有界权威重算。
  ///
  /// 历史缺陷可能已把存量会话头写坏（last_msg_id/last_time 被"本批最新"
  /// 无条件覆盖回旧值）。本方法按会话现有消息集合重算头投影：
  /// 取该会话最新一条消息（`created_at DESC, auto_id DESC LIMIT 1`，
  /// 有界查询）重建 lastMsgId/lastTime/lastMsgStatus/msgType/subtitle。
  ///
  /// 边界（R06 卡明确）：不做 SQLite schema 迁移；不增加未读/mention；
  /// 不修改消息行；会话或消息为空时返回现状不伪造头。
  Future<ConversationModel?> recomputeConversationHead({
    required String type,
    required String peerId,
  }) async {
    final conversationRepo = ConversationRepo();
    final conv = await conversationRepo.findByPeerId(type, peerId);
    if (conv == null) return null;
    final tableName = resolveTable(type);
    if (tableName.isEmpty) return conv;

    final rows = await db.rawQuery(
      'SELECT ${MessageColumns.id}, ${MessageColumns.msgType}, '
      '${MessageColumns.status}, ${MessageColumns.payload}, '
      '${MessageColumns.createdAt} FROM $tableName '
      'WHERE ${MessageColumns.conversationUk3} = ? '
      'ORDER BY ${MessageColumns.createdAt} DESC, ${MessageColumns.autoId} DESC '
      'LIMIT 1',
      [conv.uk3],
    );
    if (rows.isEmpty) return conv;

    final row = rows.single;
    Map<String, dynamic> payload = const <String, dynamic>{};
    final rawPayload = row[MessageColumns.payload];
    if (rawPayload is String && rawPayload.isNotEmpty) {
      try {
        final decoded = jsonDecode(rawPayload);
        if (decoded is Map<String, dynamic>) payload = decoded;
      } on FormatException {
        // 密文行（rawCipher 直存）：无明文 payload，预览退化为类型兜底。
      }
    }
    final status = row[MessageColumns.status];
    final preview = _derivePreview(
      row[MessageColumns.msgType]?.toString() ?? '',
      status is int ? status : null,
      payload,
    );
    final createdAt = row[MessageColumns.createdAt];
    await conversationRepo.updateById(conv.id, {
      ConversationRepo.lastMsgId: row[MessageColumns.id]?.toString() ?? '',
      ConversationRepo.lastTime: createdAt is int ? createdAt : conv.lastTime,
      ConversationRepo.lastMsgStatus: status is int
          ? status
          : conv.lastMsgStatus,
      ConversationRepo.msgType: preview.msgType,
      ConversationRepo.subtitle: preview.subtitle,
    });
    return await conversationRepo.findById(conv.id) ?? conv;
  }
}
