import 'dart:convert';

import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/service/message_retry.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';
import 'package:imboy/service/app_logger.dart';

import 'package:imboy/component/helper/func.dart';

part 'conversation_visibility.dart';

class ConversationRepo {
  static String tableName = 'conversation';

  static String id = 'id';
  static String userId = 'user_id';
  static String peerId = 'peer_id';
  static String avatar = 'avatar';
  static String title = 'title';
  static String subtitle = 'subtitle';
  static String region = 'region';
  static String sign = 'sign';
  static String lastTime = 'last_time';
  static String lastMsgId = 'last_msg_id';
  static String lastMsgStatus = 'last_msg_status';
  static String unreadNum = 'unread_num';
  // C7-β: 独立 @ 未读计数（db v17 新增列）
  static String mentionUnread = 'mention_unread';
  // C7-α-1: 本地群免打扰 DND（db v18 新增列；1=静音通知，0=默认）
  // 注：与 chat_input.isMuted（admin 群禁言）语义不同，此处是用户个人静音通知。
  static String isMuted = 'is_muted';
  static String payload = 'payload';

  // 等价与 msg type: C2C C2G 等等，根据type显示item
  static String type = 'type';

  // msgType 定义见 ConversationModel/content 的定义
  static String msgType = 'msg_type';
  static String isShow = "is_show";

  final SqliteService _db = SqliteService.to;

  static int get visibilityRevision => _ConversationVisibility.revision;

  static bool canApplyVisibilityProjection(
    int revision,
    String account,
    String kind,
    String peer,
  ) => _ConversationVisibility.canApply(revision, account, kind, peer);

  /// Keep conversation settings when removing its last message payload.
  /// Message text, system previews and the authoritative head must not survive.
  static Map<String, dynamic> retainedSettingsPayload(
    Map<String, dynamic>? previous,
  ) {
    final retained = <String, dynamic>{
      for (final key in const [
        'last_read_auto_id',
        'is_pinned',
        'burn_enabled',
        'burn_after_ms',
        'member_generation_id',
      ])
        if (previous?.containsKey(key) ?? false) key: previous![key],
    };
    final authoritative = parseModelJsonMap(previous?['authoritative']);
    if (authoritative != null) {
      retained['authoritative'] = Map<String, dynamic>.from(authoritative)
        ..remove('last_msg');
    }
    return retained;
  }

  Future<bool> hideForAccount({
    required String account,
    required String kind,
    required String peer,
  }) async {
    return _ConversationVisibility.remove((account, kind, peer), () async {
      final database = await _db.db;
      if (database == null || UserRepoLocal.to.currentUid != account) {
        return false;
      }
      final hidden = await database.transaction((txn) async {
        if (UserRepoLocal.to.currentUid != account) return false;
        final changed = await txn.update(
          tableName,
          {isShow: 0},
          where: '$userId = ? AND $type = ? AND $peerId = ?',
          whereArgs: [account, kind, peer],
        );
        return changed == 1;
      });
      if (hidden) _db.clearQueryCache(tableName);
      return hidden;
    }, (hidden) => hidden);
  }

  /// 本机偏好可以先于首条消息存在，不能因此制造可见的空会话。
  Future<void> setMutedForPeer(String kind, String peer, bool muted) async {
    final user = UserRepoLocal.to;
    final account = user.currentUid;
    final generation = user.sessionGeneration;
    bool isCurrent() =>
        account.isNotEmpty &&
        user.currentUid == account &&
        user.isCurrentSession(generation) &&
        !user.isAuthTransitioning;
    final parsedPeer = channelDecimalId(peer);
    if (account.isEmpty ||
        parsedPeer == null ||
        !{'C2C', 'C2G'}.contains(kind)) {
      throw ArgumentError('Invalid conversation identity');
    }
    final database = await _db.db;
    if (database == null || !isCurrent()) {
      throw StateError('Conversation account changed or database unavailable');
    }
    await database.transaction((txn) async {
      if (!isCurrent()) {
        throw StateError('Conversation account changed');
      }
      final rows = await txn.query(
        tableName,
        columns: [id],
        where: '$type = ? AND $userId = ? AND $peerId = ?',
        whereArgs: [kind, account, parsedPeer],
      );
      if (rows.isEmpty) {
        await txn.insert(tableName, {
          userId: account,
          peerId: parsedPeer,
          type: kind,
          lastTime: 0,
          lastMsgId: '',
          lastMsgStatus: 11,
          unreadNum: 0,
          mentionUnread: 0,
          msgType: 'text',
          isShow: 0,
          isMuted: muted ? 1 : 0,
          payload: '{}',
        });
      } else {
        final changed = await txn.update(
          tableName,
          {isMuted: muted ? 1 : 0},
          where: '$id = ?',
          whereArgs: [rows.single[id]],
        );
        if (changed != 1) throw StateError('Conversation preference not saved');
      }
      if (!isCurrent()) throw StateError('Conversation account changed');
    });
  }

