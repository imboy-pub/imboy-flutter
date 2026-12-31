import 'package:imboy/config/env.dart';
import 'package:imboy/config/init.dart' show currentEnv;
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/service/event_bus.dart' show AppEventBus;
import 'package:imboy/service/events/common_events.dart'
    show
        ChannelMessageDeletedEvent,
        ChannelNewMessageEvent,
        ChannelStateChangedEvent,
        ChannelUnreadCountUpdatedEvent,
        ChannelUnreadSummarySyncEvent;
import 'package:imboy/store/api/channel_api.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';
import 'package:imboy/store/model/channel_comment_model.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/channel_model.dart';
import 'package:imboy/store/model/channel_message_model.dart';
import 'package:imboy/store/model/channel_order_model.dart';
import 'package:imboy/store/model/channel_stats_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/channel_subscription_model.dart';
import 'package:imboy/store/repository/channel_repo_sqlite.dart';
import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';
import 'package:imboy/store/repository/channel_message_repo_sqlite.dart';
import 'package:imboy/store/repository/channel_message_outbox_repo.dart';
import 'package:imboy/store/repository/channel_publish_outbox_repo.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:synchronized/synchronized.dart';
import 'package:sqflite_sqlcipher/sqflite.dart' show Database;

import 'account_preferences.dart';

part 'channel_publish_recovery.dart';

enum ChannelSubscribeOutcome { completed, pending, failed, stale }

/// Channel 服务
///
/// 负责协调 API 和本地存储，处理频道业务逻辑。
/// 这是 channel_content 在 Flutter 侧的稳定模块边界，页面层应优先依赖这里。
/// 包括：数据同步、消息处理、订阅管理等
class ChannelService {
  static final ChannelService to = ChannelService._privateConstructor();
  static int _publishRequestSequence = 0;
  final Set<String> _acceptedSubscriptions = {};
  final Set<String> _unsubscribingChannels = {};
  final Map<String, Future<ChannelSubscribeOutcome>> _subscribeRequests = {};

  final ChannelApi api;
  final ChannelRepo repo;
  final ChannelMessageRepo _messageRepo;
  final ChannelMessageOutboxRepo _outboxRepo;
  final ChannelPublishOutboxRepo _publishOutboxRepo;
  final bool bindPublishDatabase;
  final bool Function()? sessionValidForTest;

  ChannelService._privateConstructor()
    : api = ChannelApi(),
      repo = ChannelRepo(),
      _messageRepo = ChannelMessageRepo(),
      _outboxRepo = ChannelMessageOutboxRepo(),
      _publishOutboxRepo = ChannelPublishOutboxRepo(),
      bindPublishDatabase = true,
      sessionValidForTest = null;

  @visibleForTesting
  ChannelService.forTest({
    required this.api,
    required this.repo,
    ChannelMessageRepo? messageRepo,
    ChannelMessageOutboxRepo? outboxRepo,
    ChannelPublishOutboxRepo? publishOutboxRepo,
    this.bindPublishDatabase = false,
    this.sessionValidForTest,
  }) : _messageRepo = messageRepo ?? ChannelMessageRepo(),
       _outboxRepo = outboxRepo ?? ChannelMessageOutboxRepo.noop(),
       _publishOutboxRepo =
           publishOutboxRepo ?? ChannelPublishOutboxRepo.noop();

  // ==================== 频道同步 ====================

  /// 同步订阅的频道列表到本地 SQLite（频道表 + 订阅表）
  ///
  /// 从服务器获取用户订阅的所有频道，并保存到本地；调用方已有分页列表
  /// 时可通过 [fromList] 直接传入，避免重复 API 请求（Slice-1 回归修复：
  /// 冷启动不再自动拉全量订阅，频道列表页加载后必须把订阅对账到本地，
  /// 否则订阅表缺行 → 未读计数 UPDATE 空操作 → 角标恒 0）。
  Future<List<ChannelModel>> syncSubscribedChannels({
    List<ChannelModel>? fromList,
  }) async {
    if (bindPublishDatabase) {
      final user = UserRepoLocal.to;
      if (user.isAuthTransitioning) return [];
      final uid = user.currentUid;
      final generation = user.sessionGeneration;
      final environment = currentEnv;
      final origin = Env().apiBaseUrl;
      bool isCurrent() =>
          uid.isNotEmpty &&
          user.currentUid == uid &&
          user.isCurrentSession(generation) &&
          currentEnv == environment &&
          Env().apiBaseUrl == origin &&
          !user.isAuthTransitioning &&
          (sessionValidForTest?.call() ?? true);
      try {
        final db = await SqliteService.to.db;
        if (db == null || !isCurrent()) return [];
        final channels = fromList ?? await api.getSubscribedChannels();
        if (!isCurrent()) return [];
        await db.transaction((txn) async {
          for (final channel in channels) {
            if (!isCurrent()) throw StateError('stale channel session');
            await repo.saveChannel(channel, txn: txn);
            final existing = await txn.query(
              ChannelRepo.subscriptionTableName,
              columns: [ChannelRepo.subChannelId],
              where: '${ChannelRepo.subChannelId} = ?',
              whereArgs: [channel.id],
            );
            if (existing.isEmpty) {
              await repo.saveSubscription(
                ChannelSubscriptionModel(
                  channelId: channel.id,
                  subscribedAt: DateTime.now(),
                ),
                txn: txn,
              );
            }
            if (!isCurrent()) throw StateError('stale channel session');
          }
        });
        return isCurrent() ? channels : [];
      } catch (e) {
        iPrint('ChannelService: 同步频道失败 - $e');
        return [];
      }
    }
    try {
      final channels = fromList ?? await api.getSubscribedChannels();

      // 保存到本地数据库
      for (final channel in channels) {
        await repo.saveChannel(channel);

        // 创建订阅关系（如果不存在）
        final existing = await repo.getSubscription(channel.id.toString());
        if (existing == null) {
          await repo.saveSubscription(
            ChannelSubscriptionModel(
              channelId: channel.id,
              subscribedAt: DateTime.now(),
            ),
          );
        }
      }

      iPrint('ChannelService: 同步了 ${channels.length} 个频道');
      return channels;
    } catch (e) {
      iPrint('ChannelService: 同步频道失败 - $e');
      return [];
    }
  }

  /// 获取订阅频道列表（服务端权威）。
  Future<List<ChannelModel>> getSubscribedChannels({int limit = 50}) async {
    try {
      return await api.getSubscribedChannels(limit: limit);
    } catch (e) {
      // 不 fail-open：唯一调用点 channel_discover_page._loadSubscribedChannelIds
      // 自带 catch，吞在这里只会让它的 catch 变成死代码。
      iPrint('ChannelService: 获取订阅频道失败 - $e');
      rethrow;
    }
  }

  /// 同步频道消息
  ///
  /// [channelId] 频道 ID
  /// [cursor] 游标（上一页最后一条消息的时间戳）
  Future<List<ChannelMessageModel>> syncMessages({
    required String channelId,
    int? cursor,
    int limit = 20,
  }) async {
    if (bindPublishDatabase) {
      final user = UserRepoLocal.to;
      if (user.isAuthTransitioning) return [];
      final generation = user.sessionGeneration;
      bool isCurrent() =>
          user.isCurrentSession(generation) &&
          !user.isAuthTransitioning &&
          (sessionValidForTest?.call() ?? true);
      try {
        final db = await SqliteService.to.db;
        if (db == null || !isCurrent()) return [];
        await _drainPublishOutbox(channelId);
        if (!isCurrent()) return [];
        final messages = await api.getMessages(
          channelId: channelId,
          cursor: cursor,
          limit: limit,
        );
        if (!isCurrent()) return [];
        for (final message in messages) {
          if (!isCurrent()) return [];
          await _cacheSyncedMessage(db, message, isCurrent);
        }
        if (!isCurrent()) return [];
        await _drainMessageOutbox(channelId);
        return isCurrent() ? messages : [];
      } catch (error) {
        iPrint('ChannelService: 同步消息失败 - $error');
        return [];
      }
    }
    try {
      await _drainPublishOutbox(channelId);
      final messages = await api.getMessages(
        channelId: channelId,
        cursor: cursor,
        limit: limit,
      );

      // 保存到本地数据库；失败时进入持久化 outbox，稍后重放。
      for (final message in messages) {
        await _cacheOrEnqueue(message);
      }

      await _drainMessageOutbox(channelId);

      iPrint('ChannelService: 同步了 ${messages.length} 条频道消息');
      return messages;
    } catch (e) {
      iPrint('ChannelService: 同步消息失败 - $e');
      return [];
    }
  }

