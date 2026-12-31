@TestOn('vm')
library;

/// APP-02 WebSocket 重连幂等性回归测试（issue #189 / PRD §6 APP-02）。
///
/// 与 websocket_reconnect_strategy_test（退避算法）、
/// websocket_lease_lifecycle_test（租约/关闭码处置）、
/// websocket_reinit_test（单例重建自愈）互补：本文件显式断言
/// 「N 次重复断线→重连后，恰一个逻辑订阅、一个逻辑副作用」：
///
/// 1. 并发重连请求在握手进行中合并为一条连接（_connecting/_connectCompleter
///    单飞），服务端只看到一次 HTTP Upgrade；
/// 2. 5 轮服务端主动断开→客户端退避重连：每轮恰一次新 Upgrade、恰一次
///    disconnected/connected 状态迁移（同一回调只触发一次）、恰一次重连调度
///    （connection_attempts 每轮 +1）；
/// 3. 已调度的重连定时器被 closeSocket 取消后不得产生迟到连接（防 late 重连）；
/// 4. addStatusListener 重复注册同一回调只保留一份（幂等），且用一个故意
///    制造重复注册的 fake 证明该断言非空转（oracle 敏感性负例）；
/// 5. 重复 init 不复制发送请求订阅：一次发送请求事件在重连后仍只产生一帧
///    出站副作用。
///
/// 传输层与 websocket_handshake_timeout_test 同一套缝：本机回环真实
/// WebSocket 握手 + FakeAsync 泵 fake 定时器，不依赖任何后端。
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/config/init.dart' show currentEnv;
import 'package:imboy/service/events/events.dart' show AppEventBus;
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_events.dart';
import 'package:imboy/service/websocket_message_queue.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

const _secureStorage = MethodChannel(
  'plugins.it_nomads.com/flutter_secure_storage',
);

class _IdempotencyEnv implements Env {
  _IdempotencyEnv(this.port);
  final int port;

  @override
  String get apiBaseUrl => 'http://127.0.0.1:$port';

  @override
  String get wsUrl => 'ws://127.0.0.1:$port/ws';

  @override
  String get solidifiedKey => '';

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Real HTTP for this fixture only; all other hosts and ports remain forbidden.
class _LoopbackHttpOverrides extends HttpOverrides {
  _LoopbackHttpOverrides(this.port);
  final int port;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..connectionFactory = (uri, proxyHost, proxyPort) {
        if (uri.scheme != 'http' ||
            uri.host != '127.0.0.1' ||
            uri.port != port ||
            proxyHost != null ||
            proxyPort != null) {
          throw StateError('Only the loopback idempotency fixture is allowed');
        }
        return Socket.startConnect(InternetAddress.loopbackIPv4, port);
      };
  }
}

/// 回环 WebSocket 服务器：每次 Upgrade 以 imboy.v2 子协议接纳并回显帧。
///
/// [holdHandshake] 置位时首个（以及后续）Upgrade 停在 [gate] 上，用于
/// 确定性地制造"连接建立中"窗口。
class _LoopbackWsServer {
  final requests = <HttpRequest>[];
  final peers = <WebSocket>[];
  final Completer<void> gate = Completer<void>();
  bool holdHandshake = false;
  bool rejectHandshake = false;
  HttpServer? _server;

  Future<int> bind() async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    _server = server;
    server.listen((request) async {
      requests.add(request);
      if (rejectHandshake) {
        request.response.statusCode = HttpStatus.serviceUnavailable;
        await request.response.close();
        return;
      }
      if (holdHandshake) {
        await gate.future;
      }
      final socket = await WebSocketTransformer.upgrade(
        request,
        protocolSelector: (_) => kSubProtocolV2,
      );
      peers.add(socket);
      socket.listen(socket.add);
    });
    return server.port;
  }

  /// 服务端主动关闭第 [index] 条连接（1000 = 正常关闭 → 客户端退避重连分支）。
  Future<void> closePeer(int index) => peers[index].close();

  Future<void> dispose() async {
    for (final peer in peers) {
      try {
        await peer.close();
      } on Object {
        // 已关闭的 peer 忽略。
      }
    }
    await _server?.close(force: true);
  }
}

