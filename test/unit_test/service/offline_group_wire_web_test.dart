@TestOn('browser')
library;

import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_common/sqflite.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/web_writer_http_adapter.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/service/browser_sqlite_storage_bridge_web.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/message_offline.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/web_writer_gate.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';

const _groupMessageId = 'synthetic-offline-group-text';

// Observe the writer's ID lookup before SQLite deduplication can hide a replay.
class _OfflineWriteProbe implements Database, Transaction {
  _OfflineWriteProbe(this._database, this.lookups, [Transaction? txn])
    : _executor = txn ?? _database;

  final Database _database;
  final List<String> lookups;
  final DatabaseExecutor _executor;

  @override
  bool get isOpen => _database.isOpen;

  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction) action, {
    bool? exclusive,
  }) => _database.transaction(
    (txn) => action(_OfflineWriteProbe(_database, lookups, txn)),
    exclusive: exclusive,
  );

  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) {
    if (_executor != _database &&
        sql.endsWith('FROM msg_c2g WHERE id = ?') &&
        arguments?.single == _groupMessageId) {
      lookups.add(_groupMessageId);
    }
    return _executor.rawQuery(sql, arguments);
  }

  @override
  Future<int> rawUpdate(String sql, [List<Object?>? arguments]) =>
      _executor.rawUpdate(sql, arguments);

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) => _executor.insert(
    table,
    values,
    nullColumnHack: nullColumnHack,
    conflictAlgorithm: conflictAlgorithm,
  );

  @override
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
  }) => _executor.update(
    table,
    values,
    where: where,
    whereArgs: whereArgs,
    conflictAlgorithm: conflictAlgorithm,
  );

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
  }) => _executor.query(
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

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class OfflineAdapter implements HttpClientAdapter {
  static const offlinePath = '/api/v1/web/msg/offline';
  static const ackPath = '/api/v1/web/msg/offline_ack';
  final paths = <String>[];
  final ackPayloads = <Map<String, dynamic>>[];
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    paths.add(path);
    if (path == ackPath && options.method == 'POST') {
      ackPayloads.add(Map<String, dynamic>.from(options.data as Map));
      return ResponseBody.fromString(
        '{"code":0,"payload":{}}',
        200,
        headers: {
          'content-type': ['application/json'],
        },
      );
    }
    if (path != offlinePath || options.method != 'GET') {
      throw StateError('unexpected request ${options.method} $path');
    }
    return ResponseBody.fromString(
      '''
      {"code":0,"payload":{
        "c2g":{"list":[
          {"msg_id":"$_groupMessageId","from":9007199254740995,
           "to":9007199254740993,"msg_type":"text","created_at":1700000000123,
           "payload":{"text":"Chrome offline group message"}}
        ],"has_more":false,"next_last_msg_at":1700000000123},
        "s2c":{"list":[
          {"msg_id":"synthetic-offline-role","action":"group_member_role",
           "from":"1","to":"995011","payload":{
             "gid":9007199254740993,"user_id":9007199254740995,
             "role":3,"updated_at":42}}
        ],"has_more":false,"next_last_msg_at":1}
      }}
      ''',
      200,
      headers: {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  testWidgets(
    'raw offline group text is inserted once and role updates the exact member',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(builder: AppLoading.init(), home: const SizedBox()),
      );
      await tester.runAsync(() async {
        await prepareWebWriter();
        expect(isWebWriterReady, isTrue);
        SharedPreferences.setMockInitialValues({Keys.currentUid: '995011'});
        await StorageService.init();
        String encode(Object v) =>
            base64Url.encode(utf8.encode(jsonEncode(v))).replaceAll('=', '');
        FlutterSecureStorage.setMockInitialValues({
          'secure_token':
              '${encode({'alg': 'none'})}.${encode({'exp': 4102444800, 'uid': 995011})}.test',
        });
        // Keep the admitted bridge's process-global handler. Opening a legacy
        // Web factory here replaces it and correctly poisons the writer gate.
        final factory = browserSqliteStorageBridge.factory;
        final databaseName = SqliteService.databaseNameForUid('995011');
        await factory.deleteDatabase(databaseName);
        final db = (await SqliteService.to.db)!;
        // Observe every successful insert, even if a later insert replaces it.
        await db.execute('CREATE TABLE message_insert_log (id TEXT NOT NULL)');
        await db.execute(
          'CREATE TRIGGER log_group_message_insert AFTER INSERT ON msg_c2g '
          'BEGIN INSERT INTO message_insert_log (id) VALUES (NEW.id); END',
        );
        await db.insert('group_member', {
          'id': '1',
          'group_id': '9007199254740993',
          'user_id': '9007199254740995',
          'role': 1,
          'updated_at': 0,
          'created_at': 0,
        });
        expect(isWebWriterReady, isTrue);
        final container = ProviderContainer();
        MessageRepo.setProviderContainer(container);
        AppFeatureRegistry.replaceSnapshotForTest({'e2ee': false});
        final adapter = OfflineAdapter();
        final client = HttpClient(retryEnabled: false);
        // Synthetic wire bytes exercise the real decoder and offline handler.
        // Keep Web request/session and writer guards around this local adapter;
        // the production control router otherwise dispatches real Fetch.
        client.dio.httpClientAdapter = adapter;
        guardWebWriterDio(client.dio);
        serviceContainer.put(client);
        final service = MessageOfflineService.instance;
        final events = <GroupMemberRoleEvent>[];
        final sub = AppEventBus.on<GroupMemberRoleEvent>().listen(events.add);
        final lookups = <String>[];
        SqliteService.setDbForTest(_OfflineWriteProbe(db, lookups));
        try {
          final ok = await service.requestPull(
            source: 'synthetic_offline',
            force: true,
          );
          expect(isWebWriterReady, isTrue);
          expect(ok, isTrue);
          expect(lookups, [_groupMessageId]);
          final message = (await db.rawQuery(
            "SELECT id, CAST(from_id AS TEXT) AS sender, "
            "CAST(to_id AS TEXT) AS recipient, created_at, msg_type, "
            r"json_extract(payload, '$.text') AS body FROM msg_c2g",
          )).single;
          expect(message, {
            'id': _groupMessageId,
            'sender': '9007199254740995',
            'recipient': '9007199254740993',
            'created_at': 1700000000123,
            'msg_type': 'text',
            'body': 'Chrome offline group message',
          });
          expect(await db.query('message_insert_log'), [
            {'id': _groupMessageId},
          ]);
          final rows = await db.rawQuery(
            'SELECT role, updated_at FROM group_member WHERE group_id = ? AND user_id = ?',
            ['9007199254740993', '9007199254740995'],
          );
          expect(rows.single['role'], 3);
          expect(events.single.gid, '9007199254740993');
          expect(events.single.userId, '9007199254740995');
          expect(adapter.paths, [
            OfflineAdapter.offlinePath,
            OfflineAdapter.ackPath,
            OfflineAdapter.ackPath,
          ]);
          expect(adapter.ackPayloads.map((payload) => payload['type']), [
            'C2G',
            'S2C',
          ]);
          expect(adapter.ackPayloads.first['msg_ids'], [_groupMessageId]);
          expect(adapter.ackPayloads.last['msg_ids'], [
            'synthetic-offline-role',
          ]);
        } finally {
          await sub.cancel();
          service.onDispose();
          container.dispose();
          SqliteService.setDbForTest(null);
          await db.close();
          await factory.deleteDatabase(databaseName);
          client.dio.close(force: true);
          serviceContainer.clear();
          await AppFeatureRegistry.clear();
        }
      });
    },
    skip: const String.fromEnvironment('SQLITE_WASM_URL').isEmpty,
  );
}
