import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart'
    show AndroidFlutterLocalNotificationsPlugin;
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/group_notice_s2c.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart' as init;
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/message.dart';
import 'package:imboy/service/message_actions.dart';
import 'package:imboy/service/message_offline.dart';
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/contact_model.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/moment_notify_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../../fixtures/sqlite_migration/migration_inventory.dart';
import '../../fixtures/sqlite_migration/sqlite_migration_fixtures.dart';

class _ConversationNotifier extends ConversationNotifier {
  bool failSnapshot = false;

  @override
  ConversationState build() => super.build().copyWith(isLoading: false);

  @override
  void applyConversationSnapshot(ConversationModel conversation) {
    if (failSnapshot) throw StateError('synthetic post-commit UI failure');
    super.applyConversationSnapshot(conversation);
  }
}

/// Pause the completed, empty preflight lookup while a competing delivery
/// commits through the same real SQLite database.
class _PausedInboundLookupDatabase implements Database {
  _PausedInboundLookupDatabase(this.inner, this.messageId);
  final Database inner;
  final String messageId;
  final entered = Completer<void>();
  final release = Completer<void>();
  bool paused = false;

  @override
  bool get isOpen => inner.isOpen;

  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction) action, {
    bool? exclusive,
  }) => inner.transaction(action, exclusive: exclusive);

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    final rows = await inner.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
    if (!paused &&
        table == MessageRepo.c2cTable &&
        whereArgs?.contains(messageId) == true) {
      paused = true;
      entered.complete();
      await release.future;
    }
    return rows;
  }

  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) => inner.rawQuery(sql, arguments);

  @override
  Future<int> rawUpdate(String sql, [List<Object?>? arguments]) =>
      inner.rawUpdate(sql, arguments);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Database database;
  late ProviderContainer container;
  late ProviderSubscription<ConversationState> listener;
  late _ConversationNotifier notifier;
  late MessageService service;
  late String originalDeviceId;
  final repos = <MessageRepo>[];

  MessageRepo repoFor(String type) {
    final repo = MessageRepo(tableName: MessageRepo.getTableName(type));
    repos.add(repo);
    return repo;
  }

  ConversationModel conversation(String type) => ConversationModel(
    id: 0,
    peerId: type == 'C2G' ? '300' : '200',
    avatar: '',
    title: 'Synthetic peer',
    subtitle: 'synthetic',
    type: type,
    msgType: 'text',
    lastMsgId: '',
    lastTime: 1700000000000,
    unreadNum: 0,
  );

  Future<MessageModel> insert(
    MessageRepo repo,
    String id, {
    String type = 'C2C',
    bool outgoing = false,
    int status = IMBoyMessageStatus.delivered,
    String text = 'synthetic',
  }) => repo.insert(
    MessageModel(
      id,
      autoId: 0,
      type: type,
      fromId: outgoing ? '100' : '200',
      toId: type == 'C2G'
          ? '300'
          : outgoing
          ? '200'
          : '100',
      payload: {'text': text},
      createdAt: 1700000000000,
      isAuthor: outgoing ? 1 : 0,
      conversationUk3: conversation(type).uk3,
      status: status,
      msgType: 'text',
    ),
  );

  setUpAll(() async {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    originalDeviceId = init.deviceId;
    init.deviceId = 'synthetic-durability-device';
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
    notifier = _ConversationNotifier();
    container = ProviderContainer(
      overrides: [conversationProvider.overrideWith(() => notifier)],
    );
    listener = container.listen(conversationProvider, (_, _) {});
    MessageService.setProviderContainer(container);
    service = MessageService.to;
    await ContactRepo().insert(
      ContactModel(peerId: '200', nickname: 'Synthetic peer'),
    );
    await MessageRetry.instance.debugWaitForIdle();
  });

  tearDown(() async {
    for (final repo in repos) {
      await repo.waitForFtsReindexForTest();
    }
    repos.clear();
    AckManager.to.dispose();
    listener.close();
    container.dispose();
    SqliteService.setDbForTest(null);
    await database.close();
  });

  test('online group WAL delivery commits tenure before ACK and rejects stale replay', () async {
    final repo = repoFor('C2G');
    final frame = <String, dynamic>{
      'id': 'journal-group-online',
      'type': 'C2G',
      'from': '200',
      'to': '300',
      'created_at': 1700000000000,
      'msg_type': 'text',
      'payload': {'content': 'new tenure'},
      'conv_seq': 4,
      'journal_event_id': 'c2g:online',
      'journal_member_epoch': '1',
      'journal_member_version': '3',
    };
    await database.execute(
      "CREATE TRIGGER fail_group_insert BEFORE INSERT ON msg_c2g "
      "BEGIN SELECT RAISE(ABORT, 'synthetic insert failure'); END",
    );
    expect(await service.persistInboundMessage(Map.of(frame)), isFalse);
    expect(
      await database.rawQuery(
        "SELECT name FROM sqlite_master WHERE name = 'local_group_journal_tenure'",
      ),
      isEmpty,
    );
    await database.execute('DROP TRIGGER fail_group_insert');
    expect(await service.persistInboundMessage(Map.of(frame)), isTrue);
    expect(await service.persistInboundMessage(Map.of(frame)), isTrue);
    expect(
      (await database.query('local_group_journal_tenure')).single['version'],
      '3',
    );
    expect(
      await service.persistInboundMessage({
        ...frame,
        'journal_member_version': '1',
      }),
      isFalse,
    );
    expect(
      await service.persistInboundMessage({
        ...frame,
        'id': 'stale-group-online',
        'journal_member_version': '1',
      }),
      isFalse,
    );
    expect(await repo.find('stale-group-online'), isNull);
    expect(await database.query(MessageRepo.c2gTable), hasLength(1));
  });

  test('WAL alias commits local effect before success and ignores delayed revisions', () async {
    await database.insert('group_member', {
      'group_id': '300',
      'user_id': '200',
      'status': 1,
      'alias': 'original',
      'created_at': 1700000000000,
    });
    Map<String, dynamic> frame(String digest, String revision, String alias) =>
        {
          'id': 's2cnotice:${digest * 64}',
          'type': 'S2C',
          'action': 'group_member_alias',
          'from': '200',
          'to': '100',
          'payload': {
            'gid': '300',
            'user_id': '200',
            'alias': alias,
            'description': '',
            'journal_member_epoch': '3',
            'journal_member_version': '5',
            'journal_subject_member_version': '1',
            'journal_control_seq': revision,
          },
        };
    Future<void> apply(Map<String, dynamic> data) =>
        MessageS2CService.switchS2C(data, propagateErrors: true);
    Future<String?> stored() async =>
        (await database.query('group_member')).single['alias'] as String?;
    final newest = frame('A', '9007199254740995', 'latest');
    await expectLater(apply(newest), throwsStateError);
    expect(await stored(), 'original');
    await database.transaction(
      (txn) => GroupJournalTenureStore.record(txn, '100', '300', (
        epoch: BigInt.from(3),
        version: BigInt.from(5),
      )),
    );
    await database.execute(
      "CREATE TRIGGER fail_alias_update BEFORE UPDATE OF alias ON group_member "
      "BEGIN SELECT RAISE(ABORT, 'synthetic alias failure'); END",
    );
    await expectLater(apply(newest), throwsA(anything));
    expect(await stored(), 'original');
    expect(
      await database.rawQuery(
        "SELECT name FROM sqlite_master WHERE name='local_group_journal_alias_revision'",
      ),
      isEmpty,
    );
    await database.execute('DROP TRIGGER fail_alias_update');
    await apply(newest);
    await apply(frame('B', '9007199254740994', 'stale'));
    expect(await stored(), 'latest');
    await database.transaction(
      (txn) => GroupJournalTenureStore.record(txn, '100', '300', (
        epoch: BigInt.from(3),
        version: BigInt.from(7),
      )),
    );
    await apply(frame('C', '9007199254740996', 'old tenure'));
    expect(await stored(), 'latest');
    expect(
      (await database.query('local_group_journal_alias_revision'))
          .single['revision'],
      '9007199254740995',
    );
  });

  tearDownAll(() {
    service.dispose();
    MessageRetry.instance.dispose();
    init.deviceId = originalDeviceId;
  });

  for (final type in ['C2C', 'C2G']) {
    for (final hasConversation in [false, true]) {
      test('$type delete persists without a page; conversation=$hasConversation', () async {
        final repo = repoFor(type);
        final id = 'delete-$type-$hasConversation';
        if (hasConversation) {
          final head = conversation(type)
            ..lastMsgId = id
            ..subtitle = 'deleteduniqueword'
            ..payload = {
              'text': 'deleteduniqueword',
              'last_read_auto_id': 7,
              'burn_enabled': true,
              'burn_after_ms': 30000,
              'member_generation_id': 'synthetic-generation',
              'authoritative': {
                'is_pinned': true,
                'last_msg': {'text': 'deleteduniqueword'},
              },
            };
          await ConversationRepo().insert(head);
        }
        await insert(repo, id, type: type, text: 'deleteduniqueword');
        await insert(
          repo,
          '$id-sibling',
          type: type,
          text: 'retaineduniqueword',
        );
        await repo.waitForFtsReindexForTest();
        final events = <ChatExtendEvent>[];
        final subscription = AppEventBus.on<ChatExtendEvent>().listen(
          events.add,
        );
        addTearDown(subscription.cancel);
        final frame = <String, dynamic>{
          'id': 'control-$id',
          'type': 'S2C',
          'action': type == 'C2C' ? 'c2c_del_everyone' : 'c2g_del_everyone',
          'from': 200,
          'to': 100,
          'payload': {
            'old_msg_id': id,
            if (type == 'C2G') 'to': 300 else 'peer_id': '100',
          },
        };
        await MessageS2CService.switchS2C(frame, propagateErrors: true);
        await pumpEventQueue();
        expect(await MessageRepo(tableName: repo.tableName).find(id), isNull);
        expect(await repo.find('$id-sibling'), isNotNull);
        expect(
          await database.rawQuery(
            'SELECT rowid FROM ${repo.tableName}_fts WHERE ${repo.tableName}_fts MATCH ?',
            ['deleteduniqueword'],
          ),
          isEmpty,
        );
        expect(
          await database.rawQuery(
            'SELECT rowid FROM ${repo.tableName}_fts WHERE ${repo.tableName}_fts MATCH ?',
            ['retaineduniqueword'],
          ),
          hasLength(1),
        );
        expect(
          events.where((event) => event.type == 'delete_msg'),
          hasLength(hasConversation ? 1 : 0),
        );
        if (hasConversation) {
          expect(events.single.payload['message_id'], id);
          final head = await ConversationRepo().findByPeerId(
            type,
            type == 'C2G' ? '300' : '200',
          );
          expect(head!.lastMsgId, '$id-sibling');
          expect(head.subtitle, 'retaineduniqueword');
          expect(head.payload.toString(), isNot(contains('deleteduniqueword')));
          expect(head.payload!['last_read_auto_id'], 7);
          expect(head.payload!['burn_enabled'], isTrue);
          expect(head.payload!['burn_after_ms'], 30000);
          expect(head.payload!['member_generation_id'], 'synthetic-generation');
          expect((head.payload!['authoritative'] as Map)['is_pinned'], isTrue);
        }
        // A fresh control ID replays the deletion through persistence again.
        await MessageS2CService.switchS2C({
          ...frame,
          'id': 'control-$id-replay',
        }, propagateErrors: true);
      });
    }
  }

  for (final action in [
    'c2c_del_everyone',
    'c2g_del_everyone',
    'c2g_del_for_me',
  ]) {
    test(
      '$action re-ACKs a committed delete after losing the first ACK',
      () async {
        final kind = action.startsWith('c2c') ? 'C2C' : 'C2G';
        final personal = action == 'c2g_del_for_me';
        final repo = repoFor(kind);
        final originalId = 'original-$action';
        final receiptId = 'receipt-$action';
        await ConversationRepo().insert(conversation(kind));
        await insert(repo, originalId, type: kind);
        await insert(repo, '$originalId-sibling', type: kind);

        final frame = <String, dynamic>{
          'id': receiptId,
          'type': 'S2C',
          'action': action.toUpperCase(),
          'from': personal ? '100' : '200',
          'to': personal ? '300' : '100',
          'payload': {
            'old_msg_id': originalId,
            if (kind == 'C2G' && !personal) 'to': '300',
          },
        };
        final events = <ChatExtendEvent>[];
        final updates = AppEventBus.on<ChatExtendEvent>().listen(events.add);
        addTearDown(updates.cancel);
        final acks = <String>[];
        final transport = AppEventBus.on<WebSocketMessageSendRequestEvent>()
            .where((e) => e.messageId == receiptId)
            .listen((e) => acks.add(e.message));
        addTearDown(transport.cancel);

        // Local persistence succeeds while the disconnected transport drops the ACK.
        // Install the socket-state listener before firing the synthetic disconnect.
        AckManager.to;
        AppEventBus.fire(
          const WebSocketStatusChangedEvent(status: 'disconnected'),
        );
        await pumpEventQueue();
        await MessageS2CService.switchS2C(frame, propagateErrors: true);
        await pumpEventQueue();
        expect(await repo.find(originalId), isNull);
        expect(acks, isEmpty);

        AppEventBus.fire(
          const WebSocketStatusChangedEvent(status: 'connected'),
        );
        await pumpEventQueue();
        await MessageS2CService.switchS2C(frame, propagateErrors: true);
        await pumpEventQueue();
        expect(acks, ['CLIENT_ACK,S2C,$receiptId,${init.deviceId}']);
        expect(events.where((e) => e.type == 'delete_msg'), hasLength(1));
        expect(await repo.find(originalId), isNull);
        expect(await repo.find('$originalId-sibling'), isNotNull);
      },
    );
  }

  for (final (action, actorDevice) in [
    ('C2C_DEL_EVERYONE', false),
    ('C2G_DEL_EVERYONE', false),
    ('C2G_DEL_FOR_ME', false),
    ('C2C_DEL_EVERYONE', true),
    ('C2G_DEL_EVERYONE', true),
  ]) {
    test(
      '$action ${actorDevice ? 'actor device ' : ''}precedes the original, survives SQLite reopen and preserves another peer',
      () async {
        final folder = await Directory.systemTemp.createTemp('s2c-delete-');
        final path = '${folder.path}/device.sqlite';
        final type = action.startsWith('C2C') ? 'C2C' : 'C2G';
        final group = type == 'C2G';
        final id = 'arrives-late-$action-$actorDevice';
        Database disk = await openFixtureDatabaseAtVersion(
          version: kInventoryCurrentDbVersion,
          path: path,
        );
        final repo = repoFor(type);
        try {
          SqliteService.setDbForTest(disk);
          await MessageS2CService.switchS2C({
            'id': 'early-$id',
            'type': 'S2C',
            'action': action,
            'from': action.endsWith('FOR_ME') || actorDevice ? '100' : '200',
            'to': '100',
            'payload': {
              'old_msg_id': id,
              if (group)
                'gid': '300'
              else
                'peer_id': actorDevice ? '200' : '100',
            },
          }, propagateErrors: true);
          await repo.waitForFtsReindexForTest();
          SqliteService.setDbForTest(null);
          await disk.close();
          disk = await databaseFactory.openDatabase(
            path,
            options: OpenDatabaseOptions(singleInstance: false),
          );
          SqliteService.setDbForTest(disk);
          SqliteService.to.clearQueryCache();
          final original = <String, dynamic>{
            'id': id,
            'type': type,
            'from': actorDevice ? '100' : '200',
            'to': group ? '300' : (actorDevice ? '200' : '100'),
            'created_at': 1700000000000,
            'msg_type': 'text',
            'payload': {'content': 'late'},
          };
          final differentAuthor = group
              ? {...original, 'from': '201'}
              : {...original, 'from': original['to'], 'to': original['from']};
          expect(
            await repo.localHideRequiresPfv3(id, frame: differentAuthor),
            action.endsWith('FOR_ME') ? isFalse : isNull,
          );
          // Both public ingress paths consume the old delivery without a new chat row.
          expect(await service.persistInboundMessage(Map.of(original)), isTrue);
          await service.processMessage(type, Map.of(original));
          expect(await repo.find(id), isNull);
          expect(await repo.batchInsertOfflineMessages([original]), [id]);
          expect(await repo.find(id), isNull);
          final other = {
            ...original,
            if (group)
              'to': '301'
            else if (actorDevice)
              'to': '201'
            else
              'from': '201',
          };
          expect(await repo.batchInsertOfflineMessages([other]), [id]);
          final visible = await repo.find(id);
          expect(visible?.fromId, other['from']);
          expect(visible?.toId, other['to']);
          final sibling = {...original, 'id': '$id-sibling'};
          expect(await repo.batchInsertOfflineMessages([sibling]), [
            sibling['id'],
          ]);
          expect(await repo.find('$id-sibling'), isNotNull);
        } finally {
          await repo.waitForFtsReindexForTest();
          SqliteService.setDbForTest(database);
          SqliteService.to.clearQueryCache();
          if (disk.isOpen) await disk.close();
          await folder.delete(recursive: true);
        }
      },
    );
  }

  for (final stored in [true, false]) {
    test(
      'actor C2C ${stored ? 'stored notice' : 'legacy echo'} deletes only its bound peer',
      () async {
        final repo = repoFor('C2C');
        final id = 'actor-original-$stored';
        final receipt = 'actor-delete-$stored';
        await insert(repo, id, outgoing: true);
        await insert(repo, '$id-sibling', outgoing: true);
        final acks = <String>[];
        final sub = AppEventBus.on<WebSocketMessageSendRequestEvent>()
            .where((e) => e.messageId == receipt)
            .listen((e) => acks.add(e.message));
        addTearDown(sub.cancel);
        AckManager.to;
        AppEventBus.fire(
          const WebSocketStatusChangedEvent(status: 'connected'),
        );
        await pumpEventQueue();
        await MessageS2CService.switchS2C({
          'id': receipt,
          'type': 'S2C',
          'action': 'C2C_DEL_EVERYONE',
          'from': '100',
          'to': stored ? '100' : '200',
          'payload': {'old_msg_id': id, if (stored) 'peer_id': '200'},
        }, propagateErrors: true);
        await pumpEventQueue();
        expect(acks, ['CLIENT_ACK,S2C,$receipt,${init.deviceId}']);
        expect(await repo.find(id), isNull);
        expect(await repo.find('$id-sibling'), isNotNull);
        final original = <String, dynamic>{
          'id': id,
          'type': 'C2C',
          'from': '100',
          'to': '200',
          'created_at': 1700000000000,
          'msg_type': 'text',
          'payload': {'content': 'original'},
        };
        expect(await repo.localHideRequiresPfv3(id, frame: original), isFalse);
        expect(await repo.batchInsertOfflineMessages([original]), [id]);
        expect(await repo.find(id), isNull);
        final other = {...original, 'to': '201'};
        expect(await repo.localHideRequiresPfv3(id, frame: other), isNull);
        expect(await repo.batchInsertOfflineMessages([other]), [id]);
        expect((await repo.find(id))?.toId, '201');
      },
    );
  }

  test('actor C2C self-notices reject missing, invalid or mismatched peer scopes without ACK', () async {
    final repo = repoFor('C2C');
    const id = 'actor-invalid-peer';
    await insert(repo, id, outgoing: true);
    final acks = <String?>[];
    final sub = AppEventBus.on<WebSocketMessageSendRequestEvent>()
        .where((e) => e.messageId?.startsWith('invalid-peer-') == true)
        .listen((e) => acks.add(e.messageId));
    addTearDown(sub.cancel);
    AckManager.to;
    AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
    await pumpEventQueue();
    final peers = <Object?>[
      null,
      '',
      '0',
      '100',
      '-200',
      '0200',
      '+200',
      ' 200',
      '200.0',
      200,
      <String, dynamic>{},
      '9223372036854775808',
      '201',
    ];
    final frames = [
      for (var i = 0; i < peers.length; i++)
        <String, dynamic>{
          'id': 'invalid-peer-$i',
          'type': 'S2C',
          'action': 'C2C_DEL_EVERYONE',
          'from': '100',
          'to': '100',
          'payload': {
            'old_msg_id': id,
            if (peers[i] != null) 'peer_id': peers[i],
          },
        },
    ];
    for (final frame in frames) {
      await expectLater(
        MessageS2CService.switchS2C(frame, propagateErrors: true),
        throwsFormatException,
      );
    }
    expect(
      await repo.batchInsertOfflineMessages(
        frames,
        onS2CMessage: (frame) =>
            MessageS2CService.switchS2C(frame, propagateErrors: true),
      ),
      isEmpty,
    );
    await pumpEventQueue();
    expect(acks, isEmpty);
    expect(await repo.find(id), isNotNull);
    expect(
      await repo.localHideRequiresPfv3(id, frame: {'from': '100', 'to': '200'}),
      isNull,
    );
  });

  test(
    'personal stored group notice uses the bound group from its payload',
    () async {
      const id = 'stored-personal-group-delete';
      final repo = repoFor('C2G');
      await insert(repo, id, type: 'C2G');
      final transport = <String>[];
      final ackSub = AppEventBus.on<WebSocketMessageSendRequestEvent>()
          .where((e) => e.messageId == id)
          .listen((e) => transport.add(e.message));
      addTearDown(ackSub.cancel);
      AckManager.to;
      AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
      await pumpEventQueue();
      final stored = {
        'id': id,
        'type': 'S2C',
        'action': 'C2G_DEL_FOR_ME',
        'from': '100',
        'to': '100',
      };
      for (final invalid in [
        {'old_msg_id': id},
        {'old_msg_id': id, 'gid': '300', 'to': '401'},
      ]) {
        await expectLater(
          MessageS2CService.switchS2C({
            ...stored,
            'payload': invalid,
          }, propagateErrors: true),
          throwsFormatException,
        );
      }
      await pumpEventQueue();
      expect(transport, isEmpty);
      expect(await repo.find(id), isNotNull);

      final applied = await repo.batchInsertOfflineMessages(
        [
          {
            ...stored,
            'payload': {'old_msg_id': id, 'gid': '300', 'to': '300'},
          },
        ],
        onS2CMessage: (frame) =>
            MessageS2CService.switchS2C(frame, propagateErrors: true),
      );
      expect(applied, [id]);
      expect(await repo.find(id), isNull);
    },
  );

  test(
    'moment mention retries after a failed write and survives replay',
    () async {
      final repo = repoFor('C2C');
      final mention = <String, dynamic>{
        'id': 'durable-mention',
        'type': 'S2C',
        'action': 'moment_at',
        'msg_type': '',
        'from': '0',
        'to': '100',
        'payload': {'moment_id': '9020000000000000001', 'author_uid': '200'},
      };
      Future<List<String>?> pull() => repo.batchInsertOfflineMessages(
        [mention],
        onS2CMessage: (event) =>
            MessageS2CService.switchS2C(event, propagateErrors: true),
      );

      SqliteService.setDbUnavailableForTest();
      await expectLater(
        MessageS2CService.switchS2C(mention, propagateErrors: true),
        throwsStateError,
      );
      SqliteService.setDbForTest(database);
      expect(await pull(), ['durable-mention']);
      MessageS2CService.resetS2CDedupForTest();
      expect(await pull(), ['durable-mention']);
      final rows = await MomentNotifyRepo().page(userId: '100');
      expect(rows.single.action, 'moment_at');
      expect(rows.single.momentId, '9020000000000000001');
      expect(rows.single.fromUid, '200');
    },
  );

  test(
    'schedule reminder retries with a stable native notification ID',
    () async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      AndroidFlutterLocalNotificationsPlugin.registerWith();
      const channel = MethodChannel(
        'dexterous.com/flutter/local_notifications',
      );
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final shown = <int>[];
      var reject = true;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'initialize') return true;
        if (call.method == 'getActiveNotifications') return [];
        if (call.method == 'show') {
          if (reject) {
            throw PlatformException(code: 'synthetic-notification-failure');
          }
          shown.add((call.arguments as Map)['id'] as int);
        }
        return null;
      });
      addTearDown(() {
        messenger.setMockMethodCallHandler(channel, null);
        debugDefaultTargetPlatformOverride = null;
      });
      final frame = <String, dynamic>{
        'id': 'durable-schedule',
        'type': 'S2C',
        'action': 'schedule_remind',
        'msg_type': '',
        'from': '0',
        'to': '100',
        'payload': {
          'schedule_id': 'sched_0123456789ABCDEF0123456789ABCDEF',
          'title': 'Synthetic schedule',
          'start_at': '2026-12-10T08:00:00Z',
        },
      };
      final repo = repoFor('C2C');
      Future<List<String>?> pull() => repo.batchInsertOfflineMessages(
        [frame],
        onS2CMessage: (event) =>
            MessageS2CService.switchS2C(event, propagateErrors: true),
      );
      expect(await pull(), isEmpty);
      reject = false;
      expect(await pull(), ['durable-schedule']);
      MessageS2CService.resetS2CDedupForTest();
      expect(await pull(), ['durable-schedule']);
      expect(shown, hasLength(2));
      expect(shown.toSet(), hasLength(1));
    },
  );

  test('channel role events persist the current role, including none', () async {
    var role = 2;
    var available = true;
    String encode(Object value) =>
        base64Url.encode(utf8.encode(jsonEncode(value))).replaceAll('=', '');
    FlutterSecureStorage.setMockInitialValues({
      'secure_token':
          '${encode({'alg': 'none'})}.${encode({'exp': 4102444800, 'uid': 100})}.test',
    });
    addTearDown(() => FlutterSecureStorage.setMockInitialValues({}));
    // The 503 answers below make the channel-role refresh arm the S2C recovery
    // timer. It must not outlive this test: once a later test has dropped its
    // HttpClient registration, the timer fails there and the runner blames
    // this test. Nothing in this file reads the offline cursors, so resetting
    // them only cancels that timer.
    addTearDown(MessageOfflineService.resetLocalCursors);
    final service = ChannelService.to;
    final interceptor = InterceptorsWrapper(
      onRequest: (options, handler) {
        expect(options.path, '/api/v1/channel/300');
        handler.resolve(
          Response<dynamic>(
            requestOptions: options,
            statusCode: 200,
            data: available
                ? {
                    'code': 0,
                    'payload': {
                      'id': '300',
                      'name': 'Synthetic',
                      'user_role': role,
                    },
                  }
                : {'code': 503, 'message': 'unavailable'},
          ),
        );
      },
    );
    service.api.dio.interceptors.add(interceptor);
    addTearDown(() => service.api.dio.interceptors.remove(interceptor));
    final repo = repoFor('C2C');
    Future<List<String>?> pull(
      String action,
      Map<String, dynamic> fields, {
      String? id,
    }) => repo.batchInsertOfflineMessages(
      [
        {
          'id': id ?? action,
          'type': 'S2C',
          'action': action,
          'msg_type': '',
          'from': '0',
          'to': '100',
          'payload': {'channel_id': '300', ...fields},
        },
      ],
      onS2CMessage: (event) =>
          MessageS2CService.switchS2C(event, propagateErrors: true),
    );
    expect(await pull('channel_admin_added', {'role': 2}), [
      'channel_admin_added',
    ]);
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 2);
    role = 1;
    expect(await pull('channel_admin_role_updated', {'role': 1}), [
      'channel_admin_role_updated',
    ]);
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 1);
    available = false;
    expect(await pull('channel_admin_removed', {}), isEmpty);
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 1);
    role = 0;
    available = true;
    expect(await pull('channel_admin_removed', {}), ['channel_admin_removed']);
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 0);
    MessageS2CService.resetS2CDedupForTest();
    final delayedGrant = {'role': 2, 'role_revision': '9007199254740993'};
    available = false;
    expect(await pull('channel_admin_added', delayedGrant), isEmpty);
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 0);
    available = true;
    expect(await pull('channel_admin_added', delayedGrant), [
      'channel_admin_added',
    ]);
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 0);

    available = false;
    expect(
      await pull('channel_admin_role_updated', {
        'role': 1,
        'role_revision': '9007199254740994',
        'current_role': 2,
        'current_role_revision': '9007199254740995',
      }, id: 's2cnotice:new'),
      ['s2cnotice:new'],
    );
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 2);
    MessageS2CService.resetS2CDedupForTest();
    expect(
      await pull('channel_admin_removed', {
        'role_revision': '9007199254740993',
        'current_role': 0,
        'current_role_revision': '9007199254740994',
      }, id: 's2cnotice:old'),
      ['s2cnotice:old'],
    );
    expect((await service.repo.getChannel('300'))?.userRole.toInt(), 2);
  });

  test(
    'group dissolution rolls back and defers ACK until cleanup succeeds',
    () async {
      FlutterSecureStorage.setMockInitialValues({});
      addTearDown(() => FlutterSecureStorage.setMockInitialValues({}));
      await database.insert('group', {
        'id': 301,
        'owner_uid': 100,
        'creator_uid': 100,
        'created_at': 1,
      });
      await database.insert('group_notice', {
        'id': 302,
        'group_id': 301,
        'user_id': 100,
        'created_at': 1,
      });
      await database.execute(
        "CREATE TRIGGER reject_group_delete BEFORE DELETE ON \"group\" BEGIN SELECT RAISE(ABORT, 'synthetic group failure'); END",
      );
      Future<List<String>?> pull() => repoFor('C2C').batchInsertOfflineMessages(
        [
          {
            'id': 's2cnotice:dissolution',
            'type': 'S2C',
            'action': 'group_dissolve',
            'from': '7',
            'to': '100',
            'payload': {'gid': '301', 'group_terminal_epoch': 1},
          },
        ],
        onS2CMessage: (event) =>
            MessageS2CService.switchS2C(event, propagateErrors: true),
      );
      expect(await pull(), isEmpty);
      expect(await database.query('group_notice'), hasLength(1));
      await database.execute('DROP TRIGGER reject_group_delete');
      expect(await pull(), ['s2cnotice:dissolution']);
      expect(await database.query('group_notice'), isEmpty);
      expect(await database.query('group'), isEmpty);
    },
  );

  test('WAL moment comment keeps its receipt pending until author storage succeeds', () async {
    const id = 's2cnotice:moment-comment';
    final frame = <String, dynamic>{
      'id': id,
      'type': 'S2C',
      'action': 'moment_comment',
      'from': '0',
      'to': '100',
      'payload': {
        'moment_id': 501,
        'comment_id': 502,
        'from_uid': 7,
        'author_uid': 100,
      },
    };
    Future<List<String>?> pull(Map<String, dynamic> event) =>
        repoFor('C2C').batchInsertOfflineMessages(
          [event],
          onS2CMessage: (message) =>
              MessageS2CService.switchS2C(message, propagateErrors: true),
        );
    await database.execute(
      "CREATE TRIGGER reject_moment_comment BEFORE INSERT ON moment_notify "
      "BEGIN SELECT RAISE(ABORT, 'test notice failure'); END",
    );
    expect(await pull(frame), isEmpty);
    await database.execute('DROP TRIGGER reject_moment_comment');
    expect(await pull(frame), [id]);
    MessageS2CService.resetS2CDedupForTest();
    expect(await pull(frame), [id]);
    final rows = await MomentNotifyRepo().page(userId: '100');
    expect(rows.single.commentId, '502');
    expect(
      await pull({
        ...frame,
        'id': 's2cnotice:wrong-author',
        'payload': {...frame['payload'] as Map, 'author_uid': 101},
      }),
      isEmpty,
    );
  });

  test('group notice persists an account-scoped refresh before ACK', () async {
    final acknowledged = await repoFor('C2C').batchInsertOfflineMessages(
      [
        {
          'id': 's2cnotice:group-refresh',
          'type': 'S2C',
          'action': 'group_notice_published',
          'from': '7',
          'to': '100',
          'payload': {'gid': '301', 'notice_id': '99', 'publisher_id': '7'},
        },
      ],
      onS2CMessage: (event) =>
          MessageS2CService.switchS2C(event, propagateErrors: true),
    );
    expect(acknowledged, ['s2cnotice:group-refresh']);
    expect(
      AccountPreferences.capture().readList(groupNoticeRefreshKey('301')),
      ['s2cnotice:group-refresh'],
    );
  });

  test('malformed group notice stays unacknowledged', () async {
    final acknowledged = await repoFor('C2C').batchInsertOfflineMessages(
      [
        {
          'id': 'group-notice-invalid',
          'type': 'S2C',
          'action': 'group_notice_published',
          'from': '7',
          'to': '100',
          'payload': {'notice_id': '99', 'publisher_id': '7'},
        },
      ],
      onS2CMessage: (event) =>
          MessageS2CService.switchS2C(event, propagateErrors: true),
    );
    expect(acknowledged, isEmpty);
  });

  test(
    'channel deletion rolls back and remains unacknowledged until retry',
    () async {
      await database.insert('channel', {
        'id': 301,
        'name': 'terminal',
        'creator_id': 100,
        'created_at': 1,
        'updated_at': 1,
      });
      await database.insert('channel_subscription', {
        'channel_id': 301,
        'subscribed_at': 1,
      });
      await database.execute(
        "CREATE TRIGGER reject_channel_delete BEFORE DELETE ON channel BEGIN SELECT RAISE(ABORT, 'synthetic channel failure'); END",
      );
      final frame = <String, dynamic>{
        'id': 's2cnotice:terminal',
        'type': 'S2C',
        'action': 'channel_deleted',
        'from': '0',
        'to': '100',
        'payload': {'channel_id': '301'},
      };
      Future<List<String>?> pull() => repoFor('C2C').batchInsertOfflineMessages(
        [frame],
        onS2CMessage: (event) =>
            MessageS2CService.switchS2C(event, propagateErrors: true),
      );
      expect(await pull(), isEmpty);
      expect(
        await database.query(
          'channel_subscription',
          where: 'channel_id = ?',
          whereArgs: [301],
        ),
        hasLength(1),
      );
      await database.execute('DROP TRIGGER reject_channel_delete');
      expect(await pull(), ['s2cnotice:terminal']);
      expect(await ChannelService.to.repo.getChannel('301'), isNull);
      expect(
        await database.query(
          'channel_subscription',
          where: 'channel_id = ?',
          whereArgs: [301],
        ),
        isEmpty,
      );
    },
  );

  test('malformed durable actions remain pending on both transports', () async {
    final repo = repoFor('C2C');
    const actions = [
      'channel_admin_added',
      'channel_admin_removed',
      'channel_admin_role_updated',
      'moment_at',
      'schedule_remind',
    ];
    final frames = [
      for (final action in [...actions, 'compatible_control'])
        <String, dynamic>{
          'id': 'pending-$action',
          'type': 'S2C',
          'action': action,
          'msg_type': '',
          'from': '0',
          'to': '100',
          'payload': <String, dynamic>{},
        },
    ];
    final ws = <String?>[];
    final sub = AppEventBus.on<WebSocketMessageSendRequestEvent>()
        .where((e) => e.messageId?.startsWith('pending-') == true)
        .listen((e) => ws.add(e.messageId));
    addTearDown(sub.cancel);
    AckManager.to;
    AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
    await pumpEventQueue();
    for (final frame in frames) {
      await MessageS2CService.switchS2C(frame);
      await MessageS2CService.switchS2C(frame);
    }
    await pumpEventQueue();
    expect(ws, ['pending-compatible_control', 'pending-compatible_control']);
    final http = await repo.batchInsertOfflineMessages(
      frames,
      onS2CMessage: (frame) =>
          MessageS2CService.switchS2C(frame, propagateErrors: true),
    );
    expect(http, ['pending-compatible_control']);
  });

  test(
    'offline batch keeps unknown content pending and ACKs compatible controls',
    () async {
      final repo = repoFor('C2C');
      final ids = await repo.batchInsertOfflineMessages(
        [
          for (final hasContent in [true, false])
            <String, dynamic>{
              'id': 'unknown-$hasContent',
              'type': 'S2C',
              'action': 'future_action',
              'from': '200',
              'to': '100',
              if (hasContent) 'msg_type': 'forward',
              'payload': <String, dynamic>{},
            },
        ],
        onS2CMessage: (data) =>
            MessageS2CService.switchS2C(data, propagateErrors: true),
      );
      expect(ids, ['unknown-false']);
    },
  );

  test(
    'personal group deletion rejects a different account before ACK',
    () async {
      final repo = repoFor('C2G');
      const id = 'private-group-delete-other-account';
      await insert(repo, id, type: 'C2G');
      final acks = <String>[];
      final transport = AppEventBus.on<WebSocketMessageSendRequestEvent>()
          .where((e) => e.messageId == id)
          .listen((e) => acks.add(e.message));
      addTearDown(transport.cancel);
      AckManager.to;
      AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
      await pumpEventQueue();
      await expectLater(
        MessageS2CService.switchS2C({
          'id': id,
          'type': 'S2C',
          'action': 'C2G_DEL_FOR_ME',
          'from': '200',
          'to': '300',
          'payload': {'old_msg_id': id},
        }, propagateErrors: true),
        throwsStateError,
      );
      await pumpEventQueue();
      expect(await repo.find(id), isNotNull);
      expect(acks, isEmpty);
    },
  );

  test(
    'delete failure rolls back and emits no successful deletion or ACK',
    () async {
      final repo = repoFor('C2C');
      const id = 'failed-delete';
      await insert(repo, id, text: 'rollbackword');
      await repo.waitForFtsReindexForTest();
      await database.execute(
        "CREATE TRIGGER reject_delete BEFORE DELETE ON msg_c2c BEGIN SELECT RAISE(ABORT, 'synthetic-delete-failure'); END",
      );
      final events = <ChatExtendEvent>[];
      final acks = <WebSocketMessageSendRequestEvent>[];
      final subscription = AppEventBus.on<ChatExtendEvent>().listen(events.add);
      final ackSubscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
          .listen(acks.add);
      addTearDown(subscription.cancel);
      addTearDown(ackSubscription.cancel);
      await expectLater(
        MessageS2CService.switchS2C({
          'id': 'control-failed-delete',
          'type': 'S2C',
          'action': 'c2c_del_everyone',
          'from': '200',
          'to': '100',
          'payload': {'old_msg_id': id},
        }, propagateErrors: true),
        throwsA(isA<DatabaseException>()),
      );
      await pumpEventQueue();
      expect(await repo.find(id), isNotNull);
      expect(
        await database.rawQuery(
          'SELECT rowid FROM msg_c2c_fts WHERE msg_c2c_fts MATCH ?',
          ['rollbackword'],
        ),
        hasLength(1),
      );
      expect(events, isEmpty);
      expect(acks, isEmpty);
    },
  );

  for (final action in ['not_a_friend', 'in_denylist']) {
    test(
      '$action marks the original outgoing row failed before retry removal',
      () async {
        final repo = repoFor('C2C');
        final id = 'rejected-$action';
        final conv = conversation('C2C')..lastMsgId = id;
        await ConversationRepo().insert(conv);
        await insert(
          repo,
          id,
          outgoing: true,
          status: IMBoyMessageStatus.sending,
        );
        final removals = <RemoveFromRetryQueueRequestedEvent>[];
        final subscription =
            AppEventBus.on<RemoveFromRetryQueueRequestedEvent>().listen(
              removals.add,
            );
        addTearDown(subscription.cancel);
        await MessageS2CService.switchS2C({
          'id': id,
          'type': 'S2C',
          'action': action,
          'from': 200,
          'to': 100,
          'payload': <String, dynamic>{},
        }, propagateErrors: true);
        await pumpEventQueue();
        expect((await repo.find(id))!.status, IMBoyMessageStatus.error);
        expect(
          (await ConversationRepo().findByPeerId('C2C', '200'))!.lastMsgStatus,
          IMBoyMessageStatus.error,
        );
        expect(
          await repo.pageRetryCandidates(
            statuses: [
              IMBoyMessageStatus.sending,
              IMBoyMessageStatus.pendingRetry,
            ],
            limit: 100,
          ),
          isEmpty,
        );
        expect(removals.single.messageType, 'C2C');
        expect(removals.single.reason, action);
      },
    );
  }

  test(
    'post-commit presentation failure retains the row and sends transport ACK',
    () async {
      const id = 'committed-ui-failure';
      notifier.failSnapshot = true;
      final dataEvents = <DataWrapperEvent<dynamic>>[];
      final acks = <WebSocketMessageSendRequestEvent>[];
      final dataSubscription = AppEventBus.on<DataWrapperEvent<dynamic>>()
          .listen(dataEvents.add);
      final ackSubscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
          .listen(acks.add);
      addTearDown(dataSubscription.cancel);
      addTearDown(ackSubscription.cancel);
      final frame = <String, dynamic>{
        'id': id,
        'type': 'C2C',
        'from': '100',
        'to': '200',
        'created_at': 1700000000000,
        'msg_type': 'text',
        'payload': {'text': 'synthetic committed message'},
      };
      await service.processMessage('C2C', Map.of(frame));
      await pumpEventQueue();
      expect(await repoFor('C2C').find(id), isNotNull);
      expect(acks.where((event) => event.messageId == id), hasLength(1));
      expect(
        dataEvents.where(
          (event) =>
              event.data is Map &&
              [
                'delete_message',
                'rollback_conversation',
              ].contains((event.data as Map)['action']),
        ),
        isEmpty,
      );
      await service.processMessage('C2C', Map.of(frame));
      expect(
        await database.query('msg_c2c', where: 'id = ?', whereArgs: [id]),
        hasLength(1),
      );
    },
  );

  test('uncommitted insert failure sends no transport ACK', () async {
    const id = 'uncommitted-message';
    await database.execute(
      "CREATE TRIGGER reject_insert BEFORE INSERT ON msg_c2c BEGIN SELECT RAISE(ABORT, 'synthetic-write-failure'); END",
    );
    final acks = <WebSocketMessageSendRequestEvent>[];
    final subscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
        .listen(acks.add);
    addTearDown(subscription.cancel);
    await service.processMessage('C2C', {
      'id': id,
      'type': 'C2C',
      'from': '100',
      'to': '200',
      'created_at': 1700000000000,
      'msg_type': 'text',
      'payload': {'text': 'synthetic failed message'},
    });
    await pumpEventQueue();
    expect(await repoFor('C2C').find(id), isNull);
    expect(acks, isEmpty);
  });

  test(
    'concurrent redelivery preserves committed state and conversation head',
    () async {
      const id = 'synthetic-inbound-race';
      final paused = _PausedInboundLookupDatabase(database, id);
      SqliteService.setDbForTest(paused);
      final acks = <WebSocketMessageSendRequestEvent>[];
      final subscription = AppEventBus.on<WebSocketMessageSendRequestEvent>()
          .listen(acks.add);
      addTearDown(subscription.cancel);
      final receiving = service.processMessage('C2C', {
        'id': id,
        'type': 'C2C',
        'from': '100',
        'to': '200',
        'created_at': 1700000000000,
        'msg_type': 'text',
        'payload': {'text': 'synthetic replay text'},
      });
      await paused.entered.future;
      try {
        final repo = repoFor('C2C');
        await insert(
          repo,
          id,
          outgoing: true,
          status: IMBoyMessageStatus.seen,
          text: 'synthetic locally edited text',
        );
        await database.update(
          repo.tableName,
          {'conv_seq': 17, 'accepted_at': 1700000000010},
          where: 'id = ?',
          whereArgs: [id],
        );
        await ConversationRepo().insert(
          conversation('C2C').copyWith(
            lastMsgId: id,
            lastMsgStatus: IMBoyMessageStatus.seen,
            subtitle: 'synthetic locally edited text',
            unreadNum: 4,
            payload: {'text': 'synthetic locally edited text'},
          ),
        );
      } finally {
        paused.release.complete();
      }
      await receiving;
      await pumpEventQueue();
      final rows = await database.query('msg_c2c');
      expect(rows, hasLength(1));
      expect(rows.single['status'], IMBoyMessageStatus.seen);
      expect(rows.single['payload'], contains('synthetic locally edited text'));
      expect(rows.single['conv_seq'], 17);
      expect(rows.single['accepted_at'], 1700000000010);
      final head = await ConversationRepo().findByPeerId('C2C', '200');
      expect(head!.subtitle, 'synthetic locally edited text');
      expect(head.lastMsgStatus, IMBoyMessageStatus.seen);
      expect(head.unreadNum, 4);
      expect(acks.where((event) => event.messageId == id), hasLength(1));
    },
  );

  test('read batch persists every status and emits every UI model', () async {
    final repo = repoFor('C2C');
    const ids = ['receipt-first', 'receipt-second', 'receipt-third'];
    final conv = conversation('C2C')..lastMsgId = ids.last;
    await ConversationRepo().insert(conv);
    for (final id in ids) {
      await insert(repo, id, outgoing: true);
    }
    final events = <DataWrapperEvent<dynamic>>[];
    final subscription = AppEventBus.on<DataWrapperEvent<dynamic>>().listen(
      events.add,
    );
    addTearDown(subscription.cancel);
    expect(
      await MessageActions.instance.handleActionMessage('message_read', {
        'type': 'C2C',
        'from': '200',
        'payload': {
          'msg_ids': [...ids, ids.first],
        },
      }),
      isTrue,
    );
    await pumpEventQueue();
    expect(
      (await repo.findByIds(ids)).map((message) => message.status),
      everyElement(IMBoyMessageStatus.seen),
    );
    final updates =
        events.where((event) => event.dataType == 'List<Message>').single.data
            as List<Message>;
    expect(updates.map((message) => message.id), unorderedEquals(ids));
    expect(
      updates.map((message) => message.status),
      everyElement(MessageStatus.seen),
    );
    expect(
      (await ConversationRepo().findByPeerId('C2C', '200'))!.lastMsgStatus,
      IMBoyMessageStatus.seen,
    );
  });

  test(
    'deleted and revoked read targets do not block healthy receipts',
    () async {
      final repo = repoFor('C2C');
      await insert(repo, 'receipt-before-missing', outgoing: true);
      await insert(
        repo,
        'receipt-revoked',
        outgoing: true,
        status: IMBoyMessageStatus.myRevoked,
      );
      expect(
        await MessageActions.instance.handleActionMessage('message_read', {
          'type': 'C2C',
          'from': '200',
          'payload': {
            'msg_ids': [
              'receipt-before-missing',
              'missing-target',
              'receipt-revoked',
            ],
          },
        }),
        isTrue,
      );
      expect(
        (await repo.find('receipt-before-missing'))!.status,
        IMBoyMessageStatus.seen,
      );
      expect(
        (await repo.find('receipt-revoked'))!.status,
        IMBoyMessageStatus.myRevoked,
      );
    },
  );
}
