import 'package:imboy/service/web_writer_gate.dart';
import 'package:imboy/service/server_ack_receipts.dart';
import 'package:imboy/service/c2g_send_gate.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/account_local_task_registry.dart';

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show visibleForTesting;

import 'package:imboy/component/helper/app_clock.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/service/e2ee/attachment_seal_policy.dart';
import 'package:imboy/service/e2ee/capability_guard.dart';
import 'package:imboy/service/e2ee/crypto_store.dart';
import 'package:imboy/service/e2ee/retry_plaintext_guard.dart';
import 'package:imboy/service/e2ee/protected_frame_v3.dart';
import 'package:imboy/service/e2ee_service.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/event_subscription_manager.dart';
import 'package:imboy/service/protocol/outbound_message.dart';
import 'package:imboy/service/retry_policy.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/store/api/msg_api.dart';
import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';

part 'message_retry_info.dart';
part 'message_retry_tasks.dart';
part 'message_retry_attachment.dart';

enum ManualRetryResult { submitted, confirmed, unconfirmed, failed }

/// MessageRetry
/// 消息重试机制，处理失败消息的重试逻辑
/// Message retry mechanism for handling failed message retries

class MessageRetry with EventSubscriptionManager {
  @visibleForTesting
  Future<void> Function()? beforeRetryUiPublishForTest;

  /// R20-A：进程级单调基准（重试间隔与墙钟解耦，墙钟回拨/前跳
  /// 不改变重试节奏、不产生忙循环）。
  final AppClockMark _monotonicEpoch = appClock.mark();
  int _nowElapsedMs() => appClock.elapsedMs(_monotonicEpoch);

  /// 单例实例
  static MessageRetry? _instance;

  /// 获取单例实例
  static MessageRetry get instance {
    _instance ??= MessageRetry._internal();
    return _instance!;
  }

  /// 私有构造函数
  MessageRetry._internal() {
    _init();
  }

  /// 消息重试队列，存储发送失败的消息
  /// Message retry queue for failed messages.
  final Map<String, MessageRetryInfo> _retryQueue = {};

  /// 最大自动重试次数（单一真值 [RetryPolicy.maxRetryAttempts]）
  static const int _maxRetryAttempts = RetryPolicy.maxRetryAttempts;

  /// 重试定时器
  /// Retry timer.
  Timer? _retryTimer;

  /// 网络在线状态
  /// Network online status.
  bool _isOnline = true;

  /// 扫描互斥：网络恢复事件与定时 tick 可能并发触发 retryFailedMessages，
  /// 两次扫描都在 lastRetryTime 更新前通过间隔检查会各重投一次（双发）。
  bool _isScanning = false;
  bool _scanAfterRestore = false;

  // Invalidate in-flight recovery scans when the queue is cleared or disposed.
  int _queueEpoch = 0;

  /// 启动时失败消息扫描的句柄。
  ///
  /// 生产路径保持 fire-and-forget；测试/应用退出路径可以等待它完成，
  /// 避免扫描在本地数据库关闭后继续访问消息映射层。
  Future<void>? _initialScan;

  /// 获取在线状态
  bool get isOnline => _isOnline;

  /// 内部初始化方法
  void _init() {
    if (!isWebWriterReady) return;
    // 启动消息重试机制
    startRetryTimer();

    // 订阅网络连接状态事件（解耦：使用事件总线而非直接监听 MessageService）
    // Subscribe to network connection status event (decoupling: use event bus instead of directly listening to MessageService)
    subscribeTo(
      AppEventBus.on<NetworkConnectionEvent>().listen((event) {
        _isOnline = event.isConnected;
        if (event.isConnected) {
          // 网络恢复时重试失败的消息
          // Retry failed messages when network recovers
          unawaited(retryFailedMessages());
        }
      }),
    );

    // 订阅重试消息请求事件（解耦：通过事件总线接收重试请求）
    // Subscribe to retry messages request event (decoupling: receive retry requests via event bus)
    subscribeTo(
      AppEventBus.on<RetryMessagesRequestedEvent>().listen((event) {
        unawaited(
          retryFailedMessages(
            socketRestored: event.source == 'WebSocketConnected',
          ),
        );
        iPrint(
          '🔄 [RETRY_QUEUE] 触发消息重试: source=${event.source}, reason=${event.reason}',
        );
      }),
    );

    // 【新增】应用启动时扫描失败消息并添加到重试队列
    _initialScan = _scanAndRetryFailedMessages();
    unawaited(_initialScan!);

    // 【新增】订阅从重试队列移除请求事件（解耦：通过事件总线接收移除请求）
    // Subscribe to remove from retry queue request event (decoupling: receive removal requests via event bus)
    // 使用 EventSubscriptionManager 管理
    subscribeTo(
      AppEventBus.on<RemoveFromRetryQueueRequestedEvent>().listen((event) {
        // Inbound receipt confirmation cannot remove an outgoing retry or
        // confirm its crypto outbox entry, even if a stale producer emits it.
        if (event.reason == 'client_ack_confirm') return;
        if (!_isRemovalSessionCurrent(event)) return;
        final pending = _retryQueue[event.messageId];
        if (pending != null &&
            pending.sessionGeneration != event.sessionGeneration) {
          return;
        }
        removeFromRetryQueue(event.messageId);
        // E2EE-027：仅服务端成功 ACK 确认 outbox，其他移除原因保留恢复数据。
        unawaited(_confirmOutboxQuietly(event));
        iPrint(
          '🗑️ [RETRY_QUEUE] 从重试队列移除: messageId=${event.messageId}, reason=${event.reason}',
        );
      }),
    );
  }

