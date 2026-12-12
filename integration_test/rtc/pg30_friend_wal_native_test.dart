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
import 'package:imboy/config/enum.dart';
import 'package:imboy/store/repository/new_friend_repo_sqlite.dart';
import 'package:integration_test/integration_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'rtc_e2e_helpers.dart' show flowLog, pollUntil;

const _token = String.fromEnvironment('TEST_TOKEN');
const _uid = String.fromEnvironment('TEST_EXPECTED_UID');
const _did = String.fromEnvironment('PG30_DEVICE_ID');
const _base = String.fromEnvironment('API_BASE_URL_OVERRIDE');
const _ws = String.fromEnvironment('WS_URL_OVERRIDE');
const _applicant = String.fromEnvironment('PG30_INCOMING_APPLICANT');
const _acceptedPeer = String.fromEnvironment('PG30_ACCEPTED_PEER');
const _package = String.fromEnvironment('PG30_QA_PACKAGE');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('PG30 native friend notifications after reconnect', (
    tester,
  ) async {
    expect([
      _token,
      _uid,
      _did,
      _applicant,
      _acceptedPeer,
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
      'account': 'pg30-friend-fixture',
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
    final repo = NewFriendRepo();
    await repo.save({
      NewFriendRepo.uid: _uid,
      NewFriendRepo.from: _uid,
      NewFriendRepo.to: _acceptedPeer,
      NewFriendRepo.nickname: 'fixture pending peer',
      NewFriendRepo.avatar: '',
      NewFriendRepo.msg: '',
      NewFriendRepo.payload: '{}',
      NewFriendRepo.status: NewFriendStatus.waitingForValidation.index,
    }, account: _uid);
    socket.init();
    expect(
      await pollUntil(
        () => socket.status == SocketStatus.connected,
        tester: tester,
        timeout: const Duration(seconds: 35),
      ),
      isTrue,
    );
    expect(await repo.findByFromTo(_applicant, _uid, account: _uid), isNull);
    expect(
      (await repo.findByFromTo(_uid, _acceptedPeer, account: _uid))?.status,
      NewFriendStatus.waitingForValidation.index,
    );
    final startAcks =
        offline.getPullStats()['acknowledged_messages_total'] as int;
    await socket.closeSocket();
    flowLog('PG30_FRIEND_NATIVE_OFFLINE');
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(seconds: 18)),
    );
    await socket.openSocket(from: 'pg30-friend-wal-reconnect');
    final deadline = DateTime.now().add(const Duration(seconds: 60));
    while (DateTime.now().isBefore(deadline)) {
      final request = await repo.findByFromTo(_applicant, _uid, account: _uid);
      final confirmation = await repo.findByFromTo(
        _uid,
        _acceptedPeer,
        account: _uid,
      );
      final acked =
          offline.getPullStats()['acknowledged_messages_total'] as int;
      if (request?.status == NewFriendStatus.waitingForValidation.index &&
          confirmation?.status == NewFriendStatus.added.index &&
          acked >= startAcks + 2) {
        expect(request?.msg, 'fixture WAL friend request');
        final contacts = await db.query(
          'contact',
          where: 'user_id=? AND peer_id=?',
          whereArgs: [_uid, _acceptedPeer],
        );
        expect(contacts.single['is_friend'], 1);
        final requests = await db.query(
          'new_friend',
          where: 'uid=? AND from_id=? AND to_id=?',
          whereArgs: [_uid, _applicant, _uid],
        );
        expect(requests, hasLength(1));
        flowLog('PG30_FRIEND_NATIVE_APPLIED requests=1 confirmations=1');
        return;
      }
      await tester.pump(const Duration(milliseconds: 200));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
    }
    fail('Both friend notices did not reach SQLCipher and durable device ACK');
  }, timeout: const Timeout(Duration(minutes: 4)));
}
