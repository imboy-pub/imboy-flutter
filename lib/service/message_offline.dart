import 'package:imboy/service/web_writer_gate.dart';

import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:imboy/component/helper/app_clock.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/helper/datetime.dart' show DateTimeHelper;
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/component/http/http_request_policy.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/device_sync/device_ack_ws_sender.dart';
import 'package:imboy/service/device_sync/device_cursor_key.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_engine.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_machine.dart';
import 'package:imboy/service/device_sync/device_sync_ack_protocol.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart'
    show AppManifestService;
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/service/e2ee_health_check_service.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart' show WebSocketService;
import 'package:imboy/service/browser_attachment_durability.dart'
    show durableBrowserAccountDatabase;
import 'package:imboy/service/sqlite.dart' show SqliteService;
import 'package:sqflite_common/sqlite_api.dart' show Transaction;

import 'message_s2c.dart';
import 'message.dart';

part 'message_offline_processing.dart';

/// 离线消息处理服务
class MessageOfflineService {
  /// 单例实例
  static MessageOfflineService? _instance;

  /// 获取单例实例
  static MessageOfflineService get instance =>
      _instance ??= MessageOfflineService._internal();

  /// Local data removal keeps event subscriptions alive for the next login,
  /// but must not restore erased cursors from an existing service instance.
  static void resetLocalCursors() => _instance
    ?.._c2cLastMsgAt = 0
    .._c2gLastMsgAt = 0
    .._walDrain = null
    .._c2gCursor = ''
    .._c2gCursorKey = ''
    .._s2cLastMsgAt = 0
    .._pullCooldown.clear()
    .._cancelS2cRecovery()
    .._teardownDeviceSyncRuntime();

  /// 私有构造函数
  MessageOfflineService._internal() {
    onInit();
  }

  /// Cancel pull requests without clearing cursors, backlog, or account state.
  static void suspendForStorageFailure() {
    final current = _instance;
    if (current == null) return;
    current._pullRequestedSubscription?.cancel();
    current._pullRequestedSubscription = null;
    current._hasPendingPullRequest = false;
    current._cancelS2cRecovery();
  }

  static const int _maxPullCount = 20;
  static const Duration _pagePullDelay = Duration(milliseconds: 300);
  static const Duration _minPullInterval = Duration(milliseconds: 1200);
  static const Duration _idlePullCooldown = Duration(seconds: 5);
  static const Duration _maxFailureBackoff = Duration(seconds: 30);

  @visibleForTesting
  static Map<String, dynamic> normalizeForReceive(
    Map<String, dynamic> message,
    String type,
  ) {
    final normalized = Map<String, dynamic>.from(message)..['type'] = type;
    final businessId = normalized['msg_id']?.toString() ?? '';
    if (businessId.isNotEmpty) normalized['id'] = businessId;
    final e2ee = normalized['e2ee'];
    if (type == 'C2C' &&
        (normalized['action']?.toString() ?? '').isEmpty &&
        e2ee is Map &&
        e2ee['meta_version'] == 3 &&
        e2ee['relay_action'] == 'message_edit') {
      normalized['action'] = 'message_edit';
    }
    return normalized;
  }

  @visibleForTesting
  static bool requiresSecureReceivePath(Map<String, dynamic> message) {
    final type = message['type']?.toString();
    final e2ee = message['e2ee'];
    return (type == 'C2C' || type == 'C2G') &&
        (message['action']?.toString() == 'e2ee_room_key' ||
            (e2ee is Map && e2ee.isNotEmpty) ||
            (e2ee is String && e2ee.isNotEmpty));
  }

  @visibleForTesting
  static void requireAckAccepted(int responseCode) {
    if (responseCode != 0) {
      throw StateError('offline ACK rejected: code=$responseCode');
    }
  }

  /// 毫秒增量游标：采用响应 next_last_msg_at，持久化至 Keys.offlineCursor*，
  /// onInit 恢复，避免重启后全量重拉。
  int _c2cLastMsgAt = 0;
  int _c2gLastMsgAt = 0;
  ({
    AuthSessionScope session,
    String endpoint,
    String baseUrl,
    String did,
    String c2cCursor,
    String deleteCursor,
    String mutationCursor,
  })?
  _walDrain;
  String _c2gCursor = '';
  String _c2gCursorKey = '';
  int _s2cLastMsgAt = 0;

  /// 离线消息拉取请求事件的订阅
  StreamSubscription<OfflineMessagesPullRequestedEvent>?
  _pullRequestedSubscription;

  /// 当前正在执行的拉取任务（用于并发合并）
  Future<bool>? _inFlightPull;

  /// 拉取过程中收到新请求时，标记完成后补拉一次
  bool _hasPendingPullRequest = false;

  /// 下次允许拉取的冷却窗口（R20-A 改用单调计时：墙钟回拨/前跳
  /// ±1 小时不冻结冷却也不立刻放行；进程内状态，不持久化）。
  final MonotonicCooldown _pullCooldown = MonotonicCooldown();