  bool _isRemovalSessionCurrent(RemoveFromRetryQueueRequestedEvent event) {
    final session = UserRepoLocal.to;
    return isWebWriterReady &&
        !session.isClearingSession &&
        session.currentUid == event.ownerUid &&
        session.isCurrentSession(event.sessionGeneration);
  }

  /// E2EE-027：确认 outbox；失败只记日志，不阻断 ACK/重试移除。
  Future<void> _confirmOutboxQuietly(
    RemoveFromRetryQueueRequestedEvent event,
  ) => _runAccountRetryTask<void>(
    cancelled: null,
    operation: () => _confirmCurrentOutbox(event),
  );

  Future<void> _confirmCurrentOutbox(
    RemoveFromRetryQueueRequestedEvent event,
  ) async {
    bool isCurrent() => _isRemovalSessionCurrent(event);
    if (event.reason != 'server_ack' || !isCurrent()) return;
    try {
      final db = await SqliteService.to.db;
      if (db == null || !isCurrent()) return;
      await CryptoStore(db)
          .confirmOutbox(event.messageId, isCurrent: isCurrent);
    } on Object catch (e) {
      iPrint(
        '⚠️ [RETRY] outbox 确认失败（不影响 ACK）: ${event.messageId}, errType=${e.runtimeType}',
      );
    }
  }

  /// Stop timers/subscriptions while retaining every retry entry for reload.
  static void suspendForStorageFailure() {
    final current = _instance;
    if (current == null) return;
    current._queueEpoch++;
    current._retryTimer?.cancel();
    current._retryTimer = null;
    current.cancelAllSubscriptions();
  }

  /// 释放资源
  void dispose() {
    _queueEpoch++;
    _retryTimer?.cancel();
    _retryTimer = null;
    if (isWebWriterReady) _retryQueue.clear();
    // 【新增】使用 EventSubscriptionManager 统一取消所有事件订阅
    // Cancel all event subscriptions using EventSubscriptionManager
    cancelAllSubscriptions();
    _instance = null;
  }

  /// 清空重试队列（不影响订阅和定时器）
  void clearRetryQueue() {
    _queueEpoch++;
    if (isWebWriterReady) _retryQueue.clear();
  }

  /// Called after the account's complete workflows have drained.
  static void removeAccount(String uid) {
    requireWebWriter();
    _instance?._retryQueue.removeWhere((_, info) => info.ownerUid == uid);
    if (_instance?._retryQueue.isEmpty ?? false) {
      _instance?._retryTimer?.cancel();
      _instance?._retryTimer = null;
    }
  }

  /// 扫描节拍：须接近 RetryPolicy.messageSendRetryIntervals 最小档（3s），
  /// 否则名义退避 3s 实际最坏要等满一个节拍（原 30s 节拍即此问题）。
  /// 5s 对 [3,5,10,20]s 各档的到期误差 ≤ 一个节拍，可接受。
  static const Duration _scanTick = Duration(seconds: 5);

  /// 启动重试定时器（自适应：队列为空时自动停止以节省 CPU）
  /// Start retry timer (adaptive: auto-stops when queue is empty).
  void startRetryTimer() {
    if (!isWebWriterReady) return;
    _retryTimer?.cancel();
    _retryTimer = Timer.periodic(_scanTick, (_) {
      if (_retryQueue.isEmpty) {
        _retryTimer?.cancel();
        _retryTimer = null;
        return;
      }
      unawaited(retryFailedMessages());
    });
  }

  /// 确保定时器运行（添加消息时调用）
  void _ensureTimerRunning() {
    if (_retryTimer == null || !_retryTimer!.isActive) {
      startRetryTimer();
    }
  }

  /// 获取消息仓库（内联方法，避免依赖 MessageService）
  /// Get message repository (inlined method to avoid dependency on MessageService)
  MessageRepo getMessageRepo(String type) =>
      MessageRepo(tableName: MessageRepo.getTableName(type));

  /// 【新增】扫描数据库中的失败消息并添加到重试队列
  /// Scan failed messages from database and add to retry queue.
  Future<void> _scanAndRetryFailedMessages() => _runAccountRetryTask<void>(
    cancelled: null,
    operation: _scanCurrentAccount,
  );