  Future<ConversationModel?> findByPeerIdForSettings(
    String kind,
    String peer,
  ) async {
    final user = UserRepoLocal.to;
    final account = user.currentUid;
    final generation = user.sessionGeneration;
    bool isCurrent() =>
        account.isNotEmpty &&
        user.currentUid == account &&
        user.isCurrentSession(generation) &&
        !user.isAuthTransitioning;
    final database = await _db.db;
    if (database == null || !isCurrent()) {
      throw StateError('Conversation account changed or database unavailable');
    }
    return database.transaction((txn) async {
      if (!isCurrent()) throw StateError('Conversation account changed');
      final conversation = await findByPeerId(kind, peer, txn: txn);
      if (!isCurrent()) throw StateError('Conversation account changed');
      return conversation;
    });
  }

  // 插入一条数据
  Future<int> insert(ConversationModel obj, {Transaction? txn}) async {
    Map<String, dynamic> insert = {
      ConversationRepo.userId: UserRepoLocal.to.currentUid,
      ConversationRepo.peerId: obj.peerId,
      ConversationRepo.avatar: obj.avatar,
      ConversationRepo.title: obj.title,
      ConversationRepo.subtitle: obj.subtitle,
      // 单位毫秒，13位时间戳  1561021145560
      ConversationRepo.lastTime: obj.lastTime,
      ConversationRepo.lastMsgId: obj.lastMsgId,
      ConversationRepo.lastMsgStatus: obj.lastMsgStatus ?? 11,
      ConversationRepo.unreadNum: obj.unreadNum > 0 ? obj.unreadNum : 0,
      ConversationRepo.type: obj.type,
      ConversationRepo.msgType: obj.msgType,
      ConversationRepo.isShow: obj.isShow,
      // J16.a（W09.a）：is_muted 是 C2C DND 真源列——insert 此前丢列，
      // 占位行/新建行的免打扰偏好落库即丢（列默认 0），首消息到达后
      // 偏好已不存在可保。
      ConversationRepo.isMuted: obj.isMuted,
      ConversationRepo.payload: jsonEncode(obj.payload),
    };
    // return lastInsertId;
    if (txn != null) {
      return await txn.insert(ConversationRepo.tableName, insert);
    } else {
      final inserted = await _db.transaction(
        (tx) => tx.insert(ConversationRepo.tableName, insert),
      );
      _db.clearQueryCache(ConversationRepo.tableName);
      return inserted;
    }
  }

  Future<int> updateById(
    int id,
    Map<String, dynamic> data, {
    Transaction? txn,
  }) async {
    // iPrint(
    //     "ConversationRepo_updateById $id, ${data.toString()} ${DateTime.now()}");
    if (data.containsKey(ConversationRepo.payload) &&
        data[ConversationRepo.payload] is Map<String, dynamic>) {
      data[ConversationRepo.payload] = jsonEncode(
        data[ConversationRepo.payload],
      );
    }
    data.remove(ConversationRepo.id);
    if (txn != null) {
      return await txn.update(
        ConversationRepo.tableName,
        data,
        where: '${ConversationRepo.id} = ?',
        whereArgs: [id],
      );
    } else {
      return await _db.update(
        ConversationRepo.tableName,
        data,
        where: '${ConversationRepo.id} = ?',
        whereArgs: [id],
      );
    }
  }

