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
const _group = String.fromEnvironment('PG30_GROUP');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 native group dissolution after WAL wake', (tester) async {
    expect([_token, _uid, _did, _group], everyElement(isNotEmpty));
    expect(Uri.parse(_base).host, '127.0.0.1');
    expect(Uri.parse(_ws).host, '127.0.0.1');
    expect(const bool.fromEnvironment('TEST_ALLOW_BUSINESS_WRITES'), isTrue);
    expect(
      (await PackageInfo.fromPlatform()).packageName,
      'pub.imboy.app.pg30dissolveqa',
    );
    currentEnv = 'local';
    deviceId = _did;
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, _uid);
    await StorageService.setMap(Keys.currentUser, {
      'id': _uid,
      'account': 'pg30-dissolve-fixture',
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
    final gid = int.parse(_group);
    final uid = int.parse(_uid);
    await db.insert('group', {
      'id': gid,
      'owner_uid': uid,
      'creator_uid': uid,
      'title': 'PG30 isolated group',
      'created_at': 1,
    });
    await db.insert('group_member', {
      'id': gid,
      'group_id': gid,
      'user_id': uid,
      'created_at': 1,
    });
    socket.init();
    expect(
      await pollUntil(
        () => socket.status == SocketStatus.connected,
        tester: tester,
        timeout: const Duration(seconds: 35),
      ),
      isTrue,
    );
    expect(
      await db.query('group', where: 'id = ?', whereArgs: [gid]),
      hasLength(1),
    );
    expect(
      await db.query('group_member', where: 'group_id = ?', whereArgs: [gid]),
      hasLength(1),
    );
    flowLog('PG30_DISSOLVE_DEVICE_READY');
    final deadline = DateTime.now().add(const Duration(seconds: 45));
    while (DateTime.now().isBefore(deadline)) {
      final groups = await db.query('group', where: 'id = ?', whereArgs: [gid]);
      if (groups.isEmpty) {
        final members = await db.query(
          'group_member',
          where: 'group_id = ?',
          whereArgs: [gid],
        );
        expect(members, isEmpty);
        flowLog('PG30_DISSOLVE_SQLCIPHER_APPLIED gid=$gid');
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(seconds: 3)),
        );
        return;
      }
      await tester.pump(const Duration(milliseconds: 150));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 250)),
      );
    }
    fail('WAL wake did not remove the group and its members from SQLCipher');
  });
}
