part of 'message_offline.dart';

/// 处理离线消息
Future<bool> _writeOfflineBatch(
  MessageOfflineService service,
  List<dynamic> messages,
  String type,
  void Function() requireCurrent,
  HttpClient client, {
  int? responseCommittedSeq,
}) async {
  if (messages.isEmpty) {
    return true;
  }

  iPrint('开始处理 $type 离线消息，共 ${messages.length} 条');

  // M08A 活路径（休眠门卫）：仅 C2C 且契约激活时构建游标计划；runtime
  // 为 null → 下方一切设备游标逻辑短路（零接触、零帧、零表访问）。
  DeviceSyncCursorRuntime? deviceSyncRuntime;
  Map<String, _DeviceCursorBatchPlan>? deviceCursorPlans;
  if (type == 'C2C') {
    try {
      deviceSyncRuntime = await service._deviceSyncRuntimeFor();
      requireCurrent();
    } on Object {
      // 运行时解析失败（会话切换/库不可用）不阻断既有离线拉取语义。
      deviceSyncRuntime = null;
    }
    if (deviceSyncRuntime != null && deviceSyncRuntime.handlesC2c) {
      deviceCursorPlans = <String, _DeviceCursorBatchPlan>{};
    }
  }

  try {
    // 转换消息数据格式，避免修改原始数据
    final processedMessages = <Map<String, dynamic>>[];
    for (final msg in messages) {
      if (msg is Map<String, dynamic>) {
        processedMessages.add(
          MessageOfflineService.normalizeForReceive(msg, type),
        );
      }
    }

    if (deviceCursorPlans != null) {
      _observeBatchCommitted(
        deviceCursorPlans,
        deviceSyncRuntime!,
        processedMessages,
        responseCommittedSeq,
      );
    }

    final encryptedAckIds = <String>[];
    final ordinaryMessages = <Map<String, dynamic>>[];
    for (final msg in processedMessages) {
      requireCurrent();
      if (type == 'C2G' && msg['offline_group_read'] == true) {
        continue; // Apply read sync after the potential target rows commit.
      }
      if ((type == 'C2G' && msg.containsKey('offline_terminal')) ||
          !MessageOfflineService.requiresSecureReceivePath(msg)) {
        ordinaryMessages.add(msg);
        continue;
      }

      // 毒丸隔离：单条加密消息入库失败只跳过本条（不入 ACK，服务端
      // 保留 pending 下次重拉重试），不再让整批消息（含已入库的普通
      // 消息）都卡住不 ACK，避免同批消息每次上线被反复重拉
      final msgId = (msg['msg_id'] ?? msg['id'])?.toString() ?? '';
      try {
        final committed = await MessageService.to.persistInboundMessage(msg);
        requireCurrent();
        if (!committed) {
          throw StateError('encrypted offline message not committed');
        }
        if (msgId.isNotEmpty) encryptedAckIds.add(msgId);
      } on Object catch (e) {
        requireCurrent();
        iPrint('加密离线消息入库失败已隔离 msgId=$msgId err=${e.runtimeType}');
      }
    }

    final ordinaryAckIds = <String>[];
    final appliedDeviceClaims = <String, (int, String)>{};
    Object? ordinaryFailure;
    StackTrace? ordinaryFailureStack;
    if (ordinaryMessages.isNotEmpty) {
      final guardedGroupPage =
          type == 'C2G' &&
          ordinaryMessages.any(
            (msg) =>
                msg.containsKey('offline_terminal') ||
                msg.containsKey('offline_edit') ||
                msg.containsKey('journal_member_epoch') ||
                msg.containsKey('journal_member_version'),
          );
      requireCurrent();
      try {
        final ids = await MessageRepo(tableName: MessageRepo.getTableName(type))
            .batchInsertOfflineMessages(
              ordinaryMessages,
              trustedC2cOffline: type == 'C2C',
              requireGroupOfflineCurrent: guardedGroupPage
                  ? requireCurrent
                  : null,
              onS2CMessage: (msgData) async {
                final action = msgData['action']?.toString().toLowerCase();
                if (action == 'device_kicked' ||
                    action == 'device_force_offline') {
                  // Storage may yield before the callback. Do not let an old
                  // offline page adopt the replacement login as its owner.
                  requireCurrent();
                }
                // 处理 S2C 消息
                await MessageS2CService.switchS2C(
                  msgData,
                  propagateErrors: true,
                );
              },
              // M08A（T08 G2）：C2C 批次的 applied 推进与机器持久化在
              // 消息落库的同一事务内完成（调用位=写入器事务尾部）；任一
              // 失败随事务整体回滚，绝不半提交。
              onTransactionTail: deviceCursorPlans == null
                  ? null
                  : (txn, acknowledgedIds) {
                      final plans = deviceCursorPlans!;
                      final runtime = deviceSyncRuntime!;
                      return _applyCursorClaimsInTransaction(
                        plans,
                        runtime,
                        acknowledgedIds,
                        appliedDeviceClaims,
                        txn,
                      );
                    },
            );
        requireCurrent();
        if (guardedGroupPage && kIsWeb) {
          final session = authSessionReader.current;
          final db = await SqliteService.to.db;
          requireCurrent();
          if (db == null) throw StateError('Group offline storage unavailable');
          await durableBrowserAccountDatabase(
            db,
            databaseName: SqliteService.databaseNameForUid(session.uid),
          );
          requireCurrent();
        }
        ordinaryAckIds.addAll(ids ?? <String>[]);
      } on Object catch (e, stack) {
        requireCurrent();
        // 批量入库失败：普通消息不入 ACK（服务端保留 pending 下次重拉，
        // msg_id 幂等兜底重复插入），已入库的加密消息仍正常 ACK
        iPrint('普通离线消息批量入库失败本批不ACK err=${e.runtimeType}');
        ordinaryFailure = e;
        ordinaryFailureStack = stack;
      }
    }
    final groupReadAckIds = type == 'C2G' && ordinaryFailure == null
        ? await _applyOfflineGroupReadSync(processedMessages, requireCurrent)
        : const <String>[];
    final msgIds = {
      ...encryptedAckIds,
      ...ordinaryAckIds,
      ...groupReadAckIds,
    }.toList();

    if (msgIds.isNotEmpty) {
      requireCurrent();
      // 发送确认消息
      await service._sendOfflineAck(type, msgIds, client, requireCurrent);
      requireCurrent();
    }

    // M08A（C-05）：事务已成功提交的 applied 认领才允许入队 DEVICE_ACK；
    // 队列合并 per-cursor 条目并按退避重试（确认/拒绝/超时语义见
    // DeviceAckRetryQueue）。
    if (appliedDeviceClaims.isNotEmpty) {
      requireCurrent();
      final runtime = deviceSyncRuntime!;
      for (final entry in appliedDeviceClaims.entries) {
        final plan = deviceCursorPlans![entry.key];
        if (plan == null) continue;
        runtime.enqueueAck(
          plan.machine.key,
          entry.value.$1,
          lastEventId: entry.value.$2,
        );
      }
      unawaited(runtime.ackQueue.pump());
    }

    // 已提交的安全消息仍可 ACK，但失败批次不能推进游标或计为成功。
    if (ordinaryFailure != null) {
      Error.throwWithStackTrace(ordinaryFailure, ordinaryFailureStack!);
    }
    iPrint('$type 离线消息处理完成');
    final acknowledged = msgIds.toSet();
    return processedMessages.length == messages.length &&
        processedMessages.every((message) {
          final id = (message['msg_id'] ?? message['id'])?.toString() ?? '';
          return id.isNotEmpty && acknowledged.contains(id);
        });
  } on Object catch (e) {
    iPrint('处理 $type 离线消息失败: ${e.runtimeType}');
    rethrow;
  }
}

