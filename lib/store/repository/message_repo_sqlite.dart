import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:imboy/store/repository/offline_message_payload.dart';
import 'package:imboy/store/repository/message_query_reader.dart';
import 'package:imboy/store/repository/message_repo_schema.dart';
import 'package:imboy/store/repository/offline_message_writer.dart';

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:imboy/component/helper/func.dart' as func_helper;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/model/message_columns.dart';
import 'package:imboy/store/repository/message_fts_repo.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/modules/messaging/infrastructure/message_repository.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';
import 'package:imboy/service/app_logger.dart';
import 'package:imboy/service/migrations/upgrade_edges_v38_fts.dart'
    show ftsTextContentSql;
import 'package:synchronized/synchronized.dart';

// W-W2 拆分：主文件保留 MessageRepo 类（类名/公开 API/schema 常量转发不变），
// 按业务域拆出 part：FTS 索引域、服务端排序补齐域、个人云端历史域。
part 'message_repo_sqlite_fts.dart';
part 'message_repo_sqlite_server_order.dart';
part 'message_repo_sqlite_personal_history.dart';

class MessageRepo implements MessageRepository {
  static final _ftsReindexLock = Lock();
  final _ftsReindexTasks = <Future<void>>{};

  @visibleForTesting
  Future<void> waitForFtsReindexForTest() async {
    while (_ftsReindexTasks.isNotEmpty) {
      await Future.wait(_ftsReindexTasks.toList());
    }
  }

  // 表名/列名常量与 defaultColumns/c2cColumns 已拆至 message_repo_schema.dart；
  // 此处 static 转发（const 编译期内联，final 引用同一实例），保持既有
  // `MessageRepo.xxx` 调用面与导入兼容（W6 拆分，行为零变化）。
  static const String c2cTable = MessageRepoSchema.c2cTable;
  static const String c2gTable = MessageRepoSchema.c2gTable;
  static const String c2sTable = MessageRepoSchema.c2sTable;
  static const String s2cTable = MessageRepoSchema.s2cTable;

  static const String autoId = MessageRepoSchema.autoId;
  static const String id = MessageRepoSchema.id;
  static const String type = MessageRepoSchema.type;
  static const String from = MessageRepoSchema.from;
  static const String to = MessageRepoSchema.to;
  static const String payload = MessageRepoSchema.payload;
  static const String createdAt = MessageRepoSchema.createdAt;
  static const String conversationUk3 = MessageRepoSchema.conversationUk3;
  static const String status = MessageRepoSchema.status;
  static const String isAuthor = MessageRepoSchema.isAuthor;
  static const String topicId = MessageRepoSchema.topicId;
  static const String msgType = MessageRepoSchema.msgType;
  static const String action = MessageRepoSchema.action;
  static const String e2ee = MessageRepoSchema.e2ee;

  static final List<String> defaultColumns = MessageRepoSchema.defaultColumns;
  static final List<String> c2cColumns = MessageRepoSchema.c2cColumns;

  // 共享 ProviderContainer — 必须通过 setProviderContainer 注入，否则 UI 状态不同步
  // 初始值为 null，防止创建与根容器状态不同步的孤立容器
  static ProviderContainer? _providerContainer;

  /// 注入应用级 ProviderContainer（由 MessageService.setProviderContainer 级联调用）
  static void setProviderContainer(ProviderContainer container) {
    _providerContainer = container;
  }

  /// 获取已注入的容器，未注入时抛出断言错误
  static ProviderContainer get _container {
    assert(
      _providerContainer != null,
      'MessageRepo: ProviderContainer 未注入，请先调用 setProviderContainer',
    );
    return _providerContainer!;
  }

  // 当前活动的会话 UK3（用于离线消息同步时判断是否需要触发消息事件）
  static String? _currentActiveConversationUk3;

  /// 设置当前活动的会话 UK3
  /// 由聊天页面在打开/关闭时调用
  static void setCurrentActiveConversationUk3(String? uk3) {
    _currentActiveConversationUk3 = uk3;
  }

  /// 获取当前活动的会话 UK3
  static String? get currentActiveConversationUk3 =>
      _currentActiveConversationUk3;

  final SqliteService _db = SqliteService.to;
  MessageQueryReader get _reader => MessageQueryReader(
    db: _db,
    tableName: tableName,
    defaultColumns: defaultColumns,
    c2cColumns: c2cColumns,
  );

  @override
  final String tableName;

  MessageRepo({required this.tableName}) {
    // 验证表名是否合法
    if (!_isTableAllowed(tableName)) {
      throw ArgumentError('Invalid table name: $tableName');
    }
  }

  /// 获取实际使用的表名。
  /// 项目未发布，统一使用当前版本标准表名。
  @override
  Future<String> getActualTableName() async {
    return tableName;
  }

