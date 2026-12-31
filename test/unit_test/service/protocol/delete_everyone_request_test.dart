import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/protocol/delete_everyone_request.dart';
import 'package:imboy/service/protocol/imboy_frame.dart';
import 'package:imboy/service/websocket.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class _Channel implements WebSocketChannel {
  @override
  final _Sink sink = _Sink();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Sink implements WebSocketSink {
  final writes = <Uint8List>[];

  @override
  void add(dynamic data) => writes.add(data as Uint8List);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Map<String, dynamic> _accepted(Map<String, dynamic> request) => {
  'id': request['id'],
  'type': 'S2C',
  'from': '',
  'to': request['to'],
  'action': request['action'],
  'payload': <String, dynamic>{},
  'status': 'accepted',
  'target_msg_id': 'original',
  'journal_event_id': 's2cdel:${'A' * 64}',
  'partition_key': request['action'] == 'C2C_DEL_EVERYONE'
      ? 's2cdel:c2c:42:101'
      : 's2cdel:c2g:42',
  's2c_seq': 1,
};

void main() {
  late WebSocketService service;
  late _Channel channel;
  late bool current;

  setUp(() {
    current = true;
    WebSocketService.resetForTest();
    channel = _Channel();
    service = WebSocketService.to
      ..channelForTest = channel
      ..framingForTest = FramingMode.v2
      ..statusForTest = SocketStatus.connected;
  });

  tearDown(() {
    service.channelForTest = null;
    WebSocketService.resetForTest();
  });

  Future<bool> send({String type = 'C2C', Duration? timeout}) =>
      DeleteEveryoneRequest.sendUsing(
        type: type,
        peerId: '42',
        messageId: 'original',
        uid: '101',
        isCurrent: () => current,
        write: (wire, id, active) async {
          if (!active() || service.status != SocketStatus.connected) {
            return false;
          }
          channel.sink.add(service.encodeV2BusinessFrameForTest(wire));
          return true;
        },
        timeout: timeout ?? const Duration(seconds: 2),
      );

  Map<String, dynamic> sent() {
    final frame = ImboyFrame.tryDecode(channel.sink.writes.single)!.frame;
    expect(frame.type, FrameType.msgC2S);
    return jsonDecode(utf8.decode(frame.payload)) as Map<String, dynamic>;
  }

  void reply(Map<String, dynamic> data) {
    service.handleV2BinaryForTest(
      ImboyFrame.encode(
        type: FrameType.msgS2C,
        flags: 0,
        payload: Uint8List.fromList(utf8.encode(jsonEncode(data))),
      ),
    );
  }

  for (final type in ['C2C', 'C2G']) {
    test('$type uses one C2S frame and correlates the S2C receipt', () async {
      final result = send(type: type);
      final request = sent();
      expect(request['type'], 'S2C');
      expect(service.sendDirect(jsonEncode(request)), isFalse);
      expect(request['id'], isNot('original'));
      expect(request['from'].toString(), '101');
      expect(request['to'].toString(), '42');
      expect(request['action'], '${type}_DEL_EVERYONE');
      expect(request['payload'], {'old_msg_id': 'original'});
      final receipt = _accepted(request);
      reply({...receipt, 'id': 'unrelated', 'status': 'rejected'});
      expect(
        DeleteEveryoneRequest.handleReceipt({
          'type': 'S2C',
          'id': receipt['journal_event_id'],
          'action': request['action'],
          'from': '101',
          'to': '101',
          'payload': {'old_msg_id': 'original'},
        }),
        isFalse,
      );
      reply(receipt);
      expect(await result, isTrue);
      expect(service.sendDirect(jsonEncode(request)), isFalse);
      expect(channel.sink.writes, hasLength(1));
    });
  }

  for (final change in <String, dynamic>{
    'status': 'rejected',
    'target_msg_id': 'other',
    'to': 43,
    's2c_seq': 0,
    'partition_key': 's2cdel:c2c:42:102',
    'journal_event_id': 'invalid',
    'action': 'C2G_DEL_EVERYONE',
  }.entries) {
    test('rejects invalid ${change.key} without retry', () async {
      final result = send();
      reply({..._accepted(sent()), change.key: change.value});
      expect(await result, isFalse);
      expect(channel.sink.writes, hasLength(1));
    });
  }

  test(
    'stale owner and disconnected writer cannot initiate deletion',
    () async {
      current = false;
      expect(await send(), isFalse);
      current = true;
      service.statusForTest = SocketStatus.disconnected;
      expect(await send(), isFalse);
      expect(channel.sink.writes, isEmpty);
    },
  );

  test('owner change after write invalidates the reply', () async {
    final result = send();
    current = false;
    reply(_accepted(sent()));
    expect(await result, isFalse);
  });

  test('timeout and late acceptance never replay the request', () async {
    final result = send(timeout: Duration.zero);
    final request = sent();
    expect(await result, isFalse);
    reply(_accepted(request));
    expect(service.sendDirect(jsonEncode(request)), isFalse);
    expect(channel.sink.writes, hasLength(1));
  });

  test('a pending write loses permission after timeout', () async {
    final gate = Completer<bool>();
    late bool Function() active;
    final sent = DeleteEveryoneRequest.sendUsing(
      type: 'C2C',
      peerId: '42',
      uid: '101',
      messageId: 'original',
      isCurrent: () => true,
      write: (wire, id, valid) {
        active = valid;
        return gate.future;
      },
      timeout: Duration.zero,
    );
    expect(active(), isTrue);
    expect(await sent, isFalse);
    expect(active(), isFalse);
    gate.complete(false);
  });
}
