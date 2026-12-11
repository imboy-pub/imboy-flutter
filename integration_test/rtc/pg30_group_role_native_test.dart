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
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:integration_test/integration_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'rtc_e2e_helpers.dart' show flowLog, pollUntil;

const _token = String.fromEnvironment('TEST_TOKEN');
const _uid = String.fromEnvironment('TEST_EXPECTED_UID');
const _did = String.fromEnvironment('PG30_DEVICE_ID');
const _gid = String.fromEnvironment('PG30_GROUP_ID');
const _groupOwner = String.fromEnvironment('PG30_GROUP_OWNER');
const _revision = String.fromEnvironment('PG30_GROUP_ROLE_REVISION');
const _package = String.fromEnvironment('PG30_QA_PACKAGE');
const _offlineSeconds = int.fromEnvironment(
  'PG30_ROLE_OFFLINE_SECONDS',
  defaultValue: 15,
);

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 native group role replays into SQLCipher after reconnect', (
    tester,
  ) async {
    expect([
      _token,
      _uid,
      _did,
      _gid,
      _groupOwner,
      _revision,
    ], everyElement(isNotEmpty));
    expect(_package, startsWith('pub.imboy.app.pg30'));
    expect((await PackageInfo.fromPlatform()).packageName, _package);
    expect(
      Uri.parse(const String.fromEnvironment('API_BASE_URL_OVERRIDE')).host,
      '127.0.0.1',
    );
    expect(
      Uri.parse(const String.fromEnvironment('WS_URL_OVERRIDE')).host,
      '127.0.0.1',
    );
    expect(const bool.fromEnvironment('TEST_ALLOW_BUSINESS_WRITES'), isTrue);

    currentEnv = 'local';
    deviceId = _did;
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, _uid);
    await StorageService.setMap(Keys.currentUser, {
      'id': _uid,
      'account': 'pg30-role-fixture',
      'nickname': 'PG30 fixture',
      'setting': <String, dynamic>{},
    });
    await SecureTokenStorageService.saveToken(_token);
    serviceContainer.put(HttpClient());
    final providers = ProviderContainer();
    MessageService.setProviderContainer(providers);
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
    await db.transaction((txn) async {
      await txn.rawInsert(
        'INSERT INTO "group" (id, owner_uid, creator_uid, created_at) VALUES (?, ?, ?, 1)',
        [_gid, _groupOwner, _groupOwner],
      );
      await txn.insert('group_member', {
        'group_id': _gid,
        'user_id': _uid,
        'role': 1,
        'status': 1,
        'created_at': 1,
      });
      await txn.insert('group_member', {
        'group_id': _gid,
        'user_id': _groupOwner,
        'role': 4,
        'status': 1,
        'created_at': 1,
      });
      await GroupJournalTenureStore.record(
        txn,
        _uid,
        _gid,
        GroupJournalTenureStore.parse('1', '1'),
      );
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
    await socket.closeSocket();
    // Attach the normal reconnect consumer after the setup connection so the
    // existing test notice cannot be consumed before the outage starts.
    expect(MessageService.to.getMessageRepo('C2G'), isNotNull);
    flowLog('PG30_GROUP_ROLE_NATIVE_OFFLINE');
    await tester.runAsync(
      () => Future<void>.delayed(Duration(seconds: _offlineSeconds)),
    );
    await socket.openSocket(from: 'pg30-group-role-reconnect');

    final deadline = DateTime.now().add(const Duration(seconds: 60));
    while (DateTime.now().isBefore(deadline)) {
      final rows = await db.query(
        'group_member',
        columns: ['role'],
        where: 'group_id = ? AND user_id = ?',
        whereArgs: [_gid, _uid],
      );
      if (rows.single['role'] == 3) {
        final positions = await db.query(
          'local_group_journal_role_revision',
          where: 'owner = ? AND group_id = ? AND member = ?',
          whereArgs: [_uid, _gid, _uid],
        );
        expect(positions.single['revision'], _revision);
        flowLog('PG30_GROUP_ROLE_NATIVE_APPLIED revision=$_revision role=3');
        return;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 200)),
      );
    }
    fail('Group role not projected into native SQLCipher after reconnect');
  });
}