  Future<void> _scanCurrentAccount() async {
    final session = UserRepoLocal.to;
    final generation = session.sessionGeneration;
    final epoch = _queueEpoch;
    bool scanCurrent() =>
        isWebWriterReady &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession &&
        epoch == _queueEpoch;
    if (!scanCurrent()) return;
    try {
      // 测试/早期启动阶段可能尚未初始化 StorageService，跳过扫描避免噪音日志
      if (!_isStorageReadyForRetryScan()) {
        iPrint('⚠️ [RETRY_SCAN] Storage 未就绪，跳过失败消息扫描');
        return;
      }

      iPrint('🔍 [RETRY_SCAN] 开始扫描失败消息...');

      // 需要重试的消息状态：sending（发送中）、pendingRetry（待重试）。
      // repo.page 不按状态过滤，每表只查一次、单遍按状态集过滤
      //（原实现按状态循环把同一批行查 3 遍）。
      //
      // ⚠️ **不含 error**：那是本状态机自己的终态。
      // `_markMessageAsError` 在 retryCount 达上限时把行置为 error 并出队，
      // 而 error 原本也在这张扫描表里 —— 下一次扫描立刻把它捞回来，
      // retryCount 归零（队列是内存的），再重试 4 次，再置 error……
      // 闭环自噬，放弃上限形同虚设。真机实测：一条服务端恒拒的存量坏消息
      // （msg_type 为空）每 5~10s 就被重发一次，永远不停。
      //
      // error 的语义是「已放弃并已告知用户」：聊天页渲染失败标记，
      // 用户点它走 `MessageRetry.retryMessage` 显式重发。自动扫描不该复活终态。
      // sending / pendingRetry 则是进程被杀留下的中间态，必须恢复重试。
      const statusesToRetry = {
        IMBoyMessageStatus.sending,
        IMBoyMessageStatus.pendingRetry,
      };

      // 获取所有消息表
      final tables = ['c2c', 'c2g', 'c2s'];

      int totalFound = 0;
      int totalAdded = 0;

      for (final table in tables) {
        if (!scanCurrent()) return;
        try {
          final repo = getMessageRepo(table);
          final counts = await _scanTable(
            repo,
            table,
            statusesToRetry,
            scanCurrent,
          );
          if (!scanCurrent()) return;
          totalFound += counts.found;
          totalAdded += counts.added;
        } on Object catch (e) {
          iPrint('⚠️ [RETRY_SCAN] 扫描表 $table 失败: $e');
        }
      }

      iPrint(
        '📊 [RETRY_SCAN] 扫描完成: 发现 $totalFound 条失败消息，添加 $totalAdded 条到重试队列',
      );

      // 如果网络已连接，立即尝试重试
      if (isOnline && totalAdded > 0) {
        iPrint('🚀 [RETRY_SCAN] 网络已连接，立即重试失败消息...');
        await retryFailedMessages();
      }
    } on Object catch (e) {
      iPrint('❌ [RETRY_SCAN] 扫描失败消息出错: $e');
    }
  }

  Future<({int found, int added})> _scanTable(
    MessageRepo repo,
    String table,
    Set<int> statusesToRetry,
    bool Function() scanCurrent,
  ) async {
    const pageSize = 100;
    int found = 0;
    int added = 0;
    int? beforeCreatedAt;
    int? beforeAutoId;

    while (scanCurrent()) {
      final messages = await repo.pageRetryCandidates(
        statuses: statusesToRetry.toList(growable: false),
        limit: pageSize,
        beforeCreatedAt: beforeCreatedAt,
        beforeAutoId: beforeAutoId,
      );
      if (!scanCurrent()) break;
      for (final msg in messages) {
        if (msg.id.isEmpty) continue;
        found++;
        if (_retryQueue.containsKey(msg.id)) continue;
        addToRetryQueue(msg.id, table);
        added++;
        iPrint(
          '✅ [RETRY_SCAN] 添加失败消息到重试队列: msgId=${msg.id}, status=${msg.status}, table=$table',
        );
      }
      if (messages.length < pageSize) break;
      final last = messages.last;
      beforeCreatedAt = last.createdAt;
      beforeAutoId = last.autoId;
    }
    return (found: found, added: added);
  }

  bool _isStorageReadyForRetryScan() {
    try {
      // 触发一次最小读取验证 StorageService 是否可用
      UserRepoLocal.to.currentUid;
      return true;
    } catch (_) {
      return false;
    }
  }

  /// 将消息添加到重试队列
  /// Freshly persisted attachment outboxes have not attempted a socket write.
  /// Keep the same session, policy, CAS and dispatch gates as the retry path.
  Future<void> dispatchQueuedAttachment(String messageId, String type) async {
    if (_retryQueue.containsKey(messageId)) return;
    addToRetryQueue(messageId, type);
    final info = _retryQueue[messageId];
    if (info == null || !isOnline) return;
    info.initialDispatch = true;
    try {
      await _runAccountRetryTask<void>(
        cancelled: null,
        operation: () => _retryMessage(info),
      );
    } finally {
      info.initialDispatch = false;
      if (info._readyAfterReconnect && _isCurrentRetry(info)) {
        await retryFailedMessages(socketRestored: true);
      }
    }
  }

  /// 首发和手动重试先绑定队列项，避免遗漏写入前断线通知。
  void dispatchClaimedMessage(
    String encoded,
    String? id,
    String type,
    int generation,
  ) {
    if (id != null && id.isNotEmpty) addToRetryQueue(id, type);
    _dispatch(encoded, id, generation, _retryQueue[id]);
  }

  void _dispatch(
    String encoded,
    String? id,
    int generation,
    MessageRetryInfo? info,
  ) {
    void Function()? onDisconnected;
    if (info != null &&
        info.sessionGeneration == generation &&
        _isCurrentRetry(info)) {
      final sequence = ++info._dispatchSequence;
      info._unsentAtDisconnect = false;
      info._readyAfterReconnect = false;
      onDisconnected = () {
        if (_isCurrentRetry(info) && info._dispatchSequence == sequence) {
          info._unsentAtDisconnect = true;
        }
      };
    }
    AppEventBus.fire(
      WebSocketMessageSendRequestEvent(
        onDisconnectedBeforeWrite: onDisconnected,
        message: encoded,
        messageId: id,
        sessionGeneration: generation,
        dispatchClaimed: true,
      ),
    );
  }

