import 'package:imboy/service/web_writer_gate.dart';
import 'package:imboy/service/server_ack_receipts.dart';
import 'package:imboy/service/c2g_send_gate.dart';
import 'package:imboy/store/api/msg_api.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';
import 'package:imboy/app_core/feature_flags/runtime_feature_recovery.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/widgets.dart'
    show AppLifecycleState, WidgetsBinding, WidgetsBindingObserver;
import 'package:imboy/service/app_logger.dart';
import 'package:imboy/service/device_sync/device_sync_ack_protocol.dart';
import 'package:imboy/service/event_subscription_manager.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/olm_session_service.dart';
import 'package:imboy/service/protocol/imboy_frame.dart';
import 'package:imboy/service/protocol/imboy_pb_codec.dart';
import 'package:imboy/service/protocol/outbound_message.dart';
import 'package:imboy/service/websocket_connection_io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:xid/xid.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/helper/jwt.dart';
import 'package:imboy/component/http/http_client.dart' show defaultHeaders;
import 'package:imboy/component/http/http_request_policy.dart' show safeHttpUri;
import 'package:imboy/config/const.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/store/api/user_api.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/service/network_monitor.dart';
import 'package:imboy/component/helper/datetime.dart' show DateTimeHelper;
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/websocket_message_queue.dart';
import 'package:imboy/service/websocket_message_parser.dart';
import 'package:imboy/service/ws_ack_forward_policy.dart';
import 'package:imboy/service/exponential_backoff.dart';
import 'package:imboy/config/init.dart'
    show navigateToSignIn, quitLoginAndNavigateToSignIn;

part 'websocket_flush.dart';

enum SocketStatus { connecting, connected, disconnected }

/// GAP-3（M08）：服务端 WebSocket 关闭码处置分类。
///
/// - relogin：认证致命（4000/4006 既有语义；4001 = 服务端权威判定
///   `session_revoked`——websocket_init/websocket_handle 会话门或
///   heartbeat_reply revoked 路径，backend M07 十腿已验证），按服务端
///   合同走既有重登流程，同时 journal-direct 面随会话降级停止。
/// - backoffReconnect：瞬态断连（含 1013 Try Again Later：PG-down
///   restricted / ws_capacity_full，服务端合同明确"客户端按既有失败路径
///   指数退避"），走既有指数退避重连。
enum WebSocketCloseDisposition { relogin, backoffReconnect }

/// WebSocket framing 模式
/// - none: v1 路径（JSON 文本 / 原始二进制）
/// - v2: IMBoy 分层二进制协议 v2（通过 imboy.v2 子协议协商）
enum FramingMode { none, v2 }

enum _C2gSendResult { sent, held, terminal, conflict, stale }

enum _QueueReconcileResult { completed, terminal, deferred, stale }

/// v2 子协议名称（最高优先级）
const String kSubProtocolV2 = 'imboy.v2';

/// Human Web authentication uses one raw-token subprotocol beside v2.
List<String> webHumanSocketProtocols(String rawToken) {
  if (rawToken.isEmpty || rawToken.toLowerCase().startsWith('bearer ')) {
    throw StateError('WebSocket requires a raw access token');
  }
  final auth =
      'imboy.auth.${base64Url.encode(utf8.encode(rawToken)).replaceAll('=', '')}';
  if (auth.length > 8192) {
    throw StateError('WebSocket authentication protocol is too long');
  }
  return [kSubProtocolV2, auth];
}

Uri webHumanSocketUri(String value) {
  final uri = Uri.parse(value);
  if ((uri.scheme != 'ws' && uri.scheme != 'wss') ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasQuery ||
      uri.hasFragment ||
      uri.path != '/api/v1/web/ws') {
    throw StateError('Invalid Human WebSocket URL');
  }
  return uri;
}

class WebSocketService with WidgetsBindingObserver, EventSubscriptionManager {
  // 单例模式
  static WebSocketService? _instance;
  static WebSocketService get to => _instance ??= WebSocketService._internal();
  WebSocketService._internal();

  /// M08A：下行 DEVICE_ACK 确认/拒绝帧的拦截汇。
  ///
  /// 由活路径接线（MessageOfflineService 的设备游标运行时）注册；null =
  /// 休眠（契约缺失或账号切换间隙）——device_ack_confirm/rejected/error
  /// 帧仅记录丢弃，绝不进入通用 ACK/SERVER_ACK 追踪或事件总线（见
  /// _dispatchBusinessMessage 的先行拦截分支）。
  void Function(Map<String, dynamic> message)? onDeviceAckFrame;

  /// Null-safe peek（不触发构造）：M08A 拆除/注册路径专用。直接用 `to`
  /// 会在无 WS 会话的纯测试 zone 里首次构造单例，连带启动
  /// PersistentMessageQueue 周期 Timer（测试不变量报 pending timer）。
  static WebSocketService? get instanceOrNull => _instance;

  // 状态管理
  SocketStatus _status = SocketStatus.disconnected;
  SocketStatus get status => _status;

  // 状态变化回调
  final List<void Function(SocketStatus)> _statusCallbacks = [];

  final PersistentMessageQueue _messageQueue = PersistentMessageQueue.to;

  // 网络与连接
  // 【修复 M2】maxRetries=999999 表示无限重试（与注释一致）
  final ExponentialBackoff _backoff = ExponentialBackoff(maxRetries: 999999);
  // App 是否处于后台：后台期间暂停重连定时器，避免长期离线时按最大退避
  // 间隔（最长2分钟）持续唤醒耗电；回到前台由 _onAppResumed 立即重试。
  AppLifecycleState _lifecycleState = AppLifecycleState.resumed;
  WebSocketChannel? _channel;
  bool _isFlushing = false;

  // 订阅管理
  // 不走 EventSubscriptionManager —— 需在 _cancelStream() 中与 _channel.sink.close() 同步执行
  StreamSubscription<dynamic>? _wsSub;
  Timer? _reconnectTimer;
  Timer? _v2HeartbeatTimer;
  Timer? _v1HeartbeatTimer;
  Timer? _v1PongTimer;
  bool _initialized = false;

  // 配置参数
  static const _pingInterval = Duration(seconds: 60);
  // v1 模式应用层心跳的 pong 超时：必须小于 _pingInterval，确保上一轮
  // 心跳判活完成（收到 pong 或判定超时）后下一轮心跳才开始。
  static const _v1PongTimeout = Duration(seconds: 20);
  bool _connecting = false;

  // 每次主动关闭都会使当前连接尝试失效，避免旧的 ready/error 回调
  // 在新连接建立后继续改写状态、channel 或连接完成器。
  int _connectionGeneration = 0;

  // ---- GAP-3（M08）：journal C2C lease preflight 的连接级新鲜度 ----
  // preflight 只对"当前连接代次"有效：任何连接丢失（_onClose/_onError/
  // closeSocket）或代次更替都会使缓存失效，重连成功后的下一次 journal-
  // direct 发送前必须重跑 prepareJournalC2cLease（fresh preflight 门控）。
  // 服务端心跳续租合同（backend M07 十腿验证）：heartbeat_reply = 续租
  // 重签发，客户端心跳帧无需新增 lease 字段；本缓存只是防止同一连接上
  // 的重复 preflight 控制帧。
  int _leasePreparedGeneration = -1;
  final Set<String> _leasePreparedPeers = <String>{};

  bool _journalC2cLeaseFresh(String peer) =>
      _status == SocketStatus.connected &&
      _leasePreparedGeneration == _connectionGeneration &&
      _leasePreparedPeers.contains(peer);

  void _invalidateJournalC2cLease() {
    _leasePreparedGeneration = -1;
    _leasePreparedPeers.clear();
  }

  /// 【测试】当前连接的 lease preflight 缓存是否仍然新鲜（仅测试使用）
  @visibleForTesting
  bool get journalC2cLeaseFreshForTest =>
      _leasePreparedGeneration == _connectionGeneration &&
      _leasePreparedPeers.isNotEmpty;

  /// 【测试】注入连接代次（模拟重连后的代次更替，仅测试使用）
  @visibleForTesting
  void bumpConnectionGenerationForTest() => _connectionGeneration++;

  /// 【测试】直接驱动连接关闭处置路径（仅测试使用）
  @visibleForTesting
  void handleCloseForTest(int closeCode, {String closeReason = ''}) =>
      _handleConnectionClosed(
        closeCode,
        closeReason,
        sessionGeneration: UserRepoLocal.to.sessionGeneration,
      );

  /// GAP-3：服务端关闭码 → 处置分类（冻结对照 backend 合同）。
  @visibleForTesting
  static WebSocketCloseDisposition classifyCloseDisposition(int closeCode) {
    switch (closeCode) {
      case 4000:
      case 4001: // session_revoked（含 journal 会话 heartbeat revoked）
      case 4006:
        return WebSocketCloseDisposition.relogin;
      default:
        // 1013（session_check_unavailable / ws_capacity_full）与其余瞬态
        // 断连：按既有指数退避重连路径。
        return WebSocketCloseDisposition.backoffReconnect;
    }
  }

  /// 当前 WebSocket framing 模式（由子协议协商决定）
  FramingMode _framing = FramingMode.none;
  FramingMode get framing => _framing;

  /// v2 心跳序列号（uint16 回绕）
  int _v2PingSeq = 0;

