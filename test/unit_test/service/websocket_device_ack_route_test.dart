import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_events.dart';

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

class _FakeChannel implements WebSocketChannel {
  final _CapturingSink _sink = _CapturingSink();

  @override
  WebSocketSink get sink => _sink;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// M08A（C-04 冻结 §6/§10.5）：下行 DEVICE_ACK 确认/拒绝帧必须在
/// _dispatchBusinessMessage 先行拦截——进注册的处理器、绝不进通用
/// ACK/SERVER_ACK 追踪、绝不进事件总线；休眠（无处理器）→ 仅丢弃。
void main() {
  late WebSocketService ws;
  late _FakeChannel channel;

  setUp(() {
    WebSocketService.resetForTest();
    ws = WebSocketService.to;
    channel = _FakeChannel();
    ws.channelForTest = channel;
    ws.statusForTest = SocketStatus.connected;
  });

  tearDown(() {
    ws.onDeviceAckFrame = null;
    WebSocketService.resetForTest();
  });

  test(
    'device_ack_confirm is routed to the handler, never to the bus',
    () async {
      final routed = <Map<String, dynamic>>[];
      final busEvents = <WebSocketMessageReceivedEvent>[];
      final sub = AppEventBus.on<WebSocketMessageReceivedEvent>().listen(
        busEvents.add,
      );
      addTearDown(sub.cancel);
      ws.onDeviceAckFrame = routed.add;

      ws.handleInboundForTest(
        jsonEncode({
          'action': 'device_ack_confirm',
          'partition_key': 'c2c:100:200',
          'acked_seq': '30',
          'correlation': 'evt-30',
        }),
      );
      await Future<void>.delayed(Duration.zero);

      expect(routed, hasLength(1));
      expect(routed.single['action'], 'device_ack_confirm');
      expect(routed.single['acked_seq'], '30');
      expect(
        busEvents.where((e) => e.data['action'] == 'device_ack_confirm'),
        isEmpty,
      );
    },
  );

  test('device_ack frame carrying id/type never enters ACK tracking '
      '(no CLIENT_ACK emitted, no bus fanout)', () async {
    final routed = <Map<String, dynamic>>[];
    final busEvents = <WebSocketMessageReceivedEvent>[];
    final sub = AppEventBus.on<WebSocketMessageReceivedEvent>().listen(
      busEvents.add,
    );
    addTearDown(sub.cancel);
    ws.onDeviceAckFrame = routed.add;

    ws.handleInboundForTest(
      jsonEncode({
        'id': 'srv-1',
        'type': 'S2C',
        'action': 'device_ack_confirm',
        'partition_key': 'c2c:100:200',
        'acked_seq': '30',
        'correlation': 'evt-30',
      }),
    );
    await Future<void>.delayed(Duration.zero);

    // Handler got it…
    expect(routed, hasLength(1));
    // …but the transport neither answered with a receipt…
    expect(channel._sink.sent, isEmpty);
    // …nor forwarded it downstream.
    expect(
      busEvents.where((e) => e.data['action'] == 'device_ack_confirm'),
      isEmpty,
    );
  });

  test(
    'device_ack_rejected (frozen reason shape) routes to the handler',
    () async {
      final routed = <Map<String, dynamic>>[];
      ws.onDeviceAckFrame = routed.add;
      ws.handleInboundForTest(
        jsonEncode({
          'action': 'device_ack_rejected',
          'partition_key': 'c2c:100:200',
          'reason': 'ACK_REJECTED_TRANSIENT',
          'correlation': 'evt-30',
        }),
      );
      await Future<void>.delayed(Duration.zero);
      expect(routed, hasLength(1));
      expect(routed.single['reason'], 'ACK_REJECTED_TRANSIENT');
    },
  );

  test(
    'dormant (no handler): device_ack frames are dropped, not forwarded',
    () async {
      final busEvents = <WebSocketMessageReceivedEvent>[];
      final sub = AppEventBus.on<WebSocketMessageReceivedEvent>().listen(
        busEvents.add,
      );
      addTearDown(sub.cancel);
      expect(ws.onDeviceAckFrame, isNull);

      ws.handleInboundForTest(
        jsonEncode({
          'action': 'device_ack_confirm',
          'partition_key': 'c2c:100:200',
          'acked_seq': '30',
          'correlation': 'evt-30',
        }),
      );
      await Future<void>.delayed(Duration.zero);
      expect(
        busEvents.where((e) => e.data['action'] == 'device_ack_confirm'),
        isEmpty,
      );
    },
  );

  test(
    'non-device frames still forward to the bus (no over-swallow)',
    () async {
      final busEvents = <WebSocketMessageReceivedEvent>[];
      final sub = AppEventBus.on<WebSocketMessageReceivedEvent>().listen(
        busEvents.add,
      );
      addTearDown(sub.cancel);
      ws.onDeviceAckFrame = (_) =>
          fail('device-ack handler must not be called');

      ws.handleInboundForTest(
        jsonEncode({
          'id': 'm1',
          'type': 'C2C',
          'action': 'chat',
          'from': '100',
          'to': '200',
          'payload': {'msg_type': 'text'},
        }),
      );
      await Future<void>.delayed(Duration.zero);
      expect(
        busEvents.where((e) => e.type == 'C2C'),
        isNotEmpty,
        reason: '拦截分支不得吞掉普通业务帧',
      );
    },
  );

  test('sendDirect accepts well-formed device_ack control frames', () {
    final ok = ws.sendDirect(
      jsonEncode({
        'id': 'xid-1',
        'type': 'C2C',
        'action': 'device_ack',
        'payload': {
          'env': 'dev',
          'uid': '100',
          'did': 'device-A',
          'partition_key': 'c2c:100:200',
          'applied_seq': '30',
          'last_event_id': 'evt-30',
          'protocol_version': 1,
        },
      }),
    );
    expect(ok, isTrue);
    expect(channel._sink.sent, hasLength(1));
  });

  test('sendDirect rejects malformed device_ack frames', () {
    bool send(Map<String, dynamic> payload) => ws.sendDirect(
      jsonEncode({
        'id': 'xid-1',
        'type': 'C2C',
        'action': 'device_ack',
        'payload': payload,
      }),
    );
    expect(
      send({
        'env': 'dev',
        'uid': '100',
        'did': 'device-A',
        'partition_key': 'c2c:100:200',
        'applied_seq': '30x', // 非十进制数字串
      }),
      isFalse,
    );
    expect(
      send({
        'env': '',
        'uid': '100',
        'did': 'device-A',
        'partition_key': 'c2c:100:200',
        'applied_seq': '30',
      }),
      isFalse,
    );
    expect(channel._sink.sent, isEmpty);
  });
}