  /// Add message to retry queue.
  void addToRetryQueue(String messageId, String type) {
    if (!isWebWriterReady) return;
    if (UserRepoLocal.to.currentUid.isEmpty ||
        UserRepoLocal.to.isAuthTransitioning) {
      return;
    }
    final normalizedType = _normalizeMessageType(type);
    final existing = _retryQueue[messageId];
    if (existing != null) {
      iPrint(
        '⚠️ [RETRY_QUEUE] 消息已在重试队列中，跳过重复添加: $messageId, retryCount=${existing.retryCount}',
      );
      return;
    }

    _retryQueue[messageId] = MessageRetryInfo(
      messageId: messageId,
      type: normalizedType,
      retryCount: 0,
      lastRetryTime: _nowElapsedMs(),
    );
    _ensureTimerRunning();
    // 标记为"待重试"中间态（异步容错；不覆盖已成功/已撤回的终态）
    unawaited(_markPendingRetryStatus(_retryQueue[messageId]!));
    iPrint('消息加入重试队列: $messageId, type=$normalizedType');
  }

  /// 将队列中消息置为 pendingRetry 中间态（仅当其仍处发送中/失败态）。
  ///
  /// 守卫：已 sent/delivered/seen/撤回 的终态不回退，避免覆盖成功/撤回结果。
  Future<void> _markPendingRetryStatus(MessageRetryInfo info) =>
      _runAccountRetryTask<void>(
        cancelled: null,
        operation: () => _markCurrentPendingRetryStatus(info),
      );

  Future<void> _markCurrentPendingRetryStatus(MessageRetryInfo info) async {
    final messageId = info.messageId;
    try {
      if (!_isCurrentRetry(info)) return;
      final repo = getMessageRepo(info.type);
      final msg = await repo.find(messageId);
      if (!_isCurrentRetry(info) || msg == null) return;
      final s = msg.status;
      if (s == IMBoyMessageStatus.sent ||
          s == IMBoyMessageStatus.delivered ||
          s == IMBoyMessageStatus.seen ||
          IMBoyMessageStatus.isRevokedStatus(s) ||
          s == IMBoyMessageStatus.pendingRetry) {
        return;
      }
      // CAS 原子写：仅当仍是 sending 才降级为 pendingRetry。
      // 上面 find→判定→写 存在 await 挂起点（TOCTOU）：C2G 自扇出的
      // 独占事务会把 SERVER_ACK 的 sent(11) 写推后，本方法的陈旧写
      // 曾把 11 覆盖回 12 → 群消息状态永卡"发送中"时钟（QA#32）。
      await repo.updateWithConditions(
        {'status': IMBoyMessageStatus.pendingRetry},
        where: 'id = ? AND status = ?',
        whereArgs: [messageId, IMBoyMessageStatus.sending],
      );
    } on Object catch (e) {
      iPrint('⚠️ [RETRY_QUEUE] 置 pendingRetry 失败: $messageId, $e');
    }
  }

  /// 从重试队列中移除消息
  /// Remove message from retry queue.
  void removeFromRetryQueue(String messageId) {
    if (!isWebWriterReady) return;
    if (_retryQueue.remove(messageId) != null) {
      iPrint('消息从重试队列移除: $messageId');
    }
  }

  /// 重试失败的消息
  /// Retry failed messages.
  Future<void> retryFailedMessages({bool socketRestored = false}) async {
    if (!isWebWriterReady) return;
    if (!isOnline || _retryQueue.isEmpty) return;
    // 重入互斥：见 _isScanning 声明处注释
    if (socketRestored) {
      for (final info in _retryQueue.values) {
        if (info._unsentAtDisconnect && _isCurrentRetry(info)) {
          info._readyAfterReconnect = true;
          if (_isScanning) _scanAfterRestore = true;
        }
      }
    }
    if (_isScanning) return;
    _isScanning = true;
    try {
      await _runAccountRetryTask<void>(
        cancelled: null,
        operation: _retryFailedMessagesLocked,
      );
    } finally {
      _isScanning = false;
      if (_scanAfterRestore) {
        _scanAfterRestore = false;
        await retryFailedMessages();
      }
    }
  }

  bool _isCurrentRetry(MessageRetryInfo info) =>
      isWebWriterReady &&
      identical(_retryQueue[info.messageId], info) &&
      UserRepoLocal.to.currentUid == info.ownerUid &&
      UserRepoLocal.to.isCurrentSession(info.sessionGeneration) &&
      !UserRepoLocal.to.isAuthTransitioning;

  void _removeRetryIfSame(MessageRetryInfo info) {
    if (!isWebWriterReady) return;
    if (identical(_retryQueue[info.messageId], info)) {
      _retryQueue.remove(info.messageId);
    }
  }

