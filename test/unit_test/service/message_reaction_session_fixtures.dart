import 'dart:async';
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/model/contact_model.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

class ReactionDatabase implements Database {
  ReactionDatabase(
    this.phase, {
    this.fromId = 200,
    this.toId = 100,
    this.type = 'C2C',
  });
  final String phase;
  final int fromId;
  final int toId;
  final String type;
  Map<String, dynamic> payload = {'text': 'synthetic'};
  final entered = Completer<void>();
  final release = Completer<void>();
  int updates = 0;
  int conversationUpdates = 0;
  bool paused = false;
  int transactions = 0;
  int status = IMBoyMessageStatus.delivered;
  // These fixtures have no previously committed edits. Keep the version-table
  // schema/read contract without accepting unrelated SQL or version writes.
  static const _editVersionColumns = {
    'c2c_archive_edit_version': ['owner', 'message_id', 'edit_stamp'],
    'local_group_edit_version': [
      'owner',
      'group_id',
      'sender_id',
      'source_id',
      'edit_seq',
      'pending_text',
      'pending_at',
    ],
  };
  final _createdVersionTables = <String>{};
  @override
  bool get isOpen => true;
  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction txn) action, {
    bool? exclusive,
  }) {
    transactions++;
    if (transactions == 1 && phase == 'concurrent_revoke') {
      status = IMBoyMessageStatus.peerRevoked;
    } else if (transactions == 1 && phase == 'concurrent_reaction') {
      payload = {
        'text': 'synthetic',
        'reactions': {
          '👍': ['300'],
        },
      };
    }
    return action(ReactionTransaction(this));
  }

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
    if (_editVersionColumns.containsKey(table)) {
      if (!_createdVersionTables.contains(table)) {
        throw StateError('Edit version table has not been created: $table');
      }
      return [];
    }
    if (table == 'conversation' && phase == 'conversation') {
      entered.complete();
      await release.future;
      return [
        {
          'id': 1,
          'user_id': 100,
          'peer_id': '200',
          'type': 'C2C',
          'last_msg_id': 'synthetic-reaction',
          'msg_type': 'text',
        },
      ];
    }
    if (where?.contains('status') == true) return [];
    if (table == 'contact') {
      return [ContactModel(peerId: 200, nickname: 'Synthetic').toJson()];
    }
    if (!table.startsWith('msg_')) return [];
    if (phase == 'lookup' && !paused) {
      paused = true;
      entered.complete();
      await release.future;
    }
    return [
      MessageModel(
        'synthetic-reaction',
        autoId: 1,
        type: type,
        status: status,
        fromId: fromId,
        toId: toId,
        payload: payload,
        isAuthor: 0,
        conversationUk3: 'synthetic-reaction',
        msgType: 'text',
      ).toJson(),
    ];
  }

  @override
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    if (table == 'conversation') {
      conversationUpdates++;
      return 1;
    }
    updates++;
    if (phase == 'update') {
      entered.complete();
      await release.future;
    }
    payload = jsonDecode(values['payload']! as String) as Map<String, dynamic>;
    return 1;
  }

  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) async {
    for (final table in _editVersionColumns.keys) {
      if (sql.startsWith('CREATE TABLE IF NOT EXISTS $table ') &&
          (arguments == null || arguments.isEmpty)) {
        _createdVersionTables.add(table);
        return;
      }
    }
    throw UnsupportedError('Unexpected SQL in reaction fixture: $sql');
  }

  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) async {
    for (final table in _createdVersionTables) {
      if (sql == 'PRAGMA table_info($table)') {
        return [
          for (final name in _editVersionColumns[table]!) {'name': name},
        ];
      }
    }
    return [];
  }

  @override
  Future<int> rawUpdate(String sql, [List<Object?>? arguments]) async => 0;
  @override
  Future<int> rawDelete(String sql, [List<Object?>? arguments]) async => 0;
  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) async => 1;

  @override
  Future<int> rawInsert(String sql, [List<Object?>? arguments]) async => 0;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class ReactionTransaction implements Transaction {
  ReactionTransaction(this.db);
  final ReactionDatabase db;

  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) =>
      db.execute(sql, arguments);

  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) => db.rawQuery(sql, arguments);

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
  }) => db.query(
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
  Future<int> update(
    String table,
    Map<String, Object?> values, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
  }) => db.update(
    table,
    values,
    where: where,
    whereArgs: whereArgs,
    conflictAlgorithm: conflictAlgorithm,
  );

  @override
  Future<int> rawInsert(String sql, [List<Object?>? arguments]) =>
      db.rawInsert(sql, arguments);

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) => db.insert(table, values, conflictAlgorithm: conflictAlgorithm);

  // Return the pre-edit schema version so the offline-edit guard stays skipped.
  Future<int> getVersion() async => 0;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