  /// 连续失败次数（指数退避）
  int _consecutivePullFailures = 0;
  Timer? _s2cRecoveryTimer;

  // ==================== M08A：L4 设备游标运行时（契约激活门控） ====================
  // 全部接线以 DeviceSyncCursorEngine.maybe(...) != null 为前提：manifest
  // 契约缺失/畸形 → runtime 为 null → 零接触、零帧、零表访问（legacy 毫秒
  // 游标权威不变，no-touch 测试语义保持）。
  DeviceSyncCursorRuntime? _deviceSyncRuntime;
  DeviceAckWsSender? _deviceAckSender;
  Timer? _deviceAckPumpTimer;

  /// 当前 runtime 绑定作用域（env/uid/did/契约分区集）。作用域漂移
  /// （账号/环境切换、契约变化）触发重建。
  String _deviceSyncBinding = '';

  static const Duration _deviceAckPumpInterval = Duration(seconds: 15);

  // ==================== 拉取埋点指标 ====================
  int _requestedTotal = 0;
  int _forceRequestedTotal = 0;
  int _mergedTotal = 0;
  int _skippedCooldownTotal = 0;
  int _executedTotal = 0;
  int _succeededTotal = 0;
  int _failedTotal = 0;
  int _httpRequestsTotal = 0;
  int _fetchedMessagesTotal = 0;
  int _acknowledgedMessagesTotal = 0;

  DateTime? _lastPullStartedAt;
  DateTime? _lastPullFinishedAt;
  String? _lastSource;
  String? _lastReason;
  String _lastResult = 'none';
  int _lastPullHttpRequests = 0;
  int _lastPullFetchedMessages = 0;

  /// 初始化服务（订阅事件）
  void onInit() {
    if (!isWebWriterReady) return;
    // 恢复持久化游标：StorageService 未就绪时 readStoredCursor 返回 0，
    // 退化为一次性全量拉取（与旧行为一致，无正确性风险）
    _c2cLastMsgAt = readStoredCursor(Keys.offlineCursorC2c);
    _restoreC2gCursorScope();
    _s2cLastMsgAt = readStoredCursor(Keys.offlineCursorS2c);
    _pullRequestedSubscription ??=
        AppEventBus.on<OfflineMessagesPullRequestedEvent>().listen((event) {
          final session = authSessionReader.current;
          final client = HttpClient.client;
          final endpoint = Env().apiBaseUrl;
          bool isCurrent() =>
              authSessionReader.isCurrent(session) &&
              identical(HttpClient.client, client) &&
              Env().apiBaseUrl == endpoint;
          // 异步处理，避免阻塞事件总线
          Future.microtask(() async {
            if (event.source != 'wal_commit') {
              await requestPull(source: event.source, reason: event.reason);
              return;
            }
            if (!isCurrent()) return;
            if (_consecutivePullFailures == 0 &&
                await requestPull(
                  source: event.source,
                  reason: event.reason,
                  force: true,
                )) {
              return;
            }
            scheduleS2cRecovery(isCurrent);
          });
        });
  }

  String _currentC2gCursorKey() =>
      '${Keys.offlineCursorC2gPage}_${currentEnv}_${StorageService.to.getString(Keys.currentUid)}';

  void _restoreC2gCursorScope() {
    final key = _currentC2gCursorKey();
    if (_c2gCursorKey == key) return;
    _c2gCursorKey = key;
    _c2gCursor = StorageService.to.getString(key);
    // Replay once when migrating an unscoped legacy timestamp or switching
    // accounts. A pre-login service must adopt the authenticated user's scope.
    _c2gLastMsgAt = _c2gCursor.isEmpty
        ? 0
        : readStoredCursor(Keys.offlineCursorC2g);
    _pullCooldown.clear();
  }

  /// 释放资源（取消订阅）
  void onDispose() {
    _cancelS2cRecovery();
    _pullRequestedSubscription?.cancel();
    _pullRequestedSubscription = null;
    _inFlightPull = null;
    _hasPendingPullRequest = false;
    _walDrain = null;
    // 只重置内存态游标；持久化游标保留在 StorageService 中，
    // 单例重建（onInit）时恢复，避免重启/重建后全量重拉（D4 修复）
    _c2cLastMsgAt = 0;
    _c2gLastMsgAt = 0;
    _c2gCursor = '';
    _s2cLastMsgAt = 0;
    // M08A：登出/账号切换路径（init.dart dispose 调用位）拆除设备游标
    // 运行时：挂起的 ACK 队列清空、下行帧拦截汇注销。持久化行保留，
    // 同作用域重登录由 restore 恢复。
    _teardownDeviceSyncRuntime();
    _instance = null;
  }