  Future<void> _retryFailedMessagesLocked() async {
    if (!isWebWriterReady) return;
    final now = _nowElapsedMs();

    // 重试间隔：单一真值源 RetryPolicy（与 SDK sendWithAck 对齐）
    final intervals = RetryPolicy.messageSendRetryIntervals;

    // 筛选需要重试的消息
    final toRemove = <(MessageRetryInfo, int)>[];
    final retryList = <(MessageRetryInfo, int)>[];

    for (final info in _retryQueue.values.toList(growable: false)) {
      if (!isWebWriterReady) return;
      final sequence = info._dispatchSequence;
      if (!_isCurrentRetry(info)) {
        toRemove.add((info, sequence));
        continue;
      }
      if (info.initialDispatch) continue;
      // 检查是否超过最大重试次数
      if (info.retryCount >= _maxRetryAttempts) {
        await _markMessageAsError(info);
        toRemove.add((info, sequence));
        continue;
      }

      // 检查是否超过重试间隔时间
      final intervalMs =
          intervals[info.retryCount.clamp(0, intervals.length - 1)];
      if (!info._readyAfterReconnect &&
          (now - info.lastRetryTime) < intervalMs) {
        continue;
      }

      // 检查消息状态，已成功则无需重试
      final repo = getMessageRepo(info.type);
      final msg = await repo.find(info.messageId);
      if (!_isCurrentRetry(info)) {
        toRemove.add((info, sequence));
        continue;
      }

      if (!isWebWriterReady) return;
      if (msg == null) {
        // 消息不存在，从队列移除
        toRemove.add((info, sequence));
        continue;
      }

      if (msg.status != IMBoyMessageStatus.sending &&
          msg.status != IMBoyMessageStatus.pendingRetry) {
        // 拒收/放弃和成功/撤回一样，不得被旧队列项自动复活。
        iPrint('✅ [RETRY] 消息已结束自动重试: ${info.messageId}, status=${msg.status}');
        toRemove.add((info, sequence));
        continue;
      }

      retryList.add((info, sequence));
    }

    // 清理不需要重试的消息
    for (final (info, sequence) in toRemove) {
      if (sequence != info._dispatchSequence) continue;
      _removeRetryIfSame(info);
    }

    // 重试消息
    for (final (info, sequence) in retryList) {
      if (sequence != info._dispatchSequence) continue;
      await _retryMessage(info);
    }
  }

  /// E2EE-062：判定该行是否属于「该加密却是明文」，必须拦下不得重发。
  ///
  /// 判据与发送路径 `ChatNetworkService.encryptPayload` **同源**：
  /// 群级 E2EE 强制（P0-B B4，独立于全局策略）或 PolicyGate 要求加密。
  /// 判据本身取不到时（策略未就绪会抛 [E2eeSecurityException]）一律按
  /// **需要加密**处理——未知即拦，不得 fail-open。
  ///
  /// LT02-SEC-01（AI-ID=B）：AI 明文豁免只经共享身份门 [AiPlaintextGate]
  /// 授权。本路径是**非 UI 语境**（后台重发，无用户交互），
  /// interactiveConfirm=false：无有效确认时不弹窗、不放行——本地徽章
  /// account_type=1 的明文行在 required 部署下一律拦下落终态 error，
  /// 后端拒绝（policy_violation/agent 不认）后也绝不重发明文。
  Future<bool> _isPlaintextRetryBlocked(MessageModel msg) async {
    final chatType = msg.type ?? 'C2C';
    bool encryptionRequired;
    try {
      encryptionRequired = await E2EEService.shouldEncryptOutgoingPayload(
        chatType,
        toId: msg.toId.toString(),
      );
    } on Object {
      encryptionRequired = true;
    }
    if (shouldBlockPlaintextRetry(
      encryptionRequired: encryptionRequired,
      e2ee: msg.e2ee,
      // E2EE-061：带 content key 的行，无论策略怎么说都不得明文重发。
      // A4FIX F3：chat_history_bundle 行的密钥嵌在 entries[].payload 内，
      // 终检须 bundle 感知递归（compose 期放行后策略翻明文的窗口内，
      // 顶层检测会漏判嵌套 descriptor → 带新密钥的 bundle 明文重发）。
      carriesContentKey: AttachmentSealPolicy.isSealedPayloadDeep(
        msg.payload,
        msgType: msg.msgType,
      ),
    )) {
      return true;
    }
    // AC-06：降级密文闸门——加密必需下，套件非 scope 固定 required 的密文行
    // （典型：策略升级前的存量 RSA legacy 密文）不得经重发路径继续出网，
    // 否则重发通道成为发送侧固定套件策略（C02）的旁路。
    return isDowngradedCipherRetryBlocked(
      encryptionRequired: encryptionRequired,
      chatType: chatType,
      e2ee: msg.e2ee,
    );
  }

