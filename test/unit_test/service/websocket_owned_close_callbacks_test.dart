@TestOn('vm')
library;

import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/init.dart' show deviceId;
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_message_queue.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class _RecordingSink implements WebSocketSink {
  int closes = 0;

  @override
  Future<void> close([int? code, String? reason]) async {
    closes++;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MemoryChannel implements WebSocketChannel {
  _MemoryChannel({this.closeCode = 4000, Future<void> Function()? onCancel})
    : incoming = StreamController<dynamic>(onCancel: onCancel);

  final StreamController<dynamic> incoming;
  final output = _RecordingSink();

  @override
  final int closeCode;

  @override
  String? get closeReason => null;

  @override
  Stream<dynamic> get stream => incoming.stream;

  @override
  WebSocketSink get sink => output;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _OwnedLogoutPaths extends PathProviderPlatform {
  _OwnedLogoutPaths(this.root);

  final Directory root;

  Future<String?> _ownedDirectory(String name) async =>
      (await Directory(p.join(root.path, name)).create()).path;

  @override
  Future<String?> getApplicationCachePath() => _ownedDirectory('cache');

  @override
  Future<String?> getApplicationDocumentsPath() => _ownedDirectory('documents');

  @override
  Future<String?> getApplicationSupportPath() => _ownedDirectory('support');

  @override
  Future<String?> getTemporaryPath() => _ownedDirectory('temporary');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const owner = '995011';
  const did = 'synthetic-same-did';
  final repo = UserRepoLocal.to;
  late WebSocketService service;
  late String previousDid;
  late Directory isolatedDatabaseDirectory;
  const sqlCipher = MethodChannel('com.davidmartos96.sqflite_sqlcipher');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  Future<bool> login(String instance) => repo.loginAfter('synthetic-owner', {
    'uid': owner,
    'token': 'synthetic-local-access-$instance',
    'refreshtoken': 'synthetic-local-refresh-$instance',
  });

  Future<void> listen(_MemoryChannel channel) async {
    service.channelForTest = channel;
    service.statusForTest = SocketStatus.connected;
    expect(await service.listenOnCurrentChannelForTest(), isTrue);
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    await StorageService.init();
    SqliteService.setDbUnavailableForTest();
    isolatedDatabaseDirectory = await Directory.systemTemp.createTemp(
      'imboy-kick-test-db-',
    );
    final previousPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _OwnedLogoutPaths(
      isolatedDatabaseDirectory,
    );
    addTearDown(() => PathProviderPlatform.instance = previousPaths);
    messenger.setMockMethodCallHandler(sqlCipher, (call) async {
      if (call.method == 'getDatabasesPath') {
        return isolatedDatabaseDirectory.path;
      }
      throw StateError('Unexpected fixture database call');
    });
    previousDid = deviceId;
    deviceId = did;
    WebSocketService.resetForTest();
    service = WebSocketService.to;
    expect(await login('original'), isTrue);
    expect(repo.isAuthTransitioning, isFalse);
  });

  tearDown(() async {
    await service.closeSocket(permanent: true);
    PersistentMessageQueue.to.dispose();
    SqliteService.setDbForTest(null);
    messenger.setMockMethodCallHandler(sqlCipher, null);
    await isolatedDatabaseDirectory.delete(recursive: true);
    deviceId = previousDid;
  });

  for (final error in [false, true]) {
    test(
      'late ${error ? 'error' : 'close'} does not act on replacement channel',
      () async {
        final original = _MemoryChannel();
        final replacement = _MemoryChannel();
        await listen(original);
        final generation = repo.sessionGeneration;

        // A replacement has been selected while the old listener is still
        // unwinding. No synthetic close is sent to the replacement.
        service.channelForTest = replacement;
        if (error) original.incoming.addError(StateError('fixture closed'));
        await original.incoming.close();

        expect(service.status, SocketStatus.connected);
        expect(replacement.output.closes, 0);
        expect(repo.currentUid, owner);
        expect(repo.sessionGeneration, generation);
        expect(await service.listenOnCurrentChannelForTest(), isTrue);
      },
    );
  }

  test(
    'old 4000 cannot log out a successful same-UID/DID reauthentication',
    () async {
      final original = _MemoryChannel();
      await listen(original);
      final generation = repo.sessionGeneration;
      expect(await login('replacement'), isTrue);
      expect(repo.sessionGeneration, generation + 1);
      expect(repo.currentUid, owner);
      expect(deviceId, did);

      // The channel identity is deliberately unchanged: only the admitted
      // local authentication generation differs.
      await original.incoming.close();
      expect(service.status, SocketStatus.connected);
      expect(original.output.closes, 0);
      expect(repo.sessionGeneration, generation + 1);
      expect(repo.isLoggedIn, isTrue);
    },
  );

  test(
    'current 4000 still reaches the existing owned logout exactly once',
    () async {
      final channel = _MemoryChannel();
      await listen(channel);
      final generation = repo.sessionGeneration;
      final finished = Completer<void>();
      void observe() {
        if (repo.isLoggedOutAfter(generation) &&
            !repo.isAuthTransitioning &&
            !finished.isCompleted) {
          finished.complete();
        }
      }

      repo.addAuthListener(observe);
      try {
        await channel.incoming.close();
        await finished.future.timeout(const Duration(seconds: 10));
        expect(service.status, SocketStatus.disconnected);
        expect(repo.currentUid, isEmpty);
        expect(repo.sessionGeneration, generation + 1);
        expect(channel.output.closes, 1);
      } finally {
        repo.removeAuthListener(observe);
      }
    },
  );

  test('current 1013 still disconnects without logout', () async {
    final channel = _MemoryChannel(closeCode: 1013);
    await listen(channel);
    final generation = repo.sessionGeneration;
    await channel.incoming.close();
    expect(service.status, SocketStatus.disconnected);
    expect(channel.output.closes, 1);
    expect(repo.currentUid, owner);
    expect(repo.sessionGeneration, generation);
  });

  test('current stream error still disconnects without logout', () async {
    final channel = _MemoryChannel();
    await listen(channel);
    final generation = repo.sessionGeneration;
    channel.incoming.addError(StateError('fixture closed'));
    await channel.incoming.close();
    expect(service.status, SocketStatus.disconnected);
    expect(channel.output.closes, 1);
    expect(repo.currentUid, owner);
    expect(repo.sessionGeneration, generation);
  });

  test(
    'reauthentication during synchronous disconnect observation wins',
    () async {
      final channel = _MemoryChannel();
      await listen(channel);
      final generation = repo.sessionGeneration;
      Future<bool>? replacement;
      void observe(SocketStatus status) {
        if (status == SocketStatus.disconnected) {
          replacement ??= login('reentrant-replacement');
        }
      }

      service.addStatusListener(observe);
      try {
        await channel.incoming.close();
        expect(replacement, isNotNull);
        expect(await replacement, isTrue);
        expect(repo.currentUid, owner);
        expect(repo.sessionGeneration, generation + 1);
        expect(repo.isLoggedIn, isTrue);
        expect(channel.output.closes, 0);
      } finally {
        service.removeStatusListener(observe);
      }
    },
  );

  test(
    'subscription cancellation cannot publish a superseded channel',
    () async {
      final cancelling = Completer<void>();
      final release = Completer<void>();
      final original = _MemoryChannel(
        onCancel: () {
          cancelling.complete();
          return release.future;
        },
      );
      final superseded = _MemoryChannel();
      final replacement = _MemoryChannel();
      await listen(original);
      service.channelForTest = superseded;
      final attempting = service.listenOnCurrentChannelForTest();
      try {
        await cancelling.future.timeout(const Duration(seconds: 10));
        service.channelForTest = replacement;
      } finally {
        release.complete();
      }

      expect(await attempting, isFalse);
      expect(superseded.incoming.hasListener, isFalse);
      expect(await service.listenOnCurrentChannelForTest(), isTrue);
      expect(replacement.incoming.hasListener, isTrue);
    },
  );
}
