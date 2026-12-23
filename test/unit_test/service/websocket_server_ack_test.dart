// Xid-id 出站消息确认回归测试
//
// 契约（方案 B）：
//   - 消息 id 为 Xid base32hex 字符串，二进制 0x03 ACK 帧（8 字节 uint64）
//     装不下它；出站消息确认一律走 JSON *_SERVER_ACK（v2 连接包 MSG_S2C 帧）。
//   - *_SERVER_ACK 由下游 MessageService._receiveServerAck 走单一清除入口
//     RemoveFromRetryQueueRequestedEvent（停重发 + DB status→sent）；
//     websocket 层不做本地簿记（机制A已删除）。
//   - WEBRTC_SERVER_ACK 是服务端回执，禁止落入 startsWith('WEBRTC_') 分支
//     反向再发 CLIENT_ACK。
//
// 对应后端：imboy/src/logic/webrtc_ws_logic.erl（WEBRTC_SERVER_ACK 回执）
//          imboy/src/api/websocket_handler.erl (msg_to_v2_frame_type 契约)
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart' as ffi;
import 'package:imboy/config/const.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/protocol/imboy_frame.dart';
import 'package:imboy/service/websocket.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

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
  final _CapturingSink capturingSink = _CapturingSink();

  @override
  WebSocketSink get sink => capturingSink;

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

/// 把 JSON map 包成服务端下发的 v2 MSG_S2C 帧（与后端
/// encode_delivery_frame_v2 / reply_frame 的确认类默认映射一致）
Uint8List _s2cFrame(Map<String, dynamic> msg) => ImboyFrame.encode(
  type: FrameType.msgS2C,
  flags: 0,
  payload: Uint8List.fromList(utf8.encode(jsonEncode(msg))),
);

