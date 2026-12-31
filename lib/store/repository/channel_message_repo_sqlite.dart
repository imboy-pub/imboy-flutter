import 'dart:convert';

import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/service/migrations/channel_message_removal_v45.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/model/channel_message_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

/// 频道消息 Repository
///
/// 负责频道消息的本地数据库操作：
/// - 消息的 CRUD
/// - 分页查询
/// - 置顶消息管理
class ChannelMessageRepo {
  static const String tableName = 'channel_message';

  // 消息表字段
  static const String id = 'id';
  static const String channelId = 'channel_id';
  static const String authorId = 'author_id';
  static const String authorName = 'author_name';
  static const String authorAvatar = 'author_avatar';
  static const String content = 'content';
  static const String msgType = 'msg_type';
  static const String payload = 'payload';
  static const String createdAt = 'created_at';
  static const String isPinned = 'is_pinned';
  static const String viewCount = 'view_count';
  static const String reactionSummary = 'reaction_summary';
  static const String myReactions = 'my_reactions';

  final SqliteService _db = SqliteService.to;
  static const _messageColumns = [
    '*',
    'CAST(id AS TEXT) AS id',
    'CAST(channel_id AS TEXT) AS channel_id',
    'CAST(author_id AS TEXT) AS author_id',
  ];

  // ==================== 消息 CRUD ====================