  /// 重试单个消息
  /// Retry single message.
  ///
  /// 【修复 H3】使用数据库事务防止竞态条件
  /// 确保消息状态检查和更新的原子性
  Future<void> _retryMessage(MessageRetryInfo info) async {
    if (!_isCurrentRetry(info)) return;
    // 手动重发可能沿用同一队列项，旧查询只能作用于当时的派发序号。
    final sequence = info._dispatchSequence;
    bool current() =>
        _isCurrentRetry(info) && sequence == info._dispatchSequence;
    try {
      final repo = getMessageRepo(info.type);

      // E2EE-062：明文闸门。本路径**不经过** encryptPayload 与 PolicyGate，
      // 直接把库里的 payload 原样发出。加密失败（OTK 耗尽 / 被限流）的行此时
      // 是明文且 e2ee 为空，却仍在重试状态集里（sending/pendingRetry）——
      // 不拦就等于把发送侧的 fail-closed 整条旁路掉。
      //
      // 闸门必须排在 **CAS 之前**：拒绝后不得进入发送 CAS，应落终态后出队。
      // 排在 CAS 之后的话，被拦的行每个扫描周期都会被翻成 `sending`，
      // 用户永远看到「发送中」而不是「失败」，DB 写入无上限；且随后即出队，
      // retryCount 被丢弃，**永远到不了放弃上限**。
      final msg = await repo.find(info.messageId);
      if (!current()) return;
      if (msg == null ||
          (msg.status != IMBoyMessageStatus.sending &&
              msg.status != IMBoyMessageStatus.pendingRetry)) {
        iPrint('⚠️ [RETRY] 消息已删除或结束自动重试: ${info.messageId}');
        if (current()) _removeRetryIfSame(info);
        return;
      }
      if (await _attachmentRetryResult(msg, current) != null) {
        if (current()) _removeRetryIfSame(info);
        return;
      }
      final blocked = await _isPlaintextRetryBlocked(msg);
      if (!current()) return;
      if (blocked) {
        iPrint('🚫 [RETRY] 未加密消息不得重发，已拦下: ${info.messageId}');
        // 必须落终态再出队：库里的 payload 已经是明文，闸门条件不会自行好转。
        // 只出队不改状态的话，行仍是 sending/pendingRetry，下一轮扫描原样捞回，
        // 每个周期白跑一遍 DB —— 与 error 被扫描表收录是同一类闭环自噬。
        await _markMessageAsError(info);
        if (current()) _removeRetryIfSame(info);
        return;
      }

      // 使用 CAS (Compare-And-Set) 防止并发状态覆盖：
      // 仅中间态可自动发送；拒收在上面的 await 后落库也不能被复活。
      final updatedRows = await repo.updateWithConditions(
        {'id': info.messageId, 'status': IMBoyMessageStatus.sending},
        where: "id = ? AND status IN (?, ?)",
        whereArgs: [
          info.messageId,
          IMBoyMessageStatus.sending,
          IMBoyMessageStatus.pendingRetry,
        ],
      );

      if (!current()) return;

      // 如果没有更新任何行，说明消息状态已被其他操作改变，跳过重试
      if (updatedRows == 0) {
        final msg = await repo.find(info.messageId);
        if (msg == null) {
          iPrint('⚠️ [RETRY] 消息不存在，从重试队列移除: ${info.messageId}');
        } else {
          iPrint(
            '⚠️ [RETRY] 消息状态已变更，跳过重试: ${info.messageId}, 当前状态: ${msg.status}',
          );
        }
        if (current()) _removeRetryIfSame(info);
        return;
      }

      // 记录一次重试尝试（发送提交即记一次，ACK 到达后由外部移除队列）
      if (!info.initialDispatch) info.retryCount++;
      info.lastRetryTime = _nowElapsedMs();
      iPrint('出站发送消息: ${info.messageId}, 第${info.retryCount}次重试');

      // 构造消息数据（msg 已在 CAS 之前读到；CAS 只改 status，
      // 而下方 messageData 不含 status，故复用安全、不必重读）
      // WebSocket API v2.0: msg_type、action、e2ee 字段提升到顶层
      final messageData = {
        'id': msg.id,
        'type': msg.type,
        'from': decimalIdForWire(msg.fromId),
        'to': decimalIdForWire(msg.toId),
        // v2.0: 添加顶层字段
        'msg_type': msg.msgType ?? '',
        'action': msg.action ?? '',
        'e2ee': msg.e2ee, // Map 类型（如果存在）
        'payload': OutboundMessage.retryPayload(msg.payload, msg.e2ee),
        'created_at': msg.createdAt,
        ..._organizationDirectWireKeys(msg.conversationUk3),
      };

      OutboundMessage.attachPersonalQuoteReference(messageData, msg.payloadMap);

      if (!await _claimAttachmentDispatch(msg, current) || !current()) {
        if (current()) _removeRetryIfSame(info);
        return;
      }
      // 【解耦】通过事件总线发送消息重试请求，而不是直接调用 WebSocketService
      _dispatch(
        json.encode(messageData),
        info.messageId,
        info.sessionGeneration,
        info,
      );

      // 闭环策略：重试提交后保留在队列中，等待 SERVER_ACK 或状态成功后移除
      iPrint('消息重试已提交，等待确认: ${info.messageId}');

      // 更新UI状态（隔离异常：发送已提交并计数，UI 刷新失败不得落入
      // 外层 catch 再 count++ 一次，否则每次尝试烧双倍重试预算）
      try {
        await _publishRetryMessage(
          repo,
          info.type,
          info.ownerUid,
          info.messageId,
          () => _isCurrentRetry(info),
        );
      } on Object catch (e) {
        iPrint('⚠️ [RETRY] UI 刷新失败（不影响重试计数）: ${info.messageId}, $e');
      }
    } on Object catch (e) {
      iPrint('重试消息错误: ${info.messageId}, $e');
      if (!current()) return;
      // 异常也计入一次尝试，避免异常场景无穷重试
      info.retryCount++;
      info.lastRetryTime = _nowElapsedMs();
      if (info.retryCount >= _maxRetryAttempts) {
        await _markMessageAsError(info);
        if (current()) _removeRetryIfSame(info);
      }
    }
  }

  /// 手动重试消息
  /// Manually retry message.
  Future<bool> retryMessage(String messageId, String type) async =>
      await retryWithResult(messageId, type) == ManualRetryResult.submitted;

  Future<ManualRetryResult> retryWithResult(String messageId, String type) =>
      _runAccountRetryTask<ManualRetryResult>(
        cancelled: ManualRetryResult.failed,
        operation: () => _retryCurrentMessage(messageId, type),
      );

