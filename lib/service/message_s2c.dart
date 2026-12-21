import 'dart:async';
import 'dart:convert';

import 'package:imboy/component/http/channel_id_response_decoder.dart';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:imboy/service/browser_attachment_durability.dart'
    show durableBrowserAccountDatabase;
import 'package:imboy/service/sqlite.dart' show SqliteService;
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:synchronized/synchronized.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart' show showDialog;
import 'package:imboy/component/ui/app_loading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/service/websocket_events.dart';
import 'package:imboy/service/ws_ack_forward_policy.dart'
    show isWalS2CMessageId;

import 'package:imboy/page/group/group_detail/group_detail_service.dart';
import 'package:imboy/page/group/group_list/group_list_service.dart';
import 'package:imboy/page/contact/new_friend/new_friend_provider.dart';
import 'package:imboy/page/chat/chat/chat_provider.dart';
import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/group_schedule_service.dart';
import 'package:imboy/service/notification.dart';
import 'package:imboy/service/events/message_events.dart';
import 'package:imboy/store/model/people_model.dart';
import 'package:imboy/i18n/strings.g.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_exceptions.dart';
import 'package:imboy/service/message_offline.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/page/contact/contact/contact_provider.dart';
import 'package:imboy/store/api/user_api.dart';

import 'package:imboy/store/model/moment_notify_model.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/moment_notify_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/config/routes.dart';

import 'package:imboy/app_core/feature_flags/runtime_feature_recovery.dart';
import 'package:imboy/service/app_upgrade_service.dart';
import 'package:imboy/service/message_actions.dart';
import 'package:imboy/service/pending_chat_actions.dart';
import 'package:imboy/service/message.dart'
    show MessageService, MessageReadReceipts;
import 'package:imboy/service/message_read_sync_plan.dart';
import 'package:imboy/service/s2c_user_presence.dart';
import 'package:imboy/service/schedule_invalidate_s2c.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/moment_feed_refresh.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/e2ee_service.dart';
import 'package:imboy/service/group_peer_leave.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/service/safety_number_service.dart';
import 'package:imboy/service/e2ee/trust_event_client.dart';
import 'package:imboy/service/e2ee/trust_event_canonical.dart' show trustUid;
import 'package:imboy/service/olm_session_service.dart';
import 'package:imboy/service/group_member_mute_s2c.dart';
import 'package:imboy/service/group_edit_s2c.dart';
import 'package:imboy/service/group_member_role_s2c.dart';
import 'package:imboy/service/group_notice_s2c.dart';
import 'package:imboy/service/group_transfer_s2c.dart';
import 'package:imboy/service/group_session_service.dart';
import 'package:imboy/store/repository/group_repo_sqlite.dart';
import 'package:imboy/store/model/group_member_columns.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/model/message_model.dart' show MessageModel;
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/channel_model.dart';

part 'message_s2c_channel_handlers.dart';