  // 更新信息
  Future<int> updateByPeerId(
    String type,
    String peerId,
    Map<String, dynamic> data, {
    String? account,
  }) async {
    iPrint('ConversationRepo_updateByPeerId type=$type');
    data.remove(ConversationRepo.id);
    if (data.containsKey(ConversationRepo.payload) &&
        data[ConversationRepo.payload] is Map<String, dynamic>) {
      data[ConversationRepo.payload] = jsonEncode(
        data[ConversationRepo.payload],
      );
    }
    return await _db.update(
      ConversationRepo.tableName,
      data,
      where:
          '${ConversationRepo.type} = ? and ${ConversationRepo.userId} = ? and ${ConversationRepo.peerId} = ?',
      whereArgs: [type, account ?? UserRepoLocal.to.currentUid, peerId],
    );
  }

  // 存在就更新，不存在就插入
  //
  // [txn]：可选的外部事务。传入时 save 不自开事务，复用调用方事务（用于把
  //   会话 upsert 与消息插入并入同一原子单元）。
  // [autoIncrement]：是否在更新已有会话时顺带自增 unread/mention。
  //   - true（默认，向后兼容）：保持历史行为，更新时一并自增。
  //   - false：只 upsert 会话元数据（subtitle/lastTime/payload 等），不碰未读计数；
  //     调用方随后可按"消息是否新行"条件性地调用 [incrementUnread]。
  Future<ConversationModel> save(
    ConversationModel obj, {
    Transaction? txn,
    bool autoIncrement = true,
  }) async {
    if (txn == null) {
      final saved = await _db.transaction(
        (tx) => save(obj, txn: tx, autoIncrement: autoIncrement),
      );
      _db.clearQueryCache(ConversationRepo.tableName);
      return saved;
    }
    iPrint('ConversationRepo_save type=${obj.type} lastMsgId=${obj.lastMsgId}');
    final ConversationModel? oldObj = await findByPeerId(
      obj.type,
      obj.peerId.toString(),
      txn: txn,
    );
    if (oldObj == null) {
      final initial = autoIncrement
          ? obj
          : obj.copyWith(unreadNum: 0, mentionUnread: 0);
      initial.id = await insert(initial, txn: txn);
      return initial;
    }
    // Late delivery still contributes unread counts, but cannot replace a
    // newer preview. The lookup and update share the same transaction.
    final advanceHead = obj.lastTime >= oldObj.lastTime;
    // 存在旧会话，合并更新
    // 核心安全点 [C1]：未读计数和艾特计数走 SQL-level 自增相加，由 SQLite 在事务锁线程中原子计算，绝不在 Dart 内存中进行绝对值覆写！
    //
    // 当调用方需要把"未读自增"与"消息插入"做成同一原子单元（避免重复投递时未读双计），
    // 应传 autoIncrement=false，并在确认消息是新行后再调用 incrementUnread()。
    // 用列表拼接 SET 子句，避免 autoIncrement=false 时最后一项后遗留逗号
    // （固定字符串拼接曾在 unreadExpr 为空时产出 "payload = ?, WHERE id = ?"
    // 这种语法错误，见 imboyapp 真机日志 "near WHERE: syntax error"）。
    final setClauses = <String>[
      if (oldObj.title.isEmpty && obj.title.isNotEmpty)
        '${ConversationRepo.title} = ?',
      if (oldObj.avatar.isEmpty && obj.avatar.isNotEmpty)
        '${ConversationRepo.avatar} = ?',
      if (advanceHead) ...[
        '${ConversationRepo.subtitle} = ?',
        '${ConversationRepo.lastTime} = ?',
        '${ConversationRepo.lastMsgId} = ?',
        '${ConversationRepo.lastMsgStatus} = ?',
        '${ConversationRepo.msgType} = ?',
        '${ConversationRepo.payload} = ?',
      ],
      '${ConversationRepo.isShow} = 1',
      if (autoIncrement) ...[
        '${ConversationRepo.unreadNum} = ${ConversationRepo.unreadNum} + ?',
        '${ConversationRepo.mentionUnread} = ${ConversationRepo.mentionUnread} + ?',
      ],
    ];
    final sql =
        'UPDATE ${ConversationRepo.tableName} SET ${setClauses.join(', ')} WHERE id = ?';
    final args = <dynamic>[
      if (oldObj.title.isEmpty && obj.title.isNotEmpty) obj.title,
      if (oldObj.avatar.isEmpty && obj.avatar.isNotEmpty) obj.avatar,
      if (advanceHead) ...[
        obj.subtitle,
        obj.lastTime,
        obj.lastMsgId,
        obj.lastMsgStatus,
        obj.msgType,
        jsonEncode(obj.payload),
      ],
      if (autoIncrement) ...[
        obj.unreadNum, // 增量值
        obj.mentionUnread, // 艾特增量值
      ],
      oldObj.id,
    ];

    await txn.rawUpdate(sql, args);
    return (await findByPeerId(obj.type, obj.peerId.toString(), txn: txn))!;
  }