  /// 离线消息拉取指标快照（用于排障与监控）
  Map<String, dynamic> getPullStats() {
    // R20-A：冷却剩余为单调时长；展示用的 ISO 时间点由"当前服务器
    // 时刻估计 + 剩余"推导，仅供排障阅读，不作deadline合同。
    final nextAllowedInMs = _pullCooldown.remainingMs;
    final nextAllowedAt = nextAllowedInMs > 0
        ? DateTime.fromMillisecondsSinceEpoch(
            appClock.nowMs() + nextAllowedInMs,
          )
        : null;

    return {
      'requested_total': _requestedTotal,
      'force_requested_total': _forceRequestedTotal,
      'merged_total': _mergedTotal,
      'skipped_cooldown_total': _skippedCooldownTotal,
      'executed_total': _executedTotal,
      'succeeded_total': _succeededTotal,
      'failed_total': _failedTotal,
      'http_requests_total': _httpRequestsTotal,
      'fetched_messages_total': _fetchedMessagesTotal,
      'acknowledged_messages_total': _acknowledgedMessagesTotal,
      'in_flight': _inFlightPull != null,
      'pending_pull_request': _hasPendingPullRequest,
      'consecutive_failures': _consecutivePullFailures,
      'next_allowed_pull_at': _toIsoString(nextAllowedAt),
      'next_allowed_in_ms': nextAllowedInMs,
      'last_source': _lastSource,
      'last_reason': _lastReason,
      'last_result': _lastResult,
      'last_pull_started_at': _toIsoString(_lastPullStartedAt),
      'last_pull_finished_at': _toIsoString(_lastPullFinishedAt),
      'last_pull_http_requests': _lastPullHttpRequests,
      'last_pull_fetched_messages': _lastPullFetchedMessages,
    };
  }

  /// 主动打印离线拉取指标快照
  void logPullStats({String tag = 'snapshot'}) {
    _logPullMetrics(tag);
  }

  /// 离线消息拉取统一入口
  ///
  /// 策略：
  /// 1. 并发合并：同一时刻只允许一个拉取任务执行。
  /// 2. 频率控制：短时间重复触发会被跳过，避免高频请求。
  /// 3. 失败退避：连续失败时指数退避，降低无效重试压力。
  Future<bool> requestPull({
    required String source,
    String? reason,
    bool force = false,
  }) async {
    if (_inFlightPull == null) _restoreC2gCursorScope();

    _requestedTotal++;
    if (force) {
      _forceRequestedTotal++;
    }
    _lastSource = source;
    _lastReason = reason;

    // 有拉取进行中：合并请求，等待当前任务结束
    if (_inFlightPull != null) {
      _mergedTotal++;
      _hasPendingPullRequest = true;
      _lastResult = 'merged';
      iPrint('离线消息拉取请求已合并（进行中） source=$source reason=${reason ?? "-"}');
      _logPullMetrics('merged');
      return _inFlightPull!;
    }

    // 冷却期内：跳过本次请求（单调计时，墙钟调整不影响）
    if (!force && _pullCooldown.active) {
      final waitMs = _pullCooldown.remainingMs;
      _skippedCooldownTotal++;
      _lastResult = 'skipped_cooldown';
      _lastPullHttpRequests = 0;
      _lastPullFetchedMessages = 0;
      _lastPullFinishedAt = DateTime.now();
      iPrint('离线消息拉取请求过于频繁，跳过本次 source=$source wait_ms=$waitMs');
      _logPullMetrics('skipped_cooldown', extra: {'wait_ms': waitMs});
      return true;
    }

    _executedTotal++;
    _lastResult = 'running';
    _lastPullStartedAt = DateTime.now();

    final pullFuture = _pullOfflineMessagesInternal(
      source: source,
      reason: reason,
    );
    _inFlightPull = pullFuture;

    var succeeded = false;
    try {
      succeeded = await pullFuture;
      return succeeded;
    } finally {
      _inFlightPull = null;

      final pending = _hasPendingPullRequest;
      _hasPendingPullRequest = false;
      // 失败后的合并请求沿用退避，避免强制补拉绕过冷却。
      if (succeeded && pending && _pullRequestedSubscription != null) {
        unawaited(
          requestPull(
            source: 'merged_pending',
            reason: '继续处理剩余积压或合并的拉取请求',
            force: true,
          ),
        );
      }
    }
  }

  /// Reuse the normal drain after a transient S2C projection read failure.
  void scheduleS2cRecovery(bool Function() isCurrent) {
    if (_pullRequestedSubscription == null ||
        !isCurrent() ||
        _s2cRecoveryTimer?.isActive == true) {
      return;
    }
    final remaining = _pullCooldown.remainingMs;
    _s2cRecoveryTimer = Timer(
      Duration(milliseconds: remaining + 2000),
      () async {
        _s2cRecoveryTimer = null;
        if (_pullRequestedSubscription == null || !isCurrent()) return;
        if (_pullCooldown.active) {
          scheduleS2cRecovery(isCurrent);
          return;
        }
        if (!await requestPull(source: 's2c_recovery')) {
          scheduleS2cRecovery(isCurrent);
        }
      },
    );
  }

  void _cancelS2cRecovery() {
    _s2cRecoveryTimer?.cancel();
    _s2cRecoveryTimer = null;
  }

  /// 拉取离线消息（兼容旧调用）
  Future<bool> pullOfflineMessages() {
    return requestPull(source: 'direct_call', reason: '兼容旧调用');
  }

