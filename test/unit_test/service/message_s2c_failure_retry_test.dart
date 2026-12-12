import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart' show deviceId;
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/embedded_schema_scripts.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/moment_feed_refresh.dart';
import 'package:imboy/service/migrations/channel_message_removal_v44.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

class _InvitationPreferences extends InMemorySharedPreferencesStore {
  _InvitationPreferences([this.baseKey = 'channel_received_invitation_wal'])
    : super.withData({'flutter.${Keys.currentUid}': '7'});

  final String baseKey;
  int writes = 0;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async {
    if (key.startsWith('flutter.$baseKey:') && ++writes == 1) {
      return false;
    }
    return super.setValue(valueType, key, value);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('group mute and unmute persist before device ACK', () async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: '7'});
    await StorageService.init();
    sqfliteFfiInit();
    final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    SqliteService.setDbForTest(db);
    addTearDown(() async {
      SqliteService.setDbForTest(null);
      await db.close();
      await StorageService.to.remove(Keys.currentUid);
    });

    final manager = AckManager.to;
    final previousDevice = deviceId;
    deviceId = 'mute-test-device';
    final sent = <String>[];
    final subscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
        .listen((event) => sent.add(event.message));
    addTearDown(() async {
      await subscription.cancel();
      manager.dispose();
      deviceId = previousDevice;
    });
    AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
    await Future<void>.delayed(Duration.zero);

    final mute = <String, dynamic>{
      'id': 'mute-storage-retry',
      'action': 'group_member_mute',
      'to': '7',
      'payload': {'gid': '17', 'user_id': '7', 'mute_until': 1900000000000},
    };
    await expectLater(
      MessageS2CService.switchS2C(mute, propagateErrors: true),
      throwsA(isA<DatabaseException>()),
    );
    await Future<void>.delayed(Duration.zero);
    expect(sent, isEmpty);

    await db.execute(
      'CREATE TABLE group_member '
      '(group_id INTEGER, user_id INTEGER, mute_until INTEGER)',
    );
    await expectLater(
      MessageS2CService.switchS2C(mute, propagateErrors: true),
      throwsStateError,
    );
    await Future<void>.delayed(Duration.zero);
    expect(sent, isEmpty);
    await db.insert('group_member', {'group_id': 17, 'user_id': 7});
    await MessageS2CService.switchS2C(mute, propagateErrors: true);
    await Future<void>.delayed(Duration.zero);
    expect(
      (await db.query('group_member')).single['mute_until'],
      1900000000000,
    );
    expect(sent, ['CLIENT_ACK,S2C,mute-storage-retry,mute-test-device']);