  /// 原子自增未读 / @ 未读计数（SQL-level 相加，绝不内存覆写）。
  ///
  /// 供"消息插入 + 未读自增"需在同一事务内完成的场景使用：
  /// 调用方先用 `save(conv, txn: txn, autoIncrement: false)` upsert 会话元数据，
  /// 再根据"消息是否新行"条件性调用本方法自增，从而彻底消除重复投递时的未读双计。
  ///
  /// [convId] 由 save() 返回的会话对象提供（obj.id）。
  /// [txn] 必须传入——本方法设计为只在事务内调用。
  Future<void> incrementUnread(
    int convId, {
    required Transaction txn,
    int unreadDelta = 0,
    int mentionDelta = 0,
  }) async {
    await txn.rawUpdate(
      'UPDATE ${ConversationRepo.tableName} '
      'SET ${ConversationRepo.unreadNum} = ${ConversationRepo.unreadNum} + ?, '
      '    ${ConversationRepo.mentionUnread} = ${ConversationRepo.mentionUnread} + ? '
      'WHERE id = ?',
      [unreadDelta, mentionDelta, convId],
    );
  }

  /// 在排他事务内执行 action（走全局 _dbLock 串行化）。
  ///
  /// 用于把"消息插入 + 会话 upsert + 未读自增"打包成不可分割的原子单元，
  /// 避免并发重复投递时两份处理互相穿插导致未读双计 / 消息双插。
  Future<T> runInTransaction<T>(
    Future<T> Function(Transaction txn) action,
  ) async {
    return await _db.transaction(action, exclusive: true);
  }

  //
  Future<List<ConversationModel>> search(
    String where,
    List<Object?>? whereArgs,
  ) async {
    List<Map<String, dynamic>> maps = await _db.query(
      ConversationRepo.tableName,
      columns: [
        ConversationRepo.id,
        'CAST(peer_id AS TEXT) AS peer_id',
        ConversationRepo.avatar,
        ConversationRepo.title,
        ConversationRepo.subtitle,
        ConversationRepo.lastTime,
        ConversationRepo.region,
        ConversationRepo.sign,
        ConversationRepo.lastMsgId,
        ConversationRepo.lastMsgStatus,
        ConversationRepo.unreadNum,
        ConversationRepo.mentionUnread,
        ConversationRepo.isMuted,
        ConversationRepo.type,
        ConversationRepo.msgType,
        ConversationRepo.isShow,
        ConversationRepo.payload,
      ],
      where: where,
      whereArgs: whereArgs,
      orderBy: "${ConversationRepo.lastTime} DESC",
    );

    if (maps.isEmpty) {
      return [];
    }

    List<ConversationModel> items = [];
    for (int i = 0; i < maps.length; i++) {
      items.add(ConversationModel.fromJson(maps[i]));
    }
    return items;
  }