  Future<bool> _pullOfflineMessagesInternal({
    required String source,
    String? reason,
  }) async {
    final session = authSessionReader.current;
    final endpoint = Env().apiBaseUrl;
    final client = HttpClient.client;
    final baseUrl = client.dio.options.baseUrl.isEmpty
        ? endpoint
        : client.dio.options.baseUrl;
    void requireCurrent() {
      final currentBase = client.dio.options.baseUrl;
      if (!authSessionReader.isCurrent(session) ||
          Env().apiBaseUrl != endpoint ||
          !identical(HttpClient.client, client) ||
          (currentBase.isEmpty ? Env().apiBaseUrl : currentBase) != baseUrl) {
        throw StateError('offline pull session or endpoint changed');
      }
    }

    int totalFetched = 0;
    int currentPullHttpRequests = 0;
    try {
      requireCurrent();
      iPrint('开始拉取离线消息 source=$source reason=${reason ?? "-"}');

      bool hasMore = true;
      int pullCount = 0;

      // 本次拉取周期内使用的游标（拉取过程中持续更新）
      int localC2cLastMsgAt = _c2cLastMsgAt;
      // Keep WAL progress across the bounded HTTP cycles of this drain only.
      // A later drain starts at the head to retry any unacknowledged row.
      final savedDrain = _walDrain;
      _walDrain = null;
      final matchingDrain =
          savedDrain != null &&
          savedDrain.session == session &&
          savedDrain.endpoint == endpoint &&
          savedDrain.baseUrl == baseUrl &&
          savedDrain.did == deviceId;
      var localC2cCursor = matchingDrain ? savedDrain.c2cCursor : 'wal:start';
      final auxiliaryCursors = {
        's2c_delete': matchingDrain ? savedDrain.deleteCursor : 'wal:start',
        'c2c_mutation': matchingDrain ? savedDrain.mutationCursor : 'wal:start',
      };
      final auxiliaryPending = deviceId.isEmpty
          ? <String>{}
          : auxiliaryCursors.keys.toSet();
      var auxiliaryComplete = true;
      bool c2cHasMore = false;
      int localC2gLastMsgAt = _c2gLastMsgAt;
      var localC2gCursor = _c2gCursor;
      int localS2cLastMsgAt = _s2cLastMsgAt;
      var c2cComplete = true;
      var c2gComplete = true;
      var s2cComplete = true;

      bool canRetryS2c() {
        try {
          requireCurrent();
          return true;
        } on StateError {
          return false;
        }
      }

      while (hasMore && pullCount < _maxPullCount) {
        requireCurrent();
        final previousCursors = (
          localC2cLastMsgAt,
          localC2cCursor,
          localC2gLastMsgAt,
          localC2gCursor,
          localS2cLastMsgAt,
          auxiliaryCursors['s2c_delete'],
          auxiliaryCursors['c2c_mutation'],
        );
        final previousAcknowledged = _acknowledgedMessagesTotal;
        pullCount++;
        iPrint(
          '第 $pullCount 次拉取离线消息 c2c_cursor=$localC2cLastMsgAt '
          'c2g_cursor=$localC2gLastMsgAt s2c_cursor=$localS2cLastMsgAt',
        );

        // 调用 /msg/offline 接口，携带游标参数实现增量拉取（D4 修复）
        final queryParams = <String, dynamic>{};
        // 按设备送达（服务端 msg_delivery，ws-protocol-contract.md §9）：
        // 携带 did 时 C2C/S2C 只返回本设备尚未确认的消息；与 CLIENT_ACK 的 did 同源
        if (deviceId.isNotEmpty) {
          queryParams['did'] = deviceId;
        }
        if (localC2cLastMsgAt > 0) {
          queryParams['c2c_last_msg_at'] = localC2cLastMsgAt;
        }
        queryParams['c2c_cursor'] = localC2cCursor;
        for (final lane in auxiliaryPending) {
          queryParams['${lane}_cursor'] = auxiliaryCursors[lane];
        }
        if (localC2gCursor.isNotEmpty) {
          queryParams['c2g_cursor'] = localC2gCursor;
        }
        if (localC2gLastMsgAt > 0) {
          queryParams['c2g_last_msg_at'] = localC2gLastMsgAt;
        }
        if (localS2cLastMsgAt > 0) {
          queryParams['s2c_last_msg_at'] = localS2cLastMsgAt;
        }

        currentPullHttpRequests++;
        _httpRequestsTotal++;
        final resp = await client.get(
          API.msgOffline,
          queryParameters: queryParams.isEmpty ? null : queryParams,
          options: Options(
            extra: {
              httpRequestGuard: requireCurrent,
              httpNoAutoRetry: true,
              httpSuppressErrorToast: true,
            },
            responseDecoder: channelIdResponseDecoder(
              ChannelResponseShape.offline,
            ),
          ),
        );
        requireCurrent();

        if (resp.code != 0) {
          _failedTotal++;
          _lastResult = 'failed_code';
          _lastPullFinishedAt = DateTime.now();
          _lastPullHttpRequests = currentPullHttpRequests;
          _lastPullFetchedMessages = totalFetched;
          _markPullFailure();
          iPrint('拉取离线消息失败: ${resp.msg}');
          _logPullMetrics('failed_code', extra: {'resp_code': resp.code});
          return false;
        }

        final payload = resp.payload is Map<String, dynamic>
            ? resp.payload as Map<String, dynamic>
            : <String, dynamic>{};

        bool overallHasMore = false;
        int currentBatchFetched = 0;

        // 处理 C2C 离线消息
        final c2cBatch = await _processTypeBatch(
          payload: payload,
          typeKey: 'c2c',
          chatType: 'C2C',
          requireCurrent: requireCurrent,
          client: client,
        );
        currentBatchFetched += c2cBatch.fetched;
        c2cComplete = c2cComplete && c2cBatch.complete;
        c2cHasMore = _hasMore(payload['c2c']);
        if (c2cHasMore) {
          overallHasMore = true;
        }
        // 更新 C2C 游标（D4 修复）
        final nextC2c = extractNextCursor(payload['c2c']);
        if (nextC2c != null && nextC2c > localC2cLastMsgAt) {
          localC2cLastMsgAt = nextC2c;
        }

        final c2cSection = payload['c2c'];
        if (c2cSection is Map && c2cHasMore) {
          final cursor = c2cSection['next_cursor'];
          if (cursor is String && cursor.isNotEmpty) localC2cCursor = cursor;
        }

        // 处理 C2G 离线消息
        final c2gBatch = await _processTypeBatch(
          payload: payload,
          typeKey: 'c2g',
          chatType: 'C2G',
          requireCurrent: requireCurrent,
          client: client,
        );
        currentBatchFetched += c2gBatch.fetched;
        c2gComplete = c2gComplete && c2gBatch.complete;
        if (_hasMore(payload['c2g'])) {
          overallHasMore = true;
        }
        // 更新 C2G 游标（D4 修复）
        final nextC2g = extractNextCursor(payload['c2g']);
        if (nextC2g != null && nextC2g > localC2gLastMsgAt) {
          localC2gLastMsgAt = nextC2g;
        }

        final c2gSection = payload['c2g'];
        if (c2gSection is Map && c2gSection['next_cursor'] is String) {
          final cursor = c2gSection['next_cursor'] as String;
          if (cursor.isNotEmpty) localC2gCursor = cursor;
        }

        // The Backend can return valid WAL pages alongside an unavailable S2C
        // inbox. Preserve the S2C cursor and retry without waiting for activity.
        final unavailableTypes = payload['unavailable_types'];
        if (unavailableTypes is List && unavailableTypes.contains('c2g')) {
          c2gComplete = false;
          scheduleS2cRecovery(canRetryS2c);
        }
        if (unavailableTypes is List && unavailableTypes.contains('s2c')) {
          s2cComplete = false;
          scheduleS2cRecovery(canRetryS2c);
        }

        // 处理 S2C 离线消息
        final s2cBatch = await _processTypeBatch(
          payload: payload,
          typeKey: 's2c',
          chatType: 'S2C',
          requireCurrent: requireCurrent,
          client: client,
        );
        currentBatchFetched += s2cBatch.fetched;
        s2cComplete = s2cComplete && s2cBatch.complete;
        if (!s2cBatch.complete) scheduleS2cRecovery(canRetryS2c);
        if (_hasMore(payload['s2c'])) {
          overallHasMore = true;
        }
        // 更新 S2C 游标（D4 修复）
        final nextS2c = extractNextCursor(payload['s2c']);
        if (nextS2c != null && nextS2c > localS2cLastMsgAt) {
          localS2cLastMsgAt = nextS2c;
        }

        for (final lane in auxiliaryPending.toList()) {
          try {
            if (unavailableTypes is List && unavailableTypes.contains(lane)) {
              throw StateError('$lane replay unavailable');
            }
            final batch = await _processTypeBatch(
              payload: payload,
              typeKey: lane,
              chatType: 'S2C',
              requireCurrent: requireCurrent,
              client: client,
            );
            currentBatchFetched += batch.fetched;
            if (!batch.complete) {
              throw StateError('$lane ACK incomplete');
            }
            final section = payload[lane];
            if (section is Map && section['retry_required'] == true) {
              auxiliaryComplete = false;
              scheduleS2cRecovery(canRetryS2c);
            }
            if (_hasMore(section)) {
              final cursor = (section as Map)['next_cursor'];
              if (cursor is! String ||
                  cursor == auxiliaryCursors[lane] ||
                  cursor.isEmpty) {
                throw StateError('$lane cursor did not advance');
              }
              auxiliaryCursors[lane] = cursor;
              overallHasMore = true;
            } else {
              auxiliaryPending.remove(lane);
            }
          } on Object {
            requireCurrent();
            auxiliaryComplete = false;
            auxiliaryPending.remove(lane);
            scheduleS2cRecovery(canRetryS2c);
          }
        }

        totalFetched += currentBatchFetched;
        hasMore = overallHasMore;

        iPrint(
          '离线消息批次处理完成 pull=$pullCount fetched=$currentBatchFetched has_more=$hasMore',
        );

        if (hasMore) {
          if (previousCursors ==
                  (
                    localC2cLastMsgAt,
                    localC2cCursor,
                    localC2gLastMsgAt,
                    localC2gCursor,
                    localS2cLastMsgAt,
                    auxiliaryCursors['s2c_delete'],
                    auxiliaryCursors['c2c_mutation'],
                  ) &&
              _acknowledgedMessagesTotal == previousAcknowledged) {
            throw StateError('offline pagination made no cursor progress');
          }
          // 短暂延迟，避免分页场景下连续高频请求
          await Future<dynamic>.delayed(_pagePullDelay);
        }
      }

      if (hasMore) {
        // Yield at the per-cycle limit, then drain the remaining backlog.
        if (_pullRequestedSubscription != null) _hasPendingPullRequest = true;
      }

      if (_c2gCursorKey != _currentC2gCursorKey()) {
        throw StateError('offline cursor account changed during pull');
      }
      requireCurrent();
      if (c2cHasMore || auxiliaryPending.isNotEmpty) {
        _walDrain = (
          session: session,
          endpoint: endpoint,
          baseUrl: baseUrl,
          did: deviceId,
          c2cCursor: c2cHasMore ? localC2cCursor : 'wal:start',
          deleteCursor: auxiliaryPending.contains('s2c_delete')
              ? auxiliaryCursors['s2c_delete']!
              : 'wal:start',
          mutationCursor: auxiliaryPending.contains('c2c_mutation')
              ? auxiliaryCursors['c2c_mutation']!
              : 'wal:start',
        );
      }
      if (c2gComplete && localC2gCursor != _c2gCursor) {
        await StorageService.to.persistPreference(
          () => StorageService.to.setString(_c2gCursorKey, localC2gCursor),
        );
        requireCurrent();
        _c2gCursor = localC2gCursor;
      }

      // Local pagination can move past a deferred frame so later messages
      // still run. Only complete types may advance durable cursors: the
      // backend filters by both created_at and device delivery state, so
      // persisting beyond a failed frame would permanently exclude it.
      if (c2cComplete && localC2cLastMsgAt > _c2cLastMsgAt) {
        _c2cLastMsgAt = localC2cLastMsgAt;
      }
      if (c2gComplete && localC2gLastMsgAt > _c2gLastMsgAt) {
        _c2gLastMsgAt = localC2gLastMsgAt;
      }
      if (s2cComplete && localS2cLastMsgAt > _s2cLastMsgAt) {
        _s2cLastMsgAt = localS2cLastMsgAt;
      }
      persistCursors();

      final complete =
          c2cComplete && c2gComplete && s2cComplete && auxiliaryComplete;
      if (complete) {
        _succeededTotal++;
      } else {
        _failedTotal++;
      }
      _fetchedMessagesTotal += totalFetched;
      _lastResult = complete ? 'success' : 'partial';
      _lastPullFinishedAt = DateTime.now();
      _lastPullHttpRequests = currentPullHttpRequests;
      _lastPullFetchedMessages = totalFetched;
      if (complete) {
        _markPullSuccess(totalFetched: totalFetched);
      } else {
        _markPullFailure();
      }
      iPrint('离线消息拉取完成 total_pull=$pullCount total_fetched=$totalFetched');
      _logPullMetrics(
        _lastResult,
        extra: {
          'current_pull_http_requests': currentPullHttpRequests,
          'current_pull_fetched_messages': totalFetched,
        },
      );
      // 触发 E2EE 密钥变更通知拉取并同步
      unawaited(E2EEHealthCheckService.to.pullKeyNotifications());
      return complete;
    } on Object catch (e) {
      _failedTotal++;
      _lastResult = 'failed_exception';
      _lastPullFinishedAt = DateTime.now();
      _lastPullHttpRequests = currentPullHttpRequests;
      _lastPullFetchedMessages = totalFetched;
      _markPullFailure();
      iPrint('拉取离线消息异常: ${e.runtimeType}');
      _logPullMetrics('failed_exception');
      return false;
    }
  }