  Future<void> _cacheSyncedMessage(
    Database db,
    ChannelMessageModel message,
    bool Function() isCurrent,
  ) async {
    try {
      final channelId = message.channelId.toString();
      final rows = await db.query(
        ChannelRepo.tableName,
        columns: [ChannelRepo.id],
        where: '${ChannelRepo.id} = ?',
        whereArgs: [message.channelId],
        limit: 1,
      );
      if (!isCurrent()) return;
      final remote = rows.isEmpty ? await api.getChannel(channelId) : null;
      if (!isCurrent()) return;
      await db.transaction((txn) async {
        if (!isCurrent()) throw StateError('stale message session');
        if (remote != null) await repo.saveChannel(remote, txn: txn);
        if (await repo.getChannel(channelId, txn: txn) == null) {
          throw StateError('channel not cached');
        }
        await _messageRepo.saveMessage(message, txn: txn);
        await _outboxRepo.remove(message.id, txn: txn);
        if (!isCurrent()) throw StateError('stale message session');
      });
    } catch (error) {
      if (!isCurrent()) return;
      try {
        await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale message session');
          await _outboxRepo.enqueue(message, error: error.toString(), txn: txn);
          if (!isCurrent()) throw StateError('stale message session');
        });
      } catch (outboxError) {
        iPrint(
          'ChannelService: 本地缓存与 outbox 均失败 - ${message.id}: $outboxError',
        );
      }
    }
  }

  // ==================== 订阅管理 ====================

  String _subscriptionKey(String uid, String channelId) =>
      '${Env().apiBaseUrl.length}:${Env().apiBaseUrl}:$uid:$channelId';

  bool hasPendingSubscription(String channelId) => _acceptedSubscriptions
      .contains(_subscriptionKey(UserRepoLocal.to.currentUid, channelId));

  Future<ChannelSubscribeOutcome> subscribeChannelResult(String channelId) {
    final uid = UserRepoLocal.to.currentUid;
    final key = _subscriptionKey(uid, channelId);
    if (_unsubscribingChannels.contains(key)) {
      return Future.value(ChannelSubscribeOutcome.stale);
    }
    final current = _subscribeRequests[key];
    if (current != null) return current;
    final request = _subscribeChannelResult(channelId, uid, key);
    _subscribeRequests[key] = request;
    return request.whenComplete(() => _subscribeRequests.remove(key));
  }

  Future<bool> subscribeChannel(String channelId) async =>
      await subscribeChannelResult(channelId) ==
      ChannelSubscribeOutcome.completed;

  Future<ChannelSubscribeOutcome> _subscribeChannelResult(
    String channelId,
    String uid,
    String key,
  ) async {
    final user = UserRepoLocal.to;
    final generation = user.sessionGeneration;
    final source = Env().apiBaseUrl;
    bool isCurrent() =>
        !bindPublishDatabase ||
        (uid.isNotEmpty &&
            uid == user.currentUid &&
            Env().apiBaseUrl == source &&
            user.isCurrentSession(generation) &&
            !user.isAuthTransitioning &&
            (sessionValidForTest?.call() ?? true));
    var accepted = _acceptedSubscriptions.contains(key);
    try {
      final db = bindPublishDatabase ? await SqliteService.to.db : null;
      if (!isCurrent() || (bindPublishDatabase && db == null)) {
        return ChannelSubscribeOutcome.stale;
      }
      if (!accepted) {
        final success = await api.subscribe(channelId);
        if (!success) {
          return isCurrent()
              ? ChannelSubscribeOutcome.failed
              : ChannelSubscribeOutcome.stale;
        }
        accepted = true;
        _acceptedSubscriptions.add(key);
      }
      if (!isCurrent()) return ChannelSubscribeOutcome.stale;
      final channel = await api.getChannel(channelId);
      if (!isCurrent()) return ChannelSubscribeOutcome.stale;
      if (channel == null ||
          (bindPublishDatabase &&
              (channel.id.toString() != channelId || !channel.isSubscribed))) {
        return ChannelSubscribeOutcome.pending;
      }
      final subscription = ChannelSubscriptionModel(
        channelId: channelId,
        subscribedAt: DateTime.now(),
      );
      if (db != null) {
        await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale channel session');
          await repo.saveChannel(channel, txn: txn);
          final existing = await txn.query(
            ChannelRepo.subscriptionTableName,
            columns: [ChannelRepo.subChannelId],
            where: '${ChannelRepo.subChannelId} = ?',
            whereArgs: [channel.id],
          );
          if (existing.isEmpty) {
            await repo.saveSubscription(subscription, txn: txn);
          }
          if (!isCurrent()) throw StateError('stale channel session');
        });
      } else {
        await repo.saveChannel(channel);
        await repo.saveSubscription(subscription);
      }
      if (!isCurrent()) return ChannelSubscribeOutcome.stale;
      _acceptedSubscriptions.remove(key);
      return ChannelSubscribeOutcome.completed;
    } catch (e) {
      iPrint('ChannelService: 订阅频道对账失败 - $e');
      if (!isCurrent()) return ChannelSubscribeOutcome.stale;
      return accepted
          ? ChannelSubscribeOutcome.pending
          : ChannelSubscribeOutcome.failed;
    }
  }

  /// 取消订阅频道
  ///
  /// 同时更新服务器和本地数据
  Future<bool> unsubscribeChannel(String channelId) async {
    final key = _subscriptionKey(UserRepoLocal.to.currentUid, channelId);
    if (_acceptedSubscriptions.contains(key) ||
        _subscribeRequests.containsKey(key) ||
        !_unsubscribingChannels.add(key)) {
      return false;
    }
    try {
      final user = UserRepoLocal.to;
      final uid = user.currentUid;
      final generation = user.sessionGeneration;
      final source = Env().apiBaseUrl;
      bool isCurrent() =>
          !bindPublishDatabase ||
          (uid.isNotEmpty &&
              uid == user.currentUid &&
              Env().apiBaseUrl == source &&
              user.isCurrentSession(generation) &&
              !user.isAuthTransitioning &&
              (sessionValidForTest?.call() ?? true));
      final db = bindPublishDatabase ? await SqliteService.to.db : null;
      if (!isCurrent() || (bindPublishDatabase && db == null)) return false;
      final success = await api.unsubscribe(channelId);
      if (!success || !isCurrent()) return false;
      if (db != null) {
        await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale channel session');
          await txn.delete(
            ChannelRepo.subscriptionTableName,
            where: '${ChannelRepo.subChannelId} = ?',
            whereArgs: [channelId],
          );
          if (!isCurrent()) throw StateError('stale channel session');
        });
        if (!isCurrent()) return false;
      } else {
        await repo.deleteSubscription(channelId);
      }

      iPrint('ChannelService: 取消订阅成功 - $channelId');
      return true;
    } catch (e) {
      iPrint('ChannelService: 取消订阅失败 - $e');
      return false;
    } finally {
      _unsubscribingChannels.remove(key);
    }
  }

  /// 获取本地频道订阅配置信息
  Future<ChannelSubscriptionModel?> getSubscription(String channelId) async {
    try {
      return await repo.getSubscription(channelId);
    } catch (e) {
      iPrint('ChannelService: 获取本地订阅配置失败 - $e');
      return null;
    }
  }

  /// 设置频道免打扰（静音）状态
  Future<bool> setMuted(String channelId, bool muted) async {
    try {
      int rows;
      if (bindPublishDatabase) {
        final user = UserRepoLocal.to;
        if (user.isAuthTransitioning) return false;
        final uid = user.currentUid;
        final generation = user.sessionGeneration;
        bool isCurrent() =>
            uid.isNotEmpty &&
            user.currentUid == uid &&
            user.isCurrentSession(generation) &&
            !user.isAuthTransitioning &&
            (sessionValidForTest?.call() ?? true);
        final db = await SqliteService.to.db;
        if (db == null || !isCurrent()) return false;
        rows = await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale channel session');
          final updated = await repo.setMuted(channelId, muted, txn: txn);
          if (!isCurrent()) throw StateError('stale channel session');
          return updated;
        });
        if (!isCurrent()) return false;
      } else {
        rows = await repo.setMuted(channelId, muted);
      }
      if (rows > 0) {
        AppEventBus.fire(
          ChannelStateChangedEvent(
            channelId: channelId,
            action: 'channel_muted_changed',
            payload: {'is_muted': muted},
          ),
        );
        return true;
      }
      return false;
    } catch (e) {
      iPrint('ChannelService: 设置静音失败 - $e');
      return false;
    }
  }

  /// 设置频道消息通知启用状态
  Future<bool> setNotificationsEnabled(String channelId, bool enabled) async {
    try {
      final rows = await repo.setNotificationsEnabled(channelId, enabled);
      if (rows > 0) {
        AppEventBus.fire(
          ChannelStateChangedEvent(
            channelId: channelId,
            action: 'channel_notifications_changed',
            payload: {'notifications_enabled': enabled},
          ),
        );
        return true;
      }
      return false;
    } catch (e) {
      iPrint('ChannelService: 设置通知开关失败 - $e');
      return false;
    }
  }

  // ==================== 消息操作 ====================

  /// 发布频道消息
  ///
  /// [channelId] 频道 ID
  /// [content] 消息内容
  /// [msgType] 消息类型
  Future<ChannelMessageModel?> publishMessage({
    required String channelId,
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    String? requestId,
  }) => _publishMessage(
    channelId: channelId,
    content: content,
    msgType: msgType,
    payload: payload,
    requestId: requestId,
  );

  Future<ChannelMessageModel?> publishRecoveredMessage({
    required String channelId,
    required String content,
    required String msgType,
    required Map<String, dynamic>? payload,
    required bool Function() isTargetCurrent,
    required ReserveAttachmentRecoveryDispatch reserve,
  }) => _publishMessage(
    channelId: channelId,
    content: content,
    msgType: msgType,
    payload: payload,
    isTargetCurrent: isTargetCurrent,
    reserve: reserve,
  );

  Future<ChannelMessageModel?> _publishBound({
    required Database db,
    required bool Function() isCurrent,
    required String requestId,
    required String channelId,
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    bool retryExisting = false,
    SettleAttachmentRecoveryDispatch? settle,
    String? recoveryUserId,
  }) async {
    ChannelMessageModel? message;
    try {
      message = await api.publishMessage(
        channelId: channelId,
        content: content,
        msgType: msgType,
        payload: payload,
        requestId: requestId,
      );
      if (message == null) throw StateError('publish response message is null');
      await _settleRecoveredMessage(settle);
    } catch (error) {
      if (!isCurrent()) return null;
      try {
        await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale publish session');
          if (retryExisting) {
            await _publishOutboxRepo.markRetry(requestId, error, txn: txn);
          } else {
            await _publishOutboxRepo.enqueue(
              requestId: requestId,
              channelId: channelId,
              content: content,
              msgType: msgType,
              payload: payload,
              error: error.toString(),
              txn: txn,
            );
          }
          if (!isCurrent()) throw StateError('stale publish session');
        });
      } catch (error) {
        iPrint('ChannelService: 发布失败且 outbox 写入失败 - $error');
      }
      return null;
    }
    if (!isCurrent()) return null;
    try {
      ChannelModel? remote;
      final rows = await db.query(
        ChannelRepo.tableName,
        columns: [ChannelRepo.id],
        where: '${ChannelRepo.id} = ?',
        whereArgs: [message.channelId],
        limit: 1,
      );
      if (!isCurrent()) return null;
      if (rows.isEmpty) remote = await api.getChannel(channelId);
      if (!isCurrent()) return null;
      await db.transaction((txn) async {
        if (!isCurrent()) throw StateError('stale publish session');
        if (remote != null) await repo.saveChannel(remote, txn: txn);
        final existing = await repo.getChannel(channelId, txn: txn);
        if (existing == null) throw StateError('channel is not cached');
        await _messageRepo.savePublication(message!, txn);
        if ((await _outboxRepo.current(message!.id, txn))?.publication ==
            true) {
          await _outboxRepo.remove(message!.id, txn: txn);
        }
        await _publishOutboxRepo.remove(requestId, txn: txn);
        if (recoveryUserId != null) {
          await AttachmentUploadTaskRepo().recordChannelRecoverySubmission(
            txn: txn,
            userId: recoveryUserId,
            requestId: requestId,
          );
        }
        if (!isCurrent()) throw StateError('stale publish session');
      });
    } catch (error) {
      if (!isCurrent()) return null;
      try {
        await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale publish session');
          await _outboxRepo.enqueue(
            message!,
            publication: true,
            error: error.toString(),
            txn: txn,
          );
          await _publishOutboxRepo.remove(requestId, txn: txn);
          if (recoveryUserId != null) {
            await AttachmentUploadTaskRepo().recordChannelRecoverySubmission(
              txn: txn,
              userId: recoveryUserId,
              requestId: requestId,
            );
          }
          if (!isCurrent()) throw StateError('stale publish session');
        });
      } catch (outboxError) {
        iPrint('ChannelService: 本地缓存与 outbox 均失败 - $outboxError');
      }
    }
    return isCurrent() ? message : null;
  }

  Future<Map<String, ChannelMessageModel>> getCachedPreviews(
    List<String> channelIds,
  ) => _messageRepo.getLastMessages(channelIds);

  /// 获取频道消息列表（优先本地，失败则从服务器获取）
  Future<ChannelMessageModel?> getMessage(String channelId, String messageId) =>
      api.getMessage(channelId, messageId);

  Future<List<ChannelMessageModel>> getMessages({
    required String channelId,
    int? cursor,
    int limit = 20,
  }) async {
    final user = UserRepoLocal.to;
    if (user.isAuthTransitioning) return [];
    final generation = user.sessionGeneration;
    bool isCurrent() =>
        user.isCurrentSession(generation) &&
        !user.isAuthTransitioning &&
        (sessionValidForTest?.call() ?? true);
    await _drainPublishOutbox(channelId);
    if (!isCurrent()) return [];
    await _drainMessageOutbox(channelId);
    if (!isCurrent()) return [];

    // 先从本地获取
    final localMessages = await _messageRepo.getMessages(
      channelId: channelId,
      cursor: cursor,
      limit: limit,
    );
    if (!isCurrent()) return [];

    // 如果本地有数据，直接返回
    if (localMessages.isNotEmpty) {
      return localMessages;
    }

    // 本地无数据，从服务器同步
    return await syncMessages(
      channelId: channelId,
      cursor: cursor,
      limit: limit,
    );
  }

  static String _issuePublishRequestId() {
    final timestamp = DateTime.now().microsecondsSinceEpoch;
    _publishRequestSequence = (_publishRequestSequence + 1) & 0x7fffffff;
    return '$timestamp-$_publishRequestSequence';
  }

  /// 重放待发布请求。每条请求使用原 request_id，服务端据此保证幂等。
  Future<void> _drainPublishOutbox(String channelId) async {
    if (bindPublishDatabase) {
      final user = UserRepoLocal.to;
      if (user.isAuthTransitioning) return;
      final generation = user.sessionGeneration;
      final uid = user.currentUid;
      bool isCurrent() =>
          user.isCurrentSession(generation) &&
          !user.isAuthTransitioning &&
          (sessionValidForTest?.call() ?? true);
      try {
        final db = await SqliteService.to.db;
        if (db == null || !isCurrent()) return;
        final pending = await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale publish session');
          final items = await _publishOutboxRepo.pending(
            channelId: channelId,
            txn: txn,
          );
          if (!isCurrent()) throw StateError('stale publish session');
          return items;
        });
        for (final item in pending) {
          if (!isCurrent()) return;
          await _publishBound(
            db: db,
            isCurrent: isCurrent,
            requestId: item.requestId,
            channelId: item.channelId,
            content: item.content,
            msgType: item.msgType,
            payload: item.payload,
            retryExisting: true,
            recoveryUserId: uid,
          );
        }
      } catch (error) {
        iPrint('ChannelService: 读取发布 outbox 失败 - $error');
      }
      return;
    }
    try {
      final pending = await _publishOutboxRepo.pending(channelId: channelId);
      for (final item in pending) {
        try {
          final message = await api.publishMessage(
            channelId: item.channelId,
            content: item.content,
            msgType: item.msgType,
            payload: item.payload,
            requestId: item.requestId,
          );
          if (message == null) {
            throw StateError('publish response message is null');
          }
          await _publishOutboxRepo.remove(item.requestId);
          await _cacheOrEnqueue(message);
        } catch (e) {
          await _publishOutboxRepo.markRetry(item.requestId, e);
          iPrint(
            'ChannelService: 发布 outbox 重放失败 - '
            '${item.requestId}: $e',
          );
        }
      }
    } catch (e) {
      // outbox 不得阻塞正常的服务端拉取路径；下次进入/同步时继续尝试。
      iPrint('ChannelService: 读取发布 outbox 失败 - $e');
    }
  }

  /// 补齐消息父频道后保存；任何本地失败都转入持久化 outbox。
  Future<void> _cacheOrEnqueue(
    ChannelMessageModel message, {
    bool Function()? isCurrent,
  }) async {
    try {
      final channelId = message.channelId.toString();
      var channel = await repo.getChannel(channelId);
      if (isCurrent != null && !isCurrent()) return;
      if (channel == null) {
        channel = await api.getChannel(channelId);
        if (isCurrent != null && !isCurrent()) return;
        if (channel != null) await repo.saveChannel(channel);
      }
      if (isCurrent != null && !isCurrent()) return;
      if (channel == null) {
        throw StateError('channel ${message.channelId} is not cached');
      }
      await _messageRepo.saveMessage(message);
      if (isCurrent != null && !isCurrent()) return;
      await _outboxRepo.remove(message.id);
    } catch (e) {
      if (isCurrent != null && !isCurrent()) return;
      try {
        await _outboxRepo.enqueue(message, error: e.toString());
        iPrint('ChannelService: 本地缓存失败，已进入消息 outbox - ${message.id}: $e');
      } catch (outboxError) {
        iPrint(
          'ChannelService: 本地缓存与 outbox 均失败 - ${message.id}: $outboxError',
        );
      }
    }
  }

  /// 重放到期 outbox。单条失败只延迟该条，不阻塞其它消息。
  Future<void> _drainMessageOutbox(String channelId) async {
    if (bindPublishDatabase) {
      final user = UserRepoLocal.to;
      if (user.isAuthTransitioning) return;
      final generation = user.sessionGeneration;
      bool isCurrent() =>
          user.isCurrentSession(generation) &&
          !user.isAuthTransitioning &&
          (sessionValidForTest?.call() ?? true);
      try {
        final db = await SqliteService.to.db;
        if (db == null || !isCurrent()) return;
        final pending = await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale message session');
          final items = await _outboxRepo.pending(
            channelId: channelId,
            txn: txn,
          );
          if (!isCurrent()) throw StateError('stale message session');
          return items;
        });
        for (final message in pending) {
          if (!isCurrent()) return;
          try {
            final rows = await db.query(
              ChannelRepo.tableName,
              columns: [ChannelRepo.id],
              where: '${ChannelRepo.id} = ?',
              whereArgs: [message.channelId],
              limit: 1,
            );
            if (!isCurrent()) return;
            final remote = rows.isEmpty
                ? await api.getChannel(channelId)
                : null;
            if (!isCurrent()) return;
            await db.transaction((txn) async {
              if (!isCurrent()) throw StateError('stale message session');
              if (remote != null) await repo.saveChannel(remote, txn: txn);
              if (await repo.getChannel(channelId, txn: txn) == null) {
                throw StateError('channel $channelId is not cached');
              }
              final entry = await _outboxRepo.current(message.id, txn);
              if (entry == null ||
                  entry.message.channelId != message.channelId) {
                return;
              }
              if (entry.publication) {
                await _messageRepo.savePublication(entry.message, txn);
              } else {
                await _messageRepo.saveMessage(entry.message, txn: txn);
              }
              await _outboxRepo.remove(message.id, txn: txn);
              if (!isCurrent()) throw StateError('stale message session');
            });
          } catch (error) {
            if (!isCurrent()) return;
            await db.transaction((txn) async {
              if (!isCurrent()) throw StateError('stale message session');
              await _outboxRepo.markRetry(message.id, error, txn: txn);
              if (!isCurrent()) throw StateError('stale message session');
            });
          }
        }
      } catch (error) {
        iPrint('ChannelService: 消息 outbox 重放失败 - $error');
      }
      return;
    }
    try {
      final pending = await _outboxRepo.pending(channelId: channelId);
      for (final message in pending) {
        try {
          final channel = await getChannel(channelId);
          if (channel == null) {
            throw StateError('channel $channelId is not cached');
          }
          await _messageRepo.saveMessage(message);
          await _outboxRepo.remove(message.id);
        } catch (e) {
          await _outboxRepo.markRetry(message.id, e);
          iPrint('ChannelService: 消息 outbox 重放失败 - ${message.id}: $e');
        }
      }
    } catch (e) {
      // outbox 不得阻塞正常的服务端拉取路径；下次进入/同步时继续尝试。
      iPrint('ChannelService: 读取消息 outbox 失败 - $e');
    }
  }

  /// 删除频道。
  Future<bool> deleteChannel(String channelId) async {
    try {
      final success = await api.deleteChannel(channelId);
      if (!success) return false;
      await repo.deleteChannel(channelId);
      iPrint('ChannelService: 删除频道成功 - $channelId');
      return true;
    } catch (e) {
      iPrint('ChannelService: 删除频道失败 - $e');
      return false;
    }
  }

  // ==================== 未读计数 ====================

  /// 获取频道未读总数
  Future<int> getTotalUnreadCount() async {
    return await repo.getTotalUnreadCount();
  }

  /// 获取指定频道的未读数
  Future<int> getUnreadCount(String channelId) async {
    final subscription = await repo.getSubscription(channelId);
    return subscription?.unreadCount ?? 0;
  }

  /// 批量获取多个频道的未读数映射 {channelId: unreadCount}
  /// 供列表页一次性合并未读徽标，避免逐个查询。
  Future<Map<int, int>> getUnreadMap(List<int> channelIds) async {
    final result = <int, int>{};
    for (final id in channelIds) {
      final sub = await repo.getSubscription(id.toString());
      if (sub != null && sub.unreadCount > 0) {
        result[id] = sub.unreadCount;
      }
    }
    return result;
  }

  /// 更新频道未读计数
  ///
  /// 由 S2C 消息处理器调用，更新本地未读计数
  Future<void> updateUnreadCount(String channelId, int count) async {
    try {
      await repo.updateUnreadCount(channelId, count);
      iPrint('ChannelService: 更新未读计数 - $channelId: $count');
    } catch (e) {
      iPrint('ChannelService: 更新未读计数失败 - $e');
    }
  }

  /// 拉取服务端未读汇总并对账到本地订阅表
  ///
  /// 用于冷启动或页面刷新时的权威修正，避免仅依赖推送增量。
  Future<Map<String, dynamic>> syncUnreadSummary({
    String trigger = 'manual',
  }) async {
    const source = 'server_unread_summary_pull';
    int changed = 0;
    int totalUnread = 0;
    try {
      final summary = await api.getUnreadSummary();
      final rawChannels = summary['channels'];

      // 载荷守卫：必须显式为 List（含空 List），才可视为「权威未读集合」。
      // - `channels` 缺失或为 null/非 List 表示上游异常或版本错配：
      //   不得用空白权威集清零本地未读；仅上报 success=false 供观测。
      // - `channels: []` 是合法的权威空集，表示无未读，允许清零。
      if (rawChannels is! List) {
        iPrint(
          'ChannelService: 未读汇总载荷异常 - '
          'channels 字段缺失或类型错误 (type=${rawChannels.runtimeType})',
        );
        AppEventBus.fireTracked(
          ChannelUnreadSummarySyncEvent(
            trigger: trigger,
            source: source,
            totalUnread: totalUnread,
            changedSubscriptions: changed,
            success: false,
          ),
        );
        return const {};
      }

      final authoritativeByChannel = <String, int>{};
      for (final item in rawChannels.whereType<Map<String, dynamic>>()) {
        final row = Map<String, dynamic>.from(item);
        final channelId = parseModelString(row['channel_id']);
        if (channelId.isEmpty) continue;
        authoritativeByChannel[channelId] = parseModelInt(row['unread_count']);
      }

      final subscriptions = await repo.getAllSubscriptions();
      for (final sub in subscriptions) {
        final nextUnread =
            authoritativeByChannel[sub.channelId.toString()] ?? 0;
        if (sub.unreadCount == nextUnread) continue;
        await repo.updateUnreadCount(sub.channelId.toString(), nextUnread);
        changed++;
        AppEventBus.fire(
          ChannelUnreadCountUpdatedEvent(
            channelId: sub.channelId.toString(),
            unreadCount: nextUnread,
          ),
        );
      }

      totalUnread = parseModelInt(summary['total_unread']);
      AppEventBus.fire(
        ChannelUnreadCountUpdatedEvent(
          channelId: 'unread_summary',
          unreadCount: totalUnread,
        ),
      );
      AppEventBus.fireTracked(
        ChannelUnreadSummarySyncEvent(
          trigger: trigger,
          source: source,
          totalUnread: totalUnread,
          changedSubscriptions: changed,
          success: true,
        ),
      );

      iPrint('ChannelService: 未读汇总同步完成 - changed=$changed, total=$totalUnread');
      return summary;
    } catch (e) {
      iPrint('ChannelService: 同步未读汇总失败 - $e');
      AppEventBus.fireTracked(
        ChannelUnreadSummarySyncEvent(
          trigger: trigger,
          source: source,
          totalUnread: totalUnread,
          changedSubscriptions: changed,
          success: false,
        ),
      );
      return const {};
    }
  }

  /// 标记频道消息已读
  ///
  /// 三步同步：API 通知服务端 → 本地 DB 清零 → 广播
  /// [ChannelUnreadCountUpdatedEvent]，驱动 UI 徽标与总未读缓存刷新。
  /// 缺任一步都会导致服务端/本地/UI 状态不一致。
  Future<bool> markAsRead(String channelId, String messageId) async {
    try {
      // 更新服务器
      await api.markAsRead(channelId, messageId);

      // 更新本地
      await repo.markAsRead(channelId, messageId);

      // 广播 0 未读，驱动 UI 徽标与 _ChannelUnreadCountCache 刷新。
      AppEventBus.fire(
        ChannelUnreadCountUpdatedEvent(channelId: channelId, unreadCount: 0),
      );

      iPrint('ChannelService: 标记已读 - $channelId/$messageId');
      return true;
    } catch (e) {
      iPrint('ChannelService: 标记已读失败 - $e');
      return false;
    }
  }

  /// 记录消息阅读量（累加频道统计 total_views）。
  ///
  /// 前端此前定义了上报端点却从未调用，导致频道"阅读"恒为 0。
  /// 进入沉浸阅读页时 fire-and-forget 上报；失败静默，不阻塞阅读。
  /// 需后端 `POST /api/v1/channel/:cid/message/:mid/view` 端点已部署。
  Future<bool> recordMessageView(String channelId, String messageId) async {
    try {
      return await api.recordMessageView(
        channelId: channelId,
        messageId: messageId,
      );
    } catch (e) {
      iPrint('ChannelService: 记录阅读失败 - $e');
      return false;
    }
  }

  /// 设置消息置顶状态。
  Future<bool> setMessagePinned(
    String channelId,
    String messageId,
    bool pinned,
  ) async {
    try {
      final success = await api.setMessagePinned(channelId, messageId, pinned);
      if (success) {
        await _messageRepo.setMessagePinned(messageId, pinned);
      }
      iPrint(
        'ChannelService: 设置消息置顶${success ? "成功" : "失败"} - '
        '$channelId/$messageId/$pinned',
      );
      return success;
    } catch (e) {
      iPrint('ChannelService: 设置消息置顶失败 - $e');
      return false;
    }
  }

  /// 删除频道消息。
  Future<bool> deleteMessage(String channelId, String messageId) async {
    try {
      final success = await api.deleteMessage(channelId, messageId);
      if (success) {
        await _messageRepo.deleteMessage(messageId);
        AppEventBus.fire(
          ChannelMessageDeletedEvent(
            channelId: channelId,
            messageId: messageId,
            reason: 'deleted',
          ),
        );
      }
      iPrint(
        'ChannelService: 删除频道消息${success ? "成功" : "失败"} - '
        '$channelId/$messageId',
      );
      return success;
    } catch (e) {
      iPrint('ChannelService: 删除频道消息失败 - $e');
      return false;
    }
  }

  // ==================== 订单相关（付费频道） ====================

  /// 创建订单
  Future<ChannelOrderModel?> createOrder(String channelId) async {
    try {
      final order = await api.createOrder(channelId: channelId);
      if (order == null) return null;
      iPrint('ChannelService: 创建订单成功 - ${order.orderNo}');
      return order;
    } catch (e) {
      iPrint('ChannelService: 创建订单失败 - $e');
      return null;
    }
  }

  /// 支付订单
  Future<bool> payOrder(String orderNo) async {
    try {
      final success = await api.payOrder(orderNo: orderNo);
      iPrint('ChannelService: 支付订单${success ? "成功" : "失败"} - $orderNo');
      return success;
    } catch (e) {
      iPrint('ChannelService: 支付订单失败 - $e');
      return false;
    }
  }

  /// 取消待支付订单，避免支付失败后遗留孤儿订单。
  Future<bool> cancelOrder(String orderNo) async {
    try {
      final success = await api.cancelOrder(orderNo: orderNo);
      iPrint('ChannelService: 取消订单${success ? "成功" : "失败"} - $orderNo');
      return success;
    } catch (e) {
      iPrint('ChannelService: 取消订单失败 - $e');
      return false;
    }
  }

  /// 创建并支付订单（最小闭环）
  Future<ChannelOrderModel?> createAndPayOrder(String channelId) async {
    final order = await createOrder(channelId);
    if (order == null) return null;

    final paid = await payOrder(order.orderNo);
    if (!paid) {
      try {
        await api.cancelOrder(orderNo: order.orderNo);
      } catch (e) {
        iPrint('ChannelService: 支付失败后回收订单失败 - $e');
      }
      return null;
    }

    return await getOrder(order.orderNo);
  }

  /// 获取我的订单列表
  Future<List<ChannelOrderModel>> getMyOrders() async {
    try {
      return await api.getMyOrders();
    } catch (e) {
      // 不 fail-open：付费场景把失败伪装成"暂无订单"，用户会以为钱白付了。
      // 调用点 channel_paywall_view._showMyOrdersSheet 已补 catch + 提示。
      iPrint('ChannelService: 获取我的订单失败 - $e');
      rethrow;
    }
  }

  /// 获取订单详情
  Future<ChannelOrderModel?> getOrder(String orderNo) async {
    try {
      return await api.getOrder(orderNo: orderNo);
    } catch (e) {
      iPrint('ChannelService: 获取订单详情失败 - $e');
      return null;
    }
  }

  // ==================== 邀请相关（私有频道） ====================

  static const _receivedInvitationKey = 'channel_received_invitation_wal';
  static final _receivedInvitationLock = Lock();

  Future<void> applyWalChannelInvitation(
    String invitationId,
    String channelId,
    AccountPreferences owner,
  ) async {
    final entry = '$invitationId:$channelId';
    final result = await _receivedInvitationLock.synchronized(
      () => owner.updateList(_receivedInvitationKey, (current) {
        if (current.contains(entry)) return current;
        return [...current, entry];
      }),
    );
    if (result == null || !owner.isCurrent) {
      throw StateError('channel invitation was not recorded');
    }
    await handleChannelInvitationCreated({
      'invitation_id': invitationId,
      'channel_id': channelId,
    });
  }

  List<Map<String, dynamic>> pendingWalInvitations(AccountPreferences owner) {
    return [
      for (final entry in owner.readList(_receivedInvitationKey))
        if (entry.split(':') case [final id, final channelId])
          {'id': id, 'channel_id': channelId, 'status': 0, 'wal_pending': true},
    ];
  }

  /// 获取我收到的邀请
  Future<List<Map<String, dynamic>>> getMyInvitations() async {
    final owner = AccountPreferences.capture();
    final sent = owner.readList(_receivedInvitationKey).toSet();
    try {
      final fetched = await api.getMyInvitations();
      if (sent.isNotEmpty) {
        final fetchedKeys = {
          for (final row in fetched)
            "${parseModelString(row['id'] ?? row['invitation_id'])}:"
                "${parseModelString(row['channel_id'])}",
        };
        await _receivedInvitationLock.synchronized(
          () => owner.updateList(
            _receivedInvitationKey,
            (current) => current
                .where(
                  (entry) =>
                      !sent.contains(entry) || !fetchedKeys.contains(entry),
                )
                .toList(),
          ),
        );
      }
      return fetched;
    } catch (e) {
      // 不 fail-open：channel_invitation_page 已写好 _error + 重试 UI，
      // 吞掉异常会让"网络挂了"渲染成"你没有任何邀请"。
      iPrint('ChannelService: 获取我的邀请失败 - $e');
      rethrow;
    }
  }

  /// 获取我发出的邀请
  Future<List<Map<String, dynamic>>> getSentInvitations() async {
    try {
      return await api.getSentInvitations();
    } catch (e) {
      // 不 fail-open：两个调用点各自 catch —— channel_invitation_page 渲染
      // 失败态，channel_subscriber_page 降级为不过滤联系人。
      iPrint('ChannelService: 获取已发邀请失败 - $e');
      rethrow;
    }
  }

  /// 接受邀请
  Future<bool> acceptInvitation(String invitationId) async {
    try {
      final success = await api.acceptInvitation(invitationId: invitationId);
      iPrint('ChannelService: 接受邀请${success ? "成功" : "失败"} - $invitationId');
      return success;
    } catch (e) {
      iPrint('ChannelService: 接受邀请失败 - $e');
      return false;
    }
  }

  /// 拒绝邀请
  Future<bool> rejectInvitation(String invitationId) async {
    try {
      final success = await api.rejectInvitation(invitationId: invitationId);
      iPrint('ChannelService: 拒绝邀请${success ? "成功" : "失败"} - $invitationId');
      return success;
    } catch (e) {
      iPrint('ChannelService: 拒绝邀请失败 - $e');
      return false;
    }
  }

  /// 发送邀请（私有频道管理员邀请联系人加入）
  ///
  /// 返回 `true` 表示邀请已成功创建；`false` 表示失败（已邀请/权限不足/网络异常）。
  Future<bool> sendInvitation({
    required String channelId,
    required String inviteeUid,
  }) async {
    if (channelId.isEmpty || inviteeUid.isEmpty) return false;
    try {
      final result = await api.createInvitation(
        channelId: channelId,
        inviteeUid: inviteeUid,
      );
      final ok = result != null;
      iPrint(
        'ChannelService: 发送邀请${ok ? "成功" : "失败"} - channel=$channelId invitee=$inviteeUid',
      );
      return ok;
    } catch (e) {
      iPrint('ChannelService: 发送邀请异常 - $e');
      return false;
    }
  }

  // ==================== 统计和互动 ====================

  /// 获取频道统计。
  Future<ChannelStatsModel?> getChannelStats(String channelId) async {
    try {
      return await api.getChannelStats(channelId);
    } catch (e) {
      iPrint('ChannelService: 获取频道统计失败 - $e');
      return null;
    }
  }

  /// 添加消息反应。
  Future<bool> addReaction({
    required String channelId,
    required String messageId,
    required String reactionType,
  }) async {
    try {
      final success = await api.addReaction(
        channelId: channelId,
        messageId: messageId,
        reactionType: reactionType,
      );
      iPrint('ChannelService: 添加消息反应${success ? "成功" : "失败"} - $messageId');
      return success;
    } catch (e) {
      iPrint('ChannelService: 添加消息反应失败 - $e');
      return false;
    }
  }

  /// 移除消息反应。
  Future<bool> removeReaction({
    required String channelId,
    required String messageId,
    required String reactionType,
  }) async {
    try {
      final success = await api.removeReaction(
        channelId: channelId,
        messageId: messageId,
        reactionType: reactionType,
      );
      iPrint('ChannelService: 移除消息反应${success ? "成功" : "失败"} - $messageId');
      return success;
    } catch (e) {
      iPrint('ChannelService: 移除消息反应失败 - $e');
      return false;
    }
  }

  // ==================== WebSocket 消息处理 ====================

  /// 处理 WebSocket 推送的频道消息
  ///
  /// 由消息服务调用，处理实时推送的频道消息
  Future<void> applyChannelPublication(
    Map<String, dynamic> payload, {
    required String recipientUid,
    required bool Function() isCurrent,
  }) async {
    final message = ChannelMessageModel.fromJson(payload);
    final channelId = message.channelId;
    if (channelId == '0' || message.id == '0' || recipientUid.isEmpty) {
      throw const FormatException('invalid channel publication');
    }
    final db = await SqliteService.to.db;
    if (db == null || !isCurrent()) throw StateError('channel DB unavailable');
    final local = await repo.getChannel(channelId);
    final publicationInfo = local == null
        ? _channelFromPublicationInfo(payload, message)
        : null;
    final refreshed = local == null
        ? publicationInfo ?? await api.getChannel(channelId)
        : null;
    if (local == null &&
        (refreshed == null ||
            refreshed.id != channelId ||
            !refreshed.isSubscribed)) {
      throw StateError('channel subscription unavailable');
    }
    final inserted = await db.transaction((txn) async {
      if (!isCurrent()) throw StateError('stale channel session');
      if (refreshed != null &&
          await repo.getChannel(channelId, txn: txn) == null) {
        await repo.saveChannel(refreshed, txn: txn);
        if (publicationInfo != null) {
          await repo.saveSubscription(
            ChannelSubscriptionModel(
              channelId: channelId,
              subscribedAt: message.createdAt,
            ),
            txn: txn,
          );
        }
      }
      if (await _messageRepo.hasSeenPublication(message, txn)) return false;
      if (await repo.getChannel(channelId, txn: txn) == null) {
        throw StateError('channel cache unavailable');
      }
      await _messageRepo.saveMessage(message, txn: txn);
      if (message.authorId != recipientUid) {
        await repo.incrementUnreadCount(channelId, txn: txn);
      }
      if (!isCurrent()) throw StateError('stale channel session');
      return true;
    });
    if (!isCurrent()) throw StateError('stale channel session');
    if (inserted) {
      AppEventBus.fire(
        ChannelNewMessageEvent(channelId: channelId, message: message.toMap()),
      );
    }
  }

  ChannelModel? _channelFromPublicationInfo(
    Map<String, dynamic> payload,
    ChannelMessageModel message,
  ) {
    final info = payload['channel_publication_info'];
    if (info is! Map) return null;
    final id = channelDecimalId(info['id']);
    final creator = channelDecimalId(info['creator_id']);
    final name = info['name'];
    if (id != message.channelId ||
        creator == null ||
        name is! String ||
        name.isEmpty ||
        name.length > 248) {
      return null;
    }
    return ChannelModel(
      id: message.channelId,
      name: name,
      creatorId: creator,
      createdAt: message.createdAt,
      updatedAt: message.createdAt,
      isSubscribed: true,
    );
  }

  Future<void> handleChannelMessage(Map<String, dynamic> data) async {
    try {
      final message = ChannelMessageModel.fromJson(data);
      if (message.channelId == '0' || message.id == '0') {
        iPrint(
          'ChannelService: 忽略无效频道消息 - '
          'channelId=${message.channelId}, messageId=${message.id}',
        );
        return;
      }

      // 保存消息
      await _messageRepo.saveMessage(message);

      // 更新未读计数
      await repo.incrementUnreadCount(message.channelId.toString());

      iPrint('ChannelService: 收到频道消息 - ${message.id}');

      // 发送事件通知 UI 刷新
      AppEventBus.fire(
        ChannelNewMessageEvent(
          channelId: message.channelId.toString(),
          message: message.toMap(),
        ),
      );
    } catch (e) {
      iPrint('ChannelService: 处理频道消息失败 - $e');
    }
  }

  /// 处理频道订阅通知
  ///
  /// 多端同步：用户在设备 A 订阅后，设备 B 通过 S2C 收到此通知，
  /// 需写本地 + 广播 [ChannelStateChangedEvent]，让订阅列表等 UI
  /// 立即刷新；否则本端频道列表停留旧快照。
  Future<void> handleChannelSubscribed(Map<String, dynamic> data) async {
    try {
      final channelId = parseModelString(data['channel_id']);
      if (channelId.isEmpty) return;

      final user = UserRepoLocal.to;
      final uid = user.currentUid;
      final generation = user.sessionGeneration;
      final environment = currentEnv;
      final origin = Env().apiBaseUrl;
      bool isCurrent() =>
          !bindPublishDatabase ||
          (uid.isNotEmpty &&
              uid == user.currentUid &&
              user.isCurrentSession(generation) &&
              !user.isAuthTransitioning &&
              currentEnv == environment &&
              Env().apiBaseUrl == origin &&
              (sessionValidForTest?.call() ?? true));
      final db = bindPublishDatabase ? await SqliteService.to.db : null;
      if (!isCurrent() || (bindPublishDatabase && db == null)) return;

      // 检查本地是否已有订阅；幂等：重复 S2C 不触发二次事件。
      if (db == null && await repo.getSubscription(channelId) != null) return;

      // 获取并保存频道信息
      final channel = await api.getChannel(channelId);
      if (channel == null || !isCurrent()) return;
      // handleChannelUpdated 已有等价守卫：id=0 表示后端载荷异常/sentinel，
      // 写库会污染 channel/channel_subscription 两张表并可能触发 UI 跳转到
      // 无效详情页。
      if (channel.id == '0' ||
          channel.id != channelId ||
          !channel.isSubscribed) {
        iPrint('ChannelService: 忽略无效的订阅通知回读 - $channelId');
        return;
      }

      final subscription = ChannelSubscriptionModel(
        channelId: channelId,
        subscribedAt: DateTime.now(),
      );
      if (db != null) {
        final inserted = await db.transaction((txn) async {
          if (!isCurrent()) throw StateError('stale channel session');
          final existing = await txn.query(
            ChannelRepo.subscriptionTableName,
            columns: [ChannelRepo.subChannelId],
            where: '${ChannelRepo.subChannelId} = ?',
            whereArgs: [channelId],
            limit: 1,
          );
          if (existing.isNotEmpty) return false;
          await repo.saveChannel(channel, txn: txn);
          await repo.saveSubscription(subscription, txn: txn);
          if (!isCurrent()) throw StateError('stale channel session');
          return true;
        });
        if (!inserted || !isCurrent()) return;
      } else {
        await repo.saveChannel(channel);
        await repo.saveSubscription(subscription);
      }

      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channelId,
          action: 'channel_subscribed',
          payload: data,
        ),
      );

      iPrint('ChannelService: 收到订阅通知 - $channelId');
    } catch (e) {
      iPrint('ChannelService: 处理订阅通知失败 - $e');
    }
  }

  /// 处理频道取消订阅通知
  Future<void> handleChannelUnsubscribed(Map<String, dynamic> data) async {
    try {
      final channelId = parseModelString(data['channel_id']);
      if (channelId.isEmpty) return;
      await repo.deleteSubscription(channelId);
      // 级联清理本地消息：取消订阅后该频道不再可访问，保留消息仅徒增占用。
      await _messageRepo.deleteMessagesByChannel(channelId);

      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channelId,
          action: 'channel_unsubscribed',
          payload: data,
        ),
      );

      iPrint('ChannelService: 收到取消订阅通知 - $channelId');
    } catch (e) {
      iPrint('ChannelService: 处理取消订阅通知失败 - $e');
    }
  }

  /// 处理频道订单退款通知（G-C01 退款反向同步）
  ///
  /// 后端合同：S2C action=`channel_order_refunded`，
  /// payload={channel_id: int(TSID 整数), order_no: string, refund_at: 毫秒时间戳}。
  /// 语义镜像 [handleChannelUnsubscribed]：退款后购买权益作废 →
  /// 删订阅行 + 级联清理本地消息 + 本地 has_purchased 复位，
  /// 并广播事件驱动详情页/列表对齐（详见 channel_order_repo 权威状态映射
  /// 0 pending / 1 paid / 2 refunded / 3 cancelled / 4 expired / 5 refunding）。
  Future<void> handleChannelOrderRefunded(Map<String, dynamic> data) async {
    try {
      final channelId = parseModelString(data['channel_id']);
      if (channelId.isEmpty) return;
      await repo.deleteSubscription(channelId);
      // 级联清理本地消息：退款后该频道不再可访问，保留消息仅徒增占用。
      await _messageRepo.deleteMessagesByChannel(channelId);
      // 购买权益复位：远端刷新失败/离线时，本地缓存的 has_purchased=1
      // 不得继续放行付费内容。
      await repo.resetHasPurchased(channelId);

      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channelId,
          action: 'channel_order_refunded',
          payload: data,
        ),
      );

      iPrint('ChannelService: 收到频道订单退款通知 - $channelId');
    } catch (e) {
      iPrint('ChannelService: 处理频道订单退款通知失败 - $e');
    }
  }

  /// 处理频道更新通知
  Future<void> handleChannelUpdated(Map<String, dynamic> data) async {
    try {
      final channelData = parseModelJsonMap(data['channel']);
      if (channelData == null || channelData.isEmpty) {
        iPrint('ChannelService: 忽略缺少 channel 的更新通知');
        return;
      }
      final channel = ChannelModel.fromJson(channelData);
      if (channel.id == '0') {
        iPrint('ChannelService: 忽略缺少 channel.id 的更新通知');
        return;
      }
      await repo.saveChannel(channel);
      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channel.id.toString(),
          action: 'channel_updated',
          payload: data,
        ),
      );

      iPrint('ChannelService: 收到频道更新通知 - ${channel.id}');
    } catch (e) {
      iPrint('ChannelService: 处理频道更新通知失败 - $e');
    }
  }

  /// 处理频道删除通知
  Future<void> handleChannelDeleted(Map<String, dynamic> data) async {
    try {
      final channelId = parseModelString(data['channel_id']);
      if (channelId.isEmpty) return;
      await repo.deleteChannel(channelId);
      // 级联清理本地消息：频道被删除后消息已无归属，避免孤儿行长期占用空间
      // 并污染全局消息计数。
      await _messageRepo.deleteMessagesByChannel(channelId);
      _publishChannelDeletion(channelId, data);

      iPrint('ChannelService: 收到频道删除通知 - $channelId');
    } catch (e) {
      iPrint('ChannelService: 处理频道删除通知失败 - $e');
    }
  }

  Future<void> applyChannelDeletion(
    String channelId,
    Map<String, dynamic> data, {
    required bool Function() isCurrent,
  }) async {
    final db = await SqliteService.to.db;
    if (db == null || !isCurrent()) throw StateError('channel DB unavailable');
    await db.transaction((txn) async {
      if (!isCurrent()) throw StateError('stale channel session');
      await repo.deleteChannel(channelId, txn: txn);
      await _messageRepo.deleteMessagesByChannel(channelId, txn: txn);
      if (!isCurrent()) throw StateError('stale channel session');
    });
    if (!isCurrent()) throw StateError('stale channel session');
    _publishChannelDeletion(channelId, data);
  }

  void _publishChannelDeletion(String channelId, Map<String, dynamic> data) {
    AppEventBus.fire(
      ChannelStateChangedEvent(
        channelId: channelId,
        action: 'channel_deleted',
        payload: data,
      ),
    );
  }

  Future<void> applyChannelMessageAction(
    String channelId,
    String messageId,
    String action,
    Map<String, dynamic> payload, {
    required bool Function() isCurrent,
  }) async {
    final db = await SqliteService.to.db;
    if (db == null || !isCurrent()) throw StateError('channel DB unavailable');
    final isEdit = action == 'channel_message_edited';
    final content = payload['content'];
    if (isEdit && content is! String) {
      throw const FormatException('missing channel edit content');
    }
    await db.transaction((txn) async {
      if (!isCurrent()) throw StateError('stale channel session');
      if (isEdit) {
        await _messageRepo.editChannelMessage(
          channelId,
          messageId,
          content as String,
          txn,
        );
      } else {
        await _messageRepo.deleteChannelMessage(channelId, messageId, txn);
      }
      if (!isCurrent()) throw StateError('stale channel session');
    });
    if (!isCurrent()) throw StateError('stale channel session');
    if (isEdit) {
      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channelId,
          action: action,
          payload: payload,
        ),
      );
    } else {
      AppEventBus.fire(
        ChannelMessageDeletedEvent(
          channelId: channelId,
          messageId: messageId,
          reason: action == 'channel_message_revoked' ? 'revoked' : 'deleted',
        ),
      );
    }
  }

  Future<void> handleChannelInvitationCreated(Map<String, dynamic> data) async {
    try {
      final channelId = parseModelString(data['channel_id']);
      if (channelId.isEmpty) return;
      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channelId,
          action: 'channel_invitation_created',
          payload: data,
        ),
      );
      iPrint('ChannelService: 收到频道邀请创建通知 - $channelId');
    } catch (e) {
      iPrint('ChannelService: 处理频道邀请创建通知失败 - $e');
    }
  }

  Future<void> handleChannelInvitationAccepted(
    Map<String, dynamic> data,
  ) async {
    try {
      final channelId = parseModelString(data['channel_id']);
      if (channelId.isEmpty) return;
      final channel = await api.getChannel(channelId);
      // 与 handleChannelSubscribed 对齐：id=0 视为无效载荷，不写库但仍广播
      // 事件让 UI 感知（邀请已接受，但频道详情拉取失败由用户手动重试）。
      if (channel != null && channel.id != '0') {
        await repo.saveChannel(channel);
      }
      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channelId,
          action: 'channel_invitation_accepted',
          payload: data,
        ),
      );
      iPrint('ChannelService: 收到频道邀请接受通知 - $channelId');
    } catch (e) {
      iPrint('ChannelService: 处理频道邀请接受通知失败 - $e');
    }
  }

  Future<void> handleChannelOrderPaid(Map<String, dynamic> data) async {
    try {
      final channelId = parseModelString(data['channel_id']);
      if (channelId.isEmpty) return;
      await handleChannelSubscribed(data);
      AppEventBus.fire(
        ChannelStateChangedEvent(
          channelId: channelId,
          action: 'channel_order_paid',
          payload: data,
        ),
      );
      iPrint('ChannelService: 收到频道订单支付通知 - $channelId');
    } catch (e) {
      iPrint('ChannelService: 处理频道订单支付通知失败 - $e');
    }
  }

  // ==================== 搜索和发现 ====================

  /// 搜索频道
  Future<List<ChannelModel>> searchChannels(String keyword) async {
    // 先搜索本地
    final localResults = await repo.searchChannels(keyword);
    if (localResults.isNotEmpty) {
      return localResults;
    }

    // 本地无结果，从服务器搜索
    return await api.searchChannels(keyword);
  }

  /// 发现频道（分类/排序/分页，channel_discovery_handler 契约）
  Future<List<ChannelModel>> discoverChannels({
    int? categoryId,
    String sort = 'popular',
    int page = 1,
    int size = 20,
  }) async {
    return await api.discoverChannels(
      categoryId: categoryId,
      sort: sort,
      page: page,
      size: size,
    );
  }

  /// 频道分类列表
  Future<List<Map<String, dynamic>>> channelCategories() {
    return api.channelCategories();
  }

  // ==================== 辅助方法 ====================

  /// 获取频道信息（优先本地）
  Future<ChannelModel?> getChannel(
    String channelId, {
    bool Function()? isCurrent,
  }) async {
    if (bindPublishDatabase) {
      return _loadChannelBound(
        channelId,
        localFirst: true,
        requestCurrent: isCurrent,
      );
    }
    // 先从本地获取
    final local = await repo.getChannel(channelId);
    if (local != null) return local;

    // 本地无数据，从服务器获取
    final remote = await api.getChannel(channelId);
    if (remote != null) {
      await repo.saveChannel(remote);
    }
    return remote;
  }

  /// 强制刷新频道权威快照并写入本地缓存。
  ///
  /// 购买/退款等权益变化不能走 [getChannel] 的本地优先路径，否则旧的
  /// `hasPurchased` 可能遮蔽服务端最新状态。远端没有成功返回时保持 null，
  /// 调用方不得用旧缓存绕过付费权限判断。
  Future<ChannelModel?> refreshChannel(
    String channelId, {
    bool Function()? isCurrent,
  }) async {
    if (bindPublishDatabase) {
      return _loadChannelBound(
        channelId,
        localFirst: false,
        requestCurrent: isCurrent,
      );
    }
    final remote = await api.getChannel(channelId);
    if (remote == null) return null;
    await repo.saveChannel(remote);
    return remote;
  }

  /// 保留拒绝和网络错误，供详情页选择缓存失效或重试。
  Future<ChannelModel?> refreshChannelChecked(
    String channelId, {
    bool Function()? isCurrent,
    bool authoritativeRole = false,
  }) async {
    if (bindPublishDatabase) {
      return _loadChannelBound(
        channelId,
        localFirst: false,
        checked: true,
        authoritativeRole: authoritativeRole,
        requestCurrent: isCurrent,
      );
    }
    final remote = await api.getChannelChecked(channelId);
    if (authoritativeRole && remote.id != channelId) {
      throw const FormatException('channel snapshot does not match request');
    }
    await repo.saveChannel(remote, authoritativeRole: authoritativeRole);
    return remote;
  }

  /// 保存已由服务端确认的频道快照（例如 custom_id 详情路径）。
  Future<void> cacheChannelSnapshot(
    ChannelModel channel, {
    bool Function()? isCurrent,
  }) async {
    if (bindPublishDatabase) {
      final user = UserRepoLocal.to;
      if (user.isAuthTransitioning) return;
      final generation = user.sessionGeneration;
      bool sessionCurrent() =>
          user.isCurrentSession(generation) &&
          !user.isAuthTransitioning &&
          (sessionValidForTest?.call() ?? true) &&
          (isCurrent?.call() ?? true);
      final db = await SqliteService.to.db;
      if (db == null || !sessionCurrent()) return;
      try {
        await db.transaction((txn) async {
          if (!sessionCurrent()) throw StateError('stale channel session');
          await repo.saveChannel(channel, txn: txn);
          if (!sessionCurrent()) throw StateError('stale channel session');
        });
      } catch (_) {
        if (sessionCurrent()) rethrow;
      }
      return;
    }
    await repo.saveChannel(channel);
  }

  Future<ChannelModel?> _loadChannelBound(
    String channelId, {
    required bool localFirst,
    bool checked = false,
    bool authoritativeRole = false,
    bool Function()? requestCurrent,
  }) async {
    final user = UserRepoLocal.to;
    if (user.isAuthTransitioning) return null;
    final generation = user.sessionGeneration;
    bool isCurrent() =>
        user.isCurrentSession(generation) &&
        !user.isAuthTransitioning &&
        (sessionValidForTest?.call() ?? true) &&
        (requestCurrent?.call() ?? true);
    final db = await SqliteService.to.db;
    if (db == null || !isCurrent()) return null;
    try {
      if (localFirst) {
        final local = await db.transaction(
          (txn) => repo.getChannel(channelId, txn: txn),
        );
        if (!isCurrent()) return null;
        if (local != null) return local;
      }
      final remote = checked
          ? await api.getChannelChecked(channelId)
          : await api.getChannel(channelId);
      if (remote == null || !isCurrent()) return null;
      if (authoritativeRole && remote.id != channelId) {
        throw const FormatException('channel snapshot does not match request');
      }
      await db.transaction((txn) async {
        if (!isCurrent()) throw StateError('stale channel session');
        await repo.saveChannel(
          remote,
          txn: txn,
          authoritativeRole: authoritativeRole,
        );
        if (!isCurrent()) throw StateError('stale channel session');
      });
      return isCurrent() ? remote : null;
    } catch (_) {
      if (!isCurrent()) return null;
      rethrow;
    }
  }

  /// 检查是否已订阅
  Future<bool> isSubscribed(String channelId) async {
    return await repo.isSubscribed(channelId);
  }

  /// 获取订阅的频道列表（含订阅信息）
  Future<List<Map<String, dynamic>>> getSubscribedChannelsWithInfo() async {
    return await repo.getSubscribedChannelsWithSubscription();
  }

  /// 清理过期数据
  ///
  /// [keepCount] 每个频道保留的消息数量
  Future<void> cleanupOldData({int keepCount = 1000}) async {
    try {
      final subscriptions = await repo.getAllSubscriptions();
      for (final sub in subscriptions) {
        await _messageRepo.deleteOldMessages(
          sub.channelId.toString(),
          keepCount,
        );
      }
      iPrint('ChannelService: 清理过期数据完成');
    } catch (e) {
      iPrint('ChannelService: 清理过期数据失败 - $e');
    }
  }

  // ==================== 评论 ====================

  /// 获取消息评论列表
  Future<List<ChannelCommentModel>> getComments({
    required String channelId,
    required String messageId,
    int cursor = 0,
    int limit = 20,
  }) async {
    try {
      return await api.getComments(
        channelId: channelId,
        messageId: messageId,
        cursor: cursor,
        limit: limit,
      );
    } catch (e) {
      iPrint('ChannelService: 获取评论失败 - $e');
      return [];
    }
  }

  /// 创建评论
  Future<ChannelCommentModel?> createComment({
    required String channelId,
    required String messageId,
    required String content,
    String parentId = '0',
  }) async {
    try {
      final comment = await api.createComment(
        channelId: channelId,
        messageId: messageId,
        content: content,
        parentId: parentId,
      );
      iPrint('ChannelService: 创建评论${comment != null ? "成功" : "失败"}');
      return comment;
    } catch (e) {
      iPrint('ChannelService: 创建评论失败 - $e');
      return null;
    }
  }

  /// 删除评论
  Future<bool> deleteComment({
    required String channelId,
    required String commentId,
  }) async {
    try {
      return await api.deleteComment(
        channelId: channelId,
        commentId: commentId,
      );
    } catch (e) {
      iPrint('ChannelService: 删除评论失败 - $e');
      return false;
    }
  }

  /// 点赞评论
  Future<bool> likeComment({
    required String channelId,
    required String commentId,
  }) async {
    try {
      return await api.likeComment(channelId: channelId, commentId: commentId);
    } catch (e) {
      iPrint('ChannelService: 点赞评论失败 - $e');
      return false;
    }
  }

  /// 取消点赞评论
  Future<bool> unlikeComment({
    required String channelId,
    required String commentId,
  }) async {
    try {
      return await api.unlikeComment(
        channelId: channelId,
        commentId: commentId,
      );
    } catch (e) {
      iPrint('ChannelService: 取消点赞评论失败 - $e');
      return false;
    }
  }
}
