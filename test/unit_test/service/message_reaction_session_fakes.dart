// 反应/编辑事务链的测试桩面：sqflite fake 与暂停编排事务。
// 由 message_reaction_session_test.dart 以 part 引入（同 library，共享私有名）。
part of 'message_reaction_session_test.dart';

class _ReactionDatabase implements Database {
  _ReactionDatabase(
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
    return action(_ReactionTransaction(this));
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
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) async => [];
  @override
  Future<int> rawUpdate(String sql, [List<Object?>? arguments]) async => 0;
  @override
  Future<int> rawDelete(String sql, [List<Object?>? arguments]) async => 0;
  @override
  Future<int> rawInsert(String sql, [List<Object?>? arguments]) async => 0;
  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) async => 1;
  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) async {}
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _ReactionTransaction implements Transaction {
  _ReactionTransaction(this.db);
  final _ReactionDatabase db;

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

  // 5d4d10459 起编辑/撤回事务链会触达 group_edit_versions / offline_group_edits
  // 的建表与 upsert（execute/rawQuery(PRAGMA)/rawInsert/getVersion）；fake 只需
  // 让这些 DDL/版本守卫按 no-op 语义通过，断言面保持不变。
  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) async {}
  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) => db.rawQuery(sql, arguments);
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
  // getVersion 并非 Transaction 成员（属 Database）；产品侧经动态派发调用，
  // 返 0 让 offline_group_edits 的版本守卫保持 <40 skip 语义。
  Future<int> getVersion() async => 0;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PausedEditDatabase implements Database {
  _PausedEditDatabase(
    this.inner, {
    this.beforeTransaction,
    this.pauseWrite = true,
  });
  final Database inner;
  final Future<void> Function()? beforeTransaction;
  final bool pauseWrite;
  int transactions = 0;
  final entered = Completer<void>();
  final release = Completer<void>();

  @override
  bool get isOpen => inner.isOpen;
  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction txn) action, {
    bool? exclusive,
  }) async {
    transactions++;
    if (transactions == 1) await beforeTransaction?.call();
    return inner.transaction(
      (txn) => action(
        pauseWrite ? _PausedEditTransaction(txn, entered, release) : txn,
      ),
      exclusive: exclusive,
    );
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
  }) {
    if (table == 'contact') {
      return Future.value([
        ContactModel(peerId: 200, nickname: 'Synthetic').toJson(),
      ]);
    }
    if (table == 'conversation') return Future.value([]);
    return inner.query(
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
  }

  @override
  Future<int> rawUpdate(String sql, [List<Object?>? arguments]) async => 0;
  @override
  Future<int> rawInsert(String sql, [List<Object?>? arguments]) async => 0;
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _PausedEditTransaction implements Transaction {
  _PausedEditTransaction(this.inner, this.entered, this.release);
  final Transaction inner;
  final Completer<void> entered;
  final Completer<void> release;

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
  }) => inner.query(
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
  }) async {
    final rows = await inner.update(
      table,
      values,
      where: where,
      whereArgs: whereArgs,
      conflictAlgorithm: conflictAlgorithm,
    );
    entered.complete();
    await release.future;
    return rows;
  }

  // 5d4d10459 起编辑事务内还会跑 archive_edit_version 建表等 DDL 与
  // 版本守卫；转发到真实 ffi 事务即可，暂停/放行语义只挂在 update 上。
  @override
  Future<void> execute(String sql, [List<Object?>? arguments]) =>
      inner.execute(sql, arguments);
  @override
  Future<List<Map<String, Object?>>> rawQuery(
    String sql, [
    List<Object?>? arguments,
  ]) => inner.rawQuery(sql, arguments);
  @override
  Future<int> rawInsert(String sql, [List<Object?>? arguments]) =>
      inner.rawInsert(sql, arguments);
  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) => inner.insert(table, values, conflictAlgorithm: conflictAlgorithm);
  // 同上：getVersion 非 Transaction 成员，转发真实事务的版本。
  Future<int> getVersion() => inner.getVersion();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