  Future<({int fetched, bool complete})> _processTypeBatch({
    required Map<String, dynamic> payload,
    required String typeKey,
    required String chatType,
    required void Function() requireCurrent,
    required HttpClient client,
  }) async {
    requireCurrent();
    final section = payload[typeKey];
    if (section is! Map) {
      return (fetched: 0, complete: true);
    }

    final rawList = section['list'];
    if (rawList is! List || rawList.isEmpty) {
      return (fetched: 0, complete: true);
    }

    // M08A（C-04 §2 供给面 2）：offline REST 响应级 committed_seq
    //（响应级字段，行不加列）；缺失/非法 → null，不推进 committed。
    final responseCommitted = parseSeqString(section['committed_seq']);

    final complete = await _writeOfflineBatch(
      this,
      rawList,
      chatType,
      requireCurrent,
      client,
      responseCommittedSeq: responseCommitted != null && responseCommitted > 0
          ? responseCommitted
          : null,
    );
    requireCurrent();
    return (fetched: rawList.length, complete: complete);
  }

  bool _hasMore(dynamic section) {
    if (section is! Map) {
      return false;
    }
    return section['has_more'] == true;
  }

  /// 提取 next_last_msg_at：兼容毫秒整数、数值字符串及历史 RFC3339；
  /// 无效或缺失时返回 null，保留原游标。
  @visibleForTesting
  static int? extractNextCursor(dynamic section) {
    if (section is! Map) return null;
    final raw = section['next_last_msg_at'];
    if (raw is int) return raw;
    if (raw is num) return raw.toInt();
    if (raw is String) {
      final asInt = int.tryParse(raw);
      if (asInt != null) return asInt;
      final asDateTime = DateTime.tryParse(raw);
      if (asDateTime != null) {
        return asDateTime.millisecondsSinceEpoch;
      }
    }
    return null;
  }