/// S2C 消息处理服务（WebSocket API v2.0 格式）
///
/// v2.0 主要变更：
/// - action 字段在顶层（不再兼容旧格式）
/// - 使用 switch 语句处理不同的 action
/// - 提取各个 action 处理逻辑为独立方法
class MessageS2CService {
  // 必须通过 setProviderContainer 注入应用级容器，否则状态更新不会反映到 UI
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
      'MessageS2CService: ProviderContainer 未注入，请先调用 setProviderContainer',
    );
    return _providerContainer!;
  }

  // ============================================
  // S2C 重复投递去重层
  // ============================================
  //
  // 历史问题：switchS2C 此前无任何去重，服务端按 2/5/7/11s 窗口重发 ACK 未到的 S2C 时，
  // 非幂等动作（force_offline / apply_friend / group_member_join / user_muted 等）会
  // 重复执行——重复踢登录、重复建联系人、重复弹 toast。
  //
  // 策略：在 switchS2C 顶部用 S2C 帧自带的稳定 id 做单点去重，命中则跳过 action 执行，
  //       但【仍发送 ACK】（否则服务端继续重发）。
  //       pull_offline_msg 是服务端主动 nudge（非事件），跨重连可能合法重发，单独走短 TTL。
  static final Map<String, int> _processedS2CIds = {}; // key -> 处理时间戳(ms)
  static final Map<String, Future<void>> _pendingS2CFrames = {};
  // 常规去重 TTL 必须 ≫ 服务端 S2C 重发窗口（2/5/7/11s，最大约 11s），
  // 否则窗口内的重投会被当作新事件重复执行。@visibleForTesting 供特征化测试断言此不变量。
  @visibleForTesting
  static const int s2cDedupTtlMs = 5 * 60 * 1000; // 常规 5 分钟
  @visibleForTesting
  static const int s2cPullOfflineTtlMs = 2 * 1000; // pull_offline_msg 短 TTL

  /// TOFU 密钥变更告警的提示频控（uid -> 上次 fire 时间戳 ms）：
  /// 同一 uid 在窗口内只 fire 一次，防服务端重发/离线批处理时 toast 连发。
  /// 报文级去重（_processedS2CIds）拦不住不同 msg_id 携带的重复事件。
  /// 注意：只频控 UI 告警事件；公钥缓存清理/会话失效不频控，总是执行。
  static final Map<String, int> _peerKeyChangedFiredAtMs = {};
  @visibleForTesting
  static const int peerKeyChangedWarnWindowMs = 60 * 1000;

  /// 判定并登记：本次 e2ee_device_key_changed 是否应 fire UI 告警事件。
  /// 判定与状态更新二合一，单测可直接传 nowMs 驱动时间推进。
  @visibleForTesting
  static bool shouldFirePeerKeyChanged(String uid, int nowMs) {
    final lastMs = _peerKeyChangedFiredAtMs[uid];
    if (lastMs != null && nowMs - lastMs < peerKeyChangedWarnWindowMs) {
      return false;
    }
    _peerKeyChangedFiredAtMs[uid] = nowMs;
    return true;
  }

  /// FL-02（LOCAL:04）：_processS2C switch 已实现的 action 全集。
  ///
  /// 必须与 switch 分支逐项对齐（同 MessageActions.knownActions 的维护
  /// 约定）：新增分支同步加入，否则该 action 会被当成「未知」。
  /// 用于「未知且携带内容 msg_type 的 S2C 帧不确认」裁决：
  ///   - 未知 + 内容 msg_type = 关键事件 → 不 ACK（保留服务端 pending
  ///     重投/离线补拉恢复，不静默丢）；
  ///   - 未知纯控制帧 → 维持向前兼容「忽略并回 ACK」既定设计；
  ///   - 已知但明确「暂不处理」的 action（显式 case）= 有意忽略 → ACK。
  @visibleForTesting
  static const Set<String> knownS2CActions = <String>{
    'pull_offline_msg',
    'message_read_sync',
    'c2c_revoke',
    'c2c_del_everyone',
    'c2g_del_everyone',
    'c2g_del_for_me',
    'group_member_join',
    'group_member_leave',
    'group_e2ee_mode',
    'group_member_alias',
    'user_cancel',
    'apply_friend',
    'apply_friend_confirm',
    'in_denylist',
    'not_a_friend',
    'logged_another_device',
    'please_refresh_token',
    'app_upgrade',
    'device_force_offline',
    'device_kicked',
    'online',
    'offline',
    'hide',
    'e2ee_device_key_changed',
    'e2ee_trust_changed',
    'policy_violation',
    'channel_message',
    'channel_subscribed',
    'channel_unsubscribed',
    'channel_updated',
    'channel_invitation_created',
    'channel_invitation_accepted',
    'channel_order_paid',
    'channel_order_refunded',
    'channel_unread_count',
    'user_muted',
    'group_member_mute',
    'group_edit',
    'group_member_role',
    'group_transfer',
    'user_unmuted',
    'moment_new',
    'moment_like',
    'moment_comment',
    'moment_deleted',
    'moment_updated',
    'manifest_updated',
    'schedule_invalidate',
    'journal_action_accepted',
    'journal_action_rejected',
    ..._durableDomainActions,
  };

  static final _channelAdminLock = Lock();

  static const _durableDomainActions = {
    'c2c_mutation_committed',
    'channel_deleted',
    'channel_message_deleted',
    'channel_message_revoked',
    'channel_message_edited',
    'group_notice_published',
    'group_dissolve',
    'group_member_tenure',
    'channel_admin_added',
    'channel_admin_removed',
    'channel_admin_role_updated',
    'moment_at',
    'schedule_remind',
  };

  /// Retain an unhandled durable notification or an unknown content frame.
  @visibleForTesting
  static bool isUnackedUnknownS2C(
    String actionLower,
    Map<String, dynamic> data,
  ) =>
      !knownS2CActions.contains(actionLower) &&
      (isWalS2CMessageId(parseModelString(data['id'])) ||
          isWalS2CMessageId(parseModelString(data['msg_id'])) ||
          MessageActions.isContentMsgType(data['msg_type']?.toString() ?? ''));

  /// FL-02 测试钩子：清空 S2C 去重层静态状态（用例间隔离）。
  @visibleForTesting
  static void resetS2CDedupForTest() {
    _processedS2CIds.clear();
    _pendingS2CFrames.clear();
  }

  /// FL-02 测试钩子：把现存去重标记整体前移 [ageMs]，模拟 TTL 过期后的
  /// 旧事件重放（不直接可操作真实时钟）。
  @visibleForTesting
  static void ageS2CDedupForTest(int ageMs) {
    final aged = <String, int>{
      for (final entry in _processedS2CIds.entries)
        entry.key: entry.value - ageMs,
    };
    _processedS2CIds
      ..clear()
      ..addAll(aged);
  }

  /// 构建 S2C 去重 key：优先用帧 id；id 为空时回退到 action+from+to+server_ts 复合 key
  @visibleForTesting
  static String buildS2CDedupKey(
    Map<String, dynamic> data,
    String action,
    String from,
    String to,
  ) {
    final id = data['id']?.toString() ?? '';
    if (id.isNotEmpty) {
      if (action == 'journal_action_accepted' ||
          action == 'journal_action_rejected') {
        return '${action}_${data['retryable'] == true}_$id';
      }
      return id;
    }
    final serverTs = data['server_ts']?.toString() ?? '';
    return '${action}_${from}_${to}_$serverTs';
  }

  /// 惰性清理过期去重标记（镜像 message.dart 的 _cleanExpiredReceivingMarks）
  static void _cleanExpiredS2CIds(int now) {
    if (_processedS2CIds.isEmpty) return;
    final expiredKeys = <String>[];
    // 用最长 TTL 作为清理阈值（短 TTL 的条目也会被这个窗口清掉，足够安全）
    _processedS2CIds.forEach((key, ts) {
      if (now - ts > s2cDedupTtlMs) expiredKeys.add(key);
    });
    for (final key in expiredKeys) {
      _processedS2CIds.remove(key);
    }
  }

  /// 发送 S2C ACK（去重命中与正常路径共用，确保服务端始终收到 ACK 以停止重发）
  static void _sendS2CAck(String msgId, bool autoAck) {
    if (!autoAck) return;
    if (msgId.isEmpty) return;
    iPrint("> rtc msg CLIENT_ACK,S2C,$msgId,$deviceId");
    AckManager.to.sendAckDirect('S2C', msgId);
  }

  static const _deleteActions = {
    'c2c_del_everyone',
    'c2g_del_everyone',
    'c2g_del_for_me',
  };

  /// 处理 S2C 消息（WebSocket API v2.0 格式）
  ///
  /// v2.0 格式：
  /// - action 字段在顶层
  /// - 不再兼容旧格式（payload.msg_type）
  ///
  /// 消息格式示例：
  /// ```json
  /// {
  ///   "id": "msg_id",
  ///   "type": "S2C",
  ///   "action": "pull_offline_msg",
  ///   "from": "user_id",
  ///   "to": "user_id",
  ///   "payload": {...},
  ///   "server_ts": "1234567890"
  /// }
  /// ```
  static Future<void> switchS2C(
    Map<String, dynamic> data, {
    bool propagateErrors = false,
    AuthSessionScope? kickSession,
  }) async {
    // Capture before the first await: an old frame must never acquire a new
    // account, login generation or endpoint while resolving its local plan.
    final id = parseModelString(data['id']);
    final alias = parseModelString(data['msg_id']);
    if (id.isNotEmpty &&
        alias.isNotEmpty &&
        id != alias &&
        (isWalS2CMessageId(id) || isWalS2CMessageId(alias))) {
      if (propagateErrors) {
        throw const FormatException('conflicting WAL S2C IDs');
      }
      return;
    }
    final frame = id.isEmpty && alias.isNotEmpty
        ? <String, dynamic>{...data, 'id': alias}
        : data;
    final action = (frame['action'] ?? '').toString().toLowerCase();
    if (isUnackedUnknownS2C(action, frame)) {
      if (propagateErrors) {
        throw UnsupportedError('unhandled durable S2C action');
      }
      return;
    }
    final isKick =
        action == 'device_force_offline' || action == 'device_kicked';
    // The live dispatcher supplies the session admitted at transport ingress.
    // Direct/local callers capture synchronously at this entry instead.
    final kickOwner = isKick ? kickSession ?? authSessionReader.current : null;
    if (kickOwner != null && !authSessionReader.isCurrent(kickOwner)) return;
    final readOwner =
        action == 'message_read_sync' ||
            action == 'group_edit' ||
            action == 'group_member_mute' ||
            ((action == 'group_member_role' || action == 'group_transfer') &&
                isWalS2CMessageId(parseModelString(frame['id']))) ||
            ((action == 'moment_comment' || _feedActions.contains(action)) &&
                isWalS2CMessageId(parseModelString(frame['id']))) ||
            _isWalGroupLeave(action, frame) ||
            (action == 'channel_invitation_created' &&
                isWalS2CMessageId(parseModelString(frame['id']))) ||
            (action == 'channel_message' &&
                isWalS2CMessageId(parseModelString(frame['id']))) ||
            (_friendNoticeActions.contains(action) &&
                isWalS2CMessageId(parseModelString(frame['id']))) ||
            (action == 'group_member_alias' &&
                isWalS2CMessageId(parseModelString(frame['id']))) ||
            _deleteActions.contains(action) ||
            _durableDomainActions.contains(action)
        ? AccountPreferences.capture()
        : null;
    final from = parseModelString(frame['from']);
    final to = parseModelString(frame['to']);
    final receiptOwner =
        action == 'journal_action_accepted' ||
            action == 'journal_action_rejected'
        ? AccountPreferences.capture()
        : null;
    final frameKey = buildS2CDedupKey(frame, action, from, to);
    final key = kickOwner == null
        ? _readFrameKey(readOwner ?? receiptOwner, frameKey)
        : 'kick:${kickOwner.generation}:$frameKey';
    final pending = _pendingS2CFrames[key];
    final processing = pending ?? _processS2C(frame, readOwner, key, kickOwner);
    if (pending == null) _pendingS2CFrames[key] = processing;
    try {
      // 正在处理的副本共享结果；成功去重与 ACK 只能发生在处理完成后。
      await processing;
    } on Object catch (error, stack) {
      if (propagateErrors) Error.throwWithStackTrace(error, stack);
    } finally {
      if (identical(_pendingS2CFrames[key], processing)) {
        _pendingS2CFrames.remove(key);
      }
    }
  }

  static const _feedActions = {'moment_new', 'moment_deleted'};
  static const _friendNoticeActions = {'apply_friend', 'apply_friend_confirm'};

  static String _readFrameKey(AccountPreferences? owner, String frameKey) =>
      owner == null
      ? frameKey
      : '${owner.owner.storageDigest}:${owner.session.generation}:$frameKey';

  static bool _isWalGroupLeave(String action, Map<String, dynamic> data) =>
      action == 'group_member_leave' &&
      parseModelString(data['id']).startsWith('s2cnotice:');

  static void _requireReadOwner(AccountPreferences owner, Object? recipient) {
    if (!owner.isCurrent ||
        (recipient != null &&
            recipient.toString().isNotEmpty &&
            recipient.toString() != owner.owner.uid)) {
      throw StateError('Read sync frame session changed');
    }
  }

  static Future<void> _processS2C(
    Map<String, dynamic> data,
    AccountPreferences? readOwner,
    String dedupKey,
    AuthSessionScope? kickOwner,
  ) async {
    // 安全日志：只输出消息类型，不输出完整数据
    final msgId = parseModelString(data['id']);
    final from = parseModelString(data['from']);
    final to = parseModelString(data['to']);
    bool autoAck = true;
    String? reservedKey;
    int? reservedAt;

    try {
      final action = data['action']?.toString() ?? '';
      final actionLower = action.toLowerCase();
      if ((actionLower == 'journal_action_accepted' ||
              actionLower == 'journal_action_rejected') &&
          data['message_type'] == 'C2C' &&
          data['action_kind'] == 'read') {
        autoAck = false;
      }
      final personal = actionLower == 'c2g_del_for_me';
      final deleting = _deleteActions.contains(actionLower);
      if (deleting && from.isEmpty) throw StateError('missing delete actor');
      final frameOwner = personal || (deleting && from == readOwner?.owner.uid)
          ? from
          : data['to'];
      if (readOwner != null) _requireReadOwner(readOwner, frameOwner);
      if (_durableDomainActions.contains(actionLower) &&
          (msgId.isEmpty || to.isEmpty || readOwner!.owner.uid.isEmpty)) {
        throw const FormatException('missing durable event identity');
      }
      final walFeed = readOwner != null && _feedActions.contains(actionLower);
      final rawPayload = data['payload'];
      final payloadMap =
          rawPayload is String &&
              (action.startsWith('channel_') ||
                  action.startsWith('group_') ||
                  actionLower == 'moment_at' ||
                  walFeed ||
                  action == 'e2ee_trust_changed' ||
                  action == 'e2ee_device_key_changed')
          ? (jsonDecode(
                  rewriteChannelIds(
                    '{"action":${jsonEncode(actionLower)},"payload":$rawPayload}',
                    actionLower == 'moment_at' || walFeed
                        ? ChannelResponseShape.s2cSocket
                        : action == 'e2ee_device_key_changed'
                        ? ChannelResponseShape.deviceKeySocket
                        : action == 'e2ee_trust_changed'
                        ? ChannelResponseShape.trustSocket
                        : action.startsWith('group_')
                        ? ChannelResponseShape.groupSocket
                        : ChannelResponseShape.socket,
                  ),
                ) as Map<String, dynamic>)['payload']
                as Map<String, dynamic>
          : parseModelJsonMap(rawPayload) ?? <String, dynamic>{};

      if (walFeed) {
        final deleted = actionLower == 'moment_deleted';
        final actor = payloadMap[deleted ? 'deleted_by' : 'author_uid'];
        final moment = payloadMap['moment_id'];
        if (to.isEmpty ||
            !msgId.startsWith('s2cnotice:') ||
            msgId.length == 's2cnotice:'.length ||
            channelDecimalId(moment) != moment.toString() ||
            channelDecimalId(actor, allowZero: deleted) != actor.toString()) {
          throw const FormatException('invalid WAL moment event');
        }
      }

      final personalGroup = personal
          ? _deleteGroupId(payloadMap, from == to ? null : to)
          : null;

      // v2.0: action 必须在顶层，不存在则报错
      if (action.isEmpty) {
        return;
      }

      if (action == 'e2ee_trust_changed' ||
          action == 'e2ee_device_key_changed') {
        final recipient = trustUid(to);
        if (UserRepoLocal.to.isAuthTransitioning ||
            recipient != UserRepoLocal.to.currentUid) {
          throw StateError('security event belongs to a different session');
        }
      }

      // 【S2C 去重层】在 switch 之前用帧 id 做单点去重，杜绝重复投递导致的重复执行。
      final isPullOffline = actionLower == 'pull_offline_msg';
      if (isPullOffline) autoAck = false;
      final ttl = isPullOffline ? s2cPullOfflineTtlMs : s2cDedupTtlMs;
      final now = DateTime.now().millisecondsSinceEpoch;
      _cleanExpiredS2CIds(now);
      final lastSeen = _processedS2CIds[dedupKey];
      if (lastSeen != null && now - lastSeen < ttl) {
        iPrint('🟡 [S2C dedup] 重复 S2C 已处理，跳过 action=$action key=$dedupKey');
        _sendS2CAck(msgId.toString(), autoAck);
        return;
      }
      if (!(actionLower == 'journal_action_rejected' &&
          data['retryable'] == true)) {
        _processedS2CIds[dedupKey] = now;
        reservedKey = dedupKey;
        reservedAt = now;
      }

      // v2.0: 使用 switch 处理不同的 action（统一转小写，避免大小写问题）
      switch (actionLower) {
        case 'pull_offline_msg':
          await _handlePullOfflineMsg(data, payloadMap);
          break;
        case 'message_read_sync':
          await _handleMessageReadSync(payloadMap, readOwner!);
          break;
        case 'c2c_revoke':
          await _handleC2CRevoke(data, payloadMap, from, to);
          break;
        case 'c2c_del_everyone':
          await MessageActions.handleC2CDeleteMessage(
            oldMsgId: parseModelString(payloadMap['old_msg_id']),
            from: from,
            to: to,
            peerId: payloadMap['peer_id'],
          );
          break;
        case 'c2g_del_everyone':
        case 'c2g_del_for_me':
          final echoGroup = from == readOwner?.owner.uid && from != to
              ? to
              : null;
          await MessageActions.handleC2GDeleteMessage(
            oldMsgId: parseModelString(payloadMap['old_msg_id']),
            groupId: personalGroup ?? _deleteGroupId(payloadMap, echoGroup),
            author: personal ? null : from,
          );
          break;
        case 'group_member_join':
          // P0-B B4：成员集合变化，下次发送 rotate 群会话
          GroupSessionService.to.markGroupStale(
            payloadMap['gid']?.toString() ?? '',
          );
          await _handleGroupMemberJoin(data, payloadMap);
          break;
        case 'group_dissolve':
          await _handleGroupDissolve(payloadMap, readOwner!);
          break;
        case 'group_member_tenure':
          await _applyWalGroupTenure(msgId, payloadMap, readOwner!);
          break;
        case 'group_member_leave':
          if (_isWalGroupLeave(actionLower, data)) {
            await _applyWalLeave(data, payloadMap, readOwner!);
            break;
          }
          // P0-B B4：成员离群，rotate 保证前向保密
          GroupSessionService.to.markGroupStale(
            payloadMap['gid']?.toString() ?? '',
          );
          await _handleGroupMemberLeave(data, payloadMap);
          break;
        case 'group_e2ee_mode':
          // P0-B B4：群主开启群级 E2EE 的广播 {gid, e2ee_mode}
          await GroupSessionService.to.setGroupE2EEMode(
            payloadMap['gid']?.toString() ?? '',
            parseModelInt(payloadMap['e2ee_mode']),
          );
          break;
        case 'group_member_alias':
          if (isWalS2CMessageId(msgId)) {
            await _applyWalGroupAlias(msgId, from, to, payloadMap, readOwner!);
          }
          break;
        case 'user_cancel':
          // 当前用户的朋友user_id注销了
          await _handleUserCancel(data, payloadMap);
          break;
        case 'apply_friend':
          // 添加朋友申请
          await _container
              .read(newFriendProvider.notifier)
              .receivedAddFriend(data);
          break;
        case 'apply_friend_confirm':
          await _handleApplyFriendConfirm(data, payloadMap);
          break;
        case 'in_denylist':
          // 对方将我加入黑名单后： 消息已发出，但被对方拒收了。
          await _handleInDenylist(data, payloadMap);
          break;
        case 'not_a_friend':
          await _handleNotAFriend(data, payloadMap);
          break;
        case 'logged_another_device':
          // Other-device presence is informational. Explicit kick events below
          // remain authoritative for terminating this device's session.
          break;
        case 'please_refresh_token':
          autoAck = false;
          await _handlePleaseRefreshToken(payloadMap, msgId);
          break;
        case 'app_upgrade':
          await _handleAppUpgrade(payloadMap);
          break;
        case 'device_force_offline':
        case 'device_kicked':
          await _handleDeviceForceOffline(payloadMap, kickOwner!);
          break;
        case 'online':
          // 好友上线提醒
          await handleUserOnline(data, payloadMap);
          break;
        case 'offline':
          // 好友下线提醒
          await handleUserOffline(data, payloadMap);
          break;
        case 'hide':
          // 好友hide提醒
          await handleUserHide(data, payloadMap);
          break;
        case 'e2ee_device_key_changed':
          // E2EE 设备密钥变更通知
          await _handleE2EEDeviceKeyChanged(payloadMap);
          break;
        case 'e2ee_trust_changed':
          await _handleE2EETrustChanged(payloadMap);
          break;
        case 'policy_violation':
          _handlePolicyViolation(payloadMap);
          break;
        // ==================== 频道消息处理 ====================
        case 'channel_message':
          if (readOwner == null) {
            await _handleChannelMessage(data, payloadMap);
          } else {
            await ChannelService.to.applyChannelPublication(
              payloadMap,
              recipientUid: readOwner.owner.uid,
              isCurrent: () => readOwner.isCurrent,
            );
            await _confirmDurableLocalProjection(readOwner);
          }
          break;
        case 'channel_subscribed':
          // 频道订阅通知
          await _handleChannelSubscribed(payloadMap);
          break;
        case 'channel_unsubscribed':
          // 频道取消订阅通知
          await _handleChannelUnsubscribed(payloadMap);
          break;
        case 'channel_updated':
          // 频道信息更新
          await _handleChannelUpdated(payloadMap);
          break;
        case 'channel_message_deleted':
        case 'channel_message_revoked':
        case 'channel_message_edited':
          final owner = readOwner!;
          await ChannelService.to.applyChannelMessageAction(
            _durableEntityId(payloadMap['channel_id']),
            _durableEntityId(payloadMap['message_id']),
            actionLower,
            payloadMap,
            isCurrent: () => owner.isCurrent,
          );
          await _confirmDurableLocalProjection(owner);
          break;
        case 'channel_deleted':
          await ChannelService.to.applyChannelDeletion(
            _durableEntityId(payloadMap['channel_id']),
            payloadMap,
            isCurrent: () => readOwner!.isCurrent,
          );
          break;
        case 'channel_invitation_created':
          if (readOwner == null) {
            await _handleChannelInvitationCreated(payloadMap);
          } else {
            if (to.isEmpty) {
              throw const FormatException(
                'missing channel invitation recipient',
              );
            }
            await ChannelService.to.applyWalChannelInvitation(
              _durableEntityId(payloadMap['invitation_id']),
              _durableEntityId(payloadMap['channel_id']),
              readOwner,
            );
          }
          break;
        case 'channel_invitation_accepted':
          await _handleChannelInvitationAccepted(payloadMap);
          break;
        case 'channel_order_paid':
          await _handleChannelOrderPaid(payloadMap);
          break;
        case 'channel_order_refunded':
          // G-C01：退款反向同步（镜像 channel_order_paid 的注册方式）
          await _handleChannelOrderRefunded(payloadMap);
          break;
        case 'channel_unread_count':
          // 频道未读计数更新
          await _handleChannelUnreadCount(payloadMap);
          break;
        case 'user_muted':
          // 当前用户被禁言（消息频率异常等）
          await _handleUserMuted(payloadMap);
          break;
        case 'group_member_mute':
          if (isWalS2CMessageId(msgId)) {
            final applied = await _applyWalGroupMute(
              to,
              payloadMap,
              readOwner!,
            );
            if (applied) {
              await _handleGroupMemberMute(
                payloadMap,
                readOwner,
                persist: false,
              );
            }
          } else {
            await _handleGroupMemberMute(payloadMap, readOwner!);
          }
          break;
        case 'group_edit':
          final wal = isWalS2CMessageId(msgId);
          if (wal && to.isEmpty) {
            throw const FormatException('missing group edit recipient');
          }
          await _handleGroupEdit(payloadMap, readOwner!, wal: wal);
          break;
        case 'group_member_role':
        case 'group_transfer':
          if (isWalS2CMessageId(msgId)) {
            await _applyWalGroupRole(
              to,
              payloadMap,
              readOwner!,
              transfer: actionLower == 'group_transfer',
            );
          } else if (actionLower == 'group_transfer') {
            await _handleGroupTransfer(payloadMap);
          } else {
            await _handleGroupMemberRole(payloadMap);
          }
          break;
        case 'group_notice_published':
          await _handleGroupNoticePublished(msgId, payloadMap, readOwner!);
          break;
        case 'user_unmuted':
          // 当前用户禁言解除
          await _handleUserUnmuted(payloadMap);
          break;
        case 'moment_new':
        case 'moment_deleted':
          if (readOwner != null) {
            final fresh = await MomentFeedRefresh.record(
              readOwner,
              msgId,
              deletedId: actionLower == 'moment_deleted'
                  ? payloadMap['moment_id'].toString()
                  : null,
            );
            _requireReadOwner(readOwner, frameOwner);
            if (!fresh) break;
          }
          await _handleMomentAction(actionLower, payloadMap);
          break;
        case 'moment_like':
        case 'moment_updated':
          await _handleMomentAction(action, payloadMap);
          break;
        case 'moment_comment':
          if (readOwner == null) {
            await _handleMomentAction(action, payloadMap);
          } else {
            await _applyDurableMomentComment(payloadMap, readOwner);
          }
          break;
        case 'channel_admin_added':
        case 'channel_admin_removed':
        case 'channel_admin_role_updated':
          await _applyChannelAdminChange(
            msgId,
            actionLower,
            payloadMap,
            readOwner!,
          );
          break;
        case 'moment_at':
          await _applyMomentMention(payloadMap, readOwner!);
          break;
        case 'schedule_remind':
          await _applyScheduleReminder(msgId, payloadMap, readOwner!);
          break;
        case 'manifest_updated':
          await RuntimeFeatureRecovery.refreshNow();
          break;
        case 'schedule_invalidate':
          // await+ACK 契约（P0-1 不变量）见 handleScheduleInvalidateS2C 文档
          await handleScheduleInvalidateS2C(payload: payloadMap);
          break;
        case 'c2c_mutation_committed':
          await _applyC2cMutation(payloadMap, readOwner!);
          break;
        case 'journal_action_accepted':
          await _handleJournalActionReceipt(data, accepted: true);
          break;
        case 'journal_action_rejected':
          await _handleJournalActionReceipt(data, accepted: false);
          break;
        default:
          if (isWalS2CMessageId(msgId)) {
            throw UnsupportedError('unhandled durable S2C action');
          }
          // Transient control events keep the forward-compatible ACK.
          break;
      }

      if (readOwner != null && _friendNoticeActions.contains(actionLower)) {
        await _confirmDurableLocalProjection(readOwner);
      }
      // A completed old-generation frame must not ACK on a new session.
      if (kickOwner != null && !authSessionReader.isCurrent(kickOwner)) return;
      if (readOwner != null) _requireReadOwner(readOwner, frameOwner);
      // 确认消息
      _sendS2CAck(msgId.toString(), autoAck);
    } on Object catch (e, s) {
      if (reservedKey != null && _processedS2CIds[reservedKey] == reservedAt) {
        _processedS2CIds.remove(reservedKey);
      }
      iPrint('switchS2C error: ${e.runtimeType}');
      Error.throwWithStackTrace(e, s);
    }
  }

  // ============================================
  // S2C Action 处理方法
  // ============================================

  static Future<void> _applyChannelAdminChange(
    String msgId,
    String action,
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) => _channelAdminLock.synchronized(() async {
    _requireReadOwner(owner, owner.owner.uid);
    final channelId = _durableEntityId(payload['channel_id']);
    if (action != 'channel_admin_removed' &&
        !const {'1', '2', '3'}.contains(parseModelString(payload['role']))) {
      throw const FormatException('invalid channel admin role');
    }
    if (msgId.startsWith('s2cnotice:') &&
        payload.containsKey('current_role_revision')) {
      final revision = BigInt.parse(
        _durableEntityId(payload['current_role_revision']),
      );
      final minimum = BigInt.parse(_durableEntityId(payload['role_revision']));
      final role = payload['current_role'];
      if (role is! int || role < 0 || role > 3 || revision < minimum) {
        throw const FormatException('invalid channel role snapshot');
      }
      final updated = await ChannelService.to.repo.applyRoleSnapshot(
        channelId,
        role,
        revision,
        isCurrent: () => owner.isCurrent,
      );
      _requireReadOwner(owner, owner.owner.uid);
      if (updated != null) _publishChannelRole(channelId, updated);
      return;
    }
    // Use the current server snapshot so an older replay cannot restore a
    // revoked role. A failed refresh leaves this event pending on both routes.
    final snapshot = await _loadChannelRoleSnapshot(channelId, owner);
    _requireReadOwner(owner, owner.owner.uid);
    if (snapshot == null || snapshot.id.toString() != channelId) {
      throw StateError('channel role snapshot unavailable');
    }
    _publishChannelRole(channelId, snapshot);
  });

  static void _publishChannelRole(String channelId, ChannelModel snapshot) {
    AppEventBus.fire(
      ChannelStateChangedEvent(
        channelId: channelId,
        action: 'channel_updated',
        payload: {'channel': snapshot.toJson()},
      ),
    );
  }

  static Future<ChannelModel?> _loadChannelRoleSnapshot(
    String channelId,
    AccountPreferences owner,
  ) async {
    try {
      return await ChannelService.to.refreshChannelChecked(
        channelId,
        authoritativeRole: true,
        isCurrent: () => owner.isCurrent,
      );
    } on HttpException catch (error) {
      if (owner.isCurrent &&
          (error is NetworkException ||
              error.code == 502 ||
              error.code == 503 ||
              error.code == 504)) {
        MessageOfflineService.instance.scheduleS2cRecovery(
          () => owner.isCurrent,
        );
      }
      rethrow;
    }
  }

  static Future<void> _applyDurableMomentComment(
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final uid = owner.owner.uid;
    final author = _durableEntityId(payload['author_uid']);
    final moment = _durableEntityId(payload['moment_id']);
    final actor = _durableEntityId(payload['from_uid']);
    final comment = _durableEntityId(payload['comment_id']);
    if (author != uid || actor == uid) {
      throw const FormatException('invalid moment comment recipient');
    }
    final repo = MomentNotifyRepo();
    await repo.insertDurable(
      MomentNotifyModel(
        userId: uid,
        action: 'moment_comment',
        momentId: moment,
        fromUid: actor,
        commentId: comment,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
      isCurrent: () => owner.isCurrent,
    );
    await _confirmDurableLocalProjection(owner);
    final unread = await repo.unreadCount(uid);
    _requireReadOwner(owner, uid);
    AppEventBus.fire(
      MomentNotifyUnreadChangedEvent(
        unreadCount: unread,
        trigger: 's2c_comment',
      ),
    );
    AppEventBus.fire(
      MomentTimelineChangedEvent(
        action: 'moment_comment',
        momentId: moment,
        payload: payload,
      ),
    );
  }

  static Future<void> _applyMomentMention(
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final momentId = _durableEntityId(payload['moment_id']);
    final author = _durableEntityId(payload['author_uid']);
    if (author == owner.owner.uid) {
      throw const FormatException('invalid mention author');
    }
    final repo = MomentNotifyRepo();
    await repo.insertDurable(
      MomentNotifyModel(
        userId: owner.owner.uid,
        action: 'moment_at',
        momentId: momentId,
        fromUid: author,
        createdAt: DateTime.now().millisecondsSinceEpoch,
      ),
      isCurrent: () => owner.isCurrent,
    );
    final unread = await repo.unreadCount(owner.owner.uid);
    _requireReadOwner(owner, owner.owner.uid);
    AppEventBus.fire(
      MomentNotifyUnreadChangedEvent(unreadCount: unread, trigger: 's2c_at'),
    );
    AppEventBus.fire(
      MomentTimelineChangedEvent(
        action: 'moment_at',
        momentId: momentId,
        payload: payload,
      ),
    );
  }

  static Future<void> _applyScheduleReminder(
    String msgId,
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final scheduleId = payload['schedule_id'];
    final title = payload['title'];
    if (scheduleId is! String ||
        !RegExp(r'^sched_[0-9a-fA-F]{32}$').hasMatch(scheduleId) ||
        title is! String ||
        title.trim().isEmpty ||
        payload['start_at'] == null) {
      throw const FormatException('invalid schedule reminder');
    }
    await NotificationService().showScheduleReminder(
      title: t.groupSchedule.title,
      body: title,
      eventId: msgId,
      session: owner.session,
      owner: owner.owner,
    );
    _requireReadOwner(owner, owner.owner.uid);
    AppEventBus.fire(ScheduleReminderEvent(data: payload));
  }

  static String _durableEntityId(Object? value) {
    final id = parseModelString(value);
    if (!RegExp(r'^[1-9][0-9]*$').hasMatch(id)) {
      throw const FormatException('invalid durable event entity id');
    }
    return id;
  }

  static Future<void> _applyC2cMutation(
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final actor = parseModelString(payload['actor']);
    final peer = parseModelString(payload['peer']);
    final target = parseModelString(payload['original_msg_id']);
    final requestId = parseModelString(payload['request_id']);
    final acceptedAt = parseModelInt(payload['accepted_at_ms']);
    final kind = parseModelString(payload['kind']);
    final content = payload['content'];
    final uid = owner.owner.uid;
    if (actor.isEmpty ||
        peer.isEmpty ||
        actor == peer ||
        (uid != actor && uid != peer) ||
        requestId.isEmpty ||
        acceptedAt <= 0) {
      throw StateError('invalid C2C mutation envelope');
    }
    _requireReadOwner(owner, uid);
    if (kind == 'read') {
      await _applyC2cWalRead(
        payload['msg_ids'],
        payload['source_messages'],
        actor,
        peer,
        owner,
      );
      return;
    }
    if (target.isEmpty ||
        (kind != 'edit' && kind != 'revoke') ||
        (kind == 'edit' && (content is! String || content.isEmpty))) {
      throw StateError('invalid C2C mutation payload');
    }
    final action = kind == 'edit'
        ? C2SAction.messageEditAck
        : C2SAction.messageRevokeAck;
    _requireReadOwner(owner, uid);
    final applied = await MessageActions.instance.handleActionMessage(action, {
      'id': requestId,
      'type': 'C2C',
      'from': actor,
      'to': peer,
      'msg_type': kind == 'edit' ? 'text' : 'custom',
      'action': action,
      'server_ts': acceptedAt,
      'payload': {
        'original_msg_id': target,
        if (kind == 'edit') ...{'content': content, 'edited_at': acceptedAt},
        if (kind == 'revoke') 'revoked_at': acceptedAt,
      },
    });
    _requireReadOwner(owner, uid);
    if (!applied) throw StateError('C2C mutation not applied');
  }

  static Future<void> _applyC2cWalRead(
    Object? rawIds,
    Object? rawSources,
    String reader,
    String sender,
    AccountPreferences owner,
  ) async {
    if (rawIds is! List ||
        rawIds.isEmpty ||
        rawIds.length > 64 ||
        rawIds.any((id) => id is! String || id.isEmpty || id.length > 40)) {
      throw StateError('invalid C2C read targets');
    }
    final ids = rawIds.cast<String>().toSet().toList();
    final uid = owner.owner.uid;
    final repo = MessageRepo(tableName: MessageRepo.c2cTable);
    var rows = {for (final row in await repo.findByIds(ids)) row.id: row};
    _requireReadOwner(owner, uid);
    if (uid == sender && rawSources != null && rows.length < ids.length) {
      final missing = ids.where((id) => !rows.containsKey(id)).toSet();
      final sources = _c2cReadSourceRows(
        rawSources,
        ids.toSet(),
        sender,
        reader,
      ).where((row) => missing.contains(row['id'])).toList();
      if (sources.isNotEmpty) {
        await repo.batchInsertOfflineMessages(sources);
        _requireReadOwner(owner, uid);
        rows = {for (final row in await repo.findByIds(ids)) row.id: row};
        _requireReadOwner(owner, uid);
      }
    }
    final visible = <String>[];
    for (final id in ids) {
      final row = rows[id];
      if (row == null) {
        final hidden = await repo.localHideRequiresPfv3(
          id,
          peer: uid == reader ? sender : reader,
          author: sender,
        );
        _requireReadOwner(owner, uid);
        if (hidden == false) continue;
        throw StateError('C2C read target unavailable');
      }
      if (row.fromId.toString() != sender || row.toId.toString() != reader) {
        throw StateError('C2C read target mismatched');
      }
      visible.add(id);
    }
    if (visible.isEmpty) return;

    if (uid == reader) {
      await _handleMessageReadSync({
        'conversation_type': 'c2c',
        'peer': sender,
        'msg_ids': visible,
      }, owner);
    } else {
      await MessageService.to.updateReadMessages(
        repo,
        visible,
        requiredPeer: reader,
      );
    }
    await _confirmDurableLocalProjection(owner);
  }

  static List<Map<String, dynamic>> _c2cReadSourceRows(
    Object rawSources,
    Set<String> targets,
    String sender,
    String reader,
  ) {
    if (rawSources is! List || rawSources.length > targets.length) {
      throw StateError('invalid C2C read sources');
    }
    final rows = <Map<String, dynamic>>[];
    final seen = <String>{};
    for (final raw in rawSources) {
      if (raw is! Map) throw StateError('invalid C2C read source');
      final row = Map<String, dynamic>.from(raw);
      final id = parseModelString(row['id']);
      final seq = MessageModel.parseConvSeq(row['conv_seq']);
      if (!targets.contains(id) ||
          (row['msg_id'] != null && parseModelString(row['msg_id']) != id) ||
          !seen.add(id) ||
          row['type'] != 'C2C' ||
          parseModelString(row['from']) != sender ||
          parseModelString(row['to']) != reader ||
          (row['action'] ?? '') != '' ||
          row['e2ee'] != null ||
          seq == null ||
          seq <= 0) {
        throw StateError('invalid C2C read source');
      }
      rows.add(row);
    }
    return rows;
  }

  static Future<void> _confirmDurableLocalProjection(
    AccountPreferences owner,
  ) async {
    final uid = owner.owner.uid;
    _requireReadOwner(owner, uid);
    if (!kIsWeb) return;
    final database = await SqliteService.to.db;
    _requireReadOwner(owner, uid);
    if (database == null) throw StateError('S2C database unavailable');
    await durableBrowserAccountDatabase(
      database,
      databaseName: SqliteService.databaseNameForUid(uid),
    );
    _requireReadOwner(owner, uid);
  }

  /// Journal WAL 动作回执（journal_action_accepted / _rejected）。
  ///
  /// 服务端用请求帧 id 组回执信封，所以这个 id 同时是出队凭据与旧 ack 的
  /// 替代：受理后按旧 ack 形状重放一次本机投影，避免「服务端已受理、本机
  /// 仍显示未撤回/未编辑」。`action_kind` 才是业务动作（read/revoke/edit）。
  static Future<void> _handleJournalActionReceipt(
    Map<String, dynamic> data, {
    required bool accepted,
  }) async {
    final requestId = parseModelString(data['id']);
    if (requestId.isEmpty) return;
    final owner = UserRepoLocal.to;
    final uid = owner.currentUid;
    if (uid.isEmpty || owner.isClearingSession) return;
    final kind = parseModelString(data['action_kind']);
    final type = data['message_type'] == 'C2C' ? 'C2C' : 'C2G';
    // 可重试拒绝（transient）留在队列里等退避重试；不可重试拒绝与受理一样
    // 出队，否则同一个注定失败的帧会被无限重发。
    if (!accepted && data['retryable'] == true) {
      iPrint('🟡 [journal_action] 可重试拒绝，保留重试: id=$requestId kind=$kind');
      return;
    }
    if (type == 'C2C' && kind == 'read') {
      final preferences = AccountPreferences.capture();
      await PendingChatActions.instance.settleC2cRead(
        uid,
        requestId,
        isCurrent: () => preferences.isCurrent,
      );
      return;
    }
    // Direct edits and revokes dequeue in their handlers after local persistence.
    if (!accepted || type == 'C2G') {
      AppEventBus.fire(
        RemoveFromRetryQueueRequestedEvent(
          messageId: requestId,
          messageType: type,
          reason: accepted
              ? 'journal_action_accepted'
              : 'journal_action_rejected',
          ownerUid: uid,
          sessionGeneration: owner.sessionGeneration,
        ),
      );
    }
    if (!accepted) {
      iPrint('❌ [journal_action] 拒绝且不可重试: id=$requestId kind=$kind');
      return;
    }
    final ack = switch (kind) {
      'revoke' => C2SAction.messageRevokeAck,
      'edit' => C2SAction.messageEditAck,
      _ => '',
    };
    // 已读：游标推进在服务端，本机没有要重放的投影。
    if (ack.isEmpty) return;
    await MessageActions.instance.handleActionMessage(ack, {
      'id': requestId,
      'type': type,
      'from': uid,
      'to': data['to'],
      'msg_type': type == 'C2C' && kind == 'edit' ? 'text' : 'custom',
      if (type == 'C2C') 'server_ts': data['judged_at'],
      'action': ack,
      'payload': {
        'original_msg_id': parseModelString(data['target_msg_id']),
        if (type == 'C2C' && kind == 'edit') ...{
          'content': data['content'],
          'edited_at': data['judged_at'],
        },
        if (type == 'C2C' && kind == 'revoke') 'revoked_at': data['judged_at'],
      },
    });
  }

  @visibleForTesting
  static Future<void> handleJournalActionReceiptForTest(
    Map<String, dynamic> data, {
    required bool accepted,
  }) => _handleJournalActionReceipt(data, accepted: accepted);
  static void _handlePolicyViolation(Map<String, dynamic> payload) {
    const rotateReasons = {
      'e2ee_session_unattested',
      'e2ee_session_stale',
      'e2ee_session_conflict',
      'e2ee_session_generation_mismatch',
    };
    final reason = payload['reason']?.toString() ?? '';
    if (reason == 'message_text_too_large') {
      AppLoading.showBackendError(t.common.textTooLarge);
    }
    final gid = payload['gid']?.toString() ?? '';
    if (gid.isNotEmpty && rotateReasons.contains(reason)) {
      GroupSessionService.to.markGroupStale(gid);
    }
  }

  /// 处理拉取离线消息
  ///
  /// Action: pull_offline_msg
  /// 触发时机：服务端通知客户端拉取离线消息
  /// 处理逻辑：发布离线消息拉取事件，由 MessageOfflineService 订阅处理
  static Future<void> _handlePullOfflineMsg(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
  ) async {
    final walCommitted = payload['wal_committed'] == true;
    if (walCommitted &&
        parseModelString(data['to']) != UserRepoLocal.to.currentUid) {
      throw StateError('WAL pull hint account changed');
    }
    iPrint("pull_offline_msg 收到离线消息拉取指令，开始处理离线消息");

    // 发布离线消息拉取事件，由 MessageOfflineService 订阅处理
    // 异步处理，避免阻塞 S2C 消息确认
    AppEventBus.fire(
      OfflineMessagesPullRequestedEvent(
        source: walCommitted ? 'wal_commit' : 'S2C',
        reason: '服务端通知拉取离线消息',
      ),
    );
  }

  /// 处理已读状态同步（自己其他设备已读了某会话的消息）
  ///
  /// Action: message_read_sync（ws-protocol-contract.md §9，2026-07-02 新增）
  /// 触发时机：本账号任一设备发送已读回执并落库后，服务端推送给阅读者本人
  /// C2C payload: { msg_id, msg_ids, peer, read_at }
  /// C2G payload: { conversation_type, gid, read_seq, msg_ids, read_at }
  ///
  /// Q04-F05：不再固定按 c2c 处理。会话类型由 [MessageReadSyncPlan] 按
  /// payload.conversation_type/type 显式声明或本地会话表判定，
  /// c2g 已读跨设备同步与 c2c 同链路生效；本设备若正是阅读设备，
  /// 消息已是 seen，事件幂等无副作用。
  static Future<void> _handleMessageReadSync(
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    if (payload.containsKey('conversation_kind') ||
        payload.containsKey('conversation_id')) {
      await _handleOrganizationDirectReadSync(payload, owner);
      return;
    }
    final plan = await MessageReadSyncPlan.build(
      payload,
      lookupConversationType: _lookupReadSyncConversationType,
    );
    _requireReadOwner(owner, null);
    if (plan == null) return;
    final parent = _container;
    final parentChat = parent.listen(chatProvider, (_, _) {});
    final conversations = parent.listen(conversationProvider, (_, _) {});
    ProviderContainer? fresh;
    try {
      // A retained parent notifier may belong to an earlier login. Never rebind
      // its immutable owner: create a short-lived notifier for this frame only.
      final old = parent.read(chatProvider.notifier);
      if (!old.ownsCurrentSession) {
        fresh = ProviderContainer(
          parent: parent,
          overrides: [chatProvider.overrideWith(ChatNotifier.new)],
        );
      }
      final container = fresh ?? parent;
      final listener = container.listen(chatProvider, (_, _) {});
      try {
        _requireReadOwner(owner, null);
        final applied = await container
            .read(chatProvider.notifier)
            .markAsRead(
              plan.conversationType,
              plan.peer,
              plan.msgIds,
              syncToServer: false,
            );
        _requireReadOwner(owner, null);
        if (!applied) throw StateError('Read sync was not applied');
      } finally {
        listener.close();
      }
    } finally {
      fresh?.dispose();
      conversations.close();
      parentChat.close();
    }
  }

  /// Organization direct read sync belongs to the enterprise domain only.
  /// Malformed or half-key frames are ignored (fail-closed) and never fall
  /// through to the personal conversation provider.
  static Future<void> _handleOrganizationDirectReadSync(
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    _requireReadOwner(owner, null);
    final kind = parseModelString(payload['conversation_kind']);
    if (kind != 'organization_direct') return;
    final orgId = parseModelString(payload['organization_id']);
    final convId = parseModelString(payload['conversation_id']);
    if (!_isPositiveDecimal(orgId) || !_isPositiveDecimal(convId)) return;
    final rawIds = payload['msg_ids'];
    final ids = <String>[];
    if (rawIds is List) {
      for (final item in rawIds) {
        final id = parseModelString(item);
        if (id.isNotEmpty && id.length <= 80) ids.add(id);
      }
    }
    if (ids.isEmpty) return;
    final rawReadAt = payload['read_at'];
    final readAt = rawReadAt is int
        ? rawReadAt
        : int.tryParse(parseModelString(rawReadAt)) ?? 0;
    if (!owner.isCurrent) return;
    AppEventBus.fireData({
      'organization_id': orgId,
      'conversation_id': convId,
      'msg_ids': ids,
      'read_at': readAt,
    }, 'OrganizationDirectReadSync');
  }

  static bool _isPositiveDecimal(String value) {
    if (!RegExp(r'^[0-9]{1,19}$').hasMatch(value)) return false;
    final parsed = BigInt.tryParse(value);
    return parsed != null && parsed > BigInt.zero;
  }

  /// 按本地会话表判定 message_read_sync 的目标会话类型（Q04-F05）。
  ///
  /// c2c 的 peer（对方 uid）与 c2g 的 peer（gid）同为数字串，无法从
  /// payload 区分时以本地会话存在性为准：C2C 先于 C2G——既有 c2c 事件
  /// 行为保持不变，仅本地不存在 c2c 会话而存在 c2g 会话时按 C2G 命中，
  /// 使 c2g 已读事件「到达即处理」；两者皆无返回 null（事件安全跳过）。
  static Future<String?> _lookupReadSyncConversationType(String peer) async {
    final repo = ConversationRepo();
    if (await repo.findByPeerId(MessageFlowType.c2c, peer) != null) {
      return MessageFlowType.c2c;
    }
    if (await repo.findByPeerId(MessageFlowType.c2g, peer) != null) {
      return MessageFlowType.c2g;
    }
    return null;
  }

  /// 处理 C2C 消息撤回
  ///
  /// Action: c2c_revoke
  /// 触发时机：对端撤回了一条消息
  /// 处理逻辑：使用公共辅助类将消息转换为撤回提示，更新数据库，触发UI刷新
  static Future<void> _handleC2CRevoke(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
    String from,
    String to,
  ) async {
    final revokeMsgId =
        IMBoyHttpResponse.payloadStr(payload, 'old_msg_id') ?? '';

    iPrint("收到对端撤回消息: revokeMsgId=$revokeMsgId");

    // 验证必需的字段
    if (revokeMsgId.isEmpty) {
      return;
    }

    // 查找要撤回的消息
    final messageRepo = MessageRepo(tableName: MessageRepo.c2cTable);
    final oldMsg = await messageRepo.find(revokeMsgId);

    if (oldMsg != null) {
      iPrint('找到要撤回的消息: $revokeMsgId');

      // 使用公共辅助类处理撤回（消除代码重复）
      await MessageActions.convertMessageToRevoked(
        originalMsg: oldMsg,
        repo: messageRepo,
        revokeUserId: from,
        originalText: IMBoyHttpResponse.payloadStr(payload, 'text'),
      );
    } else {
      iPrint("未找到要撤回的消息: $revokeMsgId");
    }
  }

  // Stored notices target a user. Synchronous echoes target the group.
  // Reject missing or contradictory group aliases.
  static String _deleteGroupId(
    Map<String, dynamic> payload,
    String? echoGroup,
  ) {
    final group = payload['gid'] ?? payload['to'] ?? echoGroup;
    validateGroupResourceId({
      'gid': group,
      'group_id': payload['to'],
      'id': echoGroup,
    });
    return channelDecimalId(group)!;
  }

  /// 处理群组成员加入
  ///
  /// Action: group_member_join
  /// 触发时机：有新成员加入群组
  /// 处理逻辑：更新群组成员列表，触发UI更新
  static Future<void> _handleGroupMemberJoin(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
  ) async {
    // 同 _handleGroupMemberLeave：TSID integer 硬 cast 崩溃 + 字段缺失
    // 防御（服务端任一字段漏发即 null，`as String` 同样崩）。
    final userId = parseModelString(data['from']);
    final nickname = parseModelString(payload['nickname']);
    final avatar = parseModelString(payload['avatar']);
    final account = parseModelString(payload['account']);
    final gid = parseModelString(payload['gid']);
    if (gid.isEmpty || userId.isEmpty) {
      iPrint('[S2C] group_member_join 缺 gid/from，忽略');
      return;
    }

    iPrint('🔔 [S2C] 收到 group_member_join 消息');

    final joinRes = await GroupListService().memberJoin(
      groupId: gid,
      userId: userId,
      // G-04 资料直通：payload 优先，contact 兜底（见 GroupListService.memberJoin）
      nickname: nickname,
      avatar: avatar,
      account: account,
    );

    AppEventBus.fire(
      ChatExtendEvent(
        type: 'join_group',
        payload: {
          'groupId': gid,
          'userId': userId,
          'isFirst': joinRes?['isFirst'] ?? false,
          'people': PeopleModel(
            id: userId,
            account: account,
            nickname: nickname,
            avatar: avatar,
          ),
        },
      ),
    );

    iPrint('✅ [S2C] group_member_join 事件处理完成');
  }

  /// 处理群组解散
  ///
  /// Action: group_dissolve
  /// 触发时机：群组被解散
  /// 处理逻辑：清理群组相关数据，更新UI
  static Future<void> _handleGroupDissolve(
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final gid = _durableEntityId(payload['gid']);
    _requireReadOwner(owner, owner.owner.uid);
    await AccountLocalTaskRegistry.instance.run(
      owner.owner,
      operation: (task) => GroupDetailService().cleanData(
        gid,
        isCurrent: () => owner.isCurrent && !task.isCancelled,
      ),
    );
    await groupNoticeRefreshLock.synchronized(
      () => owner.remove(groupNoticeRefreshKey(gid)),
    );
    await _confirmDurableLocalProjection(owner);
  }

  static Future<void> _applyWalGroupAlias(
    String id,
    String sender,
    String recipient,
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final uid = owner.owner.uid;
    final group = _durableEntityId(payload['gid']);
    final member = _durableEntityId(payload['user_id']);
    final epoch = payload['journal_member_epoch'];
    final alias = payload['alias'];
    final description = payload['description'];
    if (!id.startsWith('s2cnotice:') ||
        recipient != uid ||
        member != sender ||
        alias is! String ||
        description is! String) {
      throw const FormatException('Invalid group alias notice');
    }
    final tenure = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_member_version'],
    );
    final subject = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_subject_member_version'],
    );
    final revision = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_control_seq'],
    ).version;
    await AccountLocalTaskRegistry.instance.run(
      owner.owner,
      operation: (task) async {
        void requireCurrent() {
          _requireReadOwner(owner, uid);
          if (task.isCancelled) throw StateError('Group alias task cancelled');
        }

        requireCurrent();
        await SqliteService.to.transaction((txn) async {
          requireCurrent();
          await GroupMemberRepo().applyJournalAlias(
            txn,
            owner: uid,
            group: group,
            member: member,
            recipientTenure: tenure,
            subjectTenure: subject,
            revision: revision,
            alias: alias,
            description: description,
          );
          requireCurrent();
        });
        await _confirmDurableLocalProjection(owner);
      },
    );
  }

  static Future<void> _applyWalGroupTenure(
    String messageId,
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final uid = owner.owner.uid;
    final gid = _durableEntityId(payload['gid']);
    if (!messageId.startsWith('s2cnotice:') ||
        _durableEntityId(payload['user_id']) != uid) {
      throw const FormatException('invalid WAL group tenure recipient');
    }
    final tenure = GroupJournalTenureStore.parse(
      payload['journal_member_epoch'],
      payload['journal_member_version'],
    );
    if (tenure.version <= BigInt.two) {
      throw const FormatException('invalid WAL group rejoin generation');
    }
    await AccountLocalTaskRegistry.instance.run(
      owner.owner,
      operation: (task) => GroupJournalTenureStore.serialize(() async {
        void requireCurrent() {
          _requireReadOwner(owner, uid);
          if (task.isCancelled) throw StateError('group tenure task cancelled');
        }

        requireCurrent();
        await SqliteService.to.transaction((txn) async {
          requireCurrent();
          await GroupJournalTenureStore.record(txn, uid, gid, tenure);
          requireCurrent();
        });
        requireCurrent();
        await _confirmDurableLocalProjection(owner);
      }),
    );
  }

  static Future<void> _applyWalLeave(
    Map<String, dynamic> frame,
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final uid = owner.owner.uid;
    final gid = _durableEntityId(payload['gid']);
    final actor = _durableEntityId(payload['leave_uid']);
    if (_durableEntityId(frame['to']) != uid ||
        _durableEntityId(frame['from']) != actor) {
      throw StateError('Group leave identity mismatch');
    }
    if (actor != uid) {
      return _applyPeerLeave(
        owner,
        gid,
        actor,
        frame['id'] as String,
        _durableEntityId(payload['leave_epoch']),
        _durableEntityId(payload['leave_version']),
      );
    }
    final revoked = GroupJournalTenureStore.parse(
      _durableEntityId(payload['leave_epoch']),
      _durableEntityId(payload['leave_version']),
    );
    await AccountLocalTaskRegistry.instance.run(
      owner.owner,
      operation: (task) => GroupJournalTenureStore.serialize(() async {
        bool current() => owner.isCurrent && !task.isCancelled;
        try {
          await GroupDetailService().cleanData(
            gid,
            isCurrent: current,
            checkTenure: (txn) async {
              final local = await GroupJournalTenureStore.read(txn, uid, gid);
              if (local == null) {
                throw UnsupportedError(
                  'group leave requires a local membership generation',
                );
              }
              final order = GroupJournalTenureStore.compare(local, revoked);
              if (order > 0) throw const _SupersededWalGroupLeave();
              if (local.epoch != revoked.epoch ||
                  revoked.version - local.version > BigInt.one) {
                throw UnsupportedError(
                  'group leave membership generation mismatch',
                );
              }
              await GroupJournalTenureStore.record(txn, uid, gid, revoked);
            },
          );
        } on _SupersededWalGroupLeave {
          // Throwing inside the transaction rolled back all group deletion.
        }
        if (!current()) throw StateError('group leave account changed');
        await _confirmDurableLocalProjection(owner);
      }),
    );
  }

  static Future<void> _applyPeerLeave(
    AccountPreferences owner,
    String gid,
    String actor,
    String noticeId,
    String epoch,
    String version,
  ) async {
    await AccountLocalTaskRegistry.instance.run(
      owner.owner,
      operation: (task) async {
        bool current() => owner.isCurrent && !task.isCancelled;
        void invalidate() {
          if (!current()) throw StateError('Group leave account changed');
          E2EEService.clearGroupKeyCache(gid);
          GroupSessionService.to.markGroupStale(gid);
        }

        invalidate();
        final removed = await GroupPeerLeave.apply(
          uid: owner.owner.uid,
          gid: gid,
          actor: actor,
          epoch: epoch,
          version: version,
          isCurrent: current,
          verify: () => GroupMemberApi().peerLeaveVersion(
            noticeId: noticeId,
            gid: gid,
            actor: actor,
            epoch: epoch,
            version: version,
          ),
        );
        invalidate();
        await _confirmDurableLocalProjection(owner);
        if (!current()) throw StateError('Group leave account changed');
        if (removed) {
          AppEventBus.fire(
            GroupMemberUpdateEvent(
              groupId: gid,
              userId: actor,
              changeType: 'leave',
            ),
          );
          _emitGroupLeave(gid, actor);
        }
      },
    );
  }

  /// 处理群组成员离开
  ///
  /// Action: group_member_leave
  /// 触发时机：有成员离开群组
  /// 处理逻辑：更新群组成员列表，触发UI更新
  static Future<void> _handleGroupMemberLeave(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
  ) async {
    // TSID 按 JSON integer 下发（编码规范），硬 `as String` 会 type cast
    // 崩溃并打断整个 S2C 分发（批次W2R6 实证：跨设备退群推送分支失效）；
    // 保持十进制字符串并防御缺字段。
    final gid = parseModelString(payload['gid']);
    final userId = parseModelString(payload['leave_uid']);
    if (gid.isEmpty || userId.isEmpty) {
      iPrint('[S2C] group_member_leave 缺 gid/leave_uid，忽略');
      return;
    }

    await GroupListService().memberLeave(groupId: gid, userId: userId);
    _emitGroupLeave(gid, userId);
  }

  static void _emitGroupLeave(String gid, String userId) {
    AppEventBus.fire(
      ChatExtendEvent(
        type: 'leave_group',
        payload: {
          'groupId': gid,
          'userId': userId,
          'people': PeopleModel(id: userId, account: ''),
        },
      ),
    );
  }

  /// 处理好友申请确认
  ///
  /// Action: apply_friend_confirm
  /// 触发时机：好友申请被确认
  /// 处理逻辑：保存好友信息，更新UI
  static Future<void> _handleApplyFriendConfirm(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
  ) async {
    final recipient = channelDecimalId(data['to']);
    if (recipient == null ||
        recipient != UserRepoLocal.to.currentUid ||
        UserRepoLocal.to.isAuthTransitioning) {
      throw StateError(
        'Friend confirmation does not belong to current session',
      );
    }
    /*
       {
          "id": "afc_jp24wa_pjyv83",
          "type": "S2C",
          "from": "pjyv83",
          "to": "jp24wa",
          "payload": {
              "from": {
                  "source": "people_nearby",
                  "msg": "我是 leeyi109",
                  "remark": "leeyi10000",
                  "avatar": "http://a.imboy.pub/avatar/jp24wa.jpg?s=dev&a=2d098a62371bef21&v=175730",
                  "nickname": "leeyi109",
                  "role": "all",
                  "donotlookhim": false,
                  "donotlethimlook": false
              },
              "to": {
                  "remark": "leeyi109",
                  "avatar": "http://a.imboy.pub/avatar/0_pjyv83.jpg?s=dev&a=6273f2e63037bbaa&v=660682",
                  "nickname": "leeyi10000",
                  "role": "all",
                  "donotlookhim": false,
                  "donotlethimlook": false
              },
              "msg_type": "apply_friend_confirm"
          },
          "server_ts": "1681980840528"
      }
  */

    // 对端 的个人信息
    final json = {
      'id': data['from'], // 服务端对调了 from to，离线消息需要对调
      'account': payload['to']['account'],
      'nickname': payload['to']['nickname'],
      'avatar': payload['to']['avatar'],
      'sign': payload['to']['sign'],
      'gender': payload['to']['gender'],
      ContactRepo.tag: payload['to'][ContactRepo.tag] ?? '',
      'region': payload['to']['region'],
      'remark': payload['from']['remark'] ?? '', // from 给对方的备注
      'source': payload['from']['source'],
    };

    await _container.read(contactProvider.notifier).receivedConfirmFriend(json);

    // 修正好友申请状态
    await _container
        .read(newFriendProvider.notifier)
        .receivedConfirmFriend(data);
  }

  /// 处理 Token 刷新请求
  ///
  /// Action: please_refresh_token
  /// 触发时机：服务端要求客户端刷新访问令牌
  /// 处理逻辑：使用刷新令牌获取新的访问令牌
  static Future<void> _handlePleaseRefreshToken(
    Map<String, dynamic> payload,
    String msgId,
  ) async {
    iPrint("> rtc msg CLIENT_ACK,S2C,$msgId,$deviceId,false");

    // 直接发送 ACK 确认
    AckManager.to.sendAckDirect('S2C', msgId);

    final rtk = await UserRepoLocal.to.refreshToken;

    await UserApi.to.refreshAccessTokenApi(rtk, checkNewToken: true);
  }

  /// 处理应用升级
  ///
  /// Action: app_upgrade
  /// 触发时机：服务端通知客户端有新版本（S2C 推送 或 WebSocket 版本保护）
  /// 处理逻辑：委托给 AppUpgradeService 统一处理三级升级策略
  static Future<void> _handleAppUpgrade(Map<String, dynamic> payload) async {
    await AppUpgradeService.to.onS2CUpgradeNotice(payload);
  }

  /// 处理设备强制下线
  ///
  /// Action: device_force_offline
  /// 触发时机：账号被服务端强制下线（如封号、违规等）
  /// 处理逻辑：显示提示信息，退出登录，跳转到登录页
  static Future<void> _handleDeviceForceOffline(
    Map<String, dynamic> payload,
    AuthSessionScope owner,
  ) async {
    if (!authSessionReader.isCurrent(owner)) return;
    final repo = UserRepoLocal.to;
    final byName = payload['by_name'] ?? '';

    // 优先弹窗提示来源设备；若无可用 context 则忽略弹窗
    try {
      final context = navigatorKey.currentState?.overlay?.context;
      if (context != null) {
        await showDialog<bool>(
          context: context,
          barrierDismissible: true,
          builder: (ctx) => CupertinoAlertDialog(
            title: Text(t.common.offlineNotification),
            content: Text(
              t.common.forcedOfflineByDevice(device: byName as Object),
            ),
            actions: [
              CupertinoButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(t.common.buttonOk),
              ),
            ],
          ),
        );
      }
    } on Object catch (e) {
      iPrint('[S2C] s2c_handler failed: $e');
    }

    // The dialog may outlive the session that received it. This includes
    // reauthentication of the same account on the same device.
    if (!authSessionReader.isCurrent(owner)) return;
    try {
      AppEventBus.fire(WebSocketForceCloseEvent(permanent: true, owner: owner));
    } on Object catch (e) {
      iPrint('[S2C] fire failed: $e');
    }

    AppLoading.showSuccess(t.common.confirmRecoverSuccess);
    await repo.quitLogin(expectedGeneration: owner.generation);
    if (!repo.isLoggedOutAfter(owner.generation)) return;

    // 使用延迟确保 quitLogin 完全执行完毕
    await Future<dynamic>.delayed(const Duration(milliseconds: 100));
    if (!repo.isLoggedOutAfter(owner.generation)) return;

    // 使用 go_router 进行导航
    final context = navigatorKey.currentContext;
    if (context != null && context.mounted) {
      context.go(AppRoutes.signIn);
    }
  }

  ///
  /// Action: not_a_friend
  /// 触发时机：尝试向非好友用户发送消息
  /// 处理逻辑：使用公共辅助类处理非好友错误
  static Future<void> _handleNotAFriend(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
  ) async {
    final msgId = parseModelNullableString(data['id']);
    // 会话类型 (C2C/C2G)
    final chatType = data['type']?.toString() ?? 'C2C';

    // 使用公共辅助类处理非好友错误（消除代码重复）
    await MessageActions.handleNotAFriendError(
      msgId: msgId,
      chatType: chatType,
    );
  }

  ///
  /// Action: in_denylist
  /// 触发时机：对方将您加入黑名单
  /// 处理逻辑：使用公共辅助类处理黑名单错误
  static Future<void> _handleInDenylist(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
  ) async {
    final msgId = parseModelNullableString(data['id']);
    // 会话类型 (C2C/C2G)
    final chatType = data['type']?.toString() ?? 'C2C';

    // 使用公共辅助类处理黑名单错误（消除代码重复）
    await MessageActions.handleDenylistError(msgId: msgId, chatType: chatType);
  }

  /// 处理用户注销
  ///
  /// Action: user_cancel
  /// 触发时机：好友账号注销
  /// 处理逻辑：发布用户注销事件，由UI层订阅显示提示
  static Future<void> _handleUserCancel(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
  ) async {
    final userId = data['from']?.toString() ?? '';
    final nickname = payload['nickname']?.toString();

    iPrint('[S2C] user_cancel: userId=$userId, nickname=$nickname');

    // 发布用户注销事件
    AppEventBus.fire(UserCancelEvent(userId: userId, nickname: nickname));

    // 可选：从联系人列表中移除或标记为已注销
    // await ContactRepo.to.markAsDeleted(userId);
  }

  /// 处理 E2EE 设备密钥变更通知
  ///
  /// Action: e2ee_device_key_changed
  /// 触发时机：好友的设备 E2EE 密钥发生变化（如重新安装应用）
  /// 处理逻辑：清除该好友的公钥缓存，下次发送消息时自动获取新密钥
  static Future<void> _handleE2EEDeviceKeyChanged(
    Map<String, dynamic> payload,
  ) async {
    final uid = trustUid(payload['uid']);
    final identity = SafetyNumberService.snapshot(uid);
    final deviceId = payload['device_id']?.toString() ?? '';
    final deviceType = payload['device_type']?.toString() ?? '';
    final keyId = payload['key_id']?.toString() ?? '';

    iPrint(
      '[S2C] e2ee_device_key_changed: uid=$uid, deviceId=$deviceId, deviceType=$deviceType, keyId=$keyId',
    );

    // 清除该用户的公钥缓存
    if (uid.isNotEmpty) {
      E2EEService.clearUserKeyCache(uid);
      await SafetyNumberService.invalidateTrust(
        uid,
        'peer_key_changed',
        identity: identity,
      );
      if (!SafetyNumberService.isSameSession(identity)) {
        throw StateError('session changed during key change');
      }
      if (deviceId.isNotEmpty) {
        await OlmSessionService.to.invalidatePeerSession(
          peerUid: uid,
          peerDeviceId: deviceId,
          ownerUid: identity.account,
          sessionGeneration: identity.generation,
        );
      }
      if (!SafetyNumberService.isSameSession(identity)) {
        throw StateError('session changed during key change');
      }
      iPrint('🔑 E2EE: 已清除用户 $uid 的公钥缓存（密钥已变更）');
      // TOFU 安全告警：通知 UI 层（若正打开与该 uid 的 C2C 会话）提示"对方安全码已变更"。
      // 同 uid 走 60s 频控，防重发/离线批处理时 toast 连发。
      if (shouldFirePeerKeyChanged(
        uid,
        DateTime.now().millisecondsSinceEpoch,
      )) {
        AppEventBus.fire(
          E2EEPeerKeyChangedEvent(uid: uid, deviceId: deviceId, keyId: keyId),
        );
      }
    }
  }

  /// 处理带签名审计链路产生的设备信任变更广播。
  ///
  /// 服务端只会把非撤销事件发给决策发起者；撤销事件还会送达被撤销
  /// 设备的 owner。只有本机作为 actor、且目标是其他用户时，旧会话才是
  /// 可安全驱逐的对象。target owner 收到撤销通知时只发布事件，不能把
  /// 自己的身份/会话误当成对端状态删除。
  static Future<void> _handleE2EETrustChanged(
    Map<String, dynamic> payload,
  ) async {
    final event = TrustChangedEvent.fromBroadcast(payload);
    final actorUid = event.actorUid.toString();
    final targetUid = event.targetUid.toString();
    final currentUid = UserRepoLocal.to.currentUid;

    if (actorUid == currentUid && targetUid != currentUid) {
      final identity = SafetyNumberService.snapshot(targetUid);
      E2EEService.clearUserKeyCache(targetUid);
      if (event.toState != 'verified') {
        await SafetyNumberService.invalidateTrust(
          targetUid,
          'trust_${event.toState}',
          identity: identity,
        );
      }
      if (!SafetyNumberService.isSameSession(identity)) {
        throw StateError('session changed during trust change');
      }
      await OlmSessionService.to.invalidatePeerSession(
        peerUid: targetUid,
        peerDeviceId: event.targetDeviceId,
        ownerUid: identity.account,
        sessionGeneration: identity.generation,
      );
      if (!SafetyNumberService.isSameSession(identity)) {
        throw StateError('session changed during trust change');
      }
    }

    AppEventBus.fire(
      E2EETrustChangedEvent(
        actorUid: actorUid,
        targetUid: targetUid,
        targetDeviceId: event.targetDeviceId,
        toState: event.toState,
        method: event.method,
        eventId: event.eventId,
        issuedAt: event.issuedAt,
      ),
    );
  }

  /// 处理用户被禁言通知
  ///
  /// Action: user_muted
  /// 触发时机：后端 msg_rate_logic 检测到消息频率异常，自动禁言
  /// payload: { mute_until: 毫秒时间戳, reason: "消息频率异常" , conversation_id: "可选" }
  static Future<void> _handleUserMuted(Map<String, dynamic> payload) async {
    final muteUntil = payload['mute_until'] ?? 0;
    final reason = payload['reason']?.toString();
    final conversationId = payload['conversation_id']?.toString();

    iPrint(
      '[S2C] user_muted: muteUntil=$muteUntil, reason=$reason, conversationId=$conversationId',
    );

    // 显示禁言提示
    final event = UserMutedEvent(
      muteUntilMs: muteUntil is int
          ? muteUntil
          : int.tryParse('$muteUntil') ?? 0,
      reason: reason,
      conversationId: conversationId,
    );

    // 发布事件供 UI 层订阅
    AppEventBus.fire(event);

    // 同时用 EasyLoading 显示即时提示
    final minutes = event.remainingMinutes;
    if (minutes > 0) {
      AppLoading.showInfo(
        t.chat.youAreMutedWithTime(minutes: '$minutes'),
        duration: const Duration(seconds: 3),
      );
    } else {
      AppLoading.showInfo(
        t.chat.youAreMuted,
        duration: const Duration(seconds: 3),
      );
    }
  }

  /// 处理群成员被禁言通知（S2C `group_member_mute`）
  ///
  /// Action: group_member_mute
  /// 触发时机：群管理员 / 群主禁言某成员后，后端向群内所有成员广播。
  ///
  /// **slice-1-finalize（2026-04-15）**：后端 `mute_notice/4` 已补
  /// `<<"user_id">> => UserId`。客户端流程：
  ///   1. 解析 payload（含 userId）
  ///   2. 广播 `GroupMemberMuteEvent`（携带 userId，UI 可定位成员行）
  ///   3. **userId 非空** → 调 `GroupMemberRepo.update` 写本地
  ///      `group_member.mute_until`，UI 重进群成员页时即可看到状态
  ///   4. **userId 为空**（老后端 / 解析缺失）→ 跳过 Repo 写入，仅做群级 toast
  static Future<bool> _applyWalGroupMute(
    String recipient,
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final uid = owner.owner.uid;
    final group = _durableEntityId(payload['gid']);
    final member = _durableEntityId(payload['user_id']);
    final until = payload['mute_until'];
    if (recipient != uid || until is! int || until < 0) {
      throw const FormatException('Invalid group mute notice');
    }
    final epoch = payload['journal_member_epoch'];
    final tenure = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_member_version'],
    );
    final subject = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_subject_member_version'],
    );
    final revision = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_control_seq'],
    ).version;
    return AccountLocalTaskRegistry.instance.run(
      owner.owner,
      operation: (task) async {
        void requireCurrent() {
          _requireReadOwner(owner, uid);
          if (task.isCancelled) throw StateError('Group mute task cancelled');
        }

        requireCurrent();
        final applied = await SqliteService.to.transaction((txn) async {
          requireCurrent();
          final result = await GroupMemberRepo.applyJournalMute(
            txn,
            owner: uid,
            group: group,
            member: member,
            recipientTenure: tenure,
            subjectTenure: subject,
            revision: revision,
            until: until == 0 ? null : until,
          );
          requireCurrent();
          return result;
        });
        await _confirmDurableLocalProjection(owner);
        return applied;
      },
    );
  }

  static Future<void> _handleGroupMemberMute(
    Map<String, dynamic> payload,
    AccountPreferences owner, {
    bool persist = true,
  }) async {
    final parsed = parseGroupMemberMutePayload(payload);
    switch (parsed) {
      case GroupMemberMuteParseError(:final reason):
        iPrint('[S2C] group_member_mute 解析失败: $reason');
        throw FormatException(reason);
      case GroupMemberMutePayload(
        :final gid,
        :final userId,
        :final muteUntilMs,
        :final remainingSeconds,
        :final durationText,
        :final adminNickname,
      ):
        iPrint(
          '[S2C] group_member_mute: gid=$gid, userId=$userId, '
          'muteUntilMs=$muteUntilMs, remainingSec=$remainingSeconds, '
          'admin=$adminNickname',
        );

        // Repo 写入：仅在 userId 非空时执行（老后端兼容）
        if (persist && userId.isNotEmpty) {
          await _persistGroupMemberMute(owner, gid, userId, muteUntilMs);
        }

        _requireReadOwner(owner, owner.owner.uid);
        AppEventBus.fire(
          GroupMemberMuteEvent(
            gid: gid,
            userId: userId,
            muteUntilMs: muteUntilMs,
            remainingSeconds: remainingSeconds,
            durationText: durationText,
            adminNickname: adminNickname,
          ),
        );
        // 仅在有可读文案时展示轻量提示，避免骚扰
        if (durationText.isNotEmpty && adminNickname.isNotEmpty) {
          AppLoading.showInfo(
            '$adminNickname 禁言群成员 $durationText',
            duration: const Duration(seconds: 2),
          );
        }
      case GroupMemberUnmutePayload(
        :final gid,
        :final userId,
        :final adminNickname,
      ):
        // slice-9b：解禁语义，Repo mute_until 置 NULL + 广播 Unmute 事件
        iPrint(
          '[S2C] group_member_unmute: gid=$gid, userId=$userId, '
          'admin=$adminNickname',
        );

        if (persist && userId.isNotEmpty) {
          await _persistGroupMemberMute(owner, gid, userId, null);
        }

        _requireReadOwner(owner, owner.owner.uid);
        AppEventBus.fire(
          GroupMemberUnmuteEvent(
            gid: gid,
            userId: userId,
            adminNickname: adminNickname,
          ),
        );
        if (adminNickname.isNotEmpty) {
          AppLoading.showInfo(
            '$adminNickname 解除了群成员禁言',
            duration: const Duration(seconds: 2),
          );
        }
    }
  }

  static Future<void> _persistGroupMemberMute(
    AccountPreferences owner,
    String gid,
    String userId,
    int? until,
  ) => AccountLocalTaskRegistry.instance.run(
    owner.owner,
    operation: (task) async {
      void requireCurrent() {
        _requireReadOwner(owner, owner.owner.uid);
        if (task.isCancelled) throw StateError('Group mute task cancelled');
      }

      requireCurrent();
      await SqliteService.to.transaction((txn) async {
        requireCurrent();
        final count = await GroupMemberRepo().update(gid, userId, {
          GroupMemberColumns.muteUntil: until,
        }, txn: txn);
        if (userId == owner.owner.uid && count != 1) {
          throw StateError('Local group membership unavailable');
        }
        requireCurrent();
      });
      await _confirmDurableLocalProjection(owner);
    },
  );

  /// 处理群资料编辑的广播（S2C `group_edit`）
  ///
  /// Action: group_edit
  /// 触发时机：群主/管理员通过 `POST /group/edit` 更新群资料后，后端向
  /// 所有群成员广播。本地需要：
  ///   1. 更新 `GroupRepo` 对应行（只写白名单字段，由 Repo.update 自身过滤）
  ///   2. 广播 `GroupEditEvent`，让 UI（群详情、会话列表、聊天页头部等）
  ///      响应式刷新
  ///
  /// 使用 `handleGroupEditS2C` 做分派，便于单测覆盖分支（见
  /// `test/service/group_edit_s2c_handler_test.dart`）。
  static Future<void> _handleGroupEdit(
    Map<String, dynamic> payload,
    AccountPreferences owner, {
    required bool wal,
  }) async {
    final uid = owner.owner.uid;
    const snapshotKeys = ['title', 'avatar', 'introduction'];
    final revision = wal
        ? BigInt.parse(_durableEntityId(payload['group_edit_revision']))
        : null;
    if (wal && !snapshotKeys.every((key) => payload[key] is String)) {
      throw const FormatException('incomplete group edit snapshot');
    }
    final fields = wal
        ? {
            'gid': payload['gid'],
            for (final key in snapshotKeys) key: payload[key],
          }
        : payload;
    var publish = true;
    await handleGroupEditS2C(
      payload: fields,
      applyUpdate: (gid, updates) => AccountLocalTaskRegistry.instance.run(
        owner.owner,
        operation: (task) async {
          void requireCurrent() {
            _requireReadOwner(owner, uid);
            if (task.isCancelled) throw StateError('Group edit task cancelled');
          }

          requireCurrent();
          await SqliteService.to.transaction((txn) async {
            requireCurrent();
            publish = await GroupRepo().applyEditNotification(
              txn,
              gid,
              updates,
              scope: owner.owner.storageDigest,
              revision: revision,
            );
            requireCurrent();
          });
          await _confirmDurableLocalProjection(owner);
        },
      ),
      fireEvent: (gid, updates) {
        _requireReadOwner(owner, uid);
        if (publish) {
          AppEventBus.fire(GroupEditEvent(gid: gid, updates: updates));
        }
      },
      log: iPrint,
    );
  }

  static Future<void> _applyWalGroupRole(
    String recipient,
    Map<String, dynamic> payload,
    AccountPreferences owner, {
    required bool transfer,
  }) async {
    final uid = owner.owner.uid;
    if (recipient != uid) {
      throw const FormatException('Invalid group role recipient');
    }
    final group = _durableEntityId(payload['gid']);
    final epoch = payload['journal_member_epoch'];
    final tenure = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_member_version'],
    );
    final subject = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_subject_member_version'],
    );
    final revision = GroupJournalTenureStore.parse(
      epoch,
      payload['journal_control_seq'],
    ).version;
    final target = _durableEntityId(
      payload[transfer ? 'to_owner_uid' : 'user_id'],
    );
    final role = transfer ? 4 : payload['role'];
    if (role is! int ||
        !(transfer ? role == 4 : const [1, 2, 3, 5].contains(role))) {
      throw const FormatException('Invalid group role');
    }
    final members = [(member: target, tenure: subject, role: role)];
    if (transfer && payload.containsKey('from_owner_uid')) {
      final former = _durableEntityId(payload['from_owner_uid']);
      final formerRole = payload['former_owner_role'];
      if (former == target ||
          formerRole is! int ||
          (formerRole != 1 && formerRole != 5)) {
        throw const FormatException('Invalid former group owner');
      }
      members.add((
        member: former,
        tenure: GroupJournalTenureStore.parse(
          epoch,
          payload['journal_former_owner_version'],
        ),
        role: formerRole,
      ));
    }

    await AccountLocalTaskRegistry.instance.run(
      owner.owner,
      operation: (task) async {
        void requireCurrent() {
          _requireReadOwner(owner, uid);
          if (task.isCancelled) throw StateError('Group role task cancelled');
        }

        final changed = await SqliteService.to.transaction((txn) async {
          requireCurrent();
          final roles = <({String member, int role})>[];
          for (final member in members) {
            if (await GroupMemberRepo.applyJournalRole(
              txn,
              owner: uid,
              group: group,
              member: member.member,
              recipientTenure: tenure,
              subjectTenure: member.tenure,
              revision: revision,
              role: member.role,
            )) {
              roles.add((member: member.member, role: member.role));
            }
          }
          final ownerChanged =
              transfer &&
              await GroupRepo.applyJournalOwner(
                txn,
                owner: uid,
                group: group,
                newOwner: target,
                tenure: tenure,
                revision: revision,
              );
          requireCurrent();
          return (roles: roles, ownerChanged: ownerChanged);
        });
        await _confirmDurableLocalProjection(owner);
        if (changed.ownerChanged) {
          AppEventBus.fire(
            GroupEditEvent(gid: group, updates: {GroupRepo.ownerUid: target}),
          );
        }
        for (final change in changed.roles) {
          AppEventBus.fire(
            GroupMemberRoleEvent(
              gid: group,
              userId: change.member,
              role: change.role,
              roleText: '',
              nickname: '',
              adminNickname: '',
              updatedAt: 0,
            ),
          );
        }
      },
    );
  }

  /// 处理群成员角色变更的广播（S2C `group_member_role`）
  ///
  /// Action: group_member_role
  /// 触发时机：后端 `group_member_logic:role_change_notice/4` 将角色变更广播
  /// 给群内所有成员。本地需要：
  ///   1. 更新 `group_member.role`（含 updated_at 若后端带）
  ///   2. 广播 `GroupMemberRoleEvent`，让 UI（群成员列表 / 聊天页头部权限按钮）
  ///      响应式刷新
  ///
  /// 使用 `handleGroupMemberRoleS2C` 做分派（见
  /// `test/service/group_member_role_s2c_handler_test.dart`）。
  static Future<void> _handleGroupMemberRole(
    Map<String, dynamic> payload,
  ) async {
    await handleGroupMemberRoleS2C(
      payload: payload,
      applyRoleUpdate: (gid, userId, role, updatedAt) async {
        final json = <String, dynamic>{'role': role};
        if (updatedAt > 0) {
          json['updated_at'] = updatedAt;
        }
        await GroupMemberRepo().update(gid.toString(), userId.toString(), json);
      },
      fireEvent: (p) => AppEventBus.fire(
        GroupMemberRoleEvent(
          gid: p.gid,
          userId: p.userId,
          role: p.role,
          roleText: p.roleText,
          nickname: p.nickname,
          adminNickname: p.adminNickname,
          updatedAt: p.updatedAt,
        ),
      ),
      log: iPrint,
    );
  }

  /// 处理群转让的广播（S2C `group_transfer`）
  ///
  /// Action: group_transfer
  /// 触发时机：群主转让事务成功后，后端（group_event_handler 的
  /// owner_transferred 分支）向全体成员广播（save，离线可补）。
  /// payload: { gid, from_owner_uid, to_owner_uid }（TSID integer）。
  ///
  /// 本地处理（Q05/AC10，见 group_transfer_s2c.dart 的合约注释）：
  ///   1. 更新 `group.owner_uid`（群详情/群列表本地缓存的 owner 归属，
  ///      owner_uid 直接驱动群列表 owner/manager/join 视图查询）
  ///   2. 更新旧主/新主的 `group_member.role`（1=成员 / 4=群主，
  ///      镜像服务端 do_transfer 事务内的角色终态）
  ///   3. 广播 `GroupEditEvent`（owner_uid 字段变更）+ `GroupMemberRoleEvent`
  ///      ×2（旧主/新主）——chat_page 既有订阅按 gid + 当前用户过滤，
  ///      当前会话正是该群且自己是当事方时刷新会话头角色展示
  ///   4. 不做导航跳转
  ///
  /// 使用 `handleGroupTransferS2C` 做分派（见
  /// `test/unit_test/service/group_transfer_s2c_handler_test.dart`）。
  static Future<void> _handleGroupTransfer(Map<String, dynamic> payload) async {
    await handleGroupTransferS2C(
      payload: payload,
      applyOwnerUpdate: (gid, toOwnerUid) =>
          GroupRepo().update(gid.toString(), {GroupRepo.ownerUid: toOwnerUid}),
      applyRoleUpdate: (gid, userId, role) => GroupMemberRepo().update(
        gid.toString(),
        userId.toString(),
        {GroupMemberColumns.role: role},
      ),
      fireEvent: (p) {
        AppEventBus.fire(
          GroupEditEvent(
            gid: p.gid,
            updates: {
              // toOwnerUid 未带（0）时不携带 owner_uid 键，避免潜在订阅者
              // 把 owner 误写成 0（对齐 GroupEditEvent.updates 可为空契约）
              if (p.toOwnerUid.isNotEmpty) GroupRepo.ownerUid: p.toOwnerUid,
            },
          ),
        );
        if (p.fromOwnerUid.isNotEmpty) {
          AppEventBus.fire(
            GroupMemberRoleEvent(
              gid: p.gid,
              userId: p.fromOwnerUid,
              role: groupTransferRoleMember,
              roleText: '',
              nickname: '',
              adminNickname: '',
              updatedAt: 0,
            ),
          );
        }
        if (p.toOwnerUid.isNotEmpty) {
          AppEventBus.fire(
            GroupMemberRoleEvent(
              gid: p.gid,
              userId: p.toOwnerUid,
              role: groupTransferRoleOwner,
              roleText: '',
              nickname: '',
              adminNickname: '',
              updatedAt: 0,
            ),
          );
        }
      },
      log: iPrint,
    );
  }

  /// Store the pending refresh before acknowledging a durable publication.
  static Future<void> _handleGroupNoticePublished(
    String msgId,
    Map<String, dynamic> payload,
    AccountPreferences owner,
  ) async {
    final parsed = parseGroupNoticePublishedPayload(payload);
    if (parsed is! GroupNoticePublishedPayload) {
      throw const FormatException('invalid group notice payload');
    }
    _requireReadOwner(owner, owner.owner.uid);
    final recorded = await groupNoticeRefreshLock.synchronized(
      () => owner.updateList(groupNoticeRefreshKey(parsed.gid), (_) => [msgId]),
    );
    if (recorded == null) throw StateError('group notice refresh not recorded');
    _requireReadOwner(owner, owner.owner.uid);
    AppEventBus.fire(
      GroupNoticePublishedEvent(
        gid: parsed.gid,
        noticeId: parsed.noticeId,
        publisherId: parsed.publisherId,
        publisherNickname: parsed.publisherNickname,
        title: parsed.title,
        body: parsed.body,
        expiredAt: parsed.expiredAt,
        publishedAt: parsed.publishedAt,
      ),
    );
  }

  /// 处理用户禁言解除通知
  ///
  /// Action: user_unmuted
  /// 触发时机：禁言到期或管理员手动解除禁言
  static Future<void> _handleUserUnmuted(Map<String, dynamic> payload) async {
    final conversationId = payload['conversation_id']?.toString();

    iPrint('[S2C] user_unmuted: conversationId=$conversationId');

    AppEventBus.fire(UserUnmutedEvent(conversationId: conversationId));
  }

  // ============================================
  // 频道消息处理方法
  // ============================================

  /// 处理朋友圈相关 S2C 通知
  ///
  /// 分两条路径：
  ///   1. timeline 变更事件 —— 永远广播，供朋友圈列表/详情页刷新（new/deleted
  ///      /like/comment 都走这里）
  ///   2. 通知中心落库 —— 仅 `moment_like` / `moment_comment` 入 `moment_notify`
  ///      表，成功后额外广播 `MomentNotifyUnreadChangedEvent` 供红点实时刷新
  static Future<void> _handleMomentAction(
    String action,
    Map<String, dynamic> payload,
  ) async {
    final momentId = payload['moment_id']?.toString() ?? '';
    iPrint('[S2C] $action: momentId=$momentId');

    // 1) timeline 广播（朋友圈列表 / 详情页订阅）
    AppEventBus.fire(
      MomentTimelineChangedEvent(
        action: action,
        momentId: momentId,
        payload: payload,
      ),
    );

    // 2) 通知中心落库（仅 like / comment）
    if (action != 'moment_like' && action != 'moment_comment') {
      return;
    }
    final currentUid = UserRepoLocal.to.currentUid;
    if (currentUid.isEmpty) {
      // 未登录或未初始化，忽略（防御性：正常情况 S2C 不会在未登录态到达）
      return;
    }

    final parseResult = MomentNotifyModel.fromS2CPayload(
      action: action,
      payload: payload,
      currentUid: currentUid,
      nowMs: DateTime.now().millisecondsSinceEpoch,
    );

    switch (parseResult) {
      case MomentNotifyParseOk(:final model):
        try {
          final repo = MomentNotifyRepo();
          final rowId = await repo.insert(model);
          if (rowId > 0) {
            final unread = await repo.unreadCount(currentUid);
            AppEventBus.fire(
              MomentNotifyUnreadChangedEvent(
                unreadCount: unread,
                trigger: action == 'moment_like' ? 's2c_like' : 's2c_comment',
              ),
            );
          }
          // rowId == 0：被唯一索引拦截（重复 S2C），静默忽略
        } on Object catch (error, stack) {
          // Repo 异常不能阻断其他 S2C 处理（例如 moment_notify 表在老版本
          // 用户上尚未迁移到）
          iPrint('[S2C] moment_notify insert failed: $error\n$stack');
        }
        return;
      case MomentNotifyParseSkipSelf():
        // 自赞 / 自评防御分支，后端已过滤，忽略即可
        return;
      case MomentNotifyParseInvalid(:final reason):
        iPrint('[S2C] moment_notify invalid payload: $reason action=$action');
        return;
    }
  }
}

final class _SupersededWalGroupLeave implements Exception {
  const _SupersededWalGroupLeave();
}