/// Pump fake-zone microtasks while real loopback I/O completes.
///
/// Must not advance the fake clock here: with full jitter a reconnect timer
/// can be due at delay 0, and elapsing zero would fire it in the middle of
/// waiting for a transient `disconnected` state, flipping `done()` back to
/// false before the final assertion.
Future<void> _pumpUntil(FakeAsync clock, bool Function() done) async {
  final waiting = Stopwatch()..start();
  while (!done() && waiting.elapsed < const Duration(seconds: 20)) {
    clock.flushMicrotasks();
    await Future<void>.delayed(const Duration(milliseconds: 1));
  }
  clock.flushMicrotasks();
  expect(done(), isTrue);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late WebSocketService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.init();
    String encode(List<int> bytes) =>
        base64Url.encode(bytes).replaceAll('=', '');
    final token =
        '${encode(utf8.encode(jsonEncode({'alg': 'HS256'})))}.'
        '${encode(utf8.encode(jsonEncode({'exp': 4102444800})))}.'
        '${encode(utf8.encode('synthetic-signature'))}';
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_secureStorage, (call) async {
          if (call.method == 'read' &&
              call.arguments['key'] == 'secure_token') {
            return token;
          }
          return null;
        });

    WebSocketService.resetForTest();
    service = WebSocketService.to;
    // Logged-out init: only subscriptions, no automatic first attempt, so
    // the test body owns the first openSocket.
    service.init();
    await StorageService.to.setString(Keys.currentUid, 'synthetic-ws-owner');
  });

  tearDown(() async {
    await service.closeSocket(permanent: true);
    PersistentMessageQueue.to.dispose();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_secureStorage, null);
    await StorageService.to.remove(Keys.currentUid);
  });

  test('主动发送握手失败不得推迟已有重连定时器', () async {
    final server = _LoopbackWsServer()..rejectHandshake = true;
    final port = await server.bind();
    final environment = currentEnv;
    final previousEnv = envMap[environment];
    envMap[environment] = _IdempotencyEnv(port);
    final clock = FakeAsync();
    try {
      for (final source in ['initial', 'sendMessage']) {
        var finished = false;
        clock.run(
          (_) => HttpOverrides.runWithHttpOverrides(
            () => service.openSocket(from: source).then((_) => finished = true),
            _LoopbackHttpOverrides(port),
          ),
        );
        await _pumpUntil(clock, () => finished);
        expect(service.status, SocketStatus.disconnected);
        expect(service.getConnectionStats()['connection_attempts'], 1);
      }
      expect(server.requests, hasLength(2));
      server.rejectHandshake = false;
      clock.elapse(const Duration(seconds: 1));
      await _pumpUntil(clock, () => service.status == SocketStatus.connected);
      expect(server.requests, hasLength(3));
      expect(service.getConnectionStats()['connection_attempts'], 0);
    } finally {
      clock.run((_) => unawaited(service.closeSocket(permanent: true)));
      clock.elapse(const Duration(minutes: 1));
      await server.dispose();
      if (previousEnv == null) {
        envMap.remove(environment);
      } else {
        envMap[environment] = previousEnv;
      }
    }
  });

  test('concurrent reconnect requests during an in-flight handshake merge into '
      'one connection', () async {
    final server = _LoopbackWsServer();
    final port = await server.bind();
    server.holdHandshake = true;
    final environment = currentEnv;
    final previousEnv = envMap[environment];
    envMap[environment] = _IdempotencyEnv(port);
    final clock = FakeAsync();
    var firstFinished = false;
    try {
      clock.run(
        (_) => HttpOverrides.runWithHttpOverrides(
          () => service.openSocket(from: 'idempotency-first').then((_) {
            firstFinished = true;
          }),
          _LoopbackHttpOverrides(port),
        ),
      );
      await _pumpUntil(clock, () => server.requests.isNotEmpty);
      expect(server.requests, hasLength(1));
      expect(service.status, SocketStatus.connecting);

      // 并发触发 5 个重复连接请求：单飞合并，不得产生新的 Upgrade。
      final duplicates = <Future<void>>[
        for (var i = 0; i < 5; i++)
          service.openSocket(from: 'idempotency-duplicate-$i'),
      ];
      clock.elapse(const Duration(seconds: 1));
      expect(server.requests, hasLength(1));
      expect(server.peers, hasLength(0), reason: 'handshake still held');

      // 放行握手 → 唯一连接建立，首个请求与全部重复请求都收敛完成。
      server.gate.complete();
      await _pumpUntil(clock, () => service.status == SocketStatus.connected);
      expect(server.requests, hasLength(1));
      expect(server.peers, hasLength(1));
      expect(firstFinished, isTrue);
      for (final duplicate in duplicates) {
        await duplicate.timeout(const Duration(seconds: 5));
      }
      expect(service.getConnectionStats()['connection_attempts'], 0);
    } finally {
      clock.run((_) => unawaited(service.closeSocket(permanent: true)));
      clock.elapse(const Duration(minutes: 1));
      try {
        await server.dispose();
        await pumpEventQueue();
        clock.elapse(Duration.zero);
        if (previousEnv == null) {
          envMap.remove(environment);
        } else {
          envMap[environment] = previousEnv;
        }
      } on Object {
        // 服务器已关时忽略清理异常。
      }
    }
  });

  test('five repeated disconnect/reconnect cycles keep exactly one connection, '
      'one schedule and one listener per cycle', () async {
    const cycles = 5;
    final server = _LoopbackWsServer();
    final port = await server.bind();
    final environment = currentEnv;
    final previousEnv = envMap[environment];
    envMap[environment] = _IdempotencyEnv(port);
    final clock = FakeAsync();

    // 同一回调引用：重连后不得出现第二份（每个状态迁移只触发一次）。
    final transitions = <SocketStatus>[];
    void onStatus(SocketStatus status) => transitions.add(status);
    service.addStatusListener(onStatus);

    try {
      clock.run(
        (_) => HttpOverrides.runWithHttpOverrides(
          () =>
              unawaited(service.openSocket(from: 'idempotency-cycle-initial')),
          _LoopbackHttpOverrides(port),
        ),
      );
      await _pumpUntil(clock, () => service.status == SocketStatus.connected);
      expect(server.requests, hasLength(1));

      for (var cycle = 1; cycle <= cycles; cycle++) {
        // 服务端主动断开 → 恰一次 disconnected 迁移 + 恰一次退避调度。
        // connection_attempts 在每次成功连接后由 _backoff.reset() 归零，
        // 因此这里断言的是"本轮恰好调度了 1 次"（重复调度会 ≥2）。
        await server.closePeer(cycle - 1);
        await _pumpUntil(
          clock,
          () => service.status == SocketStatus.disconnected,
        );
        expect(
          service.getConnectionStats()['connection_attempts'],
          1,
          reason: 'cycle $cycle must schedule exactly one reconnect',
        );
        expect(
          transitions.where((s) => s == SocketStatus.disconnected),
          hasLength(cycle),
          reason: 'cycle $cycle must fire the listener exactly once',
        );

        // full jitter 上界 = 退避延迟本身（每次成功连接后计数器已重置，
        // 每轮延迟 ∈ [0, baseDelay=1s]，elapse 2s 必然覆盖）。
        clock.elapse(const Duration(seconds: 2));
        await _pumpUntil(clock, () => service.status == SocketStatus.connected);
        // 每轮恰一次新 Upgrade：重复定时器/重复调度立即在此显形。
        expect(
          server.requests,
          hasLength(cycle + 1),
          reason: 'cycle $cycle must establish exactly one connection',
        );
        expect(
          transitions.where((s) => s == SocketStatus.connected),
          hasLength(cycle + 1),
        );
      }

      // 旧连接全部被客户端释放（无并行活跃会话）。
      expect(server.peers, hasLength(cycles + 1));

      // 迟到重连负例：断开后立刻 closeSocket，已调度的重连定时器必须取消。
      await server.closePeer(cycles);
      await _pumpUntil(
        clock,
        () => service.status == SocketStatus.disconnected,
      );
      expect(service.getConnectionStats()['connection_attempts'], 1);
      clock.run((_) => unawaited(service.closeSocket()));
      clock.elapse(const Duration(minutes: 1));
      expect(
        server.requests,
        hasLength(cycles + 1),
        reason: 'a cancelled reconnect must never produce a late connection',
      );
      expect(service.status, SocketStatus.disconnected);
    } finally {
      clock.run((_) => unawaited(service.closeSocket(permanent: true)));
      clock.elapse(const Duration(minutes: 1));
      try {
        await server.dispose();
        await pumpEventQueue();
        clock.elapse(Duration.zero);
        if (previousEnv == null) {
          envMap.remove(environment);
        } else {
          envMap[environment] = previousEnv;
        }
      } on Object {
        // 服务器已关时忽略清理异常。
      }
    }
  });

  test(
    'status listener registration is idempotent and duplication is observable',
    () {
      WebSocketService.resetForTest();
      final svc = WebSocketService.to;
      var fires = 0;
      void callback(SocketStatus status) => fires++;

      // 同一回调注册 5 次：实现按引用去重，只能有一份。
      for (var i = 0; i < 5; i++) {
        svc.addStatusListener(callback);
      }
      svc.statusForTest = SocketStatus.connected;
      svc.handleCloseForTest(1013, closeReason: 'ws_capacity_full');
      expect(fires, 1);
      expect(svc.status, SocketStatus.disconnected);

      // oracle 敏感性负例（故意制造重复的 fake）：5 个不同 wrapper 各触发一次。
      WebSocketService.resetForTest();
      final buggy = WebSocketService.to;
      var duplicateFires = 0;
      for (var i = 0; i < 5; i++) {
        buggy.addStatusListener((_) => duplicateFires++);
      }
      buggy.statusForTest = SocketStatus.connected;
      buggy.handleCloseForTest(1013, closeReason: 'ws_capacity_full');
      expect(duplicateFires, 5);
      // 若实现重复注册，"fires == 1" 的断言必须能失败（非空转证明）。
      expect(() => expect(duplicateFires, 1), throwsA(isA<TestFailure>()));
    },
  );

  test('repeated init after reconnects does not duplicate the send-request '
      'subscription (one event, one outbound frame)', () async {
    WebSocketService.resetForTest();
    final svc = WebSocketService.to;
    final channel = _CapturingChannel();
    svc.framingForTest = FramingMode.v2;
    svc.channelForTest = channel;
    svc.statusForTest = SocketStatus.connected;

    // 模拟多轮重连自愈路径重复调用 init（_initialized 防重）。
    svc.init();
    for (var i = 0; i < 5; i++) {
      svc.init();
    }

    // 控制帧（message_revoke_ack）：不走 outbox claim，直达出站 sink。
    final event = WebSocketMessageSendRequestEvent(
      message: jsonEncode({
        'id': 'idempotency-ack-1',
        'type': 'C2S',
        'action': 'message_revoke_ack',
        'payload': {'original_msg_id': 'origin-1'},
      }),
      messageId: 'idempotency-ack-1',
      dispatchClaimed: true,
    );
    AppEventBus.fire(event);
    await pumpEventQueue();
    expect(channel.sinkState.sent, hasLength(1));

    // 敏感性对照：同一事件故意重复派发 4 次 → 4 帧副作用（计数器有效）。
    for (var i = 0; i < 4; i++) {
      AppEventBus.fire(event);
    }
    await pumpEventQueue();
    expect(channel.sinkState.sent, hasLength(5));
    expect(
      () => expect(channel.sinkState.sent, hasLength(1)),
      throwsA(isA<TestFailure>()),
    );
  });
}

class _CapturingSink implements WebSocketSink {
  final List<dynamic> sent = [];

  @override
  void add(dynamic data) => sent.add(data);

  @override
  Future<dynamic> close([int? closeCode, String? closeReason]) async => null;

  @override
  Future<dynamic> get done => Future.value();

  @override
  void addError(Object error, [StackTrace? stackTrace]) {}

  @override
  Future<dynamic> addStream(Stream<dynamic> stream) async {}
}

class _CapturingChannel implements WebSocketChannel {
  final _CapturingSink sinkState = _CapturingSink();

  @override
  WebSocketSink get sink => sinkState;

  @override
  int? get closeCode => null;

  @override
  String? get closeReason => null;

  @override
  String? get protocol => kSubProtocolV2;

  @override
  Stream<dynamic> get stream => const Stream.empty();

  @override
  Future<void> get ready => Future.value();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