  /// 保存消息
  Future<void> saveMessage(
    ChannelMessageModel message, {
    Transaction? txn,
  }) async {
    final map = message.toMap();
    // channel_message.channel_id 有 FK → channel(id)。频道未缓存时直接插入会抛
    // FOREIGN KEY constraint failed(787)。这类属于「未订阅/未缓存频道」的消息，
    // 本地无需缓存（打开该频道时会从服务端加载），静默跳过即可，避免 ⛔ 噪声。
    final cid = map[channelId];
    final parent = txn != null
        ? await txn.query(
            'channel',
            columns: ['id'],
            where: 'id = ?',
            whereArgs: [cid],
            limit: 1,
          )
        : await _db.query(
            'channel',
            columns: ['id'],
            where: 'id = ?',
            whereArgs: [cid],
            limit: 1,
          );
    if (parent.isEmpty) {
      iPrint('ChannelMessageRepo: 跳过未缓存频道消息 channel=$cid msg=${message.id}');
      return;
    }
    if (txn != null) {
      await txn.insert(
        tableName,
        map,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } else {
      // SqliteService.insert 内部已使用 ConflictAlgorithm.replace
      await _db.insert(tableName, map);
    }
    iPrint('ChannelMessageRepo: 保存消息 ${message.id}');
  }

  /// 发布响应只补缺失的消息。先到的推送可能已包含后续编辑，不能覆盖。
  Future<void> savePublication(
    ChannelMessageModel message,
    Transaction txn,
  ) async {
    final rows = await txn.query(
      tableName,
      columns: ['CAST(channel_id AS TEXT) AS channel_id'],
      where: '$id = ?',
      whereArgs: [message.id],
      limit: 1,
    );
    if (rows.isEmpty) {
      await saveMessage(message, txn: txn);
    } else if (rows.single[channelId].toString() !=
        message.channelId.toString()) {
      throw StateError('Channel publication belongs to a different channel');
    }
  }

  /// 更新消息ID（用于服务器返回ACK时将临时负数ID替换为真实ID）
  Future<bool> updateMessageId(String oldId, String newId) async {
    final count = await _db.update(
      tableName,
      {id: newId},
      where: '$id = ?',
      whereArgs: [oldId],
    );
    return count > 0;
  }

  /// 批量保存消息
  Future<void> saveMessages(
    List<ChannelMessageModel> messages, {
    Transaction? txn,
  }) async {
    for (final message in messages) {
      await saveMessage(message, txn: txn);
    }
    iPrint('ChannelMessageRepo: 批量保存 ${messages.length} 条消息');
  }

  /// 获取单条消息
  Future<ChannelMessageModel?> getMessage(String messageId) async {
    final maps = await _db.query(
      tableName,
      columns: _messageColumns,
      where: '$id = ?',
      whereArgs: [messageId],
      limit: 1,
    );

    if (maps.isNotEmpty) {
      return ChannelMessageModel.fromMap(maps.first);
    }
    return null;
  }

  /// 更新消息
  Future<int> updateMessage(String messageId, Map<String, dynamic> data) async {
    data.remove(id); // 移除主键
    return await _db.update(
      tableName,
      data,
      where: '$id = ?',
      whereArgs: [messageId],
    );
  }

  /// 删除消息
  Future<int> deleteMessage(String messageId) async {
    return await _db.delete(
      tableName,
      where: '$id = ?',
      whereArgs: [messageId],
    );
  }

  Future<void> editChannelMessage(
    String ownerChannelId,
    String messageId,
    String newContent,
    Transaction txn,
  ) async {
    final updated = await txn.update(
      tableName,
      {content: newContent},
      where: '$channelId = ? AND $id = ?',
      whereArgs: [ownerChannelId, messageId],
    );
    if (updated != 0) return;

    final removed = await txn.query(
      channelMessageRemovalTable,
      columns: ['message_id'],
      where: 'channel_id = ? AND message_id = ?',
      whereArgs: [ownerChannelId, messageId],
      limit: 1,
    );
    if (removed.isEmpty) {
      throw StateError('Channel edit is waiting for its publication');
    }
  }

  Future<bool> hasSeenPublication(
    ChannelMessageModel message,
    Transaction txn,
  ) async {
    final rows = await txn.rawQuery(
      'SELECT 1 FROM $tableName WHERE $channelId = ? AND $id = ? '
      'UNION ALL SELECT 1 FROM $channelMessageRemovalTable '
      'WHERE channel_id = ? AND message_id = ? LIMIT 1',
      [message.channelId, message.id, message.channelId, message.id],
    );
    return rows.isNotEmpty;
  }

  Future<void> deleteChannelMessage(
    String ownerChannelId,
    String messageId,
    Transaction txn,
  ) async {
    await txn.insert(channelMessageRemovalTable, {
      'channel_id': ownerChannelId,
      'message_id': messageId,
    }, conflictAlgorithm: ConflictAlgorithm.ignore);
    await txn.delete(
      tableName,
      where: '$channelId = ? AND $id = ?',
      whereArgs: [ownerChannelId, messageId],
    );
  }

  // ==================== 分页查询 ====================

  /// 分页获取频道消息
  ///
  /// [channelId] 频道 ID
  /// [cursor] 游标（上一页最后一条消息的创建时间），null 表示获取最新消息
  /// [limit] 每页数量
  Future<List<ChannelMessageModel>> getMessages({
    required String channelId,
    int? cursor,
    int limit = 20,
  }) async {
    String where = '${ChannelMessageRepo.channelId} = ?';
    List<dynamic> whereArgs = [channelId];

    if (cursor != null) {
      where += ' AND $createdAt < ?';
      whereArgs.add(cursor);
    }

    final maps = await _db.query(
      tableName,
      columns: _messageColumns,
      where: where,
      whereArgs: whereArgs,
      orderBy: '$createdAt DESC',
      limit: limit,
    );

    return maps.map((map) => ChannelMessageModel.fromMap(map)).toList();
  }

  /// 获取最新的 N 条消息
  Future<List<ChannelMessageModel>> getLatestMessages({
    required String channelId,
    int limit = 20,
  }) async {
    return await getMessages(channelId: channelId, limit: limit);
  }

  /// 获取更早的消息（上拉加载）
  ///
  /// [beforeTime] 获取此时间之前的消息
  Future<List<ChannelMessageModel>> getMessagesBefore({
    required String channelId,
    required int beforeTime,
    int limit = 20,
  }) async {
    final maps = await _db.query(
      tableName,
      columns: _messageColumns,
      where: '${ChannelMessageRepo.channelId} = ? AND $createdAt < ?',
      whereArgs: [channelId, beforeTime],
      orderBy: '$createdAt DESC',
      limit: limit,
    );

    return maps.map((map) => ChannelMessageModel.fromMap(map)).toList();
  }

  /// 获取指定消息之后的消息（下拉加载新消息）
  ///
  /// [afterTime] 获取此时间之后的消息
  Future<List<ChannelMessageModel>> getMessagesAfter({
    required String channelId,
    required int afterTime,
    int limit = 100,
  }) async {
    final maps = await _db.query(
      tableName,
      columns: _messageColumns,
      where: '${ChannelMessageRepo.channelId} = ? AND $createdAt > ?',
      whereArgs: [channelId, afterTime],
      orderBy: '$createdAt ASC',
      limit: limit,
    );

    return maps.map((map) => ChannelMessageModel.fromMap(map)).toList();
  }

  // ==================== 置顶消息 ====================

  /// 获取置顶消息
  ///
  /// 默认上限 [limit] = 100，避免频道长期运行后置顶列表膨胀导致的
  /// 一次性全量读入。调用方需要更多时可显式传入，但应同步考虑 UI 分页。
  /// 传入非正数会回退为默认值 100。
  Future<List<ChannelMessageModel>> getPinnedMessages(
    String channelId, {
    int limit = 100,
  }) async {
    final effectiveLimit = limit > 0 ? limit : 100;
    final maps = await _db.query(
      tableName,
      columns: _messageColumns,
      where: '${ChannelMessageRepo.channelId} = ? AND $isPinned = ?',
      whereArgs: [channelId, 1],
      orderBy: '$createdAt DESC',
      limit: effectiveLimit,
    );

    return maps.map((map) => ChannelMessageModel.fromMap(map)).toList();
  }

  /// 设置消息置顶状态
  Future<int> setMessagePinned(String messageId, bool pinned) async {
    return await _db.update(
      tableName,
      {isPinned: pinned ? 1 : 0},
      where: '$id = ?',
      whereArgs: [messageId],
    );
  }

  // ==================== 辅助查询 ====================

  /// 获取频道最后一条消息
  Future<ChannelMessageModel?> getLastMessage(String channelId) async {
    final maps = await _db.query(
      tableName,
      columns: _messageColumns,
      where: '${ChannelMessageRepo.channelId} = ?',
      whereArgs: [channelId],
      orderBy: '$createdAt DESC',
      limit: 1,
    );

    if (maps.isNotEmpty) {
      return ChannelMessageModel.fromMap(maps.first);
    }
    return null;
  }

  /// Read cached previews in batches; never issue one query per visible row.
  Future<Map<String, ChannelMessageModel>> getLastMessages(
    List<String> channels,
  ) async {
    final unique = channels.toSet().toList(growable: false);
    final result = <String, ChannelMessageModel>{};
    for (var offset = 0; offset < unique.length; offset += 400) {
      final batch = unique.skip(offset).take(400).toList(growable: false);
      final marks = List.filled(batch.length, '?').join(',');
      final rows = await _db.rawQuery(
        'SELECT m.*, CAST(m.$id AS TEXT) AS $id, CAST(m.$channelId AS TEXT) AS $channelId, CAST(m.$authorId AS TEXT) AS $authorId, CAST(m.$channelId AS TEXT) AS exact_channel_id FROM $tableName m WHERE m.$channelId IN ($marks) '
        'AND m.$id = (SELECT latest.$id FROM $tableName latest '
        'WHERE latest.$channelId = m.$channelId '
        'ORDER BY latest.$createdAt DESC, latest.$id DESC LIMIT 1)',
        batch,
      );
      for (final row in rows) {
        final message = ChannelMessageModel.fromMap(row);
        result[row['exact_channel_id'] as String] = message;
      }
    }
    return result;
  }

  /// 获取频道消息总数
  Future<int> getMessageCount(String channelId) async {
    final result = await _db.rawQuery(
      'SELECT COUNT(*) as count FROM $tableName '
      'WHERE ${ChannelMessageRepo.channelId} = ?',
      [channelId],
    );

    return result.isNotEmpty ? parseModelInt(result.first['count']) : 0;
  }

  /// 检查消息是否存在
  Future<bool> messageExists(String messageId) async {
    final maps = await _db.query(
      tableName,
      columns: [id],
      where: '$id = ?',
      whereArgs: [messageId],
      limit: 1,
    );
    return maps.isNotEmpty;
  }

  // ==================== 统计更新 ====================

  /// 增加阅读量（原子操作）
  ///
  /// 与 ChannelRepo.incrementUnreadCount 一致，使用单语句
  /// `UPDATE ... SET view_count = view_count + 1` 避免「SELECT → UPDATE」
  /// 两步写法在并发曝光事件下的丢更新。
  ///
  /// 返回值：rawUpdate 受影响行数（0 表示消息不存在）。
  Future<int> incrementViewCount(String messageId) async {
    return await _db.execute(
      'UPDATE $tableName SET $viewCount = $viewCount + 1 WHERE $id = ?',
      [messageId],
    );
  }

  /// 更新反应统计
  Future<int> updateReactionSummary(
    String messageId,
    Map<String, int> summary,
  ) async {
    return await _db.update(
      tableName,
      {reactionSummary: jsonEncode(summary)},
      where: '$id = ?',
      whereArgs: [messageId],
    );
  }

  // ==================== 批量操作 ====================

  /// 删除频道的所有消息
  Future<int> deleteMessagesByChannel(
    String channelId, {
    Transaction? txn,
  }) async {
    final delete = txn?.delete ?? _db.delete;
    final count = await delete(
      tableName,
      where: '${ChannelMessageRepo.channelId} = ?',
      whereArgs: [channelId],
    );
    iPrint('ChannelMessageRepo: 删除频道 $channelId 的 $count 条消息');
    return count;
  }

  /// 删除旧消息（保留最近 N 条）
  ///
  /// 用于清理存储空间
  Future<int> deleteOldMessages(String channelId, int keepCount) async {
    // 先获取要保留的消息 ID
    final keepIds = await _db.rawQuery(
      'SELECT CAST($id AS TEXT) AS $id FROM $tableName WHERE ${ChannelMessageRepo.channelId} = ? ORDER BY $createdAt DESC LIMIT ?',
      [channelId, keepCount],
    );

    if (keepIds.isEmpty || keepIds.length < keepCount) {
      // 消息数量不足，不需要删除
      return 0;
    }

    // 构建排除列表
    // 用文本保留原始 ID，SQLite 按 INTEGER 列亲和性比较。
    final excludeIds = keepIds.map((row) => row[id].toString()).toList();
    final placeholders = List.filled(excludeIds.length, '?').join(',');

    // 删除不在保留列表中的消息
    final count = await _db.delete(
      tableName,
      where:
          '${ChannelMessageRepo.channelId} = ? AND $id NOT IN ($placeholders)',
      whereArgs: [channelId, ...excludeIds],
    );

    iPrint(
      'ChannelMessageRepo: 清理频道 $channelId 的旧消息，保留 $keepCount 条，删除 $count 条',
    );
    return count;
  }

  /// 批量删除消息
  Future<int> deleteMessages(List<String> messageIds) async {
    if (messageIds.isEmpty) return 0;

    final placeholders = List.filled(messageIds.length, '?').join(',');
    return await _db.delete(
      tableName,
      where: '$id IN ($placeholders)',
      whereArgs: messageIds,
    );
  }

  // ==================== 搜索 ====================

  /// 搜索频道消息（仅搜索文本消息）
  Future<List<ChannelMessageModel>> searchMessages(
    String channelId,
    String keyword, {
    int limit = 50,
  }) async {
    final maps = await _db.query(
      tableName,
      columns: _messageColumns,
      where: '${ChannelMessageRepo.channelId} = ? AND $content LIKE ?',
      whereArgs: [channelId, '%$keyword%'],
      orderBy: '$createdAt DESC',
      limit: limit,
    );

    return maps.map((map) => ChannelMessageModel.fromMap(map)).toList();
  }

  // ==================== 清理操作 ====================

  /// 清理所有频道消息（慎用！）
  Future<void> clearAll() async {
    await _db.delete(tableName);
    iPrint('ChannelMessageRepo: 清理所有频道消息');
  }

  /// 关闭数据库连接（空实现，由 SqliteService 统一管理）
  Future<void> close() async {
    // 由 SqliteService 统一管理
  }
}