  /// 仅供观测：从 base64(JSON) 提取 C2G 游标版本，无效时返回 null。
  /// v1 使用 at/id，v2 使用分群 g/s marks；协议语义由服务端解释，客户端
  /// 原样透传 token，持久化 key 按环境及账号隔离。
  @visibleForTesting
  static int? c2gCursorVersion(String token) {
    if (token.isEmpty) return null;
    try {
      final decoded = utf8.decode(base64.decode(token));
      final obj = jsonDecode(decoded);
      if (obj is Map && obj['v'] is int) return obj['v'] as int;
    } on Object {
      return null;
    }
    return null;
  }

  /// 读取持久化游标；存储未就绪或键不存在时返回 0（全量拉取语义）
  @visibleForTesting
  static int readStoredCursor(String key) {
    try {
      return StorageService.to.getInt(key) ?? 0;
    } on Object {
      return 0;
    }
  }

  /// 持久化三类游标（只写正值；写失败静默，下次成功拉取会再写）
  @visibleForTesting
  static void persistCursor(String key, int value) {
    if (value <= 0) return;
    unawaited(StorageService.to.setInt(key, value));
  }

  void persistCursors() {
    persistCursor(Keys.offlineCursorC2c, _c2cLastMsgAt);
    persistCursor(Keys.offlineCursorC2g, _c2gLastMsgAt);
    persistCursor(Keys.offlineCursorS2c, _s2cLastMsgAt);
  }

