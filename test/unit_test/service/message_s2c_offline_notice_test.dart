import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart' as init;
import 'package:imboy/page/contact/contact/contact_provider.dart';
import 'package:imboy/page/contact/new_friend/new_friend_provider.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/contact_model.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../fixtures/sqlite_migration/migration_inventory.dart';
import '../../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';

/// D5：离线 WAL `s2cnotice:` 好友通知帧必须完成本地投影并 ACK。
///
/// 后端 `friend_logic` 允许申请/确认载荷只携带最小字段（例如 `{}` 或仅
/// `{msg, from:{source}}`）；WAL 离线回放时 `delivery_payload` 去掉
/// `friend_notice_recipient` 后，payload 可能缺少 `from`/`to` 子对象。
/// 客户端不得对缺失的子对象做动态下标访问（会抛 NoSuchMethodError，
/// 导致离线补收永久 partial）。
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database database;
  late ProviderContainer container;
  late String originalDeviceId;
  final kept = <ProviderSubscription<Object?>>[];

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    originalDeviceId = init.deviceId;
    init.deviceId = 'd5-offline-notice-device';
  });

  setUp(() async {
    UserRepoLocal.to.clearAuthTransitionFailureForTest();
    SharedPreferences.setMockInitialValues({Keys.currentUid: '100'});
    await StorageService.init();
    await StorageService.setMap(Keys.currentUser, {
      'uid': '100',
      'nickname': 'Synthetic self',
    });
    database = await openFixtureDatabaseAtVersion(
      version: kInventoryCurrentDbVersion,
    );
    SqliteService.setDbForTest(database);
    container = ProviderContainer();
    kept.add(container.listen(conversationProvider, (_, _) {}));
    kept.add(container.listen(contactProvider, (_, _) {}));
    kept.add(container.listen(newFriendProvider, (_, _) {}));
    MessageService.setProviderContainer(container);
    await ContactRepo().insert(
      ContactModel(peerId: '300', nickname: 'Existing peer'),
    );
    await MessageRetry.instance.debugWaitForIdle();
  });

  tearDown(() async {
    for (final s in kept) {
      s.close();
    }
    kept.clear();
    AckManager.to.dispose();
    container.dispose();
    SqliteService.setDbForTest(null);
    await database.close();
    init.deviceId = originalDeviceId;
  });

  Future<List<String>> collectAcks(Future<void> Function() action) async {
    final sent = <String>[];
    final subscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
        .listen((event) => sent.add(event.message));
    AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
    await Future<void>.delayed(Duration.zero);
    try {
      await action();
      await Future<void>.delayed(Duration.zero);
      return sent;
    } finally {
      await subscription.cancel();
    }
  }

  testWidgets(
    'offline apply_friend_confirm without nested to/from maps ACKs and saves contact',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(builder: AppLoading.init(), home: const Scaffold()),
      );
      await tester.runAsync(() async {
        await database.insert('new_friend', {
          'uid': 100,
          'from_id': 200,
          'to_id': 100,
          'nickname': 'Applicant',
          'avatar': '',
          'msg': 'hello',
          'status': '0',
          'payload': '{}',
          'updated_at': 1700000000000,
          'created_at': 1700000000000,
        });
      });
      final id = 's2cnotice:${'A' * 64}';
      final frame = <String, dynamic>{
        'id': id,
        'type': 'S2C',
        'action': 'apply_friend_confirm',
        'from': '200',
        'to': '100',
        'payload': {'is_from': 1, 'source': ''},
      };
      final acks = await tester.runAsync(
        () => collectAcks(
          () => MessageS2CService.switchS2C(frame, propagateErrors: true),
        ),
      );
      expect(acks, ['CLIENT_ACK,S2C,$id,d5-offline-notice-device']);
      final contacts = await tester.runAsync(
        () => database.query('contact', where: 'peer_id = ?', whereArgs: [200]),
      );
      expect(contacts, hasLength(1));
      expect(contacts!.single['is_friend'], 1);
      expect(contacts.single['nickname'], '');
      expect(contacts.single['account'], '');
      final rows = await tester.runAsync(
        () => database.query(
          'new_friend',
          where: 'from_id = ? AND to_id = ?',
          whereArgs: [200, 100],
        ),
      );
      expect(rows!.single['status'], '1');
      // 重复投递命中帧去重但仍 ACK，且不重复落库。
      final replay = await tester.runAsync(
        () => collectAcks(
          () => MessageS2CService.switchS2C(frame, propagateErrors: true),
        ),
      );
      expect(replay, ['CLIENT_ACK,S2C,$id,d5-offline-notice-device']);
      final contactsAfter = await tester.runAsync(
        () => database.query('contact', where: 'peer_id = ?', whereArgs: [200]),
      );
      expect(contactsAfter, hasLength(1));
    },
  );

  testWidgets(
    'offline apply_friend without nested from map ACKs and stores friend request',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(builder: AppLoading.init(), home: const Scaffold()),
      );
      final id = 's2cnotice:${'B' * 64}';
      final frame = <String, dynamic>{
        'id': id,
        'type': 'S2C',
        'action': 'apply_friend',
        'from': '200',
        'to': '100',
        'payload': {'msg': 'hello from minimal payload'},
      };
      final acks = await tester.runAsync(
        () => collectAcks(
          () => MessageS2CService.switchS2C(frame, propagateErrors: true),
        ),
      );
      expect(acks, ['CLIENT_ACK,S2C,$id,d5-offline-notice-device']);
      final rows = await tester.runAsync(
        () => database.query(
          'new_friend',
          where: 'uid = ? AND from_id = ? AND to_id = ?',
          whereArgs: [100, 200, 100],
        ),
      );
      expect(rows, hasLength(1));
      expect(rows!.single['nickname'], '');
      expect(rows.single['avatar'], '');
      expect(rows.single['msg'], 'hello from minimal payload');
      expect(rows.single['status'], '0');
    },
  );

  testWidgets('offline batch replay acknowledges both minimal friend notices', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(builder: AppLoading.init(), home: const Scaffold()),
    );
    final applyId = 's2cnotice:${'C' * 64}';
    final confirmId = 's2cnotice:${'D' * 64}';
    final acknowledged = await tester.runAsync(() {
      final repo = MessageRepo(tableName: MessageRepo.getTableName('C2C'));
      return repo.batchInsertOfflineMessages(
        [
          {
            'id': applyId,
            'msg_id': applyId,
            'type': 'S2C',
            'action': 'apply_friend',
            'from': '200',
            'to': '100',
            'payload': <String, dynamic>{},
          },
          {
            'id': confirmId,
            'msg_id': confirmId,
            'type': 'S2C',
            'action': 'apply_friend_confirm',
            'from': '200',
            'to': '100',
            'payload': <String, dynamic>{},
          },
        ],
        onS2CMessage: (event) =>
            MessageS2CService.switchS2C(event, propagateErrors: true),
      );
    });
    expect(acknowledged, [applyId, confirmId]);
    final rows = await tester.runAsync(
      () => database.query('new_friend', where: 'uid = 100'),
    );
    expect(rows, hasLength(1));
    final contacts = await tester.runAsync(
      () => database.query('contact', where: 'peer_id = 200'),
    );
    expect(contacts, hasLength(1));
  });
}
