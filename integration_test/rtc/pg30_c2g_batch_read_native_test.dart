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
import 'package:package_info_plus/package_info_plus.dart';

import 'rtc_e2e_helpers.dart' show flowLog, pollUntil;

const _token = String.fromEnvironment('TEST_TOKEN');
const _uid = String.fromEnvironment('TEST_EXPECTED_UID');
const _did = String.fromEnvironment('PG30_DEVICE_ID');
const _base = String.fromEnvironment('API_BASE_URL_OVERRIDE');
const _ws = String.fromEnvironment('WS_URL_OVERRIDE');
const _marker = String.fromEnvironment('PG30_READ_MARKER');
const _gid = String.fromEnvironment('PG30_GROUP_ID');
const _package = String.fromEnvironment('PG30_QA_PACKAGE');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 native C2G batch read after reconnect', (tester) async {
    expect([
      _token,
      _uid,
      _did,
      _marker,
      _gid,
      _package,
    ], everyElement(isNotEmpty));
    expect(_package, startsWith('pub.imboy.app.pg30'));
    expect((await PackageInfo.fromPlatform()).packageName, _package);
    expect(Uri.parse(_base).host, '127.0.0.1');
    expect(Uri.parse(_ws).host, '127.0.0.1');
    expect(const bool.fromEnvironment('TEST_ALLOW_BUSINESS_WRITES'), isTrue);
    currentEnv = 'local';
    deviceId = _did;
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, _uid);
    await StorageService.setMap(Keys.currentUser, {
      'id': _uid,
      'account': 'pg30-read-fixture',
      'nickname': 'PG30 fixture',
      'setting': <String, dynamic>{},
    });
    await SecureTokenStorageService.saveToken(_token);
    serviceContainer.put(HttpClient());
    final providers = ProviderContainer();
    MessageService.setProviderContainer(providers);
    expect(MessageService.to.getMessageRepo('C2G'), isNotNull);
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
    flowLog('PG30_BATCH_READ_NATIVE_READY');

    Future<List<Map<String, Object?>>> rows() => db.query(
      'msg_c2g',
      columns: ['id', 'conv_seq', 'status'],
      where: 'id IN (?, ?)',
      whereArgs: ['$_marker-first', '$_marker-last'],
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
    expect(
      before.every((row) => row['status'] != IMBoyMessageStatus.seen),
      isTrue,
    );
    final sequences = before.map((r) => r['conv_seq']).toList();
    expect(sequences, everyElement(isA<int>()));
    final priorAck =
        offline.getPullStats()['acknowledged_messages_total'] as int;
    await socket.closeSocket();
    flowLog('PG30_BATCH_READ_NATIVE_OFFLINE seq=${sequences.join(",")}');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 18)),
    );
    await socket.openSocket(from: 'pg30-c2g-read-reconnect');

    final deadline = DateTime.now().add(const Duration(seconds: 65));
    while (DateTime.now().isBefore(deadline)) {
      final current = await rows();
      expect(current, hasLength(2));
      expect(current.map((r) => r['conv_seq']).toList(), sequences);
      final acked =
          offline.getPullStats()['acknowledged_messages_total'] as int;
      if (acked >= priorAck + 1 &&
          current.every((row) => row['status'] == IMBoyMessageStatus.seen)) {
        final conversations = await db.query(
          'conversation',
          columns: ['unread_num'],
          where: 'type = ? AND user_id = ? AND peer_id = ?',
          whereArgs: ['C2G', _uid, _gid],
        );
        expect(conversations.single['unread_num'], 0);
        flowLog(
          'PG30_BATCH_READ_NATIVE_APPLIED seq=${sequences.join(",")} rows=2',
        );
        return;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
    }
    fail('C2G WAL read not applied to both local source rows');
  }, timeout: const Timeout(Duration(minutes: 4)));
}