  // ==================== M08A：设备游标运行时（激活门控接线） ====================

  /// 解析（必要时重建）当前作用域的设备游标运行时。
  ///
  /// 契约缺失/畸形、env/uid/did 任一为空 → null 且确保既有运行时被拆除
  /// （休眠门卫：零接触、零帧、零表访问）。运行时按 (env, uid, did, 契约
  /// 分区集) 绑定；漂移即重建（账号切换路径不依赖调用方显式清理）。
  Future<DeviceSyncCursorRuntime?> _deviceSyncRuntimeFor() async {
    final environment = currentEnv;
    final uid = authSessionReader.current.uid;
    final did = deviceId;
    if (environment.isEmpty || uid.isEmpty || did.isEmpty) {
      if (_deviceSyncRuntime != null) _teardownDeviceSyncRuntime();
      return null;
    }
    final manifest = AppManifestService.manifest;
    final contract = manifest?.journalDeviceCursorContract;
    if (contract == null) {
      // 契约消失（服务端降级/清单刷新）：回到完全休眠。
      if (_deviceSyncRuntime != null) _teardownDeviceSyncRuntime();
      return null;
    }
    final partitions = contract.partitions.toList()..sort();
    final binding = [environment, uid, did, ...partitions].join('\x1F');
    final existing = _deviceSyncRuntime;
    if (existing != null && binding == _deviceSyncBinding) return existing;

    _teardownDeviceSyncRuntime();
    final db = await SqliteService.to.db;
    if (db == null) return null;
    final sender = DeviceAckWsSender();
    DeviceSyncCursorRuntime? runtime;
    runtime = DeviceSyncCursorEngine.maybe(
      manifest!.messageContracts,
      db: db,
      sender: sender,
      onReprepare: (DeviceCursorKey key, int refusedSeq) {
        // 整备重读（AHEAD/NON_MONOTONIC）：以持久化行的 applied 为本地
        // 真源刷新挂起认领；引导/恢复流的完整 re-anchor 另卡交付。
        final active = runtime;
        if (active != null) {
          unawaited(_refreshPendingClaimFromStore(active, key));
        }
      },
    );
    if (runtime == null) return null;
    await runtime.restore(environment: environment, uid: uid, did: did);
    // 下行 CONFIRM/REJECTED 拦截汇：休眠期为 null（websocket 侧仅记录
    // 丢弃）。instanceOrNull：WS 未构造（纯测试 zone/极早期）时不触发
    // 单例构造；无单例即无 socket，帧本就不可能到达。
    WebSocketService.instanceOrNull?.onDeviceAckFrame =
        sender.handleDownlinkFrame;
    _deviceAckSender = sender;
    _deviceSyncRuntime = runtime;
    _deviceSyncBinding = binding;
    // 退避重试的周期泵（队列自身合并并发 pump；空闲期无新批次时保证
    // 挂起条目仍按退避时间表重试）。
    _deviceAckPumpTimer ??= Timer.periodic(_deviceAckPumpInterval, (_) {
      final active = _deviceSyncRuntime;
      if (active != null) unawaited(active.ackQueue.pump());
    });
    return runtime;
  }