  //
  // limit 默认 200：会话列表 SQLCipher 解密 2000 行 × payload blob 易触发 SQLITE_NOMEM
  // Limit 200: loading 2000 rows with payload blobs causes SQLITE_NOMEM under SQLCipher
  Future<List<ConversationModel>> list({
    int limit = 200,
    int offset = 0,
    String type = '',
  }) async {
    // 使用 >= 0 而不是 > 0，以便显示已清空聊天记录的会话（lastTime = 0）
    // 这些会话会按 lastTime DESC 排在列表底部
    String where =
        '${ConversationRepo.userId} = ? and ${ConversationRepo.isShow} = ? and ${ConversationRepo.lastTime} >= 0';
    List<Object?> whereArgs = [UserRepoLocal.to.currentUid, 1];
    if (type.isNotEmpty) {
      where += " and ${ConversationRepo.type} = ?";
      whereArgs.add(type);
    }
    List<Map<String, dynamic>> items = await _db.query(
      ConversationRepo.tableName,
      columns: [
        ConversationRepo.id,
        ConversationRepo.userId,
        'CAST(peer_id AS TEXT) AS peer_id',
        ConversationRepo.avatar,
        ConversationRepo.title,
        ConversationRepo.subtitle,
        ConversationRepo.region,
        ConversationRepo.sign,
        ConversationRepo.lastTime,
        ConversationRepo.lastMsgId,
        ConversationRepo.lastMsgStatus,
        ConversationRepo.unreadNum,
        ConversationRepo.mentionUnread,
        ConversationRepo.isMuted,
        ConversationRepo.payload,
        ConversationRepo.type,
        ConversationRepo.msgType,
        ConversationRepo.isShow,
      ],
      where: where,
      whereArgs: whereArgs,
      limit: limit,
      offset: offset,
      orderBy: "${ConversationRepo.lastTime} DESC",
    );
    iPrint("> on ConversationRepo/all ${items.length} items");
    if (items.isEmpty) {
      return [];
    }
    List<ConversationModel> item2 = [];
    for (var e in items) {
      // if(e['t'])
      try {
        item2.add(ConversationModel.fromJson(e));
      } on Object catch (e) {
        iPrint('ConversationRepo/list error=${e.runtimeType}');
      }
    }
    return item2;
  }

  Future<ConversationModel?> findById(int id, {Transaction? txn}) async {
    List<Map<String, dynamic>> maps;
    if (txn != null) {
      maps = await txn.query(
        ConversationRepo.tableName,
        columns: [
          ConversationRepo.id,
          ConversationRepo.userId,
          'CAST(peer_id AS TEXT) AS peer_id',
          ConversationRepo.avatar,
          ConversationRepo.title,
          ConversationRepo.subtitle,
          ConversationRepo.region,
          ConversationRepo.sign,
          ConversationRepo.lastTime,
          ConversationRepo.lastMsgId,
          ConversationRepo.lastMsgStatus,
          ConversationRepo.unreadNum,
          ConversationRepo.mentionUnread,
          ConversationRepo.isMuted,
          ConversationRepo.payload,
          ConversationRepo.type,
          ConversationRepo.msgType,
          ConversationRepo.isShow,
        ],
        where: 'id=?',
        whereArgs: [id],
        orderBy: "${ConversationRepo.lastTime} DESC",
      );
    } else {
      maps = await _db.query(
        ConversationRepo.tableName,
        columns: [
          ConversationRepo.id,
          ConversationRepo.userId,
          'CAST(peer_id AS TEXT) AS peer_id',
          ConversationRepo.avatar,
          ConversationRepo.title,
          ConversationRepo.subtitle,
          ConversationRepo.region,
          ConversationRepo.sign,
          ConversationRepo.lastTime,
          ConversationRepo.lastMsgId,
          ConversationRepo.lastMsgStatus,
          ConversationRepo.unreadNum,
          ConversationRepo.mentionUnread,
          ConversationRepo.isMuted,
          ConversationRepo.payload,
          ConversationRepo.type,
          ConversationRepo.msgType,
          ConversationRepo.isShow,
        ],
        where: 'id=?',
        whereArgs: [id],
        orderBy: "${ConversationRepo.lastTime} DESC",
      );
    }

    if (maps.isNotEmpty) {
      return ConversationModel.fromJson(maps.first);
    }
    return null;
  }