  /// 【测试】注入可预测的 framing 状态（仅测试使用）
  @visibleForTesting
  set framingForTest(FramingMode mode) => _framing = mode;

  /// 【测试】注入 channel（仅测试使用）
  @visibleForTesting
  set channelForTest(WebSocketChannel? channel) => _channel = channel;

  @visibleForTesting
  set statusForTest(SocketStatus status) => _status = status;

  /// Attaches an in-memory channel through the normal owned subscription path.
  @visibleForTesting
  Future<bool> listenOnCurrentChannelForTest() {
    final channel = _channel;
    final repo = UserRepoLocal.to;
    if (channel == null) return Future.value(false);
    return _listenOnOwnedChannel(
      channel,
      connectionGeneration: _connectionGeneration,
      ownerUid: repo.currentUid,
      sessionGeneration: repo.sessionGeneration,
    );
  }

  @visibleForTesting
  Future<void> Function()? afterOutboxBeginForTest;

  @visibleForTesting
  Future<void> Function()? beforeC2gGateCheckForTest;

  @visibleForTesting
  Future<bool> Function(String chatType, String peerId, String messageId)?
  outboxCommittedForTest;

  String _outboxAttemptToken() {
    final random = Random.secure();
    return base64UrlEncode(List<int>.generate(24, (_) => random.nextInt(256)));
  }

  @visibleForTesting
  Future<void> flushMessageQueueForTest() => _flushMessageQueue();

  @visibleForTesting
  void handleSendRequestForTest(WebSocketMessageSendRequestEvent event) =>
      _handleMessageSendRequest(event);

  /// 【测试】暴露 v2 业务帧编码
  @visibleForTesting
  Uint8List encodeV2BusinessFrameForTest(String message) =>
      _encodeV2BusinessFrame(OutboundMessage.parse(message));

  /// 【测试】经接收入口处理 v2 二进制帧
  @visibleForTesting
  void handleV2BinaryForTest(Uint8List bytes) => _onMessage(bytes);

  @visibleForTesting
  void handleInboundForTest(Object message) => _onMessage(message);

  /// 【测试】重置单例（仅测试使用）
  @visibleForTesting
  static void resetForTest() {
    _instance = null;
  }

  /// 【测试】暴露初始化状态（仅测试使用）
  @visibleForTesting
  bool get isInitializedForTest => _initialized;

  /// 用于防止快速重连竞态：同一时刻只有一个连接请求在进行
  /// 后续的连接请求会等待当前连接完成，而不是创建重复连接
  Completer<void>? _connectCompleter;

  /// 初始化服务
  void init() {
    if (!isWebWriterReady) return;
    // 防止重复初始化导致多次订阅
    if (_initialized) return;
    _initialized = true;

    // 注册 App 生命周期观察者（检测前后台切换）
    WidgetsBinding.instance.addObserver(this);

    // 订阅消息发送请求事件（解耦：MessageService 通过事件请求发送消息）
    subscribeTo(
      AppEventBus.on<WebSocketMessageSendRequestEvent>().listen(
        _handleMessageSendRequest,
      ),
    );

    // 订阅强制关闭事件（解耦：MessageS2C 通过事件强制关闭连接）
    subscribeTo(
      AppEventBus.on<WebSocketForceCloseEvent>().listen(_handleForceClose),
    );

    // 订阅重连请求事件（解耦：NetworkMonitor 通过事件请求重连）
    subscribeTo(
      AppEventBus.on<WebSocketReconnectRequestEvent>().listen(
        _handleReconnectRequest,
      ),
    );

    // 初始化连接（应用启动时调用）
    if (_shouldReconnect()) {
      openSocket(from: 'init');
    }
  }

  /// 处理消息发送请求事件
  void _handleMessageSendRequest(WebSocketMessageSendRequestEvent event) {
    final session = UserRepoLocal.to;
    if (!session.isCurrentSession(event.sessionGeneration) ||
        session.isClearingSession) {
      iPrint(
        '> ws: 消息丢弃（发送请求会话守卫）'
        'gen=${event.sessionGeneration}/${session.sessionGeneration} '
        'clearing=${session.isClearingSession} id=${event.messageId}',
      );
      return;
    }
    sendMessage(
      event.message,
      event.messageId,
      dispatchClaimed: event.dispatchClaimed,
    );
  }

  /// 处理强制关闭事件
  void _handleForceClose(WebSocketForceCloseEvent event) {
    final owner = event.owner;
    if (owner != null) {
      final repo = UserRepoLocal.to;
      if (owner.uid != repo.currentUid ||
          !repo.isCurrentSession(owner.generation)) {
        return;
      }
    }
    iPrint('> ws: 收到强制关闭请求，permanent=${event.permanent}');
    closeSocket(permanent: event.permanent);
  }

  /// 处理重连请求事件
  void _handleReconnectRequest(WebSocketReconnectRequestEvent event) {
    iPrint('> ws: 收到重连请求，source=${event.source}');
    if (event.force || _shouldReconnect()) {
      // 延迟重连以避免频繁重连
      unawaited(
        Future<void>.delayed(const Duration(milliseconds: 300), () {
          if (_shouldReconnect()) {
            unawaited(openSocket(from: event.source));
          }
        }).catchError((Object e) {
          iPrint('> ws: 重连请求处理失败: ${e.runtimeType}');
        }),
      );
    }
  }

  /// Stop existing transport work without clearing backlog or account data.
  static void suspendForStorageFailure() {
    final current = _instance;
    if (current == null) return;
    unawaited(
      current.closeSocket(permanent: true).catchError((Object error) {
        AppLogger.warning('WebSocket pause failed: ${error.runtimeType}');
      }),
    );
  }

  /// 释放资源
  void dispose() {
    _cleanupResources(); // 先取消 _wsSub 并置空 _channel，使后续流回调成 no-op
    _teardown(); // 再解注册 observer 和 EventBus，清空回调表，重置 _initialized
  }

  /// 永久销毁：必须先调 _cleanupResources() 取消 _wsSub 并关闭 _channel，
  /// 再调此方法；否则 _wsSub 仍活跃，连接关闭事件（_onClose/_onError）会触发
  /// _scheduleReconnection()，在已析构的实例上调度重连。
  /// （removeObserver 是同步操作，移除即生效，无延迟窗口。）
  void _teardown() {
    WidgetsBinding.instance.removeObserver(this);
    cancelAllSubscriptions();
    _statusCallbacks.clear();
    _initialized = false;
  }