  Future<ManualRetryResult> _retryCurrentMessage(
    String messageId,
    String type,
  ) async {
    final session = UserRepoLocal.to;
    final generation = session.sessionGeneration;
    bool sessionValid() =>
        isWebWriterReady &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!sessionValid()) return ManualRetryResult.failed;
    try {
      final normalizedType = _normalizeMessageType(type);
      final repo = getMessageRepo(normalizedType);
      final msg = await repo.find(messageId);
      if (!sessionValid()) return ManualRetryResult.failed;
      if (msg == null) {
        iPrint('⚠️ [MANUAL_RETRY] 消息不存在: $messageId');
        return ManualRetryResult.failed;
      }

      if (normalizedType == 'C2G' &&
          msg.status == IMBoyMessageStatus.outcomeUnknown) {
        return ManualRetryResult.unconfirmed;
      }

      // 【关键修复】检查消息是否已经成功
      if (msg.status == IMBoyMessageStatus.sent ||
          msg.status == IMBoyMessageStatus.delivered ||
          msg.status == IMBoyMessageStatus.seen) {
        iPrint(
          '⚠️ [MANUAL_RETRY] 消息已成功(msgId=$messageId, status=${msg.status})，无需重试',
        );
        // 从重试队列中移除（如果存在）
        if (isWebWriterReady) _retryQueue.remove(messageId);
        return ManualRetryResult.confirmed;
      }

      // E2EE-062：手动重试同样不能绕过明文闸门。
      // 聊天页的重试按钮直接读取本地 payload，不会经过 ChatNetworkService
      // 的 encryptPayload；群级 E2EE 开启且本地行没有 e2ee 元数据时，
      // 必须拒发，否则用户点击“重试”即可把明文重新送出。
      final decision = await _attachmentRetryResult(msg, sessionValid);
      if (decision != null) {
        if (isWebWriterReady) _retryQueue.remove(messageId);
        return decision;
      }
      final blocked = await _isPlaintextRetryBlocked(msg);
      if (!sessionValid()) return ManualRetryResult.failed;
      if (blocked) {
        iPrint('🚫 [MANUAL_RETRY] 未加密消息不得重发，已拦下: $messageId');
        return ManualRetryResult.failed;
      }

      // 损坏消息守卫：非 S2C 消息 msg_type 必须非空（WS API v2.0 规范，
      // 与 message_model_mapper 的 isValidMsgType 同款判定）。
      // msg_type 为空时服务端必回 invalid_message，重试注定失败——
      // 多为历史脏数据（如 BUG#36 修复前的转发残留）。快速失败，避免
      // 发出 WS 帧后让用户看到"重试成功"的假象（消息仍停留在发送失败）。
      if (normalizedType != 'S2C' &&
          (msg.msgType == null || msg.msgType!.isEmpty)) {
        iPrint('⚠️ [MANUAL_RETRY] 消息 msg_type 为空，已损坏无法重试: $messageId');
        return ManualRetryResult.failed;
      }

      // 更新状态为发送中
      if (normalizedType == 'C2G') {
        if (msg.isAuthor != 1 || msg.fromId.toString() != session.currentUid) {
          return ManualRetryResult.failed;
        }
        final changed = await repo.updateWithConditions(
          {'id': messageId, 'status': IMBoyMessageStatus.sending},
          where:
              'id = ? AND auto_id = ? AND type = ? AND from_id = ? '
              'AND to_id = ? AND is_author = 1 '
              'AND (status = ? OR (status IS NULL AND ? = 0))',
          whereArgs: [
            messageId,
            msg.autoId,
            'C2G',
            session.currentUid,
            msg.toId,
            msg.status,
            msg.status,
          ],
        );
        if (changed != 1) return ManualRetryResult.failed;
      } else {
        await repo.update({
          'id': messageId,
          'status': IMBoyMessageStatus.sending,
        });
      }
      if (!sessionValid()) return ManualRetryResult.failed;

      // 构造消息数据
      // WebSocket API v2.0: msg_type、action、e2ee 字段提升到顶层
      Map<String, dynamic> messageData = {
        'id': msg.id,
        'type': msg.type,
        'from': decimalIdForWire(msg.fromId),
        'to': decimalIdForWire(msg.toId),
        // v2.0: 添加顶层字段
        'msg_type': msg.msgType ?? '',
        'action': msg.action ?? '',
        'e2ee': msg.e2ee, // Map 类型（如果存在）
        'payload': OutboundMessage.retryPayload(msg.payload, msg.e2ee),
        'created_at': msg.createdAt,
        ..._organizationDirectWireKeys(msg.conversationUk3),
      };

      OutboundMessage.attachPersonalQuoteReference(messageData, msg.payloadMap);

      if (!await _claimAttachmentDispatch(msg, sessionValid) ||
          !sessionValid()) {
        if (isWebWriterReady) _retryQueue.remove(messageId);
        return ManualRetryResult.failed;
      }
      // 【解耦】通过事件总线发送消息重试请求，而不是直接调用 WebSocketService
      dispatchClaimedMessage(
        json.encode(messageData),
        messageId,
        normalizedType,
        generation,
      );
      final retryInfo = _retryQueue[messageId];
      if (retryInfo != null) {
        retryInfo.retryCount++;
        retryInfo.lastRetryTime = _nowElapsedMs();
      }
      iPrint('手动重试已提交，等待确认: $messageId');

      // 更新UI状态（隔离异常：发送已提交，UI 刷新失败不应让本次重试判为失败）
      try {
        await _publishRetryMessage(
          repo,
          normalizedType,
          session.currentUid,
          messageId,
          sessionValid,
        );
      } on Object catch (e) {
        iPrint('⚠️ [MANUAL_RETRY] UI 刷新失败（重试已提交）: $messageId, $e');
      }

      return ManualRetryResult.submitted;
    } on Object catch (e) {
      iPrint('手动重试消息错误: $messageId, $e');
      return ManualRetryResult.failed;
    }
  }

  Future<void> _publishRetryMessage(
    MessageRepo repo,
    String type,
    String uid,
    String messageId,
    bool Function() current,
  ) async {
    Future<void> publish() async {
      if (!current()) return;
      final message = await repo.find(messageId);
      if (!current() || message == null) return;
      await beforeRetryUiPublishForTest?.call();
      if (!current()) return;
      final display = await message.toTypeMessage();
      if (current()) AppEventBus.fireData([display], 'List<Message>');
    }

    if (_normalizeMessageType(type) == 'C2G') {
      await C2gSendGate.run(uid, messageId, publish);
    } else {
      await publish();
    }
  }

  String _normalizeMessageType(String type) {
    final t = type.trim().toUpperCase();
    switch (t) {
      case 'MSG_C2C':
      case 'C2C':
        return 'C2C';
      case 'MSG_C2G':
      case 'C2G':
        return 'C2G';
      case 'MSG_C2S':
      case 'C2S':
        return 'C2S';
      case 'MSG_S2C':
      case 'S2C':
        return 'S2C';
      default:
        return t;
    }
  }

  Future<void> _markMessageAsError(MessageRetryInfo info) async {
    final sequence = info._dispatchSequence;
    if (_normalizeMessageType(info.type) == 'C2G') {
      await C2gSendGate.run(
        info.ownerUid,
        info.messageId,
        () => _markMessageAsErrorLocked(info, sequence),
      );
      return;
    }
    await _markMessageAsErrorLocked(info, sequence);
  }

  Future<void> _markMessageAsErrorLocked(
    MessageRetryInfo info,
    int sequence,
  ) async {
    bool current() =>
        sequence == info._dispatchSequence && _isCurrentRetry(info);
    if (!current()) return;
    try {
      final repo = getMessageRepo(info.type);
      final msg = await repo.find(info.messageId);
      if (!current() || msg == null) return;

      if (msg.status == IMBoyMessageStatus.sent ||
          msg.status == IMBoyMessageStatus.delivered ||
          msg.status == IMBoyMessageStatus.seen) {
        return;
      }

      if (_normalizeMessageType(info.type) == 'C2G') {
        final changed = await repo.updateWithConditions(
          {'id': info.messageId, 'status': IMBoyMessageStatus.error},
          where:
              'id = ? AND auto_id = ? AND from_id = ? AND is_author = 1 '
              'AND status IN (?, ?)',
          whereArgs: [
            info.messageId,
            msg.autoId,
            info.ownerUid,
            IMBoyMessageStatus.sending,
            IMBoyMessageStatus.pendingRetry,
          ],
        );
        if (changed != 1 || !current()) return;
      } else {
        final changed = await repo.updateWithConditions(
          {'id': info.messageId, 'status': IMBoyMessageStatus.error},
          where: 'id = ? AND status IN (?, ?)',
          whereArgs: [
            info.messageId,
            IMBoyMessageStatus.sending,
            IMBoyMessageStatus.pendingRetry,
          ],
        );
        if (changed != 1 || !current()) return;
      }

      final updated = await repo.find(info.messageId);
      if (updated != null && current()) {
        final updatedMessage = await updated.toTypeMessage();
        if (current()) {
          AppEventBus.fireData([updatedMessage], 'List<Message>');
        }
      }
      iPrint('❌ [RETRY] 达到最大重试次数，标记消息失败: ${info.messageId}');
    } on Object catch (e) {
      iPrint('⚠️ [RETRY] 标记消息失败时出错: ${info.messageId}, $e');
    }
  }

  // ---- 仅用于测试/调试 ----

  Future<bool> debugAttachmentRetryBlocked(
    MessageModel message,
    MsgApi api,
  ) async => await debugAttachmentRetryResult(message, api) != null;

  @visibleForTesting
  Future<ManualRetryResult?> debugAttachmentRetryResult(
    MessageModel message,
    MsgApi api,
  ) => _attachmentRetryResult(message, () => true, api: api);

  /// 测试专用：驱动一次启动时的失败消息扫描。
  ///
  /// 生产路径上它只在构造函数里跑一次，没有公开入口，
  /// 「终态 error 不得被重新捞回队列」这条不变量因此无法被测试驱动。
  Future<void> debugScanFailedMessages() => _scanAndRetryFailedMessages();

  /// 测试/退出路径专用：等待启动扫描及当前重试扫描完全结束。
  ///
  /// [dispose] 只能取消后续 timer，不能中断已经进入 await 的数据库或
  /// 消息映射操作；调用方清理数据库前必须先等待这些操作退出。
  Future<void> debugWaitForIdle() async {
    final initialScan = _initialScan;
    if (initialScan != null) {
      await initialScan;
    }
    while (_isScanning) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  int get retryQueueSize => _retryQueue.length;
  MessageRetryInfo? getRetryInfo(String messageId) => _retryQueue[messageId];
}

Map<String, dynamic> _organizationDirectWireKeys(String uk3) {
  final parsed = parseOrganizationDirectUk3(uk3);
  if (parsed == null) return const <String, dynamic>{};
  return <String, dynamic>{
    'conversation_kind': kOrganizationDirectKind,
    'conversation_id': parsed.conversationId,
  };
}