/// C2C 批次的设备游标计划：一个分区（会话域 c2c:{min}:{max}）一条。
/// 收集本批信封的 conv_seq（位置→msg_id 锚）与 committed_seq 观测。
class _DeviceCursorBatchPlan {
  _DeviceCursorBatchPlan(this.machine);

  final DeviceSyncCursorMachine machine;

  /// 本批信封携带的 conv_seq → msg_id（相关性锚）。
  final Map<int, String> seqToMsgId = {};

  /// 事务尾部连续认领：从当前 applied 起，按本批已认账（acknowledged）
  /// 的 msg_id 连续延伸；遇缺口/未认账位置即停（诚实窗口——绝不越过
  /// 本地未应用的位置宣称 applied）。返回 null = 无可认领。
  (int, String)? resolveAppliedClaim(Set<String> acknowledgedIds) {
    final phase = machine.phase;
    if (phase == DeviceSyncPhase.stale || machine.isRevoked) {
      // STALE/REVOKED 需要走显式恢复/整备流（另卡），普通批次不得推进。
      return null;
    }
    final committed = machine.watermarks.committedSeq;
    var applied = machine.watermarks.appliedSeq;
    var lastEventId = machine.lastEventId;
    final seqs = seqToMsgId.keys.toList()..sort();
    for (final seq in seqs) {
      if (seq <= applied) continue;
      if (seq != applied + 1) break; // 缺口：停止（诚实窗口）
      if (seq > committed) break; // 无 committed 供给 → 不推进（诚实窗口）
      final msgId = seqToMsgId[seq]!;
      if (!acknowledgedIds.contains(msgId)) break;
      applied = seq;
      lastEventId = msgId;
    }
    if (applied > machine.watermarks.appliedSeq) {
      return (applied, lastEventId);
    }
    return null;
  }
}