  // 数据验证：验证必填字段
  bool _validateMessageData(MessageModel msg) {
    // 验证 ID 不为空
    if (msg.id.isEmpty) {
      return false;
    }

    // 验证 fromId 和 toId
    if (msg.fromId == '0') {
      return false;
    }

    if (msg.toId == '0') {
      return false;
    }

    // 验证 conversationUk3
    if (msg.conversationUk3.isEmpty) {
      return false;
    }

    // 验证时间戳在合理范围内 (2000-01-01 到 2100-01-01)
    // W8-A1：created_at 缺失/不可解析（如入站 frame 为 RFC3339 串时
    // parseModelInt 落 0 哨兵，绝不回填 now 伪造发送时间）——0 是合法
    // 哨兵值，消息不得因时间戳缺失被整体丢弃（J16.a 真机旅程实测入站
    // C2C 首消息因此被 ArgumentError 静默丢弃）；仅拒绝明显越界的非 0 值。
    if (msg.createdAt != 0 &&
        (msg.createdAt < 946684800000 || msg.createdAt > 4102444800000)) {
      return false;
    }

    // 验证状态值
    if (msg.status != null && (msg.status! < 0 || msg.status! > 100)) {
      return false;
    }

    return true;
  }

  // 验证表名是否在白名单中（白名单与映射逻辑在 MessageRepoSchema）
  static bool _isTableAllowed(String tableName) {
    return MessageRepoSchema.isTableAllowed(tableName);
  }

  static String getTableName(String type) =>
      MessageRepoSchema.getTableName(type);