  //
  Future<ConversationModel?> findByPeerId(
    String type,
    String peerId, {
    Transaction? txn,
  }) async {
    List<Map<String, dynamic>> maps;
    if (txn != null) {
      maps = await txn.query(
        ConversationRepo.tableName,
        columns: [
          ConversationRepo.id,
          ConversationRepo.userId,
          'CAST(peer_id AS TEXT) AS peer_id',
          ConversationRepo.avatar,
          ConversationRepo.title,
          ConversationRepo.subtitle,
          ConversationRepo.region,
          ConversationRepo.sign,
          ConversationRepo.lastTime,
          ConversationRepo.lastMsgId,
          ConversationRepo.lastMsgStatus,
          ConversationRepo.unreadNum,
          ConversationRepo.mentionUnread,
          ConversationRepo.isMuted,
          ConversationRepo.payload,
          ConversationRepo.type,
          ConversationRepo.msgType,
          ConversationRepo.isShow,
        ],
        where:
            '${ConversationRepo.type} = ? and ${ConversationRepo.userId} = ? and ${ConversationRepo.peerId} = ?',
        whereArgs: [type, UserRepoLocal.to.currentUid, peerId],
      );
    } else {
      maps = await _db.query(
        ConversationRepo.tableName,
        columns: [
          ConversationRepo.id,
          ConversationRepo.userId,
          'CAST(peer_id AS TEXT) AS peer_id',
          ConversationRepo.avatar,
          ConversationRepo.title,
          ConversationRepo.subtitle,
          ConversationRepo.region,
          ConversationRepo.sign,
          ConversationRepo.lastTime,
          ConversationRepo.lastMsgId,
          ConversationRepo.lastMsgStatus,
          ConversationRepo.unreadNum,
          ConversationRepo.mentionUnread,
          ConversationRepo.isMuted,
          ConversationRepo.payload,
          ConversationRepo.type,
          ConversationRepo.msgType,
          ConversationRepo.isShow,
        ],
        where:
            '${ConversationRepo.type} = ? and ${ConversationRepo.userId} = ? and ${ConversationRepo.peerId} = ?',
        whereArgs: [type, UserRepoLocal.to.currentUid, peerId],
      );
    }
    // iPrint(
    // "> on pageMessages findByPeerId $type, ${UserRepoLocal.to.currentUid}, pid $peerId, ${maps.toString()}");
    if (maps.isNotEmpty) {
      return ConversationModel.fromJson(maps.first);
    }
    return null;
  }

  /// 查询某会话下所有消息的 ID（在事务内调用）
  Future<List<String>> _queryMessageIds(
    Transaction txn,
    String tableName,
    String uk3,
  ) async {
    final result = await txn.rawQuery(
      'SELECT id FROM $tableName WHERE ${MessageRepo.conversationUk3} = ?',
      [uk3],
    );
    return result.map((row) => row['id'].toString()).toList();
  }

  /// 从重试队列中清除指定消息列表
  void _cleanupRetryQueue(List<String> msgIds, String uk3, int generation) {
    final session = UserRepoLocal.to;
    if (msgIds.isEmpty ||
        !session.isCurrentSession(generation) ||
        session.isAuthTransitioning) {
      return;
    }
    for (final msgId in msgIds) {
      try {
        MessageRetry.instance.removeFromRetryQueue(msgId);
      } on Object catch (e, s) {
        AppLogger.error(
          '[conversation_repo_sqlite] removeFromRetryQueue error',
          e,
          s,
        );
      }
    }
    iPrint('已从重试队列清理 ${msgIds.length} 条消息: conversationUk3=$uk3');
  }

  // 根据ID删除信息
  Future<int> delete(String type, String peerId) async {
    final account = UserRepoLocal.to.currentUid;
    return _ConversationVisibility.remove(
      (account, type, peerId),
      () => _db.delete(
        ConversationRepo.tableName,
        where:
            '${ConversationRepo.type} = ? and ${ConversationRepo.userId} = ? and ${ConversationRepo.peerId} = ?',
        whereArgs: [type, account, peerId],
      ),
      (count) => count > 0,
    );
  }

