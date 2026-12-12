import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/message_offline.dart';
import 'package:imboy/service/secure_token_storage_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:integration_test/integration_test.dart';

import 'rtc_e2e_helpers.dart' show flowLog, pollUntil;

const _token = String.fromEnvironment('TEST_TOKEN');
const _uid = String.fromEnvironment('TEST_EXPECTED_UID');
const _did = String.fromEnvironment('PG30_DEVICE_ID');
const _base = String.fromEnvironment('API_BASE_URL_OVERRIDE');
const _ws = String.fromEnvironment('WS_URL_OVERRIDE');
const _marker = String.fromEnvironment('PG30_MUTATION_MARKER');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 native C2C edits and revokes after ingress switch', (
    tester,
  ) async {
    expect([_token, _uid, _did, _marker], everyElement(isNotEmpty));
    expect(Uri.parse(_base).host, '127.0.0.1');
    expect(Uri.parse(_ws).host, '127.0.0.1');
    expect(const bool.fromEnvironment('TEST_ALLOW_BUSINESS_WRITES'), isTrue);
    currentEnv = 'local';
    deviceId = _did;
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, _uid);
    await StorageService.setMap(Keys.currentUser, {
      'id': _uid,
      'account': 'pg30-mutation-fixture',
      'nickname': 'PG30 fixture',
      'setting': <String, dynamic>{},
    });
    await SecureTokenStorageService.saveToken(_token);
    serviceContainer.put(HttpClient());
    final providers = ProviderContainer();
    MessageService.setProviderContainer(providers);
    expect(MessageService.to.getMessageRepo('C2C'), isNotNull);
    final offline = MessageOfflineService.instance;
    offline.onInit();
    final socket = WebSocketService.to;
    addTearDown(() async {
      await socket.closeSocket(permanent: true);
      socket.dispose();
      offline.onDispose();
      providers.dispose();
      await SqliteService.to.close();
      serviceContainer.clear();
    });
    final db = (await SqliteService.to.db)!;
    expect(await db.rawQuery('PRAGMA cipher_version'), isNotEmpty);
    socket.init();
    expect(
      await pollUntil(
        () => socket.status == SocketStatus.connected,
        tester: tester,
        timeout: const Duration(seconds: 35),
      ),
      isTrue,
    );
    flowLog('PG30_MUTATION_NATIVE_READY');

    Future<List<Map<String, Object?>>> rows() => db.query(
      'msg_c2c',
      columns: ['id', 'conv_seq', 'payload', 'status'],
      where: 'id IN (?, ?)',
      whereArgs: ['$_marker-edit', '$_marker-revoke'],
      orderBy: 'id',
    );

    final seedDeadline = DateTime.now().add(const Duration(seconds: 50));
    var before = await rows();
    while (before.length < 2 && DateTime.now().isBefore(seedDeadline)) {
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      before = await rows();
    }
    expect(before, hasLength(2));
    final sequences = before.map((r) => r['conv_seq']).toList();
    expect(sequences, everyElement(isA<int>()));
    final priorAck =
        offline.getPullStats()['acknowledged_messages_total'] as int;
    await socket.closeSocket();
    flowLog('PG30_MUTATION_NATIVE_OFFLINE seq=${sequences.join(",")}');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 18)),
    );
    await socket.openSocket(from: 'pg30-c2c-mutation-reconnect');

    final deadline = DateTime.now().add(const Duration(seconds: 65));
    while (DateTime.now().isBefore(deadline)) {
      final current = await rows();
      expect(current, hasLength(2));
      expect(current.map((r) => r['conv_seq']).toList(), sequences);
      final payload = jsonDecode(current.first['payload']! as String) as Map;
      final acked =
          offline.getPullStats()['acknowledged_messages_total'] as int;
      if (acked >= priorAck + 2 &&
          payload['text'] == 'synthetic WAL edit' &&
          IMBoyMessageStatus.isRevokedStatus(current.last['status'] as int?)) {
        flowLog(
          'PG30_MUTATION_NATIVE_APPLIED seq=${sequences.join(",")} rows=2',
        );
        return;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
    }
    fail('C2C WAL mutation not applied to both local source rows');
  }, timeout: const Timeout(Duration(minutes: 4)));
}