  /// App 生命周期回调：检测前后台切换
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _lifecycleState = state;
    if (state == AppLifecycleState.resumed) {
      _onAppResumed();
    } else if (state == AppLifecycleState.paused) {
      // 进入后台：取消已调度的重连定时器，避免按最大退避间隔持续唤醒耗电。
      // 回到前台时 _onAppResumed 会立即重连（若仍处于 disconnected）。
      if (_reconnectTimer != null) {
        iPrint('> ws: App 进入后台，暂停重连定时器');
        _cancelReconnectTimer();
      }
    }
  }

  /// App 回到前台时的处理
  void _onAppResumed() {
    if (!_initialized || !UserRepoLocal.to.isLoggedIn) return;

    if (_status == SocketStatus.disconnected) {
      iPrint('> ws: App 回到前台 — 连接已断开，立即重连');
      _backoff.reset();
      _cancelReconnectTimer();
      unawaited(openSocket(from: 'app_resumed'));
    } else if (_status == SocketStatus.connected) {
      // 连接可能已死但未检测到，发送探测包验证
      _probeConnection();
    }
  }

  /// 发送探测包验证连接是否仍然存活
  void _probeConnection() {
    if (_channel == null) return;
    try {
      if (_framing == FramingMode.v2) {
        _sendV2Heartbeat();
      } else {
        // v1 模式：主动发送应用层心跳（详见 _sendV1Heartbeat），
        // pong 超时会触发 _cancelStream + 重连，不再被动等待 onDone/onError。
        _sendV1Heartbeat();
      }
    } catch (e) {
      iPrint('> ws: probe failed, connection likely dead: ${e.runtimeType}');
      _cancelStream();
      _updateStatus(SocketStatus.disconnected);
      _backoff.reset();
      unawaited(openSocket(from: 'app_resumed_probe'));
    }
  }

  /// 统一状态更新方法
  void _updateStatus(SocketStatus newStatus) {
    if (_status != newStatus) {
      final oldStatus = _status;
      _status = newStatus;

      // 发布状态变化事件（解耦：MessageService 等通过事件监听状态）
      AppEventBus.fire(WebSocketStatusChangedEvent(status: newStatus.name));

      // 通知所有监听器
      for (final callback in _statusCallbacks) {
        try {
          callback(newStatus);
        } catch (e) {
          iPrint('> ws: 状态回调执行失败: ${e.runtimeType}');
        }
      }

      iPrint('> ws: 状态变化: ${oldStatus.name} -> ${newStatus.name}');
    }
  }

  /// 添加状态监听器
  void addStatusListener(void Function(SocketStatus) callback) {
    if (!_statusCallbacks.contains(callback)) {
      _statusCallbacks.add(callback);
    }
  }

  /// 移除状态监听器
  void removeStatusListener(void Function(SocketStatus) callback) {
    _statusCallbacks.remove(callback);
  }

  /// 判断是否需要建立连接
  bool _shouldReconnect() {
    return isWebWriterReady && UserRepoLocal.to.isLoggedIn && !_connecting;
  }

  /// 对外接口：建立连接
  Future<void> openSocket({String from = ''}) async {
    if (!isWebWriterReady) return;
    // 自愈：quitLogin/permanent 关闭销毁单例后，新实例无人调 init()，
    // EventBus 发送订阅缺失会导致上行消息静默全丢（2026-08-10 实证）。
    // init() 有 _initialized 防重，幂等；其内部 openSocket(from:'init')
    // 与本次调用由 _connecting/_connectCompleter 防重合并。
    if (!_initialized) init();
    if (!_preConnectionCheck()) return;
    await _establishConnection(from);
  }

  /// 连接前置检查
  bool _preConnectionCheck() {
    if (_connecting || _status == SocketStatus.connected) return false;
    if (!_checkLoginStatus()) return false;
    return true;
  }

  /// 检查用户登录状态
  bool _checkLoginStatus() {
    if (UserRepoLocal.to.isLoggedIn) return true;
    iPrint('> ws: 取消连接（用户未登录）');
    return false;
  }

  /// 建立WebSocket连接核心逻辑
  ///
  /// 使用 Completer 确保同一时刻只有一个连接请求在进行。
  /// 如果已有连接正在建立，后续请求会等待其完成，避免重复连接。
  Future<void> _establishConnection(String from) async {
    // 如果已有连接正在进行中，等待其完成而不是创建新连接
    if (_connectCompleter != null && !_connectCompleter!.isCompleted) {
      iPrint('> ws: 连接已在进行中，等待完成 (from: $from)');
      await _connectCompleter!.future;
      return;
    }

    final generation = ++_connectionGeneration;
    final connectionOwner = UserRepoLocal.to.currentUid;
    final sessionGeneration = UserRepoLocal.to.sessionGeneration;
    final completer = Completer<void>();
    _connectCompleter = completer;
    _connecting = true;
    _updateStatus(SocketStatus.connecting);
    iPrint('> ws: 开始连接 (from: $from)');

    WebSocketChannel? attemptChannel;
    bool isCurrentAttempt() =>
        _ownsConnection(generation, connectionOwner, sessionGeneration);

    try {
      // 增强的网络连通性检查
      if (!await _checkNetworkConnectivity()) {
        iPrint('> ws: 网络连通性检查失败，取消连接');
        return;
      }

      final token = await _getValidToken();
      if (token.isEmpty) {
        iPrint('> ws: 无效的访问令牌，取消连接');
        return;
      }

      // 根据 platform 选择连接方式
      final wsUrl = Env.effectiveWsUrl;
      if (wsUrl == null || wsUrl.isEmpty) {
        iPrint('> ws: WebSocket URL 未配置，取消连接');
        return;
      }

      // 子协议协商：imboy.v2 优先，回退到现有 text/sip
      const protocols = <String>[
        kSubProtocolV2,
        'imboy-protobuf',
        'imboy-json',
        'text',
        'sip',
      ];

      if (kIsWeb) {
        if (!isCurrentAttempt()) return;
        requireWebWriter();
        attemptChannel = WebSocketChannel.connect(
          webHumanSocketUri(wsUrl),
          protocols: webHumanSocketProtocols(token),
        );
      } else {
        // 移动端/桌面端使用 IOWebSocketChannel
        attemptChannel = await connectNativeWebSocket(
          wsUrl,
          headers: {...await defaultHeaders(), Keys.tokenKey: token},
          protocols: protocols,
          pingInterval: _pingInterval,
        );
      }

      if (!isCurrentAttempt()) {
        await attemptChannel.sink.close();
        return;
      }
      _channel = attemptChannel;
      await awaitWebSocketConnectionReady(attemptChannel.ready);

      // closeSocket() 可能在 ready 等待期间使本次连接失效；旧连接不得
      // 抢占新连接的 channel 或把状态重新改成 connected。
      if (!isCurrentAttempt() || !identical(_channel, attemptChannel)) {
        await attemptChannel.sink.close();
        return;
      }

      if (kIsWeb && _selectedProtocol(attemptChannel) != kSubProtocolV2) {
        await attemptChannel.sink.close(1002, 'WebSocket protocol mismatch');
        throw StateError('WebSocket protocol mismatch');
      }

      // 检测服务端选中的子协议，设置 framing 模式
      _framing = _detectFraming(attemptChannel);
      AppLogger.info(
        'WebSocket framing 模式: ${_framing.name} '
        '(selected protocol: ${_selectedProtocol(_channel)})',
      );

      // 心跳定时器：v2 走二进制帧，v1 走应用层文本 "ping"/"pong"
      // （之前 v1 完全依赖 IOWebSocketChannel 底层 ping/pong，Web 平台
      // 甚至没有该机制；现在两种模式都有主动探测 + 超时重连）。
      _v2HeartbeatTimer?.cancel();
      _v2HeartbeatTimer = null;
      _v1HeartbeatTimer?.cancel();
      _v1HeartbeatTimer = null;
      if (_framing == FramingMode.v2) {
        _v2PingSeq = 0;
        _v2HeartbeatTimer = Timer.periodic(
          _pingInterval,
          (_) => _sendV2Heartbeat(),
        );
      } else {
        _v1HeartbeatTimer = Timer.periodic(
          _pingInterval,
          (_) => _sendV1Heartbeat(),
        );
      }

      _updateStatus(SocketStatus.connected);
      unawaited(RuntimeFeatureRecovery.refreshNow());
      _backoff.reset();
      _cancelReconnectTimer();
      await _flushMessageQueue();

      if (!await _listenOnOwnedChannel(
        attemptChannel,
        connectionGeneration: generation,
        ownerUid: connectionOwner,
        sessionGeneration: sessionGeneration,
      )) {
        return;
      }
      AppLogger.info('WebSocket 连接成功: ${getWebSocketUrl()}');
    } catch (e) {
      if (isCurrentAttempt()) {
        AppLogger.error('WebSocket 连接失败: ${e.runtimeType}');
        await _handleConnectionFailure(e, sessionGeneration);
        // 【修复】异常发生时确保清理 WebSocket 资源
        _cancelStream();
      } else {
        // 这是被主动关闭后返回的旧尝试，只清理自己的 channel，不触碰
        // 新一代连接的共享状态。
        try {
          await attemptChannel?.sink.close();
        } on Object {
          // channel 可能已经由 closeSocket 关闭，忽略二次关闭异常。
        }
      }
    } finally {
      if (isCurrentAttempt()) _connecting = false;
      if (identical(_connectCompleter, completer) && !completer.isCompleted) {
        completer.complete();
      }
    }
  }

  bool _ownsConnection(
    int connectionGeneration,
    String ownerUid,
    int sessionGeneration,
  ) =>
      isWebWriterReady &&
      connectionGeneration == _connectionGeneration &&
      ownerUid.isNotEmpty &&
      UserRepoLocal.to.currentUid == ownerUid &&
      UserRepoLocal.to.isCurrentSession(sessionGeneration);

  Future<bool> _listenOnOwnedChannel(
    WebSocketChannel channel, {
    required int connectionGeneration,
    required String ownerUid,
    required int sessionGeneration,
  }) async {
    bool ownsSubscription() =>
        _ownsConnection(connectionGeneration, ownerUid, sessionGeneration) &&
        identical(_channel, channel);
    if (!ownsSubscription()) return false;

    await _wsSub?.cancel();
    if (!ownsSubscription()) return false;
    final start = DateTime.now();

    _wsSub = channel.stream.listen(
      (data) {
        if (ownsSubscription()) _onMessage(data);
      },
      onError: (Object error) {
        if (ownsSubscription()) _onError(error, ownsSubscription);
      },
      onDone: () {
        if (!ownsSubscription()) return;
        final end = DateTime.now();
        iPrint(
          'Connection closed after ${end.difference(start).inSeconds} seconds',
        );
        _onClose(channel, sessionGeneration, ownsSubscription);
      },
      cancelOnError: true,
    );
    return true;
  }

  /// 处理连接失败后的操作
  Future<void> _handleConnectionFailure(
    Object error,
    int sessionGeneration,
  ) async {
    if (!isWebWriterReady) return;
    // 在调度重连前必须先清零 _connecting，否则 _shouldReconnect() 因 !_connecting==false 而提前终止
    _connecting = false;
    _updateStatus(SocketStatus.disconnected);

    final String errorStr = error.toString();
    if (errorStr.contains('401')) {
      AppLogger.error('> ws: WebSocket 认证失败 (HTTP 401)，需要重新登录');
      _cancelStream();
      final repo = UserRepoLocal.to;
      await repo.requireReauthentication(expectedGeneration: sessionGeneration);
      if (repo.isLoggedOutAfter(sessionGeneration)) {
        navigateToSignIn(source: 'websocket_unauthorized_401');
      }
      return;
    }

    _scheduleReconnection();
  }

  /// 从 channel 提取选中的子协议名称（跨平台安全访问）
  String? _selectedProtocol(WebSocketChannel? channel) {
    if (channel == null) return null;
    try {
      return channel.protocol;
    } catch (_) {
      return null;
    }
  }

  /// 根据选中的子协议判断 framing 模式
  FramingMode _detectFraming(WebSocketChannel? channel) {
    final proto = _selectedProtocol(channel);
    if (proto == kSubProtocolV2) return FramingMode.v2;
    return FramingMode.none;
  }

  static const Map<String, int> _msgTypeMap = {
    'C2C': FrameType.msgC2C,
    'C2G': FrameType.msgC2G,
    'C2CH': FrameType.msgC2CH,
    'C2S': FrameType.msgC2S,
    'S2C': FrameType.msgS2C,
  };

  dynamic _outboundPayload(OutboundMessage message) {
    return _framing == FramingMode.v2
        ? _encodeV2BusinessFrame(message)
        : message.wire;
  }

  /// 将待发送的字符串消息编码为 v2 frame bytes（仅在 framing=v2 时使用）
  ///
  /// 对于业务消息（JSON 字符串），从 payload 中提取 type 字段决定 FrameType：
  ///   C2C → msgC2C, C2G → msgC2G, C2S → msgC2S, 其它 → msgC2S
  /// 对于 CLIENT_ACK 纯文本 ACK，使用 msgC2S。
  Uint8List _encodeV2BusinessFrame(OutboundMessage message) {
    final payload = Uint8List.fromList(utf8.encode(message.wire));
    final type = _msgTypeMap[message.type] ?? FrameType.msgC2S;
    return ImboyFrame.encode(type: type, flags: 0, payload: payload);
  }

  /// v2 心跳：发送 heartbeatPing frame
  void _sendV2Heartbeat() {
    if (!isWebWriterReady) return;
    if (_framing != FramingMode.v2 || _channel == null) return;
    final seq = _v2PingSeq;
    _v2PingSeq = (_v2PingSeq + 1) & 0xFFFF;
    try {
      final bytes = ImboyFrame.heartbeatPing(seq);
      requireWebWriter();
      _channel!.sink.add(bytes);
    } catch (e) {
      iPrint('> ws: v2 heartbeat 发送失败: ${e.runtimeType}');
    }
  }

  /// v1 模式应用层心跳：发送纯文本 "ping"，后端 websocket_handler.erl
  /// 已原生支持（收到 "ping" 直接回 "pong"，无需改后端）。
  /// 若上一轮 pong 一直未到（_v1PongTimer 仍在跑），说明连接早已死透，
  /// 直接判定失败并重连，不再等待这一轮的探测结果。
  void _sendV1Heartbeat() {
    if (!isWebWriterReady) return;
    if (_framing == FramingMode.v2 || _channel == null) return;
    if (_v1PongTimer != null) {
      iPrint('> ws: v1 heartbeat 上一轮 pong 仍未到，判定连接已死');
      _handleV1HeartbeatTimeout();
      return;
    }
    try {
      requireWebWriter();
      _channel!.sink.add('ping');
      _v1PongTimer = Timer(_v1PongTimeout, _handleV1HeartbeatTimeout);
    } catch (e) {
      iPrint('> ws: v1 heartbeat 发送失败: ${e.runtimeType}');
    }
  }

  void _handleV1HeartbeatTimeout() {
    iPrint('> ws: v1 heartbeat pong 超时，判定连接已死，主动重连');
    _v1PongTimer?.cancel();
    _v1PongTimer = null;
    _cancelStream();
    _updateStatus(SocketStatus.disconnected);
    _scheduleReconnection();
  }

  /// 处理收到的 v2 二进制帧（不抛出）
  void _handleV2Binary(Uint8List bytes) {
    if (!isWebWriterReady) return;
    try {
      final result = ImboyFrame.tryDecode(bytes);
      if (result == null) {
        iPrint('> ws: v2 帧不完整，忽略 (${bytes.length} bytes)');
        return;
      }
      final frame = result.frame;
      switch (frame.type) {
        case FrameType.heartbeatPong:
          // 心跳 pong 静默处理，避免每 120s 触发一次 PrettyPrinter
          break;
        case FrameType.heartbeatPing:
          // 服务端主动 ping，回 pong
          if (frame.payload.length >= 2) {
            final seq = ByteData.sublistView(frame.payload)
                .getUint16(0, Endian.big);
            try {
              requireWebWriter();
              _channel?.sink.add(ImboyFrame.heartbeatPong(seq));
            } catch (e) {
              iPrint('> ws: v2 pong 回包失败: ${e.runtimeType}');
            }
          }
          break;
        case FrameType.ack:
          // 【契约】0x03 ACK 帧载荷为定长 8 字节 uint64，装不下 Xid 字符串 id，
          // 服务端也从不下发该帧；Xid 体系的确认一律走 JSON *_SERVER_ACK /
          // CLIENT_ACK_CONFIRM（MSG_S2C 帧）。此处仅日志，禁止拿数字串去
          // ackConfirmed——数字串与 Xid 永不相等，且会误清机制C。
          if (frame.payload.length >= 8) {
            final msgId = ByteData.sublistView(frame.payload)
                .getUint64(0, Endian.big);
            iPrint('⚠️ [WS] v2 frame ACK(0x03) 收到意外帧, msgId=$msgId, 忽略');
          }
          break;
        case FrameType.nack:
          if (frame.payload.length >= 8) {
            final msgId = ByteData.sublistView(frame.payload)
                .getUint64(0, Endian.big);
            iPrint('⚠️ [WS] v2 frame NACK: msgId=$msgId');
          }
          break;
        case FrameType.msgRead:
          // 已读状态帧
          if (frame.payload.length >= 8) {
            final msgId = ByteData.sublistView(frame.payload)
                .getUint64(0, Endian.big);
            iPrint('📖 [WS] v2 frame msgRead: msgId=$msgId');
            // 通过事件总线发布已读状态更新
            AppEventBus.fire(
              WebSocketMessageReceivedEvent(
                type: 'MSG_READ',
                data: {'id': msgId.toString(), 'action': 'MSG_READ'},
              ),
            );
          }
          break;
        case FrameType.msgTyping:
          if (frame.payload.length >= 9) {
            final bd = ByteData.sublistView(frame.payload);
            final convId = bd.getUint64(0, Endian.big);
            final status = bd.getUint8(8);
            iPrint(
              '⌨️ [WS] v2 frame msgTyping: convId=$convId, status=$status',
            );
            AppEventBus.fire(
              WebSocketMessageReceivedEvent(
                type: 'S2C',
                data: {
                  'action': status == 1 ? 'typing' : 'stop_typing',
                  'from': convId.toString(), // 简化处理
                },
              ),
            );
          }
          break;
        case FrameType.msgRecall:
          if (frame.payload.length >= 8) {
            final msgId = ByteData.sublistView(frame.payload)
                .getUint64(0, Endian.big);
            iPrint('↩️ [WS] v2 frame msgRecall: msgId=$msgId');
            AppEventBus.fire(
              WebSocketMessageReceivedEvent(
                type: 'S2C',
                data: {
                  'action': 'c2c_revoke',
                  'payload': {'old_msg_id': msgId.toString()},
                },
              ),
            );
          }
          break;
        case FrameType.msgS2C:
        case FrameType.msgC2C:
        case FrameType.msgC2G:
        case FrameType.msgC2S:
          _dispatchFramePayload(frame.payload);
          break;
        default:
          iPrint('> ws: v2 未知 frame type=0x${frame.type.toRadixString(16)}');
      }
    } on FormatException catch (e) {
      // 服务端在 v2 连接上偶发以「裸 protobuf / JSON」旁路投递业务消息
      // （无 IB 帧头，根因见后端 user_server:online → encode_delivery_frame
      // 命中 {protobuf,_} 分支，State.framing 非 v2）。此处不丢弃，退回按
      // 无封包的业务 payload 解析——与下方 msgC2C/S2C 分支同款逻辑，下游
      // contentHash 去重保证重复投递安全。
      if (_tryDecodeUnframedPayload(bytes)) return;
      iPrint(
        '> ws: v2 帧解析失败（格式错误且非 protobuf/JSON），'
        '忽略: ${e.runtimeType}',
      );
    } catch (e) {
      iPrint('> ws: v2 帧处理异常: ${e.runtimeType}');
    }
  }

  /// v2 帧载荷分发：payload 可能是 protobuf，也可能是 JSON 原文——
  /// 后端对 protobuf schema 装不下的消息（E2EE 超纲信封、CLIENT_ACK_ERROR
  /// 这类带 in_reply_to/reason 的控制帧）会退回 JSON 载荷。
  /// 以首字节 `{` 判定 JSON 优先，避免 protobuf 解码器把 JSON 字节误判成
  /// 一条字段全为默认值的空消息。
  void _dispatchFramePayload(Uint8List payload) {
    if (payload.isNotEmpty && payload.first == 0x7B /* '{' */ ) {
      _dispatchBusinessMessage(utf8.decode(payload, allowMalformed: true));
      return;
    }
    final pbMap = ImboyPbCodec.tryDecode(payload);
    if (pbMap != null) {
      // Protobuf decoded successfully → re-encode as JSON for downstream
      _dispatchBusinessMessage(jsonEncode(pbMap));
    } else {
      _dispatchBusinessMessage(utf8.decode(payload, allowMalformed: true));
    }
  }

  /// 尝试把「无 v2 帧头」的字节按裸 protobuf / JSON 业务消息解析并分发。
  /// 成功返回 true（已交给业务分发），否则 false。
  bool _tryDecodeUnframedPayload(Uint8List bytes) {
    try {
      if (bytes.isNotEmpty && bytes.first == 0x7B /* '{' */ ) {
        _dispatchBusinessMessage(utf8.decode(bytes, allowMalformed: true));
        return true;
      }
      final pbMap = ImboyPbCodec.tryDecode(bytes);
      if (pbMap != null) {
        _dispatchBusinessMessage(jsonEncode(pbMap));
        return true;
      }
      final text = utf8.decode(bytes, allowMalformed: false);
      final trimmed = text.trimLeft();
      if (trimmed.startsWith('{') || trimmed.startsWith('[')) {
        _dispatchBusinessMessage(text);
        return true;
      }
    } on FormatException {
      // 非合法 UTF-8/JSON，落到调用方的忽略分支
    }
    return false;
  }

  /// 检查来自传输层的原始帧，再解码和分发。
  void _onMessage(dynamic message) {
    if (!isWebWriterReady) return;
    final usesV2Frame = _framing == FramingMode.v2 && message is List<int>;
    final sizeAllowed = switch (message) {
      String text => isInboundTextSizeAllowed(text),
      List<int> bytes => isInboundFrameSizeAllowed(
        bytes,
        usesV2Frame: usesV2Frame,
      ),
      _ => true,
    };
    if (!sizeAllowed) {
      iPrint('[WS] 入站帧超过解析上限');
      return;
    }
    // v2 路径：binary 数据走 frame 解码
    if (usesV2Frame) {
      _handleV2Binary(
        message is Uint8List ? message : Uint8List.fromList(message),
      );
      return;
    }

    if (message is List<int> &&
        _tryDecodeUnframedPayload(
          message is Uint8List ? message : Uint8List.fromList(message),
        )) {
      return;
    }

    // v2 模式下收到 text frame（协议不匹配 / 服务端 bug）：
    // 记录警告，但仍尝试 JSON 解析作为降级
    if (_framing == FramingMode.v2 && message is String) {
      iPrint('[WS] v2 收到 text frame (${message.length} chars)，降级 JSON');
    }
    _dispatchBusinessMessage(message);
  }

  /// 分发已经过原始帧长度检查的业务数据。
  void _dispatchBusinessMessage(dynamic message) {
    // 快速空值检查
    if (message == null || (message is String && message.trim().isEmpty)) {
      return;
    }

    // v1 心跳 pong 快速路径：避免走 JSON 解析报错 + RAW_MESSAGE 事件噪音
    if (message is String) {
      final trimmed = message.trim();
      if (trimmed == 'pong' || trimmed == 'PONG') {
        _v1PongTimer?.cancel();
        _v1PongTimer = null;
        return;
      }
    }

    try {
      // 统一消息解析
      final msg = parseWebSocketMessage(message);
      if (msg.isEmpty) return;

      final action = msg['action']?.toString() ?? '';
      final normalizedAction = action.toUpperCase();
      final messageType = (msg['type']?.toString() ?? '').toUpperCase();
      var messageId = msg['id']?.toString() ?? '';
      msg['type'] = messageType;

      // M08A（C-04 冻结 §6/§10.5）：DEVICE_ACK 下行确认/拒绝帧先行拦截。
      // 它们是上行 device_ack 的异步回执（correlation=last_event_id，无
      // 帧 id），绝不允许进入通用 ACK/SERVER_ACK 追踪、CLIENT_ACK 回执
      // 或事件总线；休眠/账号切换间隙无处理器时仅记录丢弃。
      if (action == DeviceAckProtocol.confirmAction ||
          action == DeviceAckProtocol.rejectedAction ||
          action == DeviceAckProtocol.errorAction) {
        final handler = onDeviceAckFrame;
        if (handler == null) {
          iPrint(
            '[WS] $action dropped (no device-ack handler) '
            '[${message.length} bytes]',
          );
        } else {
          handler(msg);
        }
        return;
      }

      // 服务端 ACK/错误帧偶发不把 msgId 放在 id 字段（无帧头降级 JSON），
      // 跨常见字段名兜底提取，否则 CLIENT_ACK_ERROR 无法关联 → 确认超时重发死循环
      if (messageId.isEmpty) {
        for (final k in const [
          'msg_id',
          'msgId',
          'ack_id',
          'ackId',
          'message_id',
        ]) {
          final v = msg[k]?.toString() ?? '';
          if (v.isNotEmpty) {
            messageId = v;
            break;
          }
        }
        // 仍为空且是 ACK 类响应：只记录帧长，禁止把原始帧写入日志。
        if (messageId.isEmpty &&
            (action == 'CLIENT_ACK_ERROR' || action == 'CLIENT_ACK_CONFIRM')) {
          iPrint('⚠️ [WS] $action 缺 msgId [${message.length} bytes]');
        }
      }

      // 合并日志：每条消息仅 1 次日志调用（避免 PrettyPrinter 重复格式化）
      iPrint('[WS] msg type=$messageType id=$messageId action=$action');

      if (messageType == 'S2C' &&
          normalizedAction == 'SERVICE_UNAVAILABLE' &&
          messageId.isNotEmpty) {
        final pending = MessageRetry.instance.getRetryInfo(messageId);
        final session = UserRepoLocal.to;
        if (pending != null &&
            !session.isAuthTransitioning &&
            pending.ownerUid == session.currentUid &&
            pending.sessionGeneration == session.sessionGeneration) {
          // The outbox keeps this message pending until an ACK or retry exhaustion.
          return;
        }
      }

      // Surface global errors and errors for requests outside the send outbox.
      if (messageType == 'S2C' &&
          (normalizedAction == 'RATE_LIMITED' ||
              normalizedAction == 'SERVICE_UNAVAILABLE')) {
        AppLoading.showError(
          normalizedAction == 'RATE_LIMITED'
              ? t.common.throttleWarning
              : t.common.errorServerDown,
        );
      }

      if (messageId.isNotEmpty) {
        // *_SERVER_ACK 是服务端对出站消息的回执：确认统一由下游
        // MessageService._receiveServerAck 走单一清除入口
        // RemoveFromRetryQueueRequestedEvent（停重发 + DB status→sent），
        // 此处不做本地簿记；分支存在只为避免回执落入下方回 ACK 的分支
        // （WEBRTC_SERVER_ACK 若中 startsWith('WEBRTC_') 会反向发 CLIENT_ACK）。
        if (messageType.endsWith('_SERVER_ACK')) {
          // no-op：见上方注释
        } else if (messageType.startsWith('WEBRTC_')) {
          _sendAckDirectSafe('WEBRTC', messageId);
        } else if (shouldAcknowledgeBusinessFrame(
          messageType,
          msg['msg_type'],
          normalizedAction: normalizedAction,
          messageId: isWalS2CMessageId(msg['msg_id']?.toString() ?? '')
              ? msg['msg_id'].toString()
              : messageId,
        )) {
          _sendAckSafe(messageType, messageId);
        }
        _handleMessageAck(action, messageId, reason: msg['reason']?.toString());
        _handleActionErrorFrame(normalizedAction, messageId, msg);
      }

      // 【优化】过滤 ACK 相关消息，避免转发到 MessageService；
      // message_revoke_ack / message_edit_ack 的本机状态转换在 MessageActions
      // 完成，须放行（策略与例外集见 ws_ack_forward_policy.dart）。
      if (isAckSwallowedByTransport(normalizedAction)) {
        return;
      }

      // 统一分发到事件总线（非阻塞，不等待处理完成）
      try {
        AppEventBus.fire(
          WebSocketMessageReceivedEvent(type: messageType, data: msg),
        );
      } catch (e) {
        iPrint('[WS] dispatch error: ${e.runtimeType}');
      }
    } catch (e) {
      iPrint('[WS] parse error: ${e.runtimeType}');
      _handleRawMessage(message);
    }
  }

  void _sendAckDirectSafe(String type, String messageId) {
    try {
      AckManager.to.sendAckDirect(type, messageId);
    } catch (e) {
      iPrint('[WS_ACK] $type ACK fail: ${e.runtimeType}');
    }
  }

  void _sendAckSafe(String type, String messageId) {
    try {
      AckManager.to.sendAck(type, messageId);
    } catch (e) {
      iPrint('[WS_ACK] fail: ${e.runtimeType}');
    }
  }

  /// 统一处理消息确认（包含ACK和撤回确认）
  void _handleMessageAck(String action, String messageId, {String? reason}) {
    if (!isWebWriterReady) return;
    final normalizedAction = action.toUpperCase();
    if (normalizedAction.endsWith('_ACK') &&
        normalizedAction != 'CLIENT_ACK' &&
        normalizedAction != 'MESSAGE_EDIT_ACK' &&
        normalizedAction != 'MESSAGE_REVOKE_ACK' &&
        messageId.isNotEmpty) {
      unawaited(_clearUnprotectedActionRetry(messageId));
    }

    // 【改进】处理CLIENT_ACK的确认消息，通知AckManager停止重试
    if (action == 'CLIENT_ACK_CONFIRM' && messageId.isNotEmpty) {
      try {
        AckManager.to.ackConfirmed(messageId);
        iPrint('✅ [WS] CLIENT_ACK确认收到: msgId=$messageId');
      } catch (e) {
        iPrint('⚠️ [WS] AckManager处理失败: ${e.runtimeType}');
      }
      // This confirms our receipt of an inbound frame, including rejection
      // notices. It cannot acknowledge or deliver an outgoing message.
    }

    // #4: CLIENT_ACK_ERROR 语义是「我方收据被服务端判无效」，不能当成功确认。
    // 用 ackRejected（停重试但不记成功 RTT）替代 ackConfirmed，避免把失败当已确认。
    if (action == 'CLIENT_ACK_ERROR' && messageId.isNotEmpty) {
      try {
        AckManager.to.ackRejected(messageId, reason: reason);
        iPrint(
          '⚠️ [WS] CLIENT_ACK_ERROR收到: msgId=$messageId（收据被拒 reason=$reason）',
        );
      } catch (e) {
        iPrint('⚠️ [WS] AckManager处理失败: ${e.runtimeType}');
      }
    }
  }

  /// 服务端对操作类请求（撤回/编辑）的拒绝帧闭环（J18.d 拒绝分支）。
  ///
  /// 帧形状（imboy/src/logic/msg_c2c_logic.erl / msg_c2g_logic.erl）：
  /// `id` = 客户端操作帧自身的 id（与 MessageRetry 队列 key 同源，即发送
  /// 撤回/编辑请求时 addToRetryQueue 的那个 Xid）；`payload.original_msg_id`
  /// = 原消息 id；`payload.error` = 服务端拒绝原因文案。
  ///
  /// 发送方本地在 `*_ack` 到达前不做乐观写库（气泡转已撤回/已编辑均在
  /// MessageActions 的 ack 分支落库），故失败闭环 = 停止重试（单一清除入口
  /// RemoveFromRetryQueueRequestedEvent）+ 用户可见提示；原消息行无需回滚。
  ///
  /// error 帧不是 `*_ACK`：ws_ack_forward_policy 不吞它，本帧仍照常转发
  /// MessageService（设备测试 J18.d 依赖该管道监听 message_edit_error）。
  void _handleActionErrorFrame(
    String normalizedAction,
    String messageId,
    Map<String, dynamic> msg,
  ) {
    final bool isRevokeError = normalizedAction == 'MESSAGE_REVOKE_ERROR';
    final bool isEditError = normalizedAction == 'MESSAGE_EDIT_ERROR';
    if (!isRevokeError && !isEditError) return;

    unawaited(
      _clearUnprotectedActionRetry(messageId, reason: 'ws_action_error'),
    );
    // 本地化失败类别词在前（设备测试 J18.d 以「编辑失败」文案轮询失败提示），
    // 服务端拒绝原因拼接在后直给用户（AppLoading.showBackendError 的透传语义）。
    final payload = msg['payload'];
    final backendReason = payload is Map
        ? payload['error']?.toString() ?? ''
        : '';
    final label = isRevokeError ? t.common.revokeFailed : t.common.editFailed;
    AppLoading.showBackendError(
      backendReason.isNotEmpty ? '$label: $backendReason' : label,
    );
    iPrint('> ws: $normalizedAction 已停止重试: msgId=$messageId');
  }

  /// 处理原始消息（当JSON解析失败时）
  Future<void> _clearUnprotectedActionRetry(
    String messageId, {
    String reason = 'ws_action_ack',
  }) async {
    final actor = UserRepoLocal.to;
    final uid = actor.currentUid;
    final generation = actor.sessionGeneration;
    bool current() =>
        isWebWriterReady &&
        uid.isNotEmpty &&
        actor.currentUid == uid &&
        actor.isCurrentSession(generation) &&
        !actor.isClearingSession;
    if (!current()) return;
    try {
      if (!await AttachmentUploadTaskRepo().allowUnprotectedActionAck(
            messageId,
            uid,
            isCurrent: current,
          ) ||
          !current()) {
        return;
      }
      AppEventBus.fire(
        RemoveFromRetryQueueRequestedEvent(
          messageId: messageId,
          messageType: 'UNKNOWN',
          reason: reason,
          ownerUid: uid,
          sessionGeneration: generation,
        ),
      );
    } on Object {
      iPrint('[WS] 操作回执无法验证，保留待处理: $messageId');
    }
  }

  void _handleRawMessage(dynamic rawMessage) {
    if (!isWebWriterReady) return;
    try {
      AppEventBus.fireData({
        'type': 'RAW_MESSAGE',
        'data': rawMessage,
        'timestamp': DateTimeHelper.millisecond(),
      });
    } catch (e) {
      iPrint('> ws: 原始消息处理失败: ${e.runtimeType}');
    }
  }

  void _cleanupResources() {
    _cancelStream(); // null _channel → _flushMessageQueue 循环 break → finally 自行重置 _isFlushing
    _cancelReconnectTimer();
    // 不在此重置 _isFlushing：若旧 flush 仍挂起，finally 会在其 await 恢复后自行置 false；
    // 在此提前重置会与新 flush 设置的 true 发生竞态，导致互斥锁失效。
  }

  /// 获取有效Token（含自动刷新）
  Future<String> _getValidToken() async {
    try {
      if (!UserRepoLocal.to.isLoggedIn) return '';
      String token = await UserRepoLocal.to.accessToken;
      if (!tokenExpired(token)) return token;
      return await _refreshAccessToken();
    } catch (e) {
      if (!isWebWriterReady) return '';
      // Native transport errors are handled by the connection retry path.
      // The refresh API itself handles an authoritative re-login response.
      if (!kIsWeb) rethrow;
      iPrint('> ws: token refresh failed: ${e.runtimeType}');
      await quitLoginAndNavigateToSignIn(source: 'websocket_relogin');
      return '';
    }
  }

  /// 刷新访问令牌
  Future<String> _refreshAccessToken() async {
    final newToken = await UserApi.to.refreshAccessTokenApi(
      await UserRepoLocal.to.refreshToken,
      checkNewToken: false,
    );
    return newToken;
  }

  /// 处理连接丢失
  void _onError(Object e, bool Function() ownsSubscription) {
    iPrint('_onError ${e.runtimeType}');
    if (_status == SocketStatus.disconnected) return;
    iPrint('> ws_onError: 连接丢失');
    _updateStatus(SocketStatus.disconnected);
    // A synchronous status listener may start a replacement session.
    if (!ownsSubscription()) return;
    // GAP-3：传输层错误同样使 lease preflight 缓存失效（fresh preflight
    // 门控对 _onClose 与 _onError 一视同仁）。
    _invalidateJournalC2cLease();
    _cancelStream();
    _scheduleReconnection();
  }

  void _onClose(
    WebSocketChannel channel,
    int sessionGeneration,
    bool Function() ownsSubscription,
  ) {
    if (_status == SocketStatus.disconnected) return;
    final closeCode = channel.closeCode ?? 0;
    final closeReason = kIsWeb ? '' : channel.closeReason ?? '';
    _handleConnectionClosed(
      closeCode,
      closeReason,
      sessionGeneration: sessionGeneration,
      ownsSubscription: ownsSubscription,
    );
  }

  /// GAP-3（M08）：统一的连接关闭处置。除按分类走重登/退避重连外，
  /// 任何连接丢失都必须失效 journal C2C lease preflight 缓存——重连后的
  /// 第一次 journal-direct 发送需要 fresh preflight（租约绑定在旧连接的
  /// 会话上，服务端心跳 revoked/重连都会使其作废）。
  void _handleConnectionClosed(
    int closeCode,
    String closeReason, {
    required int sessionGeneration,
    bool Function()? ownsSubscription,
  }) {
    iPrint('> ws_onClose: 连接丢失 $closeCode: $closeReason;');

    _updateStatus(SocketStatus.disconnected);
    if (ownsSubscription != null && !ownsSubscription()) return;
    _invalidateJournalC2cLease();

    switch (classifyCloseDisposition(closeCode)) {
      case WebSocketCloseDisposition.relogin:
        _cancelStream(); // 先清理资源，再执行登出跳转
        unawaited(
          quitLoginAndNavigateToSignIn(
            source: 'websocket_relogin',
            expectedGeneration: sessionGeneration,
          ),
        );
      case WebSocketCloseDisposition.backoffReconnect:
        _cancelStream();
        _scheduleReconnection();
    }
  }

  /// 调度重连任务
  void _scheduleReconnection() {
    if (!_shouldScheduleReconnect()) {
      AppLogger.warning(
        'WebSocket 停止重试（已尝试 ${_backoff.attempts}/${_backoff.maxRetries} 次）',
      );
      return;
    }

    if (_lifecycleState == AppLifecycleState.paused) {
      // App 在后台：不调度新的重连定时器，等 _onAppResumed 回前台时立即重试，
      // 避免长期离线时按最大退避间隔（最长2分钟）持续唤醒耗电。
      iPrint('> ws: App 处于后台，跳过本次重连调度');
      return;
    }

    final delay = _backoff.nextDelay();
    final nextAttempt = _backoff.attempts;

    AppLogger.info(
      'WebSocket 将在 ${delay.inSeconds} 秒后重连 (第 $nextAttempt/${_backoff.maxRetries} 次尝试)',
    );

    _cancelReconnectTimer();
    _reconnectTimer = Timer(delay, () {
      AppLogger.debug('WebSocket 重连定时器触发');
      openSocket(from: 'reconnectattempt_$nextAttempt');
    });
  }

  /// 判断是否需要调度重连
  bool _shouldScheduleReconnect() {
    return _shouldReconnect() &&
        _backoff.attempts < _backoff.maxRetries &&
        _status != SocketStatus.connected;
  }

  /// 网络连通性检查（使用网络监控服务，无 HTTP 开销）
  Future<bool> _checkNetworkConnectivity() async {
    try {
      // 使用网络监控服务检查网络状态（轻量，无 HTTP 请求）
      final hasNetwork = NetworkMonitorService.to.hasNetwork;

      if (!hasNetwork) {
        iPrint('> ws: 设备无网络连接');
        _updateStatus(SocketStatus.disconnected);
        _connecting = false;
        return false;
      }

      return true;
    } catch (e) {
      iPrint('> ws: 网络连通性检查异常: ${e.runtimeType}');
      return true;
    }
  }

  /// 手动关闭连接
  ///
  /// [permanent]=false（默认）：临时断开，保留 observer 和 EventBus 订阅，允许重连。
  /// [permanent]=true：永久销毁实例，单例置空，重连请求将创建新实例。
  Future<void> closeSocket({bool permanent = false}) async {
    iPrint('> ws: 手动关闭连接');
    _connectionGeneration++;
    _connecting = false;
    // GAP-3：主动关闭同样作废 lease preflight 缓存（租约绑定旧连接会话）。
    _invalidateJournalC2cLease();
    final pending = _connectCompleter;
    _connectCompleter = null;
    if (pending != null && !pending.isCompleted) pending.complete();
    _updateStatus(SocketStatus.disconnected);
    _cleanupResources();
    if (permanent) {
      _teardown();
      _instance = null;
    }
  }

  bool _isControlAck(String message) {
    if (message.startsWith('CLIENT_ACK,')) return true;
    try {
      final data = jsonDecode(message);
      return data is Map &&
          (data['action'] == 'message_revoke_ack' ||
              data['action'] == 'message_edit_ack');
    } on FormatException {
      return false;
    }
  }

  bool _isC2gBusiness(String message) {
    if (_isControlAck(message)) return false;
    try {
      final data = jsonDecode(message);
      return data is Map && data['type']?.toString().toUpperCase() == 'C2G';
    } on FormatException {
      return false;
    }
  }

  String? _wirePeerId(String message) {
    try {
      final data = jsonDecode(message);
      return data is Map ? data['to']?.toString() : null;
    } on FormatException {
      return null;
    }
  }

  Future<bool> _acceptOlmSender(OutboundMessage outbound) async {
    if (!outbound.requiresOlmIdentity) return true;
    try {
      await OlmSessionService.to.ensureOutboundIdentity();
      return true;
    } on Object catch (error) {
      iPrint('> ws: Olm sender identity unavailable: ${error.runtimeType}');
      return false;
    }
  }

  Future<_C2gSendResult> _guardedSend({
    required String message,
    required String? messageId,
    required String ownerUid,
    required bool Function() current,
    required bool requiresOlmIdentity,
    required void Function() send,
  }) async {
    bool identityAccepted() =>
        !requiresOlmIdentity ||
        OlmSessionService.to.hasAcceptedOutboundIdentity;
    if (!_isC2gBusiness(message) || messageId == null || messageId.isEmpty) {
      if (!current()) return _C2gSendResult.stale;
      if (!identityAccepted()) return _C2gSendResult.held;
      send();
      return _C2gSendResult.sent;
    }
    return C2gSendGate.run(ownerUid, messageId, () async {
      await beforeC2gGateCheckForTest?.call();
      final check = await C2gSendGate.check(
        ownerUid,
        messageId,
        _wirePeerId(message),
      );
      if (!current()) return _C2gSendResult.stale;
      if (!identityAccepted()) return _C2gSendResult.held;
      if (check == C2gSendCheck.held) return _C2gSendResult.held;
      if (check == C2gSendCheck.terminal) return _C2gSendResult.terminal;
      if (check == C2gSendCheck.identityMismatch) {
        return _C2gSendResult.conflict;
      }
      send();
      return _C2gSendResult.sent;
    });
  }

  /// 发送消息核心方法（优化版：简化确认机制）
  Future<bool> sendMessage(
    String message,
    String? messageId, {
    bool dispatchClaimed = false,
  }) async {
    if (!_preMessageCheck(message)) return false;
    final actor = UserRepoLocal.to;
    final ownerUid = actor.currentUid;
    final generation = actor.sessionGeneration;
    bool current() =>
        isWebWriterReady &&
        ownerUid.isNotEmpty &&
        actor.currentUid == ownerUid &&
        actor.isCurrentSession(generation) &&
        !actor.isClearingSession;
    final outbound = OutboundMessage.parse(message);
    final wireId = outbound.id;
    if (dispatchClaimed && wireId != null && wireId != messageId) {
      iPrint('> ws: 消息丢弃（dispatchClaimed 与 wireId 不符）: $messageId');
      return false;
    }
    final gateId = wireId ?? messageId;
    final hasGate =
        !outbound.isControlAck &&
        !outbound.isC2cReadReceipt &&
        gateId != null &&
        gateId.isNotEmpty;
    if (!dispatchClaimed && hasGate) {
      try {
        if (!await AttachmentUploadTaskRepo().claimOutboxDispatch(
          gateId,
          ownerUid,
          isCurrent: current,
        )) {
          iPrint('> ws: 消息丢弃（outbox claim 失败）: $gateId');
          return false;
        }
      } on Object catch (e) {
        iPrint('> ws: 消息丢弃（outbox claim 异常: ${e.runtimeType}）: $gateId');
        return false;
      }
    }
    if (!current()) {
      iPrint('> ws: 消息丢弃（会话代次失效/清理中）: $messageId');
      return false;
    }

    if (_status == SocketStatus.connected) {
      if (!await _acceptOlmSender(outbound) || !current()) return false;
      final selectedChannel = _channel;
      if (selectedChannel == null) return false;
      final token = _outboxAttemptToken();
      final uploads = AttachmentUploadTaskRepo();
      var began = false;
      var sinkInvoked = false;
      try {
        if (hasGate) {
          began = await uploads.beginOutboxSend(
            gateId,
            ownerUid,
            isCurrent: current,
            attemptToken: token,
          );
          if (!began) {
            iPrint('> ws: 消息丢弃（outbox begin 失败）: $gateId');
            return false;
          }
          await afterOutboxBeginForTest?.call();
        }
        if (!current() ||
            _status != SocketStatus.connected ||
            !identical(_channel, selectedChannel)) {
          iPrint(
            '> ws: 消息丢弃（发送前置失效 current=${current()} '
            'status=$_status channelMatch=${identical(_channel, selectedChannel)}）: $gateId',
          );
          if (began && current()) {
            await uploads.cancelUnsentOutboxAttempt(
              gateId!,
              ownerUid,
              token,
              isCurrent: current,
            );
          }
          return false;
        }
        final result = await _guardedSend(
          message: message,
          messageId: gateId,
          ownerUid: ownerUid,
          requiresOlmIdentity: outbound.requiresOlmIdentity,
          current: () =>
              current() &&
              _status == SocketStatus.connected &&
              identical(_channel, selectedChannel),
          send: () {
            final payload = _outboundPayload(outbound);
            final sink = selectedChannel.sink;
            requireWebWriter();
            sinkInvoked = true;
            sink.add(payload);
          },
        );
        if (result != _C2gSendResult.sent) {
          if (began && current()) {
            await uploads.cancelUnsentOutboxAttempt(
              gateId!,
              ownerUid,
              token,
              isCurrent: current,
            );
          }
          return false;
        }
        _logMessageSent(outbound, messageId);
        // 出站确认/重发由 MessageRetry 状态机负责（调用方 addToRetryQueue），
        // 此处不再做本地待确认簿记。
        return true;
      } catch (e) {
        if (began && !sinkInvoked && current()) {
          await uploads.cancelUnsentOutboxAttempt(
            gateId!,
            ownerUid,
            token,
            isCurrent: current,
          );
        }
        iPrint('> ws: 消息发送失败: ${e.runtimeType}');
        if (!outbound.isC2cReadReceipt) {
          await _handleSendFailure(message, messageId, ownerUid, generation);
        }
        return false;
      }
    }

    // 连接断开：仅未被重试状态机跟踪的消息入离线队列（B×D 去重，
    // 否则重连时离线队列重放 + MessageRetry 重投 = 同一消息双发）
    if (!outbound.isC2cReadReceipt && shouldEnqueueOffline(messageId)) {
      iPrint('> ws: 连接断开，消息入队');
      _enqueueMessage(message, ownerUid, generation);
    } else {
      iPrint('> ws: 连接断开，消息由重试状态机跟踪，跳过离线队列: $messageId');
    }

    // 尝试重新连接
    await openSocket(from: 'sendMessage');
    return false;
  }

  /// B×D 去重判定：已被 MessageRetry 状态机跟踪的消息不入离线队列
  ///（断连/失败后由状态机按退避重投）；离线队列只兜底无跟踪的报文
  ///（无 messageId 的 fire-and-forget、webrtc 信令等）。
  @visibleForTesting
  bool shouldEnqueueOffline(String? messageId) {
    if (messageId == null || messageId.isEmpty) return true;
    try {
      return MessageRetry.instance.getRetryInfo(messageId) == null;
    } on Object {
      return true; // 判定失败时保守入队，宁可重复（服务端幂等）不可丢
    }
  }

  /// Pre-authorize this native C2C peer while PostgreSQL is healthy.
  ///
  /// The lease is bound to the authenticated WebSocket session and peer. It is
  /// deliberately a direct control frame: it is not a user message, does not
  /// enter the retry/outbox queue, and its SERVER_ACK only confirms preparation.
  ///
  /// GAP-3（M08）：成功 preflight 按连接代次记忆（[_journalC2cLeaseFresh]）。
  /// 同一连接上的重复调用直接复用（不发重复控制帧）；任何重连/断连都会使
  /// 记忆失效，下一次调用重发 fresh preflight。服务端侧心跳即续租
  /// （heartbeat_reply 重签发，backend M07 十腿验证），客户端心跳帧不变。
  Future<bool> prepareJournalC2cLease(String peerId) async {
    final peer = peerId.trim();
    if (kIsWeb || peer.isEmpty || !isWebWriterReady) return false;
    if (_journalC2cLeaseFresh(peer)) return true;
    if (_status != SocketStatus.connected) {
      final pendingConnect = _connectCompleter;
      if (_connecting && pendingConnect != null) {
        await pendingConnect.future;
      } else {
        await openSocket(from: 'journal_c2c_lease');
      }
    }
    if (_status != SocketStatus.connected) return false;
    final request = jsonEncode({
      'id': Xid().toString(),
      'type': 'C2C',
      'action': 'journal_c2c_lease',
      'to': peer,
      'payload': {'peer_id': peer},
      'created_at': DateTimeHelper.millisecond(),
    });
    final sent = sendDirect(request);
    if (sent) {
      _leasePreparedGeneration = _connectionGeneration;
      _leasePreparedPeers.add(peer);
    }
    return sent;
  }

  /// 同步发送消息（用于 ACK 等需要立即发送的场景）
  /// 业务消息必须经过异步发送门，避免绕过持久拒绝状态。
  bool sendDirect(dynamic message) {
    if (!isWebWriterReady || !_isDirectControl(message)) return false;
    if (_status == SocketStatus.connected && _channel != null) {
      try {
        dynamic payload;
        if (message is String) {
          payload = _outboundPayload(OutboundMessage.parse(message));
        } else {
          // 二进制数据直接发送
          payload = message;
        }
        requireWebWriter();
        _channel!.sink.add(payload);
        return true;
      } catch (e) {
        iPrint('> ws: 直接发送消息失败: ${e.runtimeType}');
        return false;
      }
    }
    return false;
  }

  bool _isDirectControl(dynamic message) {
    if (message is String) {
      if (message == 'ping' || message == 'pong') return true;
      if (message.startsWith('CLIENT_ACK,')) {
        final fields = message.split(',');
        return fields.length == 4 &&
            {'C2C', 'C2G', 'C2S', 'S2C', 'WEBRTC'}.contains(fields[1]) &&
            fields[2].isNotEmpty &&
            fields[3].isNotEmpty;
      }
      try {
        final data = jsonDecode(message);
        if (data is! Map ||
            !{
              'message_revoke_ack',
              'message_edit_ack',
              'journal_c2c_lease',
              'device_ack',
            }.contains(data['action']) ||
            !{'C2C', 'C2G', 'C2S'}.contains(data['type']) ||
            data['id']?.toString().isEmpty != false) {
          return false;
        }
        final payload = data['payload'];
        if (data['action'] == 'journal_c2c_lease') {
          return data['type'] == 'C2C' &&
              data['to']?.toString().isNotEmpty == true &&
              payload is Map &&
              payload['peer_id']?.toString() == data['to']?.toString();
        }
        if (data['action'] == 'device_ack') {
          // M08A：DEVICE_ACK 直控白名单（最小扩展）。仅接受结构完整的
          // 游标认领帧；字段值不在此校验语义（服务端以认证上下文盖戳）。
          return data['type'] == 'C2C' &&
              payload is Map &&
              payload['env']?.toString().isNotEmpty == true &&
              payload['uid']?.toString().isNotEmpty == true &&
              payload['did']?.toString().isNotEmpty == true &&
              payload['partition_key']?.toString().isNotEmpty == true &&
              RegExp(r'^[0-9]+$')
                  .hasMatch(payload['applied_seq']?.toString() ?? '');
        }
        return payload is Map &&
            payload['original_msg_id']?.toString().isNotEmpty == true;
      } on FormatException {
        return false;
      }
    }
    if (message is! List<int>) return false;
    try {
      final decoded = ImboyFrame.decodeStreamSafe(Uint8List.fromList(message));
      if (decoded.hasError ||
          decoded.remaining.isNotEmpty ||
          decoded.frames.isEmpty) {
        return false;
      }
      return decoded.frames.every(
        (frame) => switch (frame.type) {
          FrameType.heartbeatPing ||
          FrameType.heartbeatPong => frame.payload.length == 2,
          FrameType.ack || FrameType.nack => frame.payload.length == 8,
          _ => false,
        },
      );
    } on Object {
      return false;
    }
  }

  /// 处理消息发送失败
  Future<void> _handleSendFailure(
    String message,
    String? messageId,
    String ownerUid,
    int generation,
  ) async {
    final session = UserRepoLocal.to;
    if (!isWebWriterReady ||
        session.currentUid != ownerUid ||
        !session.isCurrentSession(generation) ||
        session.isClearingSession) {
      return;
    }
    iPrint('> ws: 处理消息发送失败 (${messageId ?? 'unknown'})');

    // 仅未被重试状态机跟踪的消息入离线队列（B×D 去重，见 shouldEnqueueOffline）
    if (shouldEnqueueOffline(messageId)) {
      _enqueueMessage(message, ownerUid, generation);
    }

    // 如果是网络问题，尝试重新连接
    if (_status != SocketStatus.connected) {
      await openSocket(from: 'retryAfterFailure');
    }
  }

  /// 安全记录消息发送日志（不泄露敏感信息）。
  void _logMessageSent(OutboundMessage message, String? messageId) {
    final id = messageId ?? 'unknown';
    iPrint(
      '> ws: 消息已发送 ($id) [${message.typeDescription}] '
      '[${message.wire.length} bytes]',
    );
  }

  /// 消息发送前检查
  bool _preMessageCheck(String message) {
    if (!isWebWriterReady) return false;
    if (!UserRepoLocal.to.isLoggedIn || UserRepoLocal.to.isClearingSession) {
      iPrint('> ws: 消息丢弃（用户未登录）');
      return false;
    }
    if (message.isEmpty) {
      iPrint('> ws: 空消息被过滤');
      return false;
    }
    return true;
  }

  /// 消息入队处理
  /// 使用消息内容的 SHA-1 摘要作为队列 ID，避免 hashCode 碰撞
  void _enqueueMessage(String message, String ownerUid, int generation) {
    if (_messageQueue.messages.any(
      (m) =>
          m.data == message &&
          m.ownerUid == ownerUid &&
          m.sessionGeneration == generation,
    )) {
      return;
    }
    String msgId = '${message.length}_${message.hashCode}';
    try {
      final decoded = jsonDecode(message);
      if (decoded is Map && decoded.containsKey('id')) {
        msgId = decoded['id'].toString();
      }
    } catch (_) {}
    final accepted = _messageQueue.enqueue(
      msgId,
      message,
      priority: 0,
      ownerUid: ownerUid,
      sessionGeneration: generation,
    );
    if (accepted) {
      iPrint('> ws: 消息入队（当前队列长度：${_messageQueue.messages.length}）');
    } else {
      iPrint('> ws: 消息未入队（容量或去重限制）');
    }
  }

  void _cancelStream() {
    if (_wsSub != null) unawaited(_wsSub!.cancel());
    _wsSub = null;
    _channel?.sink.close();
    _channel = null;
    _v2HeartbeatTimer?.cancel();
    _v2HeartbeatTimer = null;
    _v1HeartbeatTimer?.cancel();
    _v1HeartbeatTimer = null;
    _v1PongTimer?.cancel();
    _v1PongTimer = null;
    _framing = FramingMode.none;
  }

  void _cancelReconnectTimer() {
    _reconnectTimer?.cancel();
    _reconnectTimer = null;
  }

  /// 获取WebSocket URL
  /// Get WebSocket URL
  String? getWebSocketUrl() {
    final url = Env.effectiveWsUrl;
    if (!kIsWeb || url == null || url.isEmpty) return url;
    try {
      return safeHttpUri(webHumanSocketUri(url));
    } on Object {
      return null;
    }
  }

  /// 获取消息队列大小
  /// Get message queue size
  int getMessageQueueSize() => _messageQueue.messages.length;

  /// 获取连接统计信息
  /// Get connection statistics
  Map<String, dynamic> getConnectionStats() {
    return {
      'status': _status.name,
      'message_queue_size': _messageQueue.messages.length,
      'connection_attempts': _backoff.attempts,
      'is_flushing': _isFlushing,
      'current_url': getWebSocketUrl(),
    };
  }
}