    final unmute = {
      ...mute,
      'id': 'unmute-after-retry',
      'payload': {'gid': '17', 'user_id': '7', 'mute_until': 0},
    };
    await MessageS2CService.switchS2C(unmute, propagateErrors: true);
    await Future<void>.delayed(Duration.zero);
    expect((await db.query('group_member')).single['mute_until'], isNull);
    expect(sent.last, 'CLIENT_ACK,S2C,unmute-after-retry,mute-test-device');
  });
  for (final action in [
    'channel_message_deleted',
    'channel_message_revoked',
    'channel_message_edited',
  ]) {
    test('$action retries local failure before ACK', () async {
      SharedPreferences.setMockInitialValues({Keys.currentUid: '7'});
      await StorageService.init();
      MessageS2CService.resetS2CDedupForTest();
      sqfliteFfiInit();
      final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
      SqliteService.setDbForTest(db);
      addTearDown(() async {
        SqliteService.setDbForTest(null);
        await db.close();
        await StorageService.to.remove(Keys.currentUid);
      });

      final manager = AckManager.to;
      final previousDevice = deviceId;
      deviceId = 'channel-delete-test-device';
      final sent = <String>[];
      final subscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
          .listen((event) => sent.add(event.message));
      addTearDown(() async {
        await subscription.cancel();
        manager.dispose();
        deviceId = previousDevice;
      });
      AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
      await Future<void>.delayed(Duration.zero);
      final frame = <String, dynamic>{
        'id': 's2cnotice:$action-retry',
        'action': action,
        'to': '7',
        'payload': {
          'channel_id': '17',
          'message_id': '21',
          'content': 'edited',
        },
      };

      await expectLater(
        MessageS2CService.switchS2C(frame, propagateErrors: true),
        throwsA(isA<DatabaseException>()),
      );
      await Future<void>.delayed(Duration.zero);
      expect(sent, isEmpty);

      await db.execute(
        'CREATE TABLE channel_message (id INTEGER, channel_id INTEGER, content TEXT)',
      );
      await _installChannelRemovalMigration(db);
      await db.insert('channel_message', {
        'id': 21,
        'channel_id': 17,
        'content': 'old',
      });
      await db.insert('channel_message', {
        'id': 21,
        'channel_id': 18,
        'content': 'other',
      });
      for (final field in ['channel_id', 'message_id']) {
        final payload = Map<String, dynamic>.from(frame['payload'] as Map)
          ..[field] = '';
        await expectLater(
          MessageS2CService.switchS2C({
            ...frame,
            'id': 's2cnotice:$action-invalid-$field',
            'payload': payload,
          }, propagateErrors: true),
          throwsFormatException,
        );
      }
      await Future<void>.delayed(Duration.zero);
      expect(await db.query('channel_message'), hasLength(2));
      expect(sent, isEmpty);

      await MessageS2CService.switchS2C(frame, propagateErrors: true);
      await Future<void>.delayed(Duration.zero);
      expect(await db.query('channel_message', orderBy: 'channel_id'), [
        if (action == 'channel_message_edited')
          {'id': 21, 'channel_id': 17, 'content': 'edited'},
        {'id': 21, 'channel_id': 18, 'content': 'other'},
      ]);
      expect(sent, [
        'CLIENT_ACK,S2C,s2cnotice:$action-retry,channel-delete-test-device',
      ]);
    });
  }

  test(
    'WAL channel publication commits before ACK and counts only once',
    () async {
      SharedPreferences.setMockInitialValues({Keys.currentUid: '7'});
      await StorageService.init();
      MessageS2CService.resetS2CDedupForTest();
      sqfliteFfiInit();
      final db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
      SqliteService.setDbForTest(db);
      final manager = AckManager.to;
      final previousDevice = deviceId;
      deviceId = 'channel-publish-test-device';
      final sent = <String>[];
      final subscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
          .listen((event) => sent.add(event.message));
      addTearDown(() async {
        await subscription.cancel();
        manager.dispose();
        deviceId = previousDevice;
        SqliteService.setDbForTest(null);
        await db.close();
        await StorageService.to.remove(Keys.currentUid);
      });
      AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
      await Future<void>.delayed(Duration.zero);
      final notice = <String, dynamic>{
        'id': 's2cnotice:test-channel-publish',
        'action': 'channel_message',
        'to': '7',
        'payload': {
          'id': '21',
          'channel_id': '17',
          'author_id': '8',
          'content': 'test channel message',
          'created_at': 1750000000000,
        },
      };
      for (final table in ['channel', 'channel_subscription']) {
        await db.execute(
          RegExp('CREATE TABLE $table \\([^;]+;')
              .firstMatch(kBaselineSchemaSql)!
              .group(0)!,
        );
      }
      await db.insert('channel', {
        'id': 17,
        'name': 'test channel',
        'creator_id': 8,
        'created_at': 1,
        'updated_at': 1,
        'is_subscribed': 1,
      });
      await db.insert('channel_subscription', {
        'channel_id': 17,
        'subscribed_at': 1,
      });

      await expectLater(
        MessageS2CService.switchS2C(notice, propagateErrors: true),
        throwsA(isA<DatabaseException>()),
      );
      expect(sent, isEmpty);

      await db.execute(
        RegExp(r'CREATE TABLE channel_message \([^;]+;')
            .firstMatch(kBaselineSchemaSql)!
            .group(0)!,
      );
      await _installChannelRemovalMigration(db);
      for (var i = 0; i < 2; i++) {
        MessageS2CService.resetS2CDedupForTest();
        await MessageS2CService.switchS2C(notice, propagateErrors: true);
      }
      await Future<void>.delayed(Duration.zero);
      expect(
        (await db.query('channel_message')).single['content'],
        'test channel message',
      );
      expect(
        (await db.query('channel_subscription')).single['unread_count'],
        1,
      );
      expect(sent.length, 2);

      final late = {
        ...notice,
        'id': 's2cnotice:late-channel-publication',
        'payload': {...notice['payload'] as Map<String, dynamic>, 'id': '22'},
      };
      await MessageS2CService.switchS2C({
        'id': 's2cnotice:delete-before-publish',
        'action': 'channel_message_deleted',
        'to': '7',
        'payload': {'channel_id': '17', 'message_id': '22'},
      }, propagateErrors: true);
      await MessageS2CService.switchS2C(late, propagateErrors: true);
      await Future<void>.delayed(Duration.zero);
      expect((await db.query('channel_message')).single['id'], 21);
      expect(
        (await db.query('channel_subscription')).single['unread_count'],
        1,
      );
      expect(
        sent.last,
        'CLIENT_ACK,S2C,s2cnotice:late-channel-publication,channel-publish-test-device',
      );
    },
  );

  test('WAL moment refresh persists before ACK and survives replay', () async {
    SharedPreferences.setMockInitialValues({});
    final store = _InvitationPreferences(MomentFeedRefresh.key);
    SharedPreferencesStorePlatform.instance = store;
    await StorageService.init();
    addTearDown(AckManager.to.dispose);
    addTearDown(() => StorageService.to.remove(Keys.currentUid));
    final owner = AccountPreferences.capture();
    final previousDevice = deviceId;
    deviceId = 'moment-test-device';
    addTearDown(() => deviceId = previousDevice);
    final sent = <String>[];
    final actions = <String>[];
    final unread = <MomentNotifyUnreadChangedEvent>[];
    final sends = AppEventBus.on<WebSocketMessageSendRequestEvent>().listen(
      (event) => sent.add(event.message),
    );
    final changes = AppEventBus.on<MomentTimelineChangedEvent>().listen(
      (event) => actions.add(event.action),
    );
    final badges = AppEventBus.on<MomentNotifyUnreadChangedEvent>().listen(
      unread.add,
    );
    addTearDown(sends.cancel);
    addTearDown(changes.cancel);
    addTearDown(badges.cancel);
    AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
    await Future<void>.delayed(Duration.zero);

    const first = 's2cnotice:moment-new';
    const last = 's2cnotice:moment-deleted';
    final created = <String, dynamic>{
      'id': first,
      'action': 'moment_new',
      'to': '7',
      'payload': {'moment_id': 17, 'author_uid': 8},
    };
    final deleted = <String, dynamic>{
      'id': last,
      'action': 'moment_deleted',
      'to': '7',
      'payload': '{"moment_id":17,"deleted_by":0}',
    };
    Future<void> apply(Map<String, dynamic> frame) =>
        MessageS2CService.switchS2C(frame, propagateErrors: true);

    await expectLater(apply({...created, 'to': '8'}), throwsStateError);
    await expectLater(apply({...created, 'to': ''}), throwsFormatException);
    for (final bad in [null, -1]) {
      await expectLater(
        apply({
          ...deleted,
          'payload': {'moment_id': 17, 'deleted_by': bad},
        }),
        throwsFormatException,
      );
    }
    await expectLater(apply(created), throwsStateError);
    await Future<void>.delayed(Duration.zero);
    expect(sent, isEmpty);
    expect(actions, isEmpty);
    expect(MomentFeedRefresh.pending(owner), isNull);

    await apply(created);
    expect(MomentFeedRefresh.pending(owner), first);
    await apply(deleted);
    await MomentFeedRefresh.complete(owner, first);
    await StorageService.to.reload();
    expect(MomentFeedRefresh.pending(owner), last);
    expect(MomentFeedRefresh.deletedIds(owner), {'17'});
    await MomentFeedRefresh.complete(owner, last);
    MessageS2CService.resetS2CDedupForTest();
    await StorageService.to.reload();
    await apply(created);
    await apply(deleted);
    await Future<void>.delayed(Duration.zero);
    expect(MomentFeedRefresh.pending(owner), isNull);
    expect(MomentFeedRefresh.deletedIds(owner), {'17'});
    expect(actions, ['moment_new', 'moment_deleted']);
    expect(unread, isEmpty);
    expect(sent, [
      for (final id in [first, last, first, last])
        'CLIENT_ACK,S2C,$id,moment-test-device',
    ]);
  });

  test('WAL invitation retries a failed durable write before ACK', () async {
    SharedPreferences.setMockInitialValues({});
    final store = _InvitationPreferences();
    SharedPreferencesStorePlatform.instance = store;
    await StorageService.init();
    addTearDown(AckManager.to.dispose);
    addTearDown(() => StorageService.to.remove(Keys.currentUid));

    final owner = AccountPreferences.capture();
    final service = ChannelService.to;
    final previousDevice = deviceId;
    deviceId = 'invitation-test-device';
    addTearDown(() => deviceId = previousDevice);
    final sent = <String>[];
    final subscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
        .listen((event) => sent.add(event.message));
    addTearDown(subscription.cancel);
    AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
    await Future<void>.delayed(Duration.zero);
    final frame = <String, dynamic>{
      'id': 's2cnotice:invitation-retry',
      'action': 'channel_invitation_created',
      'to': '7',
      'payload': {'channel_id': '17', 'invitation_id': '21'},
    };

    await expectLater(
      MessageS2CService.switchS2C(frame, propagateErrors: true),
      throwsStateError,
    );
    expect(service.pendingWalInvitations(owner), isEmpty);
    await Future<void>.delayed(Duration.zero);
    expect(sent, isEmpty);

    await MessageS2CService.switchS2C(frame, propagateErrors: true);
    await Future<void>.delayed(Duration.zero);
    const ack =
        'CLIENT_ACK,S2C,s2cnotice:invitation-retry,invitation-test-device';
    expect(sent, [ack]);
    await MessageS2CService.switchS2C(frame, propagateErrors: true);
    await Future<void>.delayed(Duration.zero);
    expect(sent, [ack, ack]);
    expect(store.writes, 2);
    await StorageService.to.reload();
    expect(service.pendingWalInvitations(owner).single['id'], '21');
  });
  test(
    'unknown WAL controls cannot be marked consumed on either ingress',
    () async {
      for (final prefix in ['s2cnotice:', 's2cdel:', 'c2cmut:']) {
        final frame = <String, dynamic>{
          'msg_id': '${prefix}future-control',
          'type': 'S2C',
          'action': 'future_control',
          'msg_type': '',
        };
        expect(
          MessageS2CService.isUnackedUnknownS2C('future_control', frame),
          isTrue,
        );
        await MessageS2CService.switchS2C(frame);
        for (var attempt = 0; attempt < 2; attempt++) {
          await expectLater(
            MessageS2CService.switchS2C(frame, propagateErrors: true),
            throwsA(isA<UnsupportedError>()),
          );
        }
      }
    },
  );
  test(
    'conflicting WAL S2C identity is rejected before applying an action',
    () async {
      final frame = <String, dynamic>{
        'id': 'legacy-id',
        'msg_id': 's2cnotice:different-id',
        'type': 'S2C',
        'action': 'group_dissolve',
      };
      await MessageS2CService.switchS2C(frame);
      await expectLater(
        MessageS2CService.switchS2C(frame, propagateErrors: true),
        throwsA(isA<FormatException>()),
      );
    },
  );
  test('unauthenticated WAL group leave stays pending', () async {
    final frame = <String, dynamic>{
      'id': 's2cnotice:leave-retry',
      'type': 'S2C',
      'action': 'group_member_leave',
      'from': 7,
      'to': 7,
      'payload': {
        'gid': 12,
        'leave_uid': 7,
        'leave_epoch': 3,
        'leave_version': 2,
      },
    };
    await MessageS2CService.switchS2C(frame);
    for (var attempt = 0; attempt < 2; attempt++) {
      await expectLater(
        MessageS2CService.switchS2C(frame, propagateErrors: true),
        throwsStateError,
      );
    }
  });
  test(
    'unauthenticated read sync fails on every retry of the same frame',
    () async {
      final frame = <String, dynamic>{
        'id': 'offline_failed_read_sync_probe',
        'type': 'S2C',
        'action': 'message_read_sync',
        'payload': {
          'conversation_type': 'C2C',
          'peer': '995012',
          'msg_ids': ['116835000000000001'],
        },
      };
      // No authenticated owner is installed: reject before local writes/ACK.
      for (var attempt = 0; attempt < 2; attempt++) {
        await expectLater(
          MessageS2CService.switchS2C(frame, propagateErrors: true),
          throwsA(isA<StateError>()),
        );
      }
    },
  );
}

Future<void> _installChannelRemovalMigration(Database db) async {
  for (final sql in kChannelMessageRemovalUpgradeV44.sqlStatements) {
    await db.execute(sql);
  }
}