/// 批级 committed 观测（C-04 §2）：响应级 committed_seq + 逐信封
/// committed_seq 都作为 observeCommitted 输入；缺失/非法 → 不推进
/// （诚实窗口，机器既有单调守卫处理越序）。
void _observeBatchCommitted(
  Map<String, _DeviceCursorBatchPlan> plans,
  DeviceSyncCursorRuntime runtime,
  List<Map<String, dynamic>> messages,
  int? responseCommittedSeq,
) {
  final self = authSessionReader.current.uid;
  if (self.isEmpty) return;
  for (final msg in messages) {
    final from = msg['from']?.toString() ?? '';
    final to = msg['to']?.toString() ?? '';
    final peer = from == self ? to : from;
    if (peer.isEmpty) continue;
    final key = DeviceCursorKey(
      environment: currentEnv,
      uid: self,
      did: deviceId,
      partitionKey: c2cPartitionKey(self, peer),
    );
    final plan = plans.putIfAbsent(
      key.partitionKey,
      () => _DeviceCursorBatchPlan(runtime.machineFor(key)),
    );
    final envelopeCommitted = parseSeqString(msg['committed_seq']);
    if (envelopeCommitted != null && envelopeCommitted > 0) {
      plan.machine.observeCommitted(envelopeCommitted);
    }
    final seq = parseSeqString(msg['conv_seq']);
    final msgId = (msg['msg_id'] ?? msg['id'])?.toString() ?? '';
    if (seq != null && seq > 0 && msgId.isNotEmpty) {
      plan.seqToMsgId[seq] = msgId;
    }
  }
  if (responseCommittedSeq == null || responseCommittedSeq <= 0) return;
  for (final plan in plans.values) {
    plan.machine.observeCommitted(responseCommittedSeq);
  }
}

/// 消息落库事务尾部（OfflineMessageWriter 事务闭包内、提交前）：把每
/// 个分区的连续 applied 认领推进到内存机器并随同一事务持久化（T08 G2）。
/// [appliedClaims] 供提交成功后 enqueueAck 使用——本地事务未提交绝不
/// 入队（C-05）。
Future<void> _applyCursorClaimsInTransaction(
  Map<String, _DeviceCursorBatchPlan> plans,
  DeviceSyncCursorRuntime runtime,
  List<String> acknowledgedIds,
  Map<String, (int, String)> appliedClaims,
  Transaction txn,
) async {
  final acknowledged = acknowledgedIds.toSet();
  for (final entry in plans.entries) {
    final plan = entry.value;
    final claim = plan.resolveAppliedClaim(acknowledged);
    if (claim == null) continue;
    plan.machine.markApplied(claim.$1, lastEventId: claim.$2);
    await runtime.persistMachineInTransaction(
      txn,
      plan.machine,
      updatedAtMs: DateTimeHelper.millisecond(),
    );
    appliedClaims[entry.key] = claim;
  }
}

Future<List<String>> _applyOfflineGroupReadSync(
  List<Map<String, dynamic>> messages,
  void Function() requireCurrent,
) async {
  final acknowledged = <String>[];
  final uid = authSessionReader.current.uid;
  var appliedLocalRead = false;
  for (final message in messages) {
    if (message['offline_group_read'] != true) continue;
    requireCurrent();
    final id = message['msg_id'];
    final actor = message['from']?.toString() ?? '';
    final body = message['payload'];
    if (id is! String ||
        !id.startsWith('group-action:') ||
        id != message['journal_event_id'] ||
        actor.isEmpty ||
        uid.isEmpty ||
        message['action'] != 'message_read_sync' ||
        body is! Map ||
        body['conversation_type'] != 'c2g' ||
        body['gid']?.toString() != message['to']?.toString() ||
        body['msg_ids'] is! List ||
        (body['msg_ids'] as List).isEmpty) {
      throw const FormatException('Invalid WAL group read sync');
    }
    // A peer's read cursor belongs to that peer, not to the local account.
    if (actor == uid) {
      await MessageS2CService.switchS2C({
        ...message,
        'type': 'S2C',
        'to': uid,
      }, propagateErrors: true);
      requireCurrent();
      appliedLocalRead = true;
    }
    acknowledged.add(id);
  }
  if (appliedLocalRead && kIsWeb) {
    final db = await SqliteService.to.db;
    requireCurrent();
    if (db == null) throw StateError('Group offline storage unavailable');
    await durableBrowserAccountDatabase(
      db,
      databaseName: SqliteService.databaseNameForUid(uid),
    );
    requireCurrent();
  }
  return acknowledged;
}