  Future<void> _refreshPendingClaimFromStore(
    DeviceSyncCursorRuntime runtime,
    DeviceCursorKey key,
  ) async {
    try {
      final persisted = await runtime.store.load(key);
      final entry = runtime.ackQueue.entryFor(key);
      if (persisted == null || entry == null) return;
      final applied = persisted.watermarks.appliedSeq;
      if (applied > entry.appliedSeq) {
        runtime.enqueueAck(key, applied, lastEventId: persisted.lastEventId);
      }
    } on Object catch (e) {
      iPrint('[device_sync] reprepare re-read failed: ${e.runtimeType}');
    }
  }

  /// 拆除设备游标运行时（登出/账号切换/契约消失/本地数据清除）。
  void _teardownDeviceSyncRuntime() {
    _deviceAckPumpTimer?.cancel();
    _deviceAckPumpTimer = null;
    _deviceSyncRuntime?.dispose();
    _deviceSyncRuntime = null;
    _deviceAckSender?.dispose();
    _deviceAckSender = null;
    _deviceSyncBinding = '';
    WebSocketService.instanceOrNull?.onDeviceAckFrame = null;
  }

  /// 在线投递信封 committed_seq 观测（C-04 §2 供给面 1，M08A 消费）。
  ///
  /// 由 MessageService._receiveMessage（在线 C2C 与加密离线路径共用落库
  /// 入口）调用：信封无 committed_seq（旧服务端）→ 不推进 committed
  /// （诚实窗口）。休眠（无运行时）→ 零操作。纯内存水位推进，零表访问。
  void observeEnvelopeCommitted(Map<String, dynamic> envelope) {
    final runtime = _deviceSyncRuntime;
    if (runtime == null || !runtime.handlesC2c) return;
    final self = authSessionReader.current.uid;
    if (self.isEmpty) return;
    final from = envelope['from']?.toString() ?? '';
    final to = envelope['to']?.toString() ?? '';
    final peer = from == self ? to : from;
    if (peer.isEmpty) return;
    final committed = parseSeqString(envelope['committed_seq']);
    if (committed == null || committed <= 0) return;
    final key = DeviceCursorKey(
      environment: currentEnv,
      uid: self,
      did: deviceId,
      partitionKey: c2cPartitionKey(self, peer),
    );
    runtime.machineFor(key).observeCommitted(committed);
  }

  void _markPullSuccess({required int totalFetched}) {
    _consecutivePullFailures = 0;
    final cooldown = totalFetched == 0 ? _idlePullCooldown : _minPullInterval;
    _pullCooldown.startFor(cooldown);
  }

  void _markPullFailure() {
    _consecutivePullFailures += 1;

    // 先封顶，避免长期失败时位移溢出使退避退回 2 秒。
    int backoffSeconds = _consecutivePullFailures >= 6
        ? _maxFailureBackoff.inSeconds
        : 1 << (_consecutivePullFailures - 1);
    if (backoffSeconds < 2) {
      backoffSeconds = 2;
    }
    _pullCooldown.startFor(Duration(seconds: backoffSeconds));
  }

  String? _toIsoString(DateTime? time) {
    return time?.toIso8601String();
  }

  void _logPullMetrics(String tag, {Map<String, dynamic>? extra}) {
    final snapshot = getPullStats();
    final merged = extra == null ? snapshot : {...snapshot, ...extra};
    iPrint('[OFFLINE_PULL_METRICS][$tag] $merged');
  }

  /// 发送离线消息确认
  Future<void> _sendOfflineAck(
    String type,
    List<String> msgIds,
    HttpClient client,
    void Function() requireCurrent,
  ) async {
    final resp = await client.post(
      API.msgOfflineAck,
      options: Options(
        extra: {
          httpRequestGuard: requireCurrent,
          httpNoAutoRetry: true,
          httpSuppressErrorToast: true,
        },
      ),
      // 带 did 走服务端按设备送达标记（不再按 uid 删行），
      // 修复双端登录时一端确认导致另一离线端永久丢消息
      data: {
        'type': type,
        'msg_ids': msgIds,
        if (deviceId.isNotEmpty) 'did': deviceId,
      },
    );
    requireAckAccepted(resp.code);
    requireCurrent();
    // 按设备投递由 ACK 推进，同毫秒分页不一定改变时间游标。
    _acknowledgedMessagesTotal += msgIds.length;
  }
}
