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
import 'package:integration_test/integration_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'rtc_e2e_helpers.dart' show flowLog, pollUntil;

const _token = String.fromEnvironment('TEST_TOKEN');
const _uid = String.fromEnvironment('TEST_EXPECTED_UID');
const _did = String.fromEnvironment('PG30_DEVICE_ID');
const _base = String.fromEnvironment('API_BASE_URL_OVERRIDE');
const _ws = String.fromEnvironment('WS_URL_OVERRIDE');
const _moment = '9007199254740993';
const _comment = '9007199254740995';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 native moment comment after WAL wake', (tester) async {
    expect([_token, _uid, _did], everyElement(isNotEmpty));
    expect(Uri.parse(_base).host, '127.0.0.1');
    expect(Uri.parse(_ws).host, '127.0.0.1');
    expect(const bool.fromEnvironment('TEST_ALLOW_BUSINESS_WRITES'), isTrue);
    expect(
      (await PackageInfo.fromPlatform()).packageName,
      'pub.imboy.app.pg30commentqa',
    );
    currentEnv = 'local';
    deviceId = _did;
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, _uid);
    await StorageService.setMap(Keys.currentUser, {
      'id': _uid,
      'account': 'pg30-comment-fixture',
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
    Future<List<Map<String, Object?>>> matchingRows() => db.query(
      'moment_notify',
      where: 'user_id = ? AND moment_id = ? AND comment_id = ?',
      whereArgs: [_uid, _moment, _comment],
    );
    expect(await matchingRows(), isEmpty);
    expect(
      await pollUntil(
        () =>
            (offline.getPullStats()['succeeded_total'] as int) > 0 &&
            offline.getPullStats()['in_flight'] == false,
        tester: tester,
        timeout: const Duration(seconds: 15),
      ),
      isTrue,
      reason: 'Baseline offline pull must finish before the fixture commits',
    );
    flowLog('PG30_COMMENT_DEVICE_READY');
    final deadline = DateTime.now().add(const Duration(seconds: 45));
    while (DateTime.now().isBefore(deadline)) {
      final rows = await matchingRows();
      if (rows.isNotEmpty) {
        expect(rows, hasLength(1));
        expect(rows.single['from_uid'], '71012');
        expect(rows.single['action'], 'moment_comment');
        flowLog('PG30_COMMENT_SQLCIPHER_APPLIED');
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(seconds: 3)),
        );
        expect(await matchingRows(), hasLength(1));
        return;
      }
      await tester.pump(const Duration(milliseconds: 150));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 250)),
      );
    }
    fail('The exact WAL comment notice did not reach SQLCipher');
  });
}
