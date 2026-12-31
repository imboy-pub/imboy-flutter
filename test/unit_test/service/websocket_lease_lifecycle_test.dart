import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';

const _channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

class _CapturingSink implements WebSocketSink {
  final List<dynamic> sent = [];

  @override
  void add(dynamic data) {
    sent.add(data);
  }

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

/// M08 GAP-3: lease lifecycle integration.
///
/// - Close-code disposition: 4001 (session_revoked — incl. the journal
///   session heartbeat-revoked path, backend M07 ten-leg verified) joins the
///   4000/4006 relogin family; 1013 (PG-down restricted / capacity full)
///   keeps the existing exponential-backoff reconnect, per the server
///   contract.
/// - Any connection loss invalidates the journal C2C lease preflight memo;
///   a reconnect (new connection generation) forces a fresh preflight while
///   the same connection reuses the memo without resending the control
///   frame.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{
      Keys.currentUid: '100',
    });
    await StorageService.init();
    final secure = <String, String?>{};
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, (call) async {
          final key = (call.arguments as Map)['key'] as String?;
          if (call.method == 'read') return secure[key];
          if (call.method == 'write') {
            secure[key!] = call.arguments['value'] as String?;
          }
          return null;
        });
    WebSocketService.resetForTest();
    SqliteService.setDbForTest(null);
  });

  tearDown(() {
    WebSocketService.to.dispose();
    WebSocketService.resetForTest();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_channel, null);
  });

  group('close-code disposition (server contract)', () {
    test('auth-fatal codes go to the relogin flow', () {
      expect(
        WebSocketService.classifyCloseDisposition(4000),
        WebSocketCloseDisposition.relogin,
      );
      expect(
        WebSocketService.classifyCloseDisposition(4006),
        WebSocketCloseDisposition.relogin,
      );
      // 4001 = session_revoked: websocket_init/websocket_handle session gate
      // and the journal session heartbeat revoked path all close with it.
      expect(
        WebSocketService.classifyCloseDisposition(4001),
        WebSocketCloseDisposition.relogin,
      );
    });

    test('1013 and transient codes keep the backoff reconnect path', () {
      for (final code in [1013, 1000, 1008, 4002, 4003, 0]) {
        expect(
          WebSocketService.classifyCloseDisposition(code),
          WebSocketCloseDisposition.backoffReconnect,
          reason: 'close code $code must not log the user out',
        );
      }
    });

    test(
      '1013 close invalidates the lease memo without logout side effects',
      () async {
        final svc = WebSocketService.to;
        final channel = _FakeChannel();
        svc.channelForTest = channel;
        svc.statusForTest = SocketStatus.connected;
        expect(await svc.prepareJournalC2cLease('202'), isTrue);
        expect(svc.journalC2cLeaseFreshForTest, isTrue);
        expect(channel._sink.sent, hasLength(1));

        svc.handleCloseForTest(1013, closeReason: 'ws_capacity_full');
        expect(svc.status, SocketStatus.disconnected);
        // Lease bound to the dead connection is gone.
        expect(svc.journalC2cLeaseFreshForTest, isFalse);
      },
    );
  });

  group('lease preflight freshness (connection-scoped memo)', () {
    test('expired handshake cannot reuse the live peer memo', () async {
      final svc = WebSocketService.to;
      final channel = _FakeChannel();
      svc.channelForTest = channel;
      svc.statusForTest = SocketStatus.connected;
      expect(await svc.prepareJournalC2cLease('202'), isTrue);
      svc.handshakeDeadlineForTest = 1;
      expect(await svc.prepareJournalC2cLease('202'), isFalse);
      expect(svc.journalC2cLeaseFreshForTest, isFalse);
      expect(channel._sink.sent, hasLength(1));
      expect(svc.status, isNot(SocketStatus.connected));
    });

    test(
      'concurrent preflights await one replacement before sending',
      () async {
        final svc = WebSocketService.to;
        final old = _FakeChannel();
        final replacement = _FakeChannel();
        svc.channelForTest = old;
        svc.statusForTest = SocketStatus.connected;
        svc.handshakeDeadlineForTest = 1;
        var closes = 0;
        late Future<bool> reentrant;
        svc.addStatusListener((status) {
          if (status != SocketStatus.disconnected) return;
          closes++;
          reentrant = svc.prepareJournalC2cLease('203');
          scheduleMicrotask(() {
            svc.channelForTest = replacement;
            svc.statusForTest = SocketStatus.connected;
          });
        });
        final first = svc.prepareJournalC2cLease('202');
        final second = svc.prepareJournalC2cLease('202');
        expect(await first, isTrue);
        expect(await second, isTrue);
        expect(await reentrant, isTrue);
        expect(closes, 1);
        expect(old._sink.sent, isEmpty);
        expect(replacement._sink.sent, hasLength(2));
      },
    );

    test('same connection reuses the memo without resending', () async {
      final svc = WebSocketService.to;
      final channel = _FakeChannel();
      svc.channelForTest = channel;
      svc.statusForTest = SocketStatus.connected;

      expect(await svc.prepareJournalC2cLease('202'), isTrue);
      expect(await svc.prepareJournalC2cLease('202'), isTrue);
      expect(channel._sink.sent, hasLength(1));
      expect(svc.journalC2cLeaseFreshForTest, isTrue);
    });

    test('a different peer on the same connection still preflights', () async {
      final svc = WebSocketService.to;
      final channel = _FakeChannel();
      svc.channelForTest = channel;
      svc.statusForTest = SocketStatus.connected;

      expect(await svc.prepareJournalC2cLease('202'), isTrue);
      expect(await svc.prepareJournalC2cLease('203'), isTrue);
      expect(channel._sink.sent, hasLength(2));
    });

    test('reconnect (generation bump) forces a fresh preflight', () async {
      final svc = WebSocketService.to;
      final channel = _FakeChannel();
      svc.channelForTest = channel;
      svc.statusForTest = SocketStatus.connected;

      expect(await svc.prepareJournalC2cLease('202'), isTrue);
      expect(channel._sink.sent, hasLength(1));

      // Simulate a reconnection: the service bumps the generation when the
      // old connection dies and a new one is established.
      svc.bumpConnectionGenerationForTest();
      expect(svc.journalC2cLeaseFreshForTest, isFalse);

      expect(await svc.prepareJournalC2cLease('202'), isTrue);
      expect(channel._sink.sent, hasLength(2)); // fresh control frame sent
      final decoded =
          jsonDecode(channel._sink.sent.last as String) as Map<String, dynamic>;
      expect(decoded['action'], 'journal_c2c_lease');
      expect(decoded['to'], '202');
      expect(svc.journalC2cLeaseFreshForTest, isTrue);
    });
  });
}
