import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/api/msg_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ResultAdapter implements HttpClientAdapter {
  _ResultAdapter(this.peer);
  final String peer;
  int calls = 0;
  int unknownCount = 0;
  RequestOptions? request;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    request = options;
    final state = ++calls <= unknownCount ? 'unknown' : 'committed';
    return ResponseBody.fromString(
      '{"code":0,"msg":"success","payload":{"message_id":"m-1",'
      '"chat_type":"${options.queryParameters["chat_type"]}","peer_id":$peer,"state":"$state",'
      '"conv_seq":17,"other":9007199254740993}}',
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (_) async => null,
        );
  });

  tearDown(() {
    HttpClient.adapterForTest = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          null,
        );
  });

  test('image ACK waits for the exact projection without resending', () async {
    final adapter = _ResultAdapter('202')..unknownCount = 1;
    HttpClient.adapterForTest = adapter;
    expect(
      await MsgApi().confirmServerAck(
        chatType: 'c2c',
        msgType: 'image',
        peerId: '202',
        messageId: 'm-1',
        current: () => true,
      ),
      isTrue,
    );
    expect(adapter.calls, 2);
  });

  test('file ACK waits for the exact projection without resending', () async {
    final adapter = _ResultAdapter('202')..unknownCount = 1;
    HttpClient.adapterForTest = adapter;
    expect(
      await MsgApi().confirmServerAck(
        chatType: 'c2c',
        msgType: 'file',
        peerId: '202',
        messageId: 'm-1',
        current: () => true,
      ),
      isTrue,
    );
    expect(adapter.calls, 2);
  });

  test('non-attachment and group ACKs keep a single lookup', () async {
    for (final (chat, type) in [
      ('c2c', 'text'),
      ('c2g', 'image'),
      ('c2c', null),
    ]) {
      final adapter = _ResultAdapter('202')..unknownCount = 1;
      HttpClient.adapterForTest = adapter;
      expect(
        await MsgApi().confirmServerAck(
          chatType: chat,
          msgType: type,
          peerId: '202',
          messageId: 'm-1',
          current: () => true,
        ),
        isFalse,
      );
      expect(adapter.calls, 1);
    }
  });

  test('file ACK handles late projection and bounds unknown lookups', () async {
    for (final count in [4, 5]) {
      final adapter = _ResultAdapter('202')..unknownCount = count;
      HttpClient.adapterForTest = adapter;
      final confirmed = await MsgApi().confirmServerAck(
        chatType: 'c2c',
        msgType: 'file',
        peerId: '202',
        messageId: 'm-1',
        current: () => true,
      );
      expect(confirmed, count == 4);
      expect(adapter.calls, 5);
      expect(adapter.request!.method, 'GET');
    }
  });

  test('file ACK stops on peer mismatch or stale session', () async {
    final adapter = _ResultAdapter('203')..unknownCount = 3;
    HttpClient.adapterForTest = adapter;
    for (final active in [true, false]) {
      expect(
        await MsgApi().confirmServerAck(
          chatType: 'c2c',
          msgType: 'file',
          peerId: '202',
          messageId: 'm-1',
          current: () => active,
        ),
        isFalse,
      );
    }
    expect(adapter.calls, 1);
  });

  test('raw result binds exact peer and rejects adjacent identity', () async {
    final adapter = _ResultAdapter('9007199254740993');
    HttpClient.adapterForTest = adapter;
    final api = MsgApi();
    expect(
      await api.isCommitted(
        chatType: 'c2c',
        peerId: '9007199254740993',
        messageId: 'm-1',
      ),
      isTrue,
    );
    expect(adapter.request!.queryParameters['peer_id'], '9007199254740993');
    expect(
      await api.isCommitted(
        chatType: 'c2c',
        peerId: '9007199254740992',
        messageId: 'm-1',
      ),
      isFalse,
    );
  });

  test(
    'only peer_id is rewritten; sequence and other values keep JSON types',
    () {
      final payload =
          jsonDecode(
                rewriteChannelIds(
                  '{"payload":{"peer_id":9007199254740993,"conv_seq":17,"other":23}}',
                  ChannelResponseShape.messageResult,
                ),
              )['payload']
              as Map;
      expect(payload['peer_id'], '9007199254740993');
      expect(payload['conv_seq'], 17);
      expect(payload['other'], 23);
    },
  );
}