void main() {
  const xid = 'd94ie58821h5446u8ctg'; // Xid base32hex，int.tryParse 必失败

  late WebSocketService svc;
  late _FakeChannel fake;

  setUp(() {
    WebSocketService.resetForTest();
    svc = WebSocketService.to;
    fake = _FakeChannel();
    svc.framingForTest = FramingMode.v2;
    svc.channelForTest = fake;
  });

  tearDown(() {
    svc.channelForTest = null;
    svc.framingForTest = FramingMode.none;
    WebSocketService.resetForTest();
  });

  group('Xid 出站消息经 JSON *_SERVER_ACK 确认（机制A已删除）', () {
    test('CLIENT_ACK_CONFIRM only confirms the inbound receipt', () async {
      final removed = <RemoveFromRetryQueueRequestedEvent>[];
      final subscription = AppEventBus.on<RemoveFromRetryQueueRequestedEvent>()
          .listen(removed.add);
      final ack = AckManager.to;
      addTearDown(subscription.cancel);
      addTearDown(() => ack.ackConfirmed(xid));
      ack.sendAck('S2C', xid, overrideDeviceId: 'ack-receipt-regression');
      expect(ack.pendingAckList, contains(xid));
      final barrier = AppEventBus.on<WebSocketMessageReceivedEvent>()
          .firstWhere((event) => event.type == 'C2C_SERVER_ACK');

      svc.handleV2BinaryForTest(
        _s2cFrame({
          'id': xid,
          'type': 'CLIENT_ACK_CONFIRM',
          'action': 'CLIENT_ACK_CONFIRM',
        }),
      );
      svc.handleV2BinaryForTest(
        _s2cFrame({'id': 'outgoing-ack-control', 'type': 'C2C_SERVER_ACK'}),
      );

      final genuineAck = await barrier.timeout(const Duration(seconds: 1));
      expect(genuineAck.data['id'], 'outgoing-ack-control');
      expect(ack.pendingAckList, isNot(contains(xid)));
      expect(
        removed,
        isEmpty,
        reason: 'An inbound receipt must not clear retries or crypto outbox',
      );
    });

    test('C2C/C2G 内容与 action 不得在 WebSocket 层提前 ACK', () async {
      for (final msg in [
        {
          'id': '101',
          'type': 'C2C',
          'msg_type': 'text',
          'payload': {'text': 'ciphertext-placeholder'},
        },
        {
          'id': '102',
          'type': 'C2G',
          'msg_type': 'text',
          'action': 'message_edit',
          'payload': {'content': 'ciphertext-placeholder'},
        },
      ]) {
        svc.handleV2BinaryForTest(_s2cFrame(msg));
      }

      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(fake.capturingSink.sent, isEmpty);
    });

    test(
      'temporary send failure keeps the retry pending until the real ACK',
      () async {
        SharedPreferences.setMockInitialValues({Keys.currentUid: '101'});
        await StorageService.init();
        final retry = MessageRetry.instance;
        retry.clearRetryQueue();
        addTearDown(retry.clearRetryQueue);
        retry.addToRetryQueue(xid, 'C2C');
        expect(retry.getRetryInfo(xid), isNotNull);

        final received = <WebSocketMessageReceivedEvent>[];
        final sub = AppEventBus.on<WebSocketMessageReceivedEvent>().listen(
          received.add,
        );
        addTearDown(sub.cancel);
        final confirmed = AppEventBus.on<WebSocketMessageReceivedEvent>()
            .firstWhere((event) => event.type == 'C2C_SERVER_ACK');

        svc.handleV2BinaryForTest(
          _s2cFrame({
            'id': xid,
            'type': 'S2C',
            'action': 'service_unavailable',
          }),
        );
        expect(retry.getRetryInfo(xid), isNotNull);

        svc.handleV2BinaryForTest(
          _s2cFrame({'id': xid, 'type': 'C2C_SERVER_ACK'}),
        );
        await confirmed.timeout(const Duration(seconds: 1));
        expect(received.map((event) => event.type), ['C2C_SERVER_ACK']);
        expect(fake.capturingSink.sent, isEmpty);
      },
    );

    test('C2C_SERVER_ACK 转发下游且不触发反向 ACK', () async {
      final forwarded = AppEventBus.on<WebSocketMessageReceivedEvent>().first;

      svc.handleV2BinaryForTest(
        _s2cFrame({
          'id': xid,
          'type': 'C2C_SERVER_ACK',
          'in_reply_to': xid,
          'server_ts': 1751850000000,
        }),
      );

      // 下游：SERVER_ACK 转发给 MessageService（_receiveServerAck 走
      // 单一清除入口 RemoveFromRetryQueueRequestedEvent + DB status→sent）
      final fwd = await forwarded.timeout(const Duration(seconds: 1));
      expect(fwd.type, 'C2C_SERVER_ACK');
      expect(fwd.data['id'], xid);

      // 回执不得触发出站 ACK
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(fake.capturingSink.sent, isEmpty);
    });

    test('WEBRTC_SERVER_ACK 不反向发送 CLIENT_ACK', () async {
      svc.handleV2BinaryForTest(
        _s2cFrame({
          'id': xid,
          'type': 'WEBRTC_SERVER_ACK',
          'in_reply_to': xid,
          'server_ts': 1751850000000,
        }),
      );

      // 回执不得再触发 AckManager 出站（无论二进制 0x03 还是文本 CLIENT_ACK）
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(fake.capturingSink.sent, isEmpty);
    });

    test('普通 action ACK 保留移除行为，附件同 ID 不被移除', () async {
      SharedPreferences.setMockInitialValues({Keys.currentUid: '101'});
      await StorageService.init();
      ffi.sqfliteFfiInit();
      final db = await ffi.databaseFactoryFfi.openDatabase(
        ffi.inMemoryDatabasePath,
      );
      await db.execute(
        'CREATE TABLE attachment_upload_task (id TEXT, user_id TEXT, anchor_msg_id TEXT)',
      );
      await db.insert('attachment_upload_task', {
        'id': 'upload',
        'user_id': '101',
        'anchor_msg_id': 'protected',
      });
      SqliteService.setDbForTest(db);
      final removed = <RemoveFromRetryQueueRequestedEvent>[];
      final subscription = AppEventBus.on<RemoveFromRetryQueueRequestedEvent>()
          .listen(removed.add);
      // Event-driven wait instead of a fixed 100ms sleep: the async SQLite
      // transaction in allowUnprotectedActionAck may exceed 100ms on slow
      // macOS CI runners, producing a false empty `removed`. Waiting for the
      // unprotected event keeps the oracle strict (a protected removal would
      // still appear in `removed`, and a missing event times out).
      final unprotectedRemoval =
          AppEventBus.on<RemoveFromRetryQueueRequestedEvent>()
              .firstWhere((event) => event.messageId == 'unprotected')
              .timeout(const Duration(seconds: 5));
      svc.handleV2BinaryForTest(
        _s2cFrame({
          'id': 'protected',
          'type': 'S2C',
          'action': 'C2C_REVOKE_ACK',
        }),
      );
      svc.handleV2BinaryForTest(
        _s2cFrame({
          'id': 'unprotected',
          'type': 'S2C',
          'action': 'message_read_ack',
        }),
      );
      await unprotectedRemoval;
      // Let any stray protected removal (should not happen) arrive before
      // asserting exact contents.
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(removed.map((event) => event.messageId), ['unprotected']);
      await subscription.cancel();
      SqliteService.setDbForTest(null);
      await db.close();
    });

    test('message_revoke_ack 转发业务层前不清除重试记录', () async {
      // 后端 c2c_revoke_ack 回给发起方的真实帧形：type=C2C + action。
      // 本机状态转换在 MessageActions._processRevokeAck 完成，传输层不得截断
      // （J18.c 真机复现：截断后服务端已确认而发送方气泡永不更新）。
      final removed = <RemoveFromRetryQueueRequestedEvent>[];
      final subscription = AppEventBus.on<RemoveFromRetryQueueRequestedEvent>()
          .listen(removed.add);
      addTearDown(subscription.cancel);
      final forwardedEvent =
          AppEventBus.on<WebSocketMessageReceivedEvent>().first;

      svc.handleV2BinaryForTest(
        _s2cFrame({
          'id': xid,
          'type': 'C2C',
          'action': 'message_revoke_ack',
          'payload': {'original_msg_id': 'd94ie58821h5446u8cu0'},
        }),
      );

      final event = await forwardedEvent.timeout(const Duration(seconds: 1));
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(removed, isEmpty);
      expect(event.type, 'C2C');
      expect(event.data['action'], 'message_revoke_ack');
    });

    test('message_edit_ack 转发业务层前不清除重试记录', () async {
      final removed = <RemoveFromRetryQueueRequestedEvent>[];
      final subscription = AppEventBus.on<RemoveFromRetryQueueRequestedEvent>()
          .listen(removed.add);
      addTearDown(subscription.cancel);
      final forwarded = AppEventBus.on<WebSocketMessageReceivedEvent>().first;

      svc.handleV2BinaryForTest(
        _s2cFrame({'id': xid, 'type': 'C2C', 'action': 'message_edit_ack'}),
      );

      expect(
        (await forwarded.timeout(const Duration(seconds: 1))).data['id'],
        xid,
      );
      await Future<void>.delayed(const Duration(milliseconds: 20));
      expect(removed, isEmpty);
    });

    test('入站 0x03 二进制 ACK 帧仅日志忽略（服务端从不下发）', () {
      // 0x03 载荷是 uint64，装不下 Xid；契约上确认一律走 JSON *_SERVER_ACK
      expect(
        () => svc.handleV2BinaryForTest(ImboyFrame.ack(9876543210)),
        returnsNormally,
      );
    });
  });
}