  /// 跨表更新消息状态（遍历 C2C/C2G/C2S 查找消息并更新）
  ///
  /// 返回 true 表示当前会话找到并更新成功；未找到或会话失效返回 false。
  /// 会话失效时停止后续表更新，不回滚已开始的写入。
  static Future<bool> updateStatusInAnyTable(
    String messageId,
    int status,
  ) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    bool isCurrent() =>
        uid.isNotEmpty &&
        session.currentUid == uid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!isCurrent()) return false;
    try {
      final db = SqliteService.to;
      for (final tableType in ['C2C', 'C2G', 'C2S']) {
        if (!isCurrent()) return false;
        final tb = getTableName(tableType);
        final updated = await db.update(
          tb,
          {MessageRepo.status: status},
          where: '${MessageRepo.id} = ?',
          whereArgs: [messageId],
        );
        if (!isCurrent()) return false;
        if (updated > 0) return true;
      }
      return false;
    } on Exception catch (e) {
      func_helper.iPrint(
        '[MessageRepo] updateStatusInAnyTable failed id=$messageId '
        'status=$status error=${e.runtimeType}',
      );
      return false;
    }
  }

  // 插入一条数据
  @override
  Future<MessageModel> insert(
    MessageModel msg, {
    Transaction? txn,
    bool outbound = false,
    bool attachmentCommit = false,
  }) async {
    if (txn == null) {
      if (attachmentCommit) {
        throw StateError('attachment commit requires transaction');
      }
      final result = await _db.transaction(
        (tx) => insert(msg, txn: tx, outbound: outbound),
      );
      _db.clearQueryCache();
      return result;
    }
    final session = UserRepoLocal.to;
    final ownerUid = session.currentUid;
    final generation = session.sessionGeneration;
    // 数据验证
    if (!_validateMessageData(msg)) {
      throw ArgumentError('Invalid message data');
    }

    // 使用 getTableName 获取表名（支持 v2.0 新表名）
    final msgType = (msg.type?.isNotEmpty == true)
        ? msg.type!
        : 'C2C'; // 默认为 C2C
    final targetTableName = MessageRepo.getTableName(msgType);

    if (outbound && !attachmentCommit) {
      final active = await txn.query(
        'attachment_upload_task',
        columns: ['id'],
        where:
            'anchor_msg_id = ? AND user_id = ? AND business_intent IS NOT NULL',
        whereArgs: [msg.id, msg.fromId.toString()],
        limit: 1,
      );
      if (active.isNotEmpty) {
        throw StateError('attachment message requires atomic outbox commit');
      }
    }

    final count = await txn
        .rawQuery(
          'SELECT COUNT(*) as count FROM $targetTableName WHERE id = ?',
          [msg.id],
        )
        .then((result) => result.first['count'] as int?);
    if (count == 0 && outbound) {
      final tables = await txn.rawQuery(
        "SELECT name FROM sqlite_master WHERE type = 'table' AND name IN (?, ?, ?)",
        ['attachment_send_gate', 'message_send_attempt', 'server_ack_receipt'],
      );
      for (final table in tables) {
        final used = await txn.query(
          table['name'] as String,
          columns: ['anchor'],
          where: 'user_id = ? AND anchor = ?',
          whereArgs: [msg.fromId.toString(), msg.id],
          limit: 1,
        );
        if (used.isNotEmpty) {
          throw StateError('outbound message identity already used');
        }
      }
    }
    await _redactQuoteForStoredSource(msg, txn);
    if (count == 0) {
      Map<String, dynamic> insert = {
        'auto_id': null,
        MessageRepo.id: msg.id,
        MessageRepo.type: msg.type,
        MessageRepo.from: msg.fromId,
        MessageRepo.to: msg.toId,
        MessageRepo.payload: json.encode(msg.payload),
        MessageRepo.createdAt: msg.createdAt,
        MessageRepo.isAuthor: msg.isAuthor,
        MessageRepo.topicId: msg.topicId,
        MessageRepo.conversationUk3: msg.conversationUk3,
        MessageRepo.status: msg.status,
        // v2.0 新增字段
        MessageRepo.msgType: msg.msgType ?? '',
        MessageRepo.action: msg.action,
        MessageRepo.e2ee: msg.e2ee != null ? json.encode(msg.e2ee) : '',
      };
      insert[MessageColumns.senderDid] = msg.senderDid;
      // DEF-SYN01-ORDER-NOCONV-1（选项B切片）：live 落库随行写入 wire 下发
      // 的 conv_seq（模型经 MessageModel.parseConvSeq 保真解析）。仅 insert
      // （新行）触达本分支；已存在行走 save→update，不触碰该列。NULL=服务端
      // 尚未给出（出站待 ACK / 存量旧行），绝不本地伪造；与 offline/archive
      // 写入点（offline_message_writer parseServerOrderFacts）同口径，权威值
      // 后续仍可由 backfillServerOrderFacts 对 NULL 行幂等补齐。
      if (msg.convSeq != null && msg.convSeq! > 0) {
        insert[MessageColumns.convSeq] = msg.convSeq;
      }
      _normalizeSenderDid(insert, targetTableName);
      // Inbound redelivery must never REPLACE an existing row or its metadata.
      final insertedId = await txn.insert(
        targetTableName,
        insert,
        conflictAlgorithm: outbound
            ? ConflictAlgorithm.abort
            : ConflictAlgorithm.ignore,
      );
      if (outbound && targetTableName == MessageRepo.c2sTable) {
        await txn.execute(
          'CREATE TABLE IF NOT EXISTS c2s_message_peer '
          '(user_id TEXT NOT NULL, message_id TEXT NOT NULL, auto_id INTEGER NOT NULL, peer TEXT NOT NULL, '
          'PRIMARY KEY(user_id, message_id))',
        );
        await txn.insert('c2s_message_peer', {
          'user_id': msg.fromId,
          'message_id': msg.id,
          'auto_id': insertedId,
          'peer': msg.toId,
        });
      }

      if (session.currentUid == ownerUid &&
          session.isCurrentSession(generation) &&
          !session.isClearingSession) {
        _scheduleFtsReindex(msg.id, targetTableName);
      }
    }
    return msg;
  }

  // Only C2C has a physical sender_did column. C2G retains context in e2ee.
  static void _normalizeSenderDid(Map<String, dynamic> data, String table) {
    if (table == c2cTable) {
      if (data[MessageColumns.senderDid] == null ||
          data[MessageColumns.senderDid] == '') {
        data.remove(MessageColumns.senderDid);
      }
      return;
    }
    final did = data.remove(MessageColumns.senderDid);
    if (table != c2gTable || did == null || did == '') return;
    final raw = data[e2ee];
    final envelope = raw is String && raw.isNotEmpty ? jsonDecode(raw) : raw;
    if (envelope is Map) {
      data[e2ee] = jsonEncode({
        ...envelope,
        MessageModel.localSenderDidKey: did,
      });
    }
  }

  // 更新信息
  @override
  Future<int> update(Map<String, dynamic> data, {Transaction? txn}) async {
    final session = UserRepoLocal.to;
    final ownerUid = session.currentUid;
    final generation = session.sessionGeneration;
    final updateData = Map<String, dynamic>.from(data);
    final targetId = updateData[MessageRepo.id];
    if (tableName == c2gTable &&
        updateData[MessageColumns.senderDid] != null &&
        !updateData.containsKey(e2ee)) {
      final rows = txn != null
          ? await txn.query(
              tableName,
              columns: [e2ee],
              where: 'id = ?',
              whereArgs: [targetId],
              limit: 1,
            )
          : await _db.query(
              tableName,
              columns: [e2ee],
              where: 'id = ?',
              whereArgs: [targetId],
              limit: 1,
            );
      if (rows.isNotEmpty) updateData[e2ee] = rows.first[e2ee];
    }
    _normalizeSenderDid(updateData, tableName);
    final msgId = targetId?.toString() ?? '';
    // payload: Map -> JSON 字符串
    if (updateData.containsKey(MessageRepo.payload) &&
        updateData[MessageRepo.payload] is Map<String, dynamic>) {
      updateData[MessageRepo.payload] = jsonEncode(
        updateData[MessageRepo.payload],
      );
    }
    // e2ee: Map -> JSON 字符串（数据库存储需要字符串格式）
    if (updateData.containsKey(MessageRepo.e2ee) &&
        updateData[MessageRepo.e2ee] is Map<String, dynamic>) {
      updateData[MessageRepo.e2ee] = jsonEncode(updateData[MessageRepo.e2ee]);
    }
    // 移除主键 id，因为 SQLite 不允许更新主键
    updateData.remove(MessageRepo.id);
    updateData.remove(MessageRepo.autoId);

    func_helper.iPrint("message_repo/update $tableName ;");
    final bool ftsTracked =
        (tableName == MessageRepo.c2cTable ||
            tableName == MessageRepo.c2gTable) &&
        msgId.isNotEmpty &&
        (updateData.containsKey(MessageRepo.payload) ||
            updateData.containsKey(MessageRepo.status));
    // v37/v39：FTS 索引全部经由会话守卫的延迟重索引任务维护，保证
    // 账号切换后零语句、事务内 FTS 可见性不变、回滚零残留。但 contentless
    // FTS 无法事后回查列值，清索引需要行更新**之前**的旧文本，因此这里
    // 仅预读旧值（best-effort，读不到时任务退化为按当前行值清理）。
    _FtsRowSnapshot? ftsOldRow;
    if (ftsTracked && txn == null) {
      ftsOldRow = await _ftsReadRowSnapshot(msgId);
    }
    final int updatedRows;
    if (txn != null) {
      updatedRows = await txn.update(
        tableName,
        updateData,
        where: '${MessageRepo.id} = ?',
        whereArgs: [targetId],
      );
    } else {
      updatedRows = await _db.update(
        tableName,
        updateData,
        where: '${MessageRepo.id} = ?',
        whereArgs: [targetId],
      );
    }
    // Re-read only after a successful write, retaining the original session.
    if (updatedRows > 0 &&
        ftsTracked &&
        session.currentUid == ownerUid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession) {
      _scheduleFtsReindex(
        msgId,
        tableName,
        oldText: ftsOldRow?.textContent,
        oldConversationUk3: ftsOldRow?.conversationUk3,
      );
    }
    return updatedRows;
  }

  /// 预读消息行旧值（清 contentless 索引行所需），失败返回 null。
  Future<_FtsRowSnapshot?> _ftsReadRowSnapshot(String msgId) async {
    try {
      final rows = await _db.rawQuery(
        'SELECT ${MessageRepo.autoId}, ${MessageRepo.payload}, '
        '${MessageRepo.msgType}, ${MessageRepo.conversationUk3} '
        'FROM $tableName WHERE ${MessageRepo.id} = ?',
        [msgId],
        false,
      );
      if (rows.isEmpty) return null;
      final row = rows.first;
      Map<String, dynamic> payloadMap = {};
      final rawPayload = row[MessageRepo.payload];
      if (rawPayload is String && rawPayload.isNotEmpty) {
        try {
          final decoded = jsonDecode(rawPayload);
          if (decoded is Map<String, dynamic>) payloadMap = decoded;
        } on Object {
          // 非法 JSON：按空 payload 处理
        }
      }
      return _FtsRowSnapshot(
        textContent: MessageFtsRepo.extractTextContent(
          row[MessageRepo.msgType]?.toString() ?? '',
          payloadMap,
        ),
        conversationUk3: row[MessageRepo.conversationUk3]?.toString() ?? '',
      );
    } on Object {
      // 预读失败不阻断更新；延迟任务退化为按更新后的行值清理。
      return null;
    }
  }

  /// 按 WHERE 范围批量清掉 FTS 索引行（必须在消息行删除**之前**调用，
  /// 'delete' 命令需要从行内读取建索引时的原值）。
  ///
  /// 清理采用双分支 best-effort（单条与批量删除共用）：
  /// 优先按 rowid 集合直接 DELETE（常规 FTS5 表命中即删）；contentless
  /// 表命中已有行会抛错，此时回退为单条批量 `'delete'` 命令，从消息行
  /// 读取原 payload/msg_type/status（与 v38 删除触发器同源表达式，见
  /// [ftsTextContentSql]；`text_content != ''` 过滤与 v38 content view
  /// 语义一致，只对建立过索引的行发 'delete'）。两条语句均带
  /// 集中模式 guard：仅 v38 草稿由触发器跟随；v39 仍由 repo 维护。
  /// 失败仅记录，不阻断主删除。
  Future<void> _ftsRemoveStaleIndexRange(
    String where,
    List<Object?> whereArgs, {
    Transaction? txn,
  }) async {
    final ftsTable = '${tableName}_fts';
    const guard = messageFtsRepositoryMaintenanceGuardSql;
    try {
      final DatabaseExecutor? db = txn ?? await _db.db;
      if (db == null) return;
      try {
        await db.rawUpdate(
          'DELETE FROM $ftsTable '
          'WHERE rowid IN (SELECT ${MessageRepo.autoId} FROM $tableName '
          'WHERE $where) AND $guard',
          whereArgs,
        );
        return;
      } on Object {
        // contentless 表命中已有行时 DELETE 会抛错 → 回退 'delete' 命令。
      }
      await db.rawUpdate(
        "INSERT INTO $ftsTable($ftsTable, rowid, id, conversation_uk3, text_content) "
        "SELECT 'delete', ${MessageRepo.autoId}, ${MessageRepo.id}, "
        '${MessageRepo.conversationUk3}, ${ftsTextContentSql('')} '
        'FROM $tableName WHERE ($where) '
        "AND ${ftsTextContentSql('')} != '' AND $guard",
        whereArgs,
      );
    } on Object catch (e) {
      AppLogger.error(
        '[message_repo_sqlite] FTS stale range cleanup failed: '
        'errType=${e.runtimeType}',
      );
    }
  }

  /// 【新增 H3】带条件的更新操作（CAS - Compare-And-Set）
  ///
  /// 用于防止竞态条件，只更新符合特定条件的记录
  ///
  /// [data] 要更新的数据
  /// [where] WHERE 子句
  /// [whereArgs] WHERE 参数
  /// [txn] 可选的事务对象
  ///
  /// 返回更新的行数（如果为 0，说明没有符合条件的记录）
  @override
  Future<int> updateWithConditions(
    Map<String, dynamic> data, {
    String? where,
    List<dynamic>? whereArgs,
    Transaction? txn,
  }) async {
    // payload: Map -> JSON 字符串
    if (data.containsKey(MessageRepo.payload) &&
        data[MessageRepo.payload] is Map<String, dynamic>) {
      data[MessageRepo.payload] = jsonEncode(data[MessageRepo.payload]);
    }
    // e2ee: Map -> JSON 字符串
    if (data.containsKey(MessageRepo.e2ee) &&
        data[MessageRepo.e2ee] is Map<String, dynamic>) {
      data[MessageRepo.e2ee] = jsonEncode(data[MessageRepo.e2ee]);
    }
    // 移除主键 id
    final updateData = Map<String, dynamic>.from(data);
    updateData.remove(MessageRepo.id);
    updateData.remove(MessageRepo.autoId);

    func_helper.iPrint(
      "message_repo/updateWithConditions $tableName ; where: $where",
    );
    if (txn != null) {
      return await txn.update(
        tableName,
        updateData,
        where: where,
        whereArgs: whereArgs,
      );
    } else {
      return await _db.update(
        tableName,
        updateData,
        where: where,
        whereArgs: whereArgs,
      );
    }
  }

  // 存在就更新，不存在就插入
  @override
  Future<int?> save(MessageModel obj, {Transaction? txn}) async {
    if (txn == null && obj.type == 'C2C' && obj.msgType == 'quote') {
      final result = await _db.transaction((tx) => save(obj, txn: tx));
      _db.clearQueryCache();
      return result;
    }
    int? count;
    if (txn != null) {
      final result = await txn.rawQuery(
        'SELECT COUNT(*) as count FROM $tableName WHERE id = ?',
        [obj.id],
      );
      count = (result.first['count'] as int?);
    } else {
      count = await _db.count(
        tableName,
        where: '${MessageRepo.id} = ?',
        whereArgs: [obj.id],
      );
    }
    if (count == null || count == 0) {
      await insert(obj, txn: txn);
    } else {
      if (txn != null) await _redactQuoteForStoredSource(obj, txn);
      Map<String, dynamic> data = obj.toJson();
      data.remove(MessageRepo.autoId);
      await update(data, txn: txn);
    }
    // debugPrint("> on MessageRepo/save count:$count; id: $obj.id");
    return count;
  }

  /// R07 phase1：按 msg_id 幂等补齐服务端权威排序事实（conv_seq /
  /// 首次 accepted_at）。
  ///
  /// 合同（R07-7 库层验证）：
  /// - 仅当对应列为 NULL 时写入传入值；已有值（含此前写入的可信接受值）
  ///   一律不覆盖；
  /// - 正文/密文（payload/e2ee）、附件引用、原始发送时间（created_at）、
  ///   status 等其余列**一律不动**；不触碰 conversation 表（**不重复增加
  ///   未读**）；行数不变（不插行不删行）；
  /// - 传入值必须来自可信 archive/offline/ACK 数据；本函数不校验来源，
  ///   也不回填 now（接线属 R07-wire）；
  /// - 幂等：重复调用结果一致（先读后判无可补字段即返回，不触碰库；
  ///   需要写入时用 COALESCE 仅补 NULL 列）。
  ///
  /// 返回 [ServerOrderBackfillResult]：rowExists=false 表示该 msg_id 在
  /// 本表无行（调用方应走正常落库路径而非补齐）。
  ///
  /// ## txn 语义（W8-B3，审查 P2 如实标注）
  ///
  /// - `txn != null`（**生产合同**）：读-判-写三步在调用方事务内原子完成。
  ///   生产唯一调用方 offline_message_writer 去重分支即此形态。
  /// - `txn == null`：**best-effort**——三步各自独立执行（读经 `_db`
  ///   禁缓存直查，写经 `_db.execute` 自动提交），跨连接并发下存在
  ///   "读到 NULL → 他人已补 → 再 COALESCE 写入"的交错窗口。因写入
  ///   本身是 COALESCE-only（仅补 NULL 列），并发交错最坏结果是重复
  ///   尝试同值写入，不会覆盖已有可信值；返回标志按本次读判+执行结果
  ///   给出，**不保证与并发写者的最终库状态一致**。该形态仅供测试/
  ///   诊断单点调用，不承担并发正确性。
  Future<ServerOrderBackfillResult> backfillServerOrderFacts({
    required String msgId,
    int? convSeq,
    int? acceptedAt,
    Transaction? txn,
  }) async => _backfillServerOrderFactsImpl(
    this,
    msgId: msgId,
    convSeq: convSeq,
    acceptedAt: acceptedAt,
    txn: txn,
  );

  @override
  Future<List<MessageModel>> pageForConversation(
    String uk3,
    int nextAutoId,
    int size, {
    bool includeConversationSequence = false,
  }) => _reader.pageForConversation(
    uk3,
    nextAutoId,
    size,
    includeConversationSequence: includeConversationSequence,
  );

  Future<List<MessageModel>> pageContextForConversation(
    String uk3,
    int anchorAutoId,
    int size, {
    bool newer = false,
  }) =>
      _reader.pageContextForConversation(uk3, anchorAutoId, size, newer: newer);

  @override
  Future<List<MessageModel>> pageNewerForConversation(
    String uk3,
    int prevAutoId,
    int size,
  ) => _reader.pageNewerForConversation(uk3, prevAutoId, size);
  @override
  Future<List<MessageModel>> page({
    required int page,
    required int size,
    String? kwd,
    String? conversationUk3,
    String? orderBy,
    List<String>? messageTypes,
    String? senderId,
    DateTime? startDate,
    DateTime? endDate,
    Transaction? txn,
  }) => _reader.page(
    page: page,
    size: size,
    kwd: kwd,
    conversationUk3: conversationUk3,
    orderBy: orderBy,
    messageTypes: messageTypes,
    senderId: senderId,
    startDate: startDate,
    endDate: endDate,
    txn: txn,
  );
  Future<List<MessageModel>> pageRetryCandidates({
    required List<int> statuses,
    required int limit,
    int? beforeCreatedAt,
    int? beforeAutoId,
  }) => _reader.pageRetryCandidates(
    statuses: statuses,
    limit: limit,
    beforeCreatedAt: beforeCreatedAt,
    beforeAutoId: beforeAutoId,
  );

  /// 创建搜索索引
  @override
  Future<void> createSearchIndexes() async {
    try {
      // 为搜索相关的字段创建索引
      await _db.execute('''
        CREATE INDEX IF NOT EXISTS idx_${tableName}_created_at
        ON $tableName (${MessageRepo.createdAt} DESC)
      ''');

      await _db.execute('''
        CREATE INDEX IF NOT EXISTS idx_${tableName}_conversation_uk3
        ON $tableName (${MessageRepo.conversationUk3})
      ''');

      await _db.execute('''
        CREATE INDEX IF NOT EXISTS idx_${tableName}_from_id
        ON $tableName (${MessageRepo.from})
      ''');

      await _db.execute('''
        CREATE INDEX IF NOT EXISTS idx_${tableName}_type
        ON $tableName (${MessageRepo.type})
      ''');

      // 复合索引用于常见搜索组合
      await _db.execute('''
        CREATE INDEX IF NOT EXISTS idx_${tableName}_conversation_created
        ON $tableName (${MessageRepo.conversationUk3}, ${MessageRepo.createdAt} DESC)
      ''');
    } on Object catch (e, s) {
      AppLogger.error('[message_repo_sqlite] execute error', e, s);
      rethrow;
    }
  }

  //
  Future<void> _redactQuoteForStoredSource(
    MessageModel message,
    Transaction txn,
  ) async {
    if (message.type != 'C2C' || message.msgType != 'quote') return;
    final payload = message.payloadMap;
    final redacted = await OfflineMessagePayload.redactQuoteForStoredSource(
      txn,
      payload,
      message.conversationUk3,
    );
    if (!identical(redacted, payload)) message.payload = redacted;
  }

  Future<void> redactRevokedPersonalQuote({
    required String sourceId,
    required String conversationKey,
    required Transaction txn,
  }) async {
    if (tableName != c2cTable || conversationKey.isEmpty) return;
    await txn.rawUpdate(
      'UPDATE $c2cTable '
      r"""
         SET payload = json_remove(payload, '$.quote_msg', '$.quote_msg_author_name')
       WHERE conversation_uk3 = ? AND msg_type = 'quote'
         AND CASE WHEN json_valid(payload)
                  THEN json_extract(payload, '$.quote_msg.id') = ?
                  ELSE 0 END
      """,
      [conversationKey, sourceId],
    );
  }

  @override
  Future<MessageModel?> find(
    String id, {
    Transaction? txn,
    bool includeConversationSequence = false,
  }) async {
    final message = await _reader.find(
      id,
      txn: txn,
      includeConversationSequence: includeConversationSequence,
    );
    if (message != null && tableName == MessageRepo.c2sTable && txn == null) {
      message.toId =
          await findC2sPeer(id, message.fromId, message.autoId) ?? message.toId;
    }
    return message;
  }

  /// Exact outbound C2S peer: SQLite INTEGER affinity may otherwise rewrite it.
  Future<String?> findC2sPeer(String id, String ownerUid, int autoId) async {
    final db = await _db.db;
    if (db == null) throw StateError('message database unavailable');
    final tables = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type = 'table' AND name = ?",
      ['c2s_message_peer'],
    );
    if (tables.isEmpty) return null;
    final rows = await db.query(
      'c2s_message_peer',
      columns: ['peer'],
      where: 'user_id = ? AND message_id = ? AND auto_id = ?',
      whereArgs: [ownerUid, id, autoId],
      limit: 1,
    );
    return rows.isEmpty ? null : rows.single['peer'] as String?;
  }

  /// Suppresses future chat deliveries on this device as part of the delete.
  Future<int> deleteForMe(
    String id, {
    Transaction? txn,
    AccountLocalTaskOwner? requestOwner,
    bool Function()? isCurrent,
  }) {
    final session = UserRepoLocal.to;
    final owner = requestOwner ?? AccountLocalTaskOwner.capture();
    final generation = session.sessionGeneration;
    void requireCurrent() {
      if (isCurrent?.call() == false ||
          AccountLocalTaskOwner.capture() != owner ||
          !session.isCurrentSession(generation) ||
          session.isAuthTransitioning) {
        throw const AccountLocalTaskCancelledException();
      }
    }

    Future<int> remove(Transaction txn) async {
      requireCurrent();
      if (!LocalMessageHide.tracks(tableName)) {
        final deleted = await delete(id, txn: txn);
        requireCurrent();
        return deleted;
      }
      final message = await find(id, txn: txn);
      requireCurrent();
      if (message == null) return 0;
      final deleted = await delete(id, txn: txn);
      requireCurrent();
      if (deleted > 0) {
        await LocalMessageHide.record(
          txn,
          owner.storageDigest,
          tableName,
          id,
          requiresPfv3: message.e2ee?['meta_version'] == 3,
        );
      }
      requireCurrent();
      return deleted;
    }

    requireCurrent();
    return txn == null ? runInFtsTransaction(remove) : remove(txn);
  }

  /// Persist an observed legacy tombstone before acknowledging its replay.
  Future<void> promoteLegacyBurn(
    String id, {
    required bool requiresPfv3,
    required bool Function() isCurrent,
  }) {
    final owner = AccountLocalTaskOwner.capture();
    return _db.transaction((txn) async {
      if (!isCurrent() || AccountLocalTaskOwner.capture() != owner) {
        throw StateError('Burn promotion session changed');
      }
      await LocalMessageHide.record(
        txn,
        owner.storageDigest,
        tableName,
        id,
        requiresPfv3: requiresPfv3,
      );
      if (!isCurrent() || AccountLocalTaskOwner.capture() != owner) {
        throw StateError('Burn promotion session changed');
      }
    });
  }

  /// Null means visible. Other values state whether PFv3 must still verify.
  Future<bool?> localHideRequiresPfv3(
    String id, {
    Transaction? txn,
    Map<String, dynamic>? frame,
    String? peer,
    String? author,
  }) async {
    if (!LocalMessageHide.tracks(tableName)) return null;
    final owner = AccountLocalTaskOwner.capture();
    final db = txn ?? await _db.db;
    if (db == null || !await LocalMessageHide.tableExists(db)) return null;
    return LocalMessageHide.read(
      db,
      owner.storageDigest,
      tableName,
      id,
      peer: frame == null
          ? peer
          : LocalMessageHide.peerForFrame(tableName, owner.uid, frame),
      author: frame == null ? author : frame['from']?.toString(),
    );
  }

  // 根据ID删除信息
  @override
  Future<int> delete(String id, {Transaction? txn}) async {
    if (txn == null) return runInFtsTransaction((tx) => delete(id, txn: tx));
    // A supplied transaction must already hold the FTS lock, as above.
    if (tableName == MessageRepo.c2cTable ||
        tableName == MessageRepo.c2gTable) {
      await _ftsRemoveStaleIndexRange('${MessageRepo.id} = ?', [id], txn: txn);
    }
    return txn.delete(
      tableName,
      where: '${MessageRepo.id} = ?',
      whereArgs: [id],
    );
  }

  // 根据UID删除信息
  @override
  Future<int> deleteByUid(String uid) async {
    // v37/v39 的 contentless FTS 无删除触发器（v38 草稿由触发器跟随，
    // 本 repo 层语句带 user_version guard 为 no-op），范围删除必须在删行
    // **之前**按同一 WHERE 批量清索引。清索引 + 删行整体置于重索引锁内，
    // 互斥理由同 [delete]；单条 INSERT..SELECT 覆盖全部受影响行，避免
    // 删联系人（消息量可能很大）时的逐行 N+1。
    return _ftsReindexLock.synchronized(() async {
      final where = '${MessageRepo.from} = ? or ${MessageRepo.to} = ?';
      if (tableName == MessageRepo.c2cTable ||
          tableName == MessageRepo.c2gTable) {
        await _ftsRemoveStaleIndexRange(where, [uid, uid]);
      }
      return _db.delete(tableName, where: where, whereArgs: [uid, uid]);
    });
  }

  @override
  Future<List<MessageModel>> findByStatus(String conversationUk3, int status) =>
      _reader.findByStatus(conversationUk3, status);

  @override
  Future<List<MessageModel>> findByMsgTypeInConversation({
    required String conversationUk3,
    required String msgType,
    int limit = 200,
  }) => _reader.findByMsgTypeInConversation(
    conversationUk3: conversationUk3,
    msgType: msgType,
    limit: limit,
  );

  /// 批量更新消息状态
  /// Batch update message status.
  @override
  Future<int> batchUpdateStatus(
    List<String> messageIds,
    int status, {
    Transaction? txn,
  }) async {
    if (messageIds.isEmpty) return 0;

    final placeholders = messageIds.map((_) => '?').join(',');
    final whereClause = '${MessageRepo.id} IN ($placeholders)';

    if (txn != null) {
      return txn.update(
        tableName,
        {MessageRepo.status: status},
        where: whereClause,
        whereArgs: messageIds,
      );
    }
    return await _db.update(
      tableName,
      {MessageRepo.status: status},
      where: whereClause,
      whereArgs: messageIds,
    );
  }

  Future<List<MessageModel>> findByIds(List<String> ids, {Transaction? txn}) =>
      _reader.findByIds(ids, txn: txn);

  /// Acquire the FTS lock before opening SQL, so a delayed index writer cannot
  /// resurrect deleted rows or wait on a transaction that is waiting on it.
  static Future<T> runInFtsTransaction<T>(
    Future<T> Function(Transaction) action,
  ) => _ftsReindexLock.synchronized(() async {
    final result = await SqliteService.to.transaction(action);
    SqliteService.to.clearQueryCache();
    return result;
  });

  /// [txn] must belong to [runInFtsTransaction], preserving the lock order.
  @override
  Future<int> deleteByConversationId(String uk3, {Transaction? txn}) async {
    if (txn == null) {
      return runInFtsTransaction((tx) => deleteByConversationId(uk3, txn: tx));
    }
    final where = '${MessageRepo.conversationUk3} = ?';
    if (tableName == MessageRepo.c2cTable ||
        tableName == MessageRepo.c2gTable) {
      await _ftsRemoveStaleIndexRange(where, [uk3], txn: txn);
    }
    return txn.delete(tableName, where: where, whereArgs: [uk3]);
  }

  @override
  Future<MessageModel?> lastMsg() => _reader.lastMsg();

  /// Supply [requireGroupOfflineCurrent] only for authenticated C2G HTTP pulls.
  @override
  Future<List<String>?> batchInsertOfflineMessages(
    List<Map<String, dynamic>> messages, {
    Future<void> Function(Map<String, dynamic>)? onS2CMessage,
    bool trustedC2cOffline = false,
    bool trustedArchive = false,
    GroupArchiveScope? groupArchive,
    void Function()? requireGroupOfflineCurrent,
    ({
      String after,
      String next,
      void Function() requireCurrent,
      Future<void> Function() afterCommit,
    })?
    actionPage,
    Future<void> Function(Transaction txn, List<String> acknowledgedIds)?
    onTransactionTail,
  }) {
    if (groupArchive != null && (!trustedArchive || tableName != c2gTable)) {
      throw ArgumentError('Group archive requires its own message repository');
    }
    final groupTerminal =
        groupArchive != null || requireGroupOfflineCurrent != null;
    if (requireGroupOfflineCurrent != null &&
        (trustedArchive || tableName != c2gTable)) {
      throw ArgumentError(
        'Group offline projection requires its HTTP group repository',
      );
    }
    final session = UserRepoLocal.to;
    final ownerUid = session.currentUid;
    final generation = session.sessionGeneration;
    return OfflineMessageWriter(
      db: _db,
      getContainer: () => _container,
      activeConversation: () => _currentActiveConversationUk3,
      resolveTable: getTableName,
      indexMessage: (msg) async {
        if (session.currentUid != ownerUid ||
            !session.isCurrentSession(generation) ||
            session.isClearingSession) {
          return;
        }
        _scheduleFtsReindex(msg.id, getTableName(msg.type));
      },
      runArchiveTransaction: tableName == c2cTable || groupTerminal
          ? runInFtsTransaction
          : null,
      clearArchiveIndex: (txn, id) =>
          _ftsRemoveStaleIndexRange('${MessageRepo.id} = ?', [id], txn: txn),
      redactC2cQuotes: (txn, id, conversation) => redactRevokedPersonalQuote(
        sourceId: id,
        conversationKey: conversation,
        txn: txn,
      ),
      indexArchiveMutation: (id) =>
          _scheduleFtsReindex(id, groupTerminal ? c2gTable : c2cTable),
      readArchiveMutation: find,
      // W8-B4：注入本 repo 的权威顺序事实补齐实现，替代 writer 直接
      // import message_repo_sqlite（消除 repo 层循环依赖）。
      backfillServerOrderFacts: (msgId, {convSeq, acceptedAt, txn}) =>
          backfillServerOrderFacts(
            msgId: msgId,
            convSeq: convSeq,
            acceptedAt: acceptedAt,
            txn: txn,
          ),
    ).write(
      messages,
      onS2CMessage: onS2CMessage,
      trustedC2cOffline: trustedC2cOffline,
      trustedArchive: trustedArchive,
      groupArchive: groupArchive,
      requireGroupOfflineCurrent: requireGroupOfflineCurrent,
      actionPage: actionPage,
      onTransactionTail: onTransactionTail,
    );
  }

  void _scheduleFtsReindex(
    String id,
    String targetTable, {
    String? oldText,
    String? oldConversationUk3,
  }) {
    if (targetTable != c2cTable && targetTable != c2gTable) return;
    final task = _reindexFts(
      id,
      targetTable,
      oldText: oldText,
      oldConversationUk3: oldConversationUk3,
    );
    _ftsReindexTasks.add(task);
    unawaited(task.whenComplete(() => _ftsReindexTasks.remove(task)));
  }

  Future<void> _reindexFts(
    String id,
    String targetTable, {
    String? oldText,
    String? oldConversationUk3,
  }) => _reindexFtsImpl(
    this,
    id,
    targetTable,
    oldText: oldText,
    oldConversationUk3: oldConversationUk3,
  );

  // 记得及时关闭数据库，防止内存泄漏
  // close() async {
  //   await _db.close();
  // }

  static Future<List<MessageModel>> getMessages({
    String? conversationUk3,
    int limit = 20,
    int offset = 0,
    int? startTime,
    int? endTime,
  }) =>
      MessageQueryReader(
        db: SqliteService.to,
        tableName: c2cTable,
        defaultColumns: defaultColumns,
        c2cColumns: c2cColumns,
      ).getMessages(
        conversationUk3: conversationUk3,
        limit: limit,
        offset: offset,
        startTime: startTime,
        endTime: endTime,
      );

  @override
  Future<int> countMessagesWithUser(String peerId, {int? since}) =>
      _reader.countMessagesWithUser(peerId, since: since);
}