  /// 清空会话的所有消息并更新会话状态（事务保证原子性）
  ///
  /// [model] 要清空消息的会话模型
  ///
  /// 返回更新后的会话模型
  ///
  /// 该方法在一个事务中完成以下操作：
  /// 1. 删除该会话的所有消息
  /// 2. 更新会话表的 last_msg_id、last_time 等字段
  /// 3. 重新加载并返回更新后的会话模型
  ///
  /// 使用事务确保原子性：要么全部成功，要么全部回滚
  Future<ConversationModel?> clearMessages(ConversationModel model) async {
    final generation = UserRepoLocal.to.sessionGeneration;
    var msgIds = <String>[];
    final cleared = await MessageRepo.runInFtsTransaction((txn) async {
      final tableName = MessageRepo.getTableName(model.type);
      final current = await findById(model.id, txn: txn);

      // v16: id 列从 TEXT 迁移到 INTEGER，toString() 兼容两种返回
      msgIds = await _queryMessageIds(txn, tableName, model.uk3);

      final deletedCount = await MessageRepo(tableName: tableName)
          .deleteByConversationId(model.uk3, txn: txn);

      // 清空 last_msg 相关字段（避免会话飘到顶部）
      await txn.update(
        ConversationRepo.tableName,
        {
          ConversationRepo.lastTime: 0,
          ConversationRepo.lastMsgId: '',
          ConversationRepo.lastMsgStatus: 0,
          ConversationRepo.subtitle: '',
          ConversationRepo.msgType: '',
          ConversationRepo.payload: jsonEncode(
            retainedSettingsPayload(current?.payload),
          ),
        },
        where: '${ConversationRepo.id} = ?',
        whereArgs: [model.id],
      );
      iPrint('清空聊天记录: conversationUk3=${model.uk3}, 删除消息数=$deletedCount');

      return findById(model.id, txn: txn);
    });
    // The in-memory queue cannot roll back with SQLite.
    _cleanupRetryQueue(msgIds, model.uk3, generation);
    return cleared;
  }

  /// 删除会话及其所有消息（事务保证原子性）
  ///
  /// [model] 要删除的会话模型
  ///
  /// 返回删除的消息数量
  ///
  /// 该方法在一个事务中完成以下操作：
  /// 1. 查询该会话所有消息 ID，提交成功后清理重试队列
  /// 2. 删除该会话的所有消息
  /// 3. 删除会话记录本身
  ///
  /// 使用事务确保原子性：要么全部成功，要么全部回滚
  Future<int> deleteConversation(
    ConversationModel model, {
    Future<void> Function(Transaction)? beforeCommit,
  }) async {
    final user = UserRepoLocal.to;
    final generation = user.sessionGeneration;
    final account = user.currentUid;
    final uk3 = model.uk3;
    var msgIds = <String>[];
    void requireCurrent() {
      if (user.currentUid != account || !user.isCurrentSession(generation)) {
        throw StateError('Conversation deletion session changed');
      }
    }

    final deleted = await _ConversationVisibility.remove(
      (account, model.type, model.peerId),
      () => MessageRepo.runInFtsTransaction((txn) async {
        requireCurrent();
        final tableName = MessageRepo.getTableName(model.type);

        // v16: id 列从 TEXT 迁移到 INTEGER，toString() 兼容两种返回
        msgIds = await _queryMessageIds(txn, tableName, uk3);

        final deletedCount = await MessageRepo(tableName: tableName)
            .deleteByConversationId(uk3, txn: txn);

        await txn.delete(
          ConversationRepo.tableName,
          where: '$id = ? AND $userId = ? AND $type = ? AND $peerId = ?',
          whereArgs: [model.id, account, model.type, model.peerId],
        );
        await beforeCommit?.call(txn);
        requireCurrent();
        iPrint('删除会话: conversationUk3=$uk3, 删除消息数=$deletedCount');

        return deletedCount;
      }),
      (_) => true,
    );
    _cleanupRetryQueue(msgIds, uk3, generation);
    return deleted;
  }

  // 记得及时关闭数据库，防止内存泄漏
  Future<void> close() async {
    //await _db.close();
  }

  Future<void> update(String value, Map<String, int> map) async {}
}
