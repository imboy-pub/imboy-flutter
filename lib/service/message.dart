import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:imboy/service/e2ee/protected_frame_v3.dart';
import 'package:imboy/service/e2ee/crypto_store.dart';
import 'package:sqflite_sqlcipher/sqflite.dart'
    show DatabaseExecutor, Transaction;
import 'package:imboy/modules/messaging/domain/policy/burn_expiry_rules.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/i18n/strings.g.dart';

import 'package:imboy/config/error_code.dart';
import 'package:imboy/service/active_conversation_notifier.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/e2ee_service.dart';
import 'package:imboy/service/ack_manager.dart';
import 'package:imboy/service/server_ack_receipts.dart';
import 'package:imboy/service/c2g_rejection_hold.dart';
import 'package:imboy/service/c2g_send_gate.dart';
import 'package:imboy/service/web_writer_gate.dart';
import 'package:imboy/service/web_personal_history_sync.dart';
import 'package:imboy/service/app_logger.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/olm_session_service.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/message_conversation_utils.dart';
import 'package:imboy/service/message_preview_text.dart';
import 'package:imboy/service/group_notice_config.dart';
import 'package:imboy/service/message_type_normalizer.dart';
import 'package:imboy/modules/enterprise_app/public.dart'
    show hostedMessageNotificationPrefix;
import 'package:imboy/service/mention_service.dart';
import 'package:imboy/store/model/contact_model.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/store/repository/group_revoke_facts.dart';
import 'package:imboy/store/repository/group_journal_tenure.dart';
import 'package:imboy/store/repository/group_repo_sqlite.dart';
import 'package:imboy/service/browser_attachment_durability.dart'
    show durableBrowserAccountDatabase;
import 'package:imboy/store/repository/group_edit_versions.dart';
import 'package:imboy/store/repository/offline_message_payload.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/api/msg_api.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_cache.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/config/init.dart' show AppInitializer, navigateToSignIn;
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/event_subscription_manager.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/repository/channel_message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:imboy/page/conversation/conversation_provider.dart';
import 'package:imboy/page/group/group_detail/group_detail_service.dart';
import 'package:imboy/page/chat/chat/services/chat_burn_service.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';

import 'message_actions.dart';
import 'message_offline.dart' show MessageOfflineService;
import 'message_s2c.dart';
import 'message_webrtc.dart';
import 'notification.dart';
import 'notification_provider.dart';

part 'message_notifications.dart';
part 'message_e2ee.dart';
part 'message_persistence.dart';
part 'message_read_receipts.dart';
part 'message_server_ack.dart';

// Legacy compatibility surface. External callers should now import
// `package:imboy/modules/messaging/public.dart`; this file remains the
// implementation behind the messaging facade until internal migration ends.
/// Temporary compatibility wrapper for the messaging module shell.
/// New callers should prefer `package:imboy/modules/messaging/public.dart`.
///
/// MessageService
///
/// 负责消息处理的核心服务，包括可靠传递、状态同步、UI 通知。
/// Core service for message handling: reliable delivery, state sync, UI updates.
///
/// Compatibility note:
/// Prefer importing `package:imboy/modules/messaging/public.dart` in upper
/// layers. This service remains as the legacy implementation behind the
/// messaging module facade during the migration.
///
/// ## 架构说明
///
/// 此服务采用**模块化架构**，原有功能已拆分到以下文件：
/// - `message_actions.dart`: 消息操作，撤回、编辑等功能
/// - `message_webrtc.dart`: WebRTC 消息处理
/// - `message_s2c.dart`: 服务端到客户端消息
/// - `ack_manager.dart`: ACK 确认管理
///
/// ## 职责范围
///
/// ### 核心职责：
/// 1. **消息接收与分发**：处理来自 WebSocket 的消息（C2C、C2G、C2S、S2C）
/// 2. **消息状态管理**：更新消息状态（待发送、已发送、已送达、已读）
/// 3. **UI 通知**：通过 EventBus 通知 UI 层更新
/// 4. **消息去重**：防止重复消息显示
/// 5. **网络状态监控**：监听 WebSocket 连接状态，处理离线/在线切换
///
/// ### 委托的职责：
/// - **撤回/编辑**：委托给 `MessageActions`
/// - **WebRTC**：委托给 `MessageWebrtc`
/// - **ACK 发送**：委托给 `AckManager`
///
/// ## 相关服务
///
/// - `WebSocketService`: WebSocket 连接管理
/// - `MessageActions`: 消息操作（撤回、编辑）
/// - `AckManager`: ACK 确认管理
/// - `MessageOfflineService`: 离线消息处理
///
/// ## 使用方式
///
/// ```dart
/// // 获取服务实例（单例）
/// final messageService = MessageService();
///
/// // 或者使用静态访问器
/// MessageService.instance.processMessage(type, data);
/// ```
typedef _InboundRevokeKey = ({
  AccountLocalTaskOwner owner,
  int generation,
  String type,
  String originalId,
  String sender,
  String recipient,
});

class MessageService with EventSubscriptionManager {
  final Map<_InboundRevokeKey, Future<bool>> _inboundRevokes = {};
  @visibleForTesting
  Future<void> Function()? beforeAckUiPublishForTest;

  /// DB 就绪等待窗口：须大于 SqliteService 的初始化失败冷却（5s）+ 重试余量
  static const _dbReadyWaitTimeout = Duration(seconds: 8);

  /// 单例实例
  static MessageService? _instance;

  /// 获取单例实例
  static MessageService get instance {
    _instance ??= MessageService._internal();
    return _instance!;
  }

  /// 静态访问器
  static MessageService get to => instance;

  /// 私有构造函数
  MessageService._internal() {
    _init();
  }

  /// 委托给各个模块
  MessageActions get actions => MessageActions.instance;
  MessageWebrtc get webrtc => MessageWebrtc.instance;

  final MessageActions _messageActions = MessageActions.instance;

  // 共享 ProviderContainer — 必须在 run() 中通过 setProviderContainer 注入
  // 与 Widget 树的 UncontrolledProviderScope 共享同一个容器，确保状态同步
  // FIXME(C7): late 强制调用方在使用前注入，避免孤立容器竞态
  // ignore: prefer_late_for_private_fields_and_variables
  static late ProviderContainer _providerContainer;

  /// 注入应用级 ProviderContainer（在 run.dart 中调用）
  /// 确保 MessageService 与 UI 共享同一个 Riverpod 状态
  /// 同时级联注入依赖服务，避免各自创建孤立容器
  static void setProviderContainer(ProviderContainer container) {
    _providerContainer = container;
    MessageS2CService.setProviderContainer(container);
    MessageRepo.setProviderContainer(container);
  }

  // 获取会话逻辑的 Riverpod Provider
  ConversationNotifier get _conversationNotifier =>
      _providerContainer.read(conversationProvider.notifier);

  // 获取活跃会话管理的 Riverpod Provider
  ActiveConversationNotifier get _activeConversationNotifier =>
      _providerContainer.read(activeConversationProvider.notifier);

  // 获取通知服务的 Riverpod Provider
  NotificationService get _notificationService =>
      _providerContainer.read(notificationServiceProvider);

  // 缓存常用仓库实例
  final ConversationRepo _conversationRepo = ConversationRepo();
  final ContactRepo _contactRepo = ContactRepo();

  /// 根据消息类型获取对应的 MessageRepo
  MessageRepo getMessageRepo(String type) =>
      MessageRepo(tableName: MessageRepo.getTableName(type));

  // 网络状态监听（使用 Stream 替代 RxBool）
  bool _isOnline = true;
  final StreamController<bool> _onlineStatusController =
      StreamController<bool>.broadcast();

  /// 网络在线状态流
  Stream<bool> get onlineStatusStream => _onlineStatusController.stream;

  /// 当前在线状态
  bool get isOnline => _isOnline;

  // 消息发送进度跟踪
  final Map<String, double> sendingProgress = {};

  // Timer 用于定期清理过期的内容哈希缓存
  Timer? _cleanupTimer;

  /// 内部初始化方法
  void _init() {
    // 延迟初始化网络监控，避免在服务注册阶段访问其他服务
    unawaited(Future.microtask(initNetworkMonitoring));

    // 定期清理过期的内容哈希缓存
    _cleanupTimer = Timer.periodic(
      const Duration(seconds: 60),
      (_) => _cleanupExpiredContentHashes(),
    );

    // 订阅 WebSocket 消息接收事件
    subscribeTo(
      AppEventBus.on<WebSocketMessageReceivedEvent>().listen((event) {
        if (event.ownerUid != UserRepoLocal.to.currentUid ||
            !UserRepoLocal.to.isCurrentSession(event.sessionGeneration)) {
          return;
        }
        processMessage(
          event.type,
          event.data,
          ownerUid: event.ownerUid,
          sessionGeneration: event.sessionGeneration,
        );
      }),
    );

    // 订阅消息状态更新请求事件
    subscribeTo(
      AppEventBus.on<MessageStatusUpdateRequestedEvent>().listen((event) {
        _handleStatusUpdateRequest(event);
      }),
    );
  }

  /// 释放资源
  void dispose() {
    _cleanupTimer?.cancel();
    _onlineStatusController.close();
    cancelAllSubscriptions();
  }

  /// 初始化网络状态监控
  void initNetworkMonitoring() {
    subscribeTo(
      AppEventBus.on<WebSocketStatusChangedEvent>().listen((event) {
        final isConnected = event.status == 'connected';
        _isOnline = isConnected;
        _onlineStatusController.add(isConnected);
        if (isConnected) {
          unawaited(_pullOnReconnect());
          if (!kIsWeb) {
            scheduleNativePersonalHistoryUploads(
              authSessionReader.current,
              AccountLocalTaskOwner.capture(),
            );
          }
          AppEventBus.fire(
            RetryMessagesRequestedEvent(
              source: 'WebSocketConnected',
              reason: 'WebSocket 连接恢复',
            ),
          );
          unawaited(
            AppInitializer.triggerGroupMembershipSelfHeal(
              source: 'ws_connected',
            ),
          );
        }
      }),
    );
  }

  Future<void> _pullOnReconnect() async {
    final session = authSessionReader.current;
    final owner = AccountLocalTaskOwner.capture(uid: session.uid);
    bool isCurrent() => _ownsMessageSession(session, owner);
    if (!isCurrent()) return;
    final offline = MessageOfflineService.instance;
    final applied = await offline.requestPull(
      source: 'ws_connected',
      force: true,
    );
    if (!applied && isCurrent()) offline.scheduleS2cRecovery(isCurrent);
  }

  /// 处理消息状态更新请求事件
  Future<void> _handleStatusUpdateRequest(
    MessageStatusUpdateRequestedEvent event,
  ) async {
    final session = UserRepoLocal.to;
    bool isCurrent() =>
        event.ownerUid.isNotEmpty &&
        session.currentUid == event.ownerUid &&
        session.isCurrentSession(event.sessionGeneration) &&
        !session.isClearingSession;
    if (!isCurrent()) return;
    try {
      final repo = getMessageRepo(event.messageType);
      await updateStatus(repo, event.messageId, event.newStatus);
      if (!isCurrent()) return;

      if (event.notifyUI) {
        final updatedMsg = await repo.find(event.messageId);
        if (!isCurrent()) return;
        if (updatedMsg != null) {
          final typeMessage = await updatedMsg.toTypeMessage();
          if (!isCurrent()) return;
          AppEventBus.fireData([typeMessage], 'List<Message>');
        }
      }
    } on Object catch (e) {
      iPrint(
        '❌ [STATUS_UPDATE] 更新消息状态失败: '
        'messageId=${event.messageId}, status=${event.newStatus}, '
        'error=${e.runtimeType}',
      );
    }
  }

  /// 改变消息状态
  Future<MessageModel?> changeStatus(String tb, String msgId, int status) {
    final repo = MessageRepo(tableName: tb);
    return updateStatus(repo, msgId, status);
  }

  /// 更新消息状态并同步会话
  Future<MessageModel?> updateStatus(
    MessageRepo repo,
    String msgId,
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
    if (!isCurrent()) return null;
    final updated = await repo.update({'id': msgId, 'status': status});
    if (!isCurrent()) return null;
    if (updated != 1) return null;
    iPrint('> message_core: 更新消息状态 $msgId 为 $status');
    await _conversationNotifier.updateConversationByMsgId(msgId, {
      ConversationRepo.lastMsgStatus: status,
    });
    if (!isCurrent()) return null;
    final message = await repo.find(msgId);
    return isCurrent() ? message : null;
  }

  /// 获取消息发送进度
  double getSendingProgress(String messageId) {
    return sendingProgress[messageId] ?? 0.0;
  }

  /// 更新消息发送进度
  void updateSendingProgress(String messageId, double progress) {
    sendingProgress[messageId] = progress;
    AppEventBus.fireData({
      'progress_update': messageId,
      'progress': progress,
    }, 'ProgressUpdate');
  }

  /// 清理发送进度
  void clearSendingProgress(String messageId) {
    sendingProgress.remove(messageId);
  }

  /// 处理消息的主入口
  /// Main entry point for message processing
  @visibleForTesting
  static bool isJournalGroupActionNotification(Map<String, dynamic> data) {
    final eventId = data['journal_event_id'];
    if (eventId is! String || !_groupActionEventId.hasMatch(eventId)) {
      return false;
    }
    return const {
      'message_edit',
      'message_revoke',
      'message_read_sync',
    }.contains(data['action']);
  }

  static final _groupActionEventId = RegExp(r'^group-action:[0-9A-F]{64}$');

  Future<void> processMessage(
    String type,
    Map<String, dynamic> data, {
    String? ownerUid,
    int? sessionGeneration,
  }) async {
    final receivingSession = ownerUid == null && sessionGeneration == null
        ? null
        : authSessionReader.current;
    final receivingOwner = receivingSession == null
        ? null
        : AccountLocalTaskOwner.capture(uid: ownerUid ?? receivingSession.uid);
    bool ownsAck() =>
        receivingSession == null ||
        ((sessionGeneration == null ||
                sessionGeneration == receivingSession.generation) &&
            _ownsMessageSession(receivingSession, receivingOwner!));
    if (!ownsAck()) return;

    final msgId = data['id']?.toString() ?? 'unknown';
    final from = data['from']?.toString() ?? 'unknown';
    final to = data['to']?.toString() ?? 'unknown';
    iPrint('📥 [processMessage] type=$type, msgId=$msgId, from=$from, to=$to');

    // WebSocket API v2.0: 从顶层读取 action 字段（用于 S2C 消息）
    final action = data['action']?.toString();
    if (type == 'C2G' && isJournalGroupActionNotification(data)) {
      // The WS frame wakes the same durable path as a reconnect. The HTTP
      // drain applies the action before sending its exact event receipt.
      final session = receivingSession ?? authSessionReader.current;
      final owner =
          receivingOwner ?? AccountLocalTaskOwner.capture(uid: session.uid);
      bool isCurrent() => _ownsMessageSession(session, owner);
      if (!isCurrent()) return;
      final offline = MessageOfflineService.instance;
      final applied = await offline.requestPull(
        source: 'c2g_wal_action',
        force: true,
      );
      if (!applied && isCurrent()) offline.scheduleS2cRecovery(isCurrent);
      return;
    }

    // AI 流式增量：stream_delta 帧共享同一 id（供前端按 stream_id 聚合），
    // 必须在此最入口短路——绕过 _receiveMessage 内按 id 的去重（否则后续帧被判重丢弃）。
    // 走独立事件通道交聊天页流式渲染，ephemeral：不落库、不进会话/未读簿记。
    final msgType = data['msg_type']?.toString() ?? '';
    if (msgType == 'stream_delta') {
      AppEventBus.fireData(data, 'stream_delta');
      return;
    }
    // Phase 4 T4.2：agent_task 过渡态帧同样最入口短路（ephemeral：不落库、不进会话/未读簿记），
    // 走独立事件通道交聊天页渲染实时进度条。终态走 durable text 消息(payload.agent_task 卡片)。
    if (msgType == 'agent_task') {
      AppEventBus.fireData(data, 'agent_task');
      return;
    }

    // 【重构】所有 ACK 统一在 websocket.dart 中处理，此处不再发送
    if (type == 'WEBRTC_SERVER_ACK') {
      // webrtc 信令回执：机制A已在 websocket.dart 按 *_SERVER_ACK 清除；
      // webrtc 信令无重试队列/DB sent 语义（本地通话行状态由
      // changeLocalMsgState 管理），且 getMessageRepo 不认识该 type 会 throw。
      return;
    }
    if (type.startsWith('WEBRTC_')) {
      await webrtc.handleWebRTC(type, data);
    } else if (type.endsWith('_SERVER_ACK')) {
      if (data['type']?.toString() != type) return;
      await _receiveServerAck(
        data,
        ownerUid: ownerUid,
        sessionGeneration: sessionGeneration,
      );
    } else if (type == 'C2G_ERROR') {
      await _receiveC2gRejection(
        data,
        ownerUid: ownerUid,
        sessionGeneration: sessionGeneration,
      );
    } else if (type == 'S2C') {
      // S2C 消息优先走 switchS2C（包含所有 S2C action 处理）
      await MessageS2CService.switchS2C(data, kickSession: receivingSession);
    } else if (action != null && action.isNotEmpty) {
      // 内容 action 可能携带 E2EE 密文；必须先解密再交给 action 处理器。
      // 控制 action（已读/撤回/输入状态/ACK）保持原有明文元数据路径。
      _warnIfActionSwallowsContent(action, data);
      final committed = await _receiveActionMessage(action, type, data);
      if (committed && (type == 'C2C' || type == 'C2G') && ownsAck()) {
        AckManager.to.sendAck(type, msgId);
      }
    } else if (type == 'MSG_READ') {
      await _receiveReadReceipt(data);
    } else {
      switch (type) {
        case 'C2C':
        case 'C2G':
        case 'C2S':
          final committed = await _receiveMessage(data);
          if (committed && (type == 'C2C' || type == 'C2G') && ownsAck()) {
            AckManager.to.sendAck(type, msgId);
          }
          break;
        case 'ERROR':
          await _handleError(
            data,
            sessionGeneration ?? authSessionReader.current.generation,
          );
          break;
        default:
          iPrint('Unhandled message type: $type');
      }
    }
  }

  /// 离线拉取与实时 WS 共用同一条认证、解密和最终持久化语义。
  /// ACK 由各自 transport 在返回 true 后发送。
  Future<bool> persistInboundMessage(Map<String, dynamic> data) {
    final action = data['action']?.toString() ?? '';
    if (action.isNotEmpty) {
      // 离线补拉同样会走 action 分发，未知 action 一样会被 default 分支吞掉；
      // 诊断要在两条入站路径上一致，否则「实时丢」和「补拉丢」只有一半有日志。
      _warnIfActionSwallowsContent(action, data);
      return _receiveActionMessage(
        action,
        data['type']?.toString() ?? '',
        data,
      );
    }
    return _receiveMessage(data);
  }

  /// 诊断「内容消息被写成控制帧」
  ///
  /// 未知 action 本身是合法的向前兼容场景（新控制帧），按既定设计忽略并回
  /// ACK —— 见 `test/unit_test/service/e2ee/inbound_ack_ordering_test.dart`
  /// 里刻意构造的 `future-compatible-action`。所以这里**不改变投递行为**。
  ///
  /// 但这套机制有个致命组合：服务端把**一条内容消息**（带非空 msg_type）同时
  /// 写进 `action`，客户端就会走 action 分支把整条消息吞掉，且照常回 ACK ——
  /// 收发双方都不知道消息没了。历史上转发消息正是这样：`msg_type=forward` +
  /// `action=forward`，而 `forward` 恰好是未注册类型，所以判据不能要求「类型
  /// 可渲染」。这种组合一定是服务端缺陷，用 error 日志把它暴露出来，而不是
  /// 让它安静消失。
  void _warnIfActionSwallowsContent(String action, Map<String, dynamic> data) {
    if (MessageActions.handlesAction(action)) return;
    final msgType = data['msg_type']?.toString() ?? '';
    if (!MessageActions.isContentMsgType(msgType)) return;
    iPrint(
      '❌ [action/msg_type 冲突] action=$action 未被客户端实现，但 '
      'msg_type=$msgType 是可渲染内容类型 → 该消息会被 action 分发丢弃；'
      '服务端不应给内容消息写 action 字段。msgId=${data['id']}',
    );
  }

  Future<bool> _receiveActionMessage(
    String action,
    String type,
    Map<String, dynamic> data,
  ) async {
    if (action == C2SAction.messageRevokeAck) {
      final originalId = parseModelString(
        parseModelJsonMap(data['payload'])?['original_msg_id'],
      );
      final key = _inboundRevokeKey(data, originalId);
      if (key != null) {
        Future<bool> apply() {
          final session = authSessionReader.current;
          if (session.generation != key.generation ||
              !_ownsMessageSession(session, key.owner)) {
            return Future.value(false);
          }
          return _messageActions.handleActionMessage(action, data);
        }

        final previous = _inboundRevokes[key];
        final committing = previous == null
            ? apply()
            : previous.then((_) => apply());
        _inboundRevokes[key] = committing;
        try {
          return await committing;
        } finally {
          if (identical(_inboundRevokes[key], committing)) {
            _inboundRevokes.remove(key);
          }
        }
      }
    }
    if (!_isEncryptedEditAction(action, data)) {
      return _messageActions.handleActionMessage(action, data);
    }

    final msgId = parseModelString(data['id']);
    // W8-A1：实时接收 created_at 归一仅接受带显式 zone 的 ISO/RFC3339
    // （ApiTime.parseIsoZoned），无 zone 串不猜设备本地时区——替代裸
    // DateTime.parse（猜时区 + FormatException 中断整条 action 处理）。
    // 解析失败落 null，下游归 0 哨兵（无 created_at），不回填 now。
    var createdAt = data['created_at'];
    if (createdAt is String) {
      createdAt = ApiTime.parseIsoZoned(createdAt)?.millisecondsSinceEpoch;
    }
    final decrypted = await _handleE2EEMessage(
      data: data,
      msgId: msgId,
      chatType: type,
      createdAtMs: parseModelInt(createdAt, defaultValue: 0),
    );
    if (decrypted['_e2ee_failed'] == true) {
      final reason = decrypted['_e2ee_reason']?.toString();
      if (reason == 'inbound_identity_conflict' ||
          reason == 'duplicate_message') {
        return false;
      }
      if (reason == 'already_processed') {
        return true;
      }
      iPrint('🚫 [E2EE] 编辑 action 解密失败，拒绝执行: msgId=$msgId, reason=$reason');
      return false;
    }
    final actionData = Map<String, dynamic>.from(data)..['payload'] = decrypted;
    if (!await _messageActions.handleActionMessage(action, actionData)) {
      return false;
    }
    return _completeInboundIfStaged(data, msgId);
  }

  _InboundRevokeKey? _inboundRevokeKey(
    Map<String, dynamic> data,
    String originalId,
  ) {
    final type = parseModelString(data['type']);
    final sender = parseModelString(data['from']);
    final recipient = parseModelString(data['to']);
    final session = authSessionReader.current;
    if (session.uid.isEmpty ||
        session.transitioning ||
        (type != 'C2C' && type != 'C2G') ||
        originalId.isEmpty ||
        sender.isEmpty ||
        recipient.isEmpty) {
      return null;
    }
    return (
      owner: AccountLocalTaskOwner.capture(uid: session.uid),
      generation: session.generation,
      type: type,
      originalId: originalId,
      sender: sender,
      recipient: recipient,
    );
  }

  bool _isEncryptedEditAction(String action, Map<String, dynamic> data) {
    if (action != C2SAction.messageEdit && action != C2SAction.messageEditAck) {
      return false;
    }
    final e2ee = data['e2ee'];
    if (e2ee is Map) return e2ee.isNotEmpty;
    return e2ee is String && e2ee.isNotEmpty;
  }

  /// 处理 C2C/C2G 消息接收（WebSocket API v2.0）
  ///
  /// ## v2.0 API 规范
  /// - **顶层字段**：`msg_type`（消息类型）、`e2ee`（端到端加密元数据）
  /// - **payload**：
  ///   - 普通（非 E2EE）消息：JSON 对象，包含消息内容
  ///   - E2EE 消息：密文字符串（格式：`base64(nonce).base64(ciphertext)`）
  /// - **e2ee 元数据**：分离的加密参数（nonce、keys 等），不包含密文
  ///
  /// ## 处理流程
  /// 1. 检查是否是 S2C 消息，如果是则委托给 MessageS2CService
  /// 2. 从顶层读取 `msg_type`（不再从 payload 读取）
  /// 3. 检查是否有 `e2ee` 字段（判断是否为 E2EE 消息）
  /// 4. 如果是 E2EE 消息，调用 `_handleE2EEMessage` 解密
  /// 5. 根据 `msg_type` 分发到不同的处理方法
  ///
  /// ## 支持的消息类型
  /// - `text`：文本消息
  /// - `image`：图片消息
  /// - `voice`：语音消息
  /// - `video`：视频消息
  /// - `file`：文件消息
  /// - `quote`：引用消息
  /// - `location`：位置消息
  /// - `custom`：自定义消息
  /// - `e2ee`：端到端加密消息
  ///
  /// ## v2.0 消息格式示例
  /// ```json
  /// {
  ///   "id": "msg123",
  ///   "type": "C2C",
  ///   "msg_type": "text",
  ///   "from": "user1",
  ///   "to": "user2",
  ///   "created_at": 1234567890,
  ///   "payload": {
  ///     "text": "Hello"
  ///   }
  /// }
  /// ```
  ///
  /// ## v2.0 E2EE 消息格式示例
  /// ```json
  /// {
  ///   "id": "msg123",
  ///   "type": "C2C",
  ///   "msg_type": "text",
  ///   "from": "user1",
  ///   "to": "user2",
  ///   "created_at": 1234567890,
  ///   "e2ee": {
  ///     "e2ee": true,
  ///     "e2ee_ver": 1,
  ///     "e2ee_suite": "RSA-OAEP-256+AES-256-GCM",
  ///     "nonce": "base64_nonce",
  ///     "keys": [{"did": "deviceA", "kid": "key_v1", "wrap_alg": "RSA-OAEP-256", "ek": "base64_ek"}]
  ///   },
  ///   "payload": "base64_nonce.base64_ciphertext"
  /// }
  /// ```
  ({String organizationId, String conversationId})?
  _organizationDirectInboundKeys(Map<String, dynamic> data) {
    final kind = data['conversation_kind']?.toString() ?? '';
    if (kind != kOrganizationDirectKind) return null;
    final rawConv = data['conversation_id'];
    final conv = rawConv is int
        ? rawConv.toString()
        : (rawConv?.toString() ?? '');
    if (!RegExp(r'^[0-9]{1,19}$').hasMatch(conv)) return null;
    final orgId = const OrganizationDirectConversationCache()
        .readOrganizationForConversation(UserRepoLocal.to.currentUid, conv);
    if (orgId.isEmpty) return null;
    return (organizationId: orgId, conversationId: conv);
  }

  Future<bool> _persistOrganizationDirectInbound({
    required Map<String, dynamic> data,
    required Map<String, dynamic> payload,
    required Map<String, dynamic> e2ee,
    required String organizationId,
    required String conversationId,
  }) async {
    final session = authSessionReader.current;
    final owner = AccountLocalTaskOwner.capture(uid: session.uid);
    if (!_ownsMessageSession(session, owner)) return false;
    if (!await SqliteService.to.waitUntilReady(_dbReadyWaitTimeout)) {
      return false;
    }
    final sessionAfter = authSessionReader.current;
    if (!_ownsMessageSession(sessionAfter, owner)) return false;
    final uid = UserRepoLocal.to.currentUid;
    final msgId = parseModelString(data['id']);
    final from = parseModelString(data['from']);
    final model = MessageModel(
      msgId,
      autoId: 0,
      type: 'C2C',
      fromId: from,
      toId: parseModelString(data['to']),
      payload: payload,
      createdAt: parseModelInt(data['created_at']),
      isAuthor: from == uid ? 1 : 0,
      conversationUk3: organizationDirectUk3(organizationId, conversationId),
      status: IMBoyMessageStatus.delivered,
      msgType: parseModelNullableString(data['msg_type']),
      action: data['action']?.toString(),
      e2ee: e2ee.isEmpty ? null : Map<String, dynamic>.from(e2ee),
      senderDid: data['sender_did']?.toString(),
      convSeq: MessageModel.parseConvSeq(data['conv_seq']),
    );
    final repo = MessageRepo(tableName: MessageRepo.c2cTable);
    await repo.insert(model);
    AppEventBus.fireData(<String, dynamic>{
      'organization_id': organizationId,
      'conversation_id': conversationId,
      'msg_id': msgId,
    }, 'OrganizationDirectSaved');
    return true;
  }

  Future<bool> _receiveMessage(Map<String, dynamic> data) async {
    final notificationSession = authSessionReader.current;
    final notificationOwner = AccountLocalTaskOwner.capture();
    bool notificationOwned() =>
        _ownsMessageSession(notificationSession, notificationOwner);
    final startTime = DateTimeHelper.millisecond();
    final msgId = parseModelString(data['id']);
    // chatType 持会话类型 (C2C/C2G/C2S)，对齐 WebSocket API v2.0 顶层 `type` 字段
    final chatType = parseModelString(data['type']);
    if (msgId.isEmpty || chatType.isEmpty) {
      iPrint('❌ [消息格式] 缺少 id/type 字段: id=$msgId, type=$chatType');
      return false;
    }
    iPrint('⏱️ [1] _receiveMessage 开始: $startTime, msgId: $msgId');

    // M08A（C-04 §2 供给面 1）：在线投递信封 committed_seq 观测（C2C）。
    // 契约休眠 → 零操作；信封无该字段（旧服务端）→ 不推进 committed。
    if (chatType == 'C2C') {
      try {
        MessageOfflineService.instance.observeEnvelopeCommitted(data);
      } on Object catch (e) {
        iPrint(
          '[device_sync] envelope committed observe failed: '
          '${e.runtimeType}',
        );
      }
    }

    // Live callbacks can overlap while a preceding revoke awaits the server.
    // Hold only the original with the same account, conversation and sender.
    final revoke = _inboundRevokes[_inboundRevokeKey(data, msgId)];
    if (revoke != null) {
      await revoke;
      if (!notificationOwned()) return false;
    }

    final repo = getMessageRepo(chatType);
    final existing = await repo.find(msgId);

    if (!notificationOwned()) return false;
    final e2eeRaw = data['e2ee'];
    final e2eeParsed = _parseE2eeMetadata(e2eeRaw);
    // sealed 元数据非法仍需以 null 判别（sealedMetadataInvalid）；其余读点
    // 用空 map 等价替代，isV3 判定保持直读形态（结构守护锚串，见
    // production_inbound_frame_gate_test 的空 payload early-return 门）。
    final e2ee = e2eeParsed ?? const <String, dynamic>{};
    final isV3 = e2ee['meta_version'] == 3;
    final sealedMetadataInvalid =
        e2eeRaw != null && e2eeRaw.toString().isNotEmpty && e2eeParsed == null;
    final groupWalTenure =
        chatType == 'C2G' && GroupJournalTenureStore.hasMessageTenure(data);
    if (groupWalTenure && (e2ee.isNotEmpty || sealedMetadataInvalid)) {
      return false;
    }
    final hidden = await repo.localHideRequiresPfv3(msgId, frame: data);
    if (!notificationOwned()) return false;
    final legacyBurn =
        existing == null &&
        hidden == null &&
        await ChatBurnService.isMessageDeleted(
          msgId,
          AccountPreferences.capture(),
        );
    if (!notificationOwned()) return false;

    // A deletion record suppresses the row, but cannot authenticate a frame.
    if ((hidden != null || legacyBurn) && !isV3) {
      if (hidden == true || sealedMetadataInvalid) return false;
      if (legacyBurn && (chatType == 'C2C' || chatType == 'C2G')) {
        await repo.promoteLegacyBurn(
          msgId,
          requiresPfv3: false,
          isCurrent: notificationOwned,
        );
      }
      if (e2ee.isEmpty && !groupWalTenure) return notificationOwned();
    }
    if (sealedMetadataInvalid) {
      iPrint('❌ [E2EE] e2ee 元数据解析失败: msgId=$msgId');
    }

    // legacy/普通消息没有 PFv3 持久信封身份，只能沿用消息行幂等语义。
    // PFv3 必须继续验证 crypto_inbox_digest，禁止同 ID 篡改帧绕过认证后获 ACK。
    if (existing != null && e2ee['meta_version'] != 3) {
      if (existing.e2ee?['meta_version'] == 3) return false;
      if (!groupWalTenure) {
        return _refreshExistingQuoteDenial(repo, data, notificationSession);
      }
    }

    // v2.0: 处理 E2EE 消息（payload 为字符串）
    // 或普通消息（payload 为 Map<String, dynamic>）
    Map<String, dynamic>? payload;
    var protectedHistorySource = false;
    final payloadRaw = data['payload'];

    // 归一化 created_at 时间戳（需要在解密前准备）。
    // W8-A1：仅接受带显式 zone 的 ISO/RFC3339（ApiTime.parseIsoZoned），
    // 无 zone 串不猜设备本地时区；解析失败落 null，下游统一按"无
    // created_at"处理（0 哨兵，不回填 now 伪造发送时间），与离线写入侧
    // OfflineMessageWriter.parseCreatedAt 同一口径。
    var createdAt = data['created_at'];
    if (createdAt is String) {
      createdAt = ApiTime.parseIsoZoned(createdAt)?.millisecondsSinceEpoch;
      data['created_at'] = createdAt;
    }
    final createdAtMs = parseModelInt(data['created_at'], defaultValue: 0);

    // v2.0: E2EE 解密处理（复用前面解析的 e2ee 变量）
    // 检查是否有 e2ee 字段（表示消息已加密）
    if (e2ee.isNotEmpty) {
      // E2EE 加密消息：v1/v2 的 payload 是密文字符串；
      // v3（PFv3）的密文在 e2ee.devices[<did>].ciphertext 内，外层 payload
      // **恒为空串**，因此不能按 v1/v2 的形状把它当作格式错误丢弃——
      // 此前正是这个 early return 让每条 v3 消息被静默丢弃（连
      // _e2ee_failed 占位都不产生，UI 上消息凭空消失）。
      if (!isV3 && (payloadRaw is! String || payloadRaw.isEmpty)) {
        iPrint('❌ [E2EE] E2EE 消息的 payload 应该是密文字符串: msgId=$msgId');
        return false;
      }

      // v2.0 E2EE 格式：使用新的解密方法
      final decryptedPayload = await _handleE2EEMessage(
        data: data,
        msgId: msgId,
        chatType: chatType,
        createdAtMs: createdAtMs,
        onVerifiedV3: () => protectedHistorySource = true,
      );

      // 解密后的 payload
      payload = decryptedPayload;
    } else {
      // 普通（非 E2EE）消息：payload 应该是 Map<String, dynamic>
      if (payloadRaw is Map<String, dynamic>) {
        payload = parseModelJsonMap(payloadRaw);
      } else if (payloadRaw is String && payloadRaw.isNotEmpty) {
        try {
          final decoded = jsonDecode(
            chatType == 'C2G' && data['msg_type'] == MessageType.quote
                ? rewriteChannelIds(
                    payloadRaw,
                    ChannelResponseShape.groupQuotePayload,
                  )
                : payloadRaw,
          );
          if (decoded is Map<String, dynamic>) {
            payload = parseModelJsonMap(decoded);
          }
        } on Object catch (e) {
          iPrint(
            '❌ [Payload] 无法解析 payload 字符串: msgId=$msgId, '
            'error=${e.runtimeType}',
          );
        }
      }
    }

    if (payload == null) return false;
    if (isV3 && (hidden != null || legacyBurn)) {
      final alreadyProcessed =
          payload['_e2ee_failed'] == true &&
          payload['_e2ee_reason'] == 'already_processed';
      if ((!protectedHistorySource && !alreadyProcessed) ||
          !notificationOwned()) {
        return false;
      }
      if (legacyBurn) {
        await repo.promoteLegacyBurn(
          msgId,
          requiresPfv3: true,
          isCurrent: notificationOwned,
        );
      }
      return notificationOwned() &&
          (alreadyProcessed ||
              await _completeInboundIfStaged(
                data,
                msgId,
                isCurrent: notificationOwned,
              ));
    }
    if (payload['_e2ee_failed'] == true) {
      final reason = payload['_e2ee_reason']?.toString();
      if (reason == 'inbound_identity_conflict' ||
          reason == 'duplicate_message') {
        return false;
      }
      if (reason == 'already_processed') {
        return _refreshExistingQuoteDenial(
          repo,
          data,
          notificationSession,
          verifyProtectedIdentity: true,
        );
      }
      // 发生率度量（唯一持久化计数点）：占位行即将落库；幂等重投已在
      // 上方拦截、不落占位故不计数（口径见 E2EEDecryptFailureMetrics）
      E2EEDecryptFailureMetrics.count(reason);
      // 其余解密失败不再在此短路丢弃：继续走下方与离线同步
      // （persistInboundMessage → 本函数）完全相同的落库路径，落
      // _e2ee_failed 占位行——用户可见失败气泡，健康检查服务可按
      // payload LIKE '%_e2ee_failed%' 扫描；ACK 语义与离线路径一致：
      // 落库成功（_processMessageInBackground 返回 true）才 ACK，
      // 避免服务端无限重投 + 消息凭空消失。
      //
      // _e2ee_raw 若直接引用原始 data，会与下方 data['payload'] 赋值互指
      // 成环（json.encode 落库抛异常），替换为仅含自愈重试所需字段的浅拷贝：
      // legacy 路径只读 _e2ee_raw.payload / .e2ee；PFv3 路径改走
      // decryptInboundV3，其上下文绑定验证（_validateContextBinding）
      // 还要求 id/from/to/type/msg_type/sender_did 六键齐备，
      // 缺任何一键都会 context_mismatch_* 恒拒。
      final raw = payload['_e2ee_raw'];
      if (identical(raw, data)) {
        payload['_e2ee_raw'] = {
          'id': data['id'],
          'from': data['from'],
          'to': data['to'],
          'type': data['type'],
          'msg_type': data['msg_type'],
          'sender_did': data['sender_did'],
          'payload': data['payload'],
          'e2ee': data['e2ee'],
        };
      }
    }
    data['payload'] = payload;

    if (existing != null && !groupWalTenure) {
      if (payload['_e2ee_failed'] == true) return false;
      return _restoreExistingInbound(data, payload, repo, notificationSession);
    }

    final senderDid = data['sender_did'];
    if (senderDid != null && payload['sender_did'] == null) {
      payload['sender_did'] = senderDid;
    }
    final senderDtype = data['sender_dtype'];
    if (senderDtype != null && payload['sender_dtype'] == null) {
      payload['sender_dtype'] = senderDtype;
    }

    // 计算端到端延迟：从发送客户端到接收客户端的总延迟
    // Calculate end-to-end latency: from sender client to receiver client
    if (payload.containsKey('client_send_ts')) {
      final clientSendTs = parseModelInt(payload['client_send_ts']);
      if (clientSendTs > 0) {
        final e2eLatency = startTime - clientSendTs;
        iPrint('📊 [端到端延迟] $msgId: ${e2eLatency}ms (A发送 → B接收)');
      }
    }

    // 确保 payload 为 non-nullable（用于后续调用）
    final nonNullPayload =
        chatType == 'C2C' && data['msg_type'] == MessageType.quote
        ? OfflineMessagePayload.checkReplySource(
            payload,
            data,
            OfflineMessagePayload.replySourceWireKey,
          )
        : payload;
    // === 去重检查（廉价内存检查优先，昂贵的数据库查询放最后） ===

    // 1. 检查消息是否正在接收中（TTL 5 秒，内存 Map<String, dynamic>）
    final receivingMsgKey = '${chatType}_$msgId';
    final now = DateTimeHelper.millisecond();
    const ttlMs = 5000;
    _cleanExpiredReceivingMarks(now, ttlMs);

    if (_receivingMessages.containsKey(receivingMsgKey)) {
      final timestamp = _receivingMessages[receivingMsgKey]!;
      if (now - timestamp < ttlMs) {
        iPrint('消息正在处理中，跳过重复: $msgId');
        return false;
      }
      _receivingMessages.remove(receivingMsgKey);
    }
    _receivingMessages[receivingMsgKey] = now;

    // 2. 检查消息是否正在加载（page_view 场景，内存 Set）
    if (_loadingMessageIds.contains(msgId)) {
      iPrint('⚠️ 消息正在加载中（page_view），跳过重复显示: $msgId');
      _receivingMessages.remove(receivingMsgKey);
      return false;
    }

    // 3. 基于内容的去重检查（LRU 缓存，内存 Map<String, dynamic>）
    final contentHash = _generateContentHash(data);
    iPrint('🔑 [去重检查] contentHash=$contentHash, msgId=$msgId');

    if (_recentMessageContents.containsKey(contentHash)) {
      iPrint('⚠️ [内容重复] 移除无最终消息行的过期缓存: $msgId');
      _recentMessageContents.remove(contentHash);
    }

    iPrint('⏱️ [3] 去重检查完成: +${DateTimeHelper.millisecond() - startTime}ms');

    try {
      if (chatType == 'C2C' &&
          (data.containsKey('conversation_kind') ||
              data.containsKey('conversation_id'))) {
        final orgKeys = _organizationDirectInboundKeys(data);
        if (orgKeys == null) {
          iPrint(
            '🚫 [org-direct] invalid organization selection: msgId=$msgId',
          );
          return false;
        }
        final committed = await _persistOrganizationDirectInbound(
          data: data,
          payload: nonNullPayload,
          e2ee: e2ee,
          organizationId: orgKeys.organizationId,
          conversationId: orgKeys.conversationId,
        );
        if (!committed || !notificationOwned()) return false;
        final completed = await _completeInboundIfStaged(
          data,
          msgId,
          isCurrent: notificationOwned,
        );
        if (!completed || !notificationOwned()) return false;
        _addToContentHashCache(contentHash, msgId);
        return true;
      }
      // 先构造基本消息对象用于UI显示（使用默认peer信息）
      // First create basic message for UI display with default peer info
      final peerId = resolveConversationPeerId(
        chatType: chatType,
        data: data,
        currentUid: UserRepoLocal.to.currentUid,
      );
      // C2G 推送 from 为 JSON number、C2C 为 JSON string（服务端编码不一致），
      // 裸 == 恒 false 会把自己发的群消息误判为他人消息，需先归一化。
      final isFromCurrentUser =
          parseModelString(data['from']) == UserRepoLocal.to.currentUid;

      // v2.0: 从顶层读取 msg_type（不再兼容 v1.0）
      final messageType = data['msg_type']?.toString() ?? '';
      if (messageType.isEmpty) {
        iPrint('❌ [消息格式] 缺少 msg_type 字段: msgId=$msgId');
        return false;
      }

      // v2.0: 使用 switch 处理不同的 msg_type，构造会话副标题
      String subtitle = _getMessageSubtitle(messageType, nonNullPayload);

      // 创建临时会话对象用于立即显示
      // Create temporary conversation for immediate UI display
      final tempConv = ConversationModel(
        peerId: peerId,
        avatar: '', // 稍后异步更新
        title: chatType == 'C2G' ? t.chat.groupChat : t.main.user, // 稍后异步更新
        subtitle: subtitle,
        type: chatType,
        msgType: messageType,
        lastMsgId: msgId,
        // W8-A1：created_at 缺失/不可解析落 0（未知时间），不回填 now；
        // 会话列表对 lastTime<=0 隐藏时间列（conversation_item 既有守卫）。
        lastTime: parseModelInt(data['created_at'], defaultValue: 0),
        unreadNum: 0,
        id: 0,
      );

      // 创建临时消息对象用于立即显示
      // Create temporary message for immediate UI display
      final tempMsg = MessageModel(
        parseModelString(data['id']),
        autoId: 0,
        type: chatType,
        fromId: parseModelString(data['from']),
        toId: parseModelString(data['to']),
        payload: nonNullPayload,
        // W8-A1：与落库口径一致，缺失归 0（无 created_at 哨兵），不回填 now。
        createdAt: parseModelInt(data['created_at'], defaultValue: 0),
        isAuthor: isFromCurrentUser ? 1 : 0,
        topicId: parseModelInt(data['topic_id']),
        conversationUk3: tempConv.uk3,
        status: IMBoyMessageStatus.delivered,
        msgType: parseModelNullableString(data['msg_type']), // ✅ 修复：传递 msg_type
        e2ee: e2ee,
        senderDid: data['sender_did']?.toString(),
      );
      iPrint('⏱️ [4] 消息对象构造完成: +${DateTimeHelper.millisecond() - startTime}ms');

      // 【修复】不在前台触发 eventBus，避免重复投递
      // 改为只在后台处理完成后触发一次 UI 更新
      // eventBus.fire(tempConv);
      // iPrint('⏱️ [5] eventBus.fire(conv) 完成: +${DateTimeHelper.millisecond() - startTime}ms');

      // 不等待 toTypeMessage，直接用原始消息更新 UI
      // Don't wait for toTypeMessage, update UI with raw message immediately
      // 【修复】不在前台触发 eventBus，避免重复投递
      // eventBus.fire(tempMsg);
      // iPrint('⏱️ [6] eventBus.fire(msg) 完成: +${DateTimeHelper.millisecond() - startTime}ms');

      // 后台异步处理数据存储和完整消息转换（不阻塞UI）
      // Process data storage and full message conversion asynchronously in background (non-blocking)
      final committed = await _processMessageInBackground(
        this,
        data,
        nonNullPayload,
        tempConv,
        tempMsg,
        repo,
        notificationSession: notificationSession,
        notificationOwner: notificationOwner,
        protectedHistorySource: protectedHistorySource,
      );
      if (!committed || !notificationOwned()) return false;
      final completed = await _completeInboundIfStaged(
        data,
        msgId,
        isCurrent: notificationOwned,
      );
      if (!completed || !notificationOwned()) return false;
      _addToContentHashCache(contentHash, msgId);
      return true;
    } finally {
      _receivingMessages.remove(receivingMsgKey);
    }
  }

  Future<bool> _restoreExistingInbound(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
    MessageRepo repo,
    AuthSessionScope session,
  ) async {
    void requireCurrent() {
      if (!authSessionReader.isCurrent(session)) {
        throw StateError('inbound recovery session changed');
      }
    }

    final owner = AccountLocalTaskOwner.capture(uid: session.uid);
    try {
      requireCurrent();
      if (payload['_e2ee_v3_verified'] != true) return false;
      final db = await SqliteService.to.db;
      requireCurrent();
      if (db == null) return false;
      var historyQueued = false;
      final visible = await db.transaction((txn) async {
        final materialized = await _materializeExistingInbound(
          data,
          payload,
          repo,
          txn,
          owner,
          requireCurrent,
        );
        if (materialized) {
          historyQueued = await _queueRecoveredNativeHistory(
            data,
            repo,
            txn,
            session,
            owner,
          );
        }
        return materialized;
      });
      requireCurrent();
      if (historyQueued) {
        await confirmAcceptedPersonalHistoryC2cText(session, owner);
        requireCurrent();
      }
      // Bind completion to the same account database as the message write.
      await CryptoStore(db).completeInbound(data['id'].toString());
      requireCurrent();
      if (visible) {
        if (data['msg_type'] == MessageType.quote) {
          SqliteService.to.clearQueryCache(repo.tableName);
        }
        final updated = await repo.find(data['id'].toString());
        requireCurrent();
        if (updated == null) return false;
        final message = await updated.toTypeMessage();
        if (await _groupRevokeFact(updated, owner)) {
          requireCurrent();
          return true;
        }
        requireCurrent();
        AppEventBus.fireData([message], 'messages');
      }
      return true;
    } on Object catch (e) {
      iPrint('[E2EE_INBOX] recovery failed: ${e.runtimeType}');
      return false;
    }
  }

  /// A recovered ciphertext becomes eligible only in the transaction that
  /// commits the authenticated body to its existing ordinary message row.
  Future<bool> _queueRecoveredNativeHistory(
    Map<String, dynamic> data,
    MessageRepo repo,
    Transaction transaction,
    AuthSessionScope session,
    AccountLocalTaskOwner owner,
  ) async {
    if (kIsWeb || repo.tableName != MessageRepo.c2cTable) return false;
    final sequence = MessageModel.parseConvSeq(data['conv_seq']);
    if (sequence == null) return false;
    final message = await repo.find(
      data['id'].toString(),
      txn: transaction,
      includeConversationSequence: true,
    );
    if (message == null || message.convSeq != sequence) return false;
    return recordAcceptedPersonalHistoryC2cText(
      transaction: transaction,
      session: session,
      owner: owner,
      message: message,
      sequence: sequence,
    );
  }

  Future<bool> _materializeExistingInbound(
    Map<String, dynamic> data,
    Map<String, dynamic> payload,
    MessageRepo repo,
    Transaction txn,
    AccountLocalTaskOwner owner,
    void Function() requireCurrent,
  ) async {
    requireCurrent();
    final current = await repo.find(data['id'].toString(), txn: txn);
    requireCurrent();
    if (current == null || !_matchesInboundRecovery(current, data)) {
      throw StateError('inbound recovery target changed');
    }
    if (await _groupRevokeFact(current, owner, executor: txn)) {
      requireCurrent();
      return false;
    }
    final denied = await _persistDeniedQuote(repo, txn, current, data);
    payload = await _groupQuoteWithRevokedSourceRemoved(
      current,
      owner,
      payload,
      executor: txn,
    );
    requireCurrent();
    final authority = current.e2ee;
    if (denied ||
        (authority?.containsKey(OfflineMessagePayload.localReplySourceKey) ==
                true &&
            authority?[OfflineMessagePayload.localReplySourceKey] == null)) {
      payload = OfflineMessagePayload.withoutQuoteSnapshot(payload);
    }
    final old = current.payloadMap;
    final restored = {
      ...payload,
      if (old.containsKey('burn_read_at')) 'burn_read_at': old['burn_read_at'],
    };
    if (_isProtectedRecovery(current, restored)) return denied;
    final emptySealed =
        current.e2ee?['meta_version'] == 3 &&
        (current.payload == null ||
            current.payload == '' ||
            (current.payload is Map && old.isEmpty));
    if (old['_e2ee_failed'] == true || emptySealed) {
      final rows = await repo.update({
        'id': current.id,
        'payload': restored,
      }, txn: txn);
      requireCurrent();
      if (rows != 1) throw StateError('inbound recovery update failed');
    }
    // A previous completion may have failed after the payload committed.
    return true;
  }

  Future<bool> _refreshExistingQuoteDenial(
    MessageRepo repo,
    Map<String, dynamic> data,
    AuthSessionScope session, {
    bool verifyProtectedIdentity = false,
  }) async {
    if (repo.tableName != MessageRepo.c2cTable ||
        data['msg_type'] != MessageType.quote ||
        !data.containsKey(OfflineMessagePayload.replySourceWireKey) ||
        data[OfflineMessagePayload.replySourceWireKey] != null) {
      return true;
    }
    if (!authSessionReader.isCurrent(session)) return false;
    final db = await SqliteService.to.db;
    if (db == null || !authSessionReader.isCurrent(session)) return false;
    final id = data['id'].toString();
    final changed = await db.transaction((txn) async {
      final current = await repo.find(id, txn: txn);
      if (!authSessionReader.isCurrent(session)) {
        throw StateError('quote update session changed');
      }
      if (current == null ||
          (verifyProtectedIdentity &&
              !_matchesInboundRecovery(current, data))) {
        return false;
      }
      return _persistDeniedQuote(repo, txn, current, data);
    });
    if (!authSessionReader.isCurrent(session)) return false;
    if (changed) {
      SqliteService.to.clearQueryCache(repo.tableName);
      final updated = await repo.find(id);
      final message = await updated?.toTypeMessage();
      if (!authSessionReader.isCurrent(session)) return false;
      if (message != null) AppEventBus.fireData([message], 'messages');
    }
    return true;
  }

  Future<bool> _persistDeniedQuote(
    MessageRepo repo,
    Transaction txn,
    MessageModel current,
    Map<String, dynamic> envelope,
  ) async {
    if (repo.tableName != MessageRepo.c2cTable) return false;
    final update = OfflineMessagePayload.deniedReplyUpdate(
      current.toJson(),
      envelope,
    );
    if (update.isEmpty) return false;
    final rows = await txn.update(
      MessageRepo.c2cTable,
      update,
      where: 'id = ?',
      whereArgs: [current.id],
    );
    if (rows != 1) throw StateError('quote visibility update failed');
    return true;
  }

  bool _isProtectedRecovery(
    MessageModel current,
    Map<String, dynamic> restored,
  ) {
    final old = current.payloadMap;
    final now = DateTimeHelper.millisecond();
    final fallback = current.isAuthor == 1 ? current.createdAt : 0;
    return IMBoyMessageStatus.isRevokedStatus(current.status) ||
        old['is_edited'] == true ||
        old['edited_at'] != null ||
        old['burn_deleted'] == true ||
        isBurnExpiredAt(old, now, fallbackStartMs: fallback) ||
        isBurnExpiredAt(restored, now, fallbackStartMs: fallback);
  }

  bool _matchesInboundRecovery(
    MessageModel current,
    Map<String, dynamic> data,
  ) =>
      current.fromId == parseModelString(data['from']) &&
      current.toId == parseModelString(data['to']) &&
      current.type == data['type'] &&
      current.msgType == data['msg_type'] &&
      current.senderDid == data['sender_did'] &&
      current.createdAt == parseModelInt(data['created_at']) &&
      listEquals(
        CanonicalCbor.encode(
          current.e2ee == null
              ? null
              : (Map<String, dynamic>.of(current.e2ee!)
                  ..remove(OfflineMessagePayload.localReplySourceKey)),
        ),
        CanonicalCbor.encode(_parseE2eeMetadata(data['e2ee'])),
      );

  Future<bool> _completeInboundIfStaged(
    Map<String, dynamic> data,
    String messageId, {
    bool Function()? isCurrent,
  }) async {
    if (isCurrent?.call() == false) return false;
    final e2ee = _parseE2eeMetadata(data['e2ee']);
    if (e2ee?['meta_version'] != 3) return true;
    try {
      final store = await OlmSessionService.to.cryptoStore;
      if (store == null || isCurrent?.call() == false) return false;
      await store.completeInbound(messageId);
      return isCurrent?.call() ?? true;
    } on Object catch (e) {
      iPrint('[E2EE_INBOX] completion failed: $e');
      return false;
    }
  }

  Map<String, dynamic>? _parseE2eeMetadata(Object? raw) {
    if (raw is Map) {
      return Map<String, dynamic>.from(raw)
        ..remove(OfflineMessagePayload.localReplySourceKey);
    }
    if (raw is! String || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map
          ? (Map<String, dynamic>.from(decoded)
              ..remove(OfflineMessagePayload.localReplySourceKey))
          : null;
    } on Object {
      return null;
    }
  }

  /// 正在接收的消息集合（用于快速去重，不阻塞UI）
  /// Set of messages being received (for fast deduplication, non-blocking)
  /// 优化：使用 `Map<String, dynamic>` 存储时间戳，支持 TTL 自动过期
  final Map<String, int> _receivingMessages =
      <String, int>{}; // msgKey -> timestamp

  /// 清理过期的接收标记
  /// Clean up expired receiving marks
  void _cleanExpiredReceivingMarks(int now, int ttlMs) {
    if (_receivingMessages.isEmpty) return;

    final expiredKeys = <String>[];
    for (final entry in _receivingMessages.entries) {
      if (now - entry.value > ttlMs) {
        expiredKeys.add(entry.key);
      }
    }

    for (final key in expiredKeys) {
      _receivingMessages.remove(key);
    }

    if (expiredKeys.isNotEmpty) {
      iPrint('🧹 [DEDUP] 清理 ${expiredKeys.length} 个过期接收标记');
    }
  }

  /// 手动清理接收标记（供特殊情况使用）
  void clearReceivingMark(String receivingMsgKey) {
    _receivingMessages.remove(receivingMsgKey);
    iPrint('🧹 [DEDUP] 手动清理接收标记');
  }

  /// 清理所有接收标记（用于测试或调试）
  void clearAllReceivingMarks() {
    final count = _receivingMessages.length;
    _receivingMessages.clear();
    iPrint('🧹 [DEDUP] 清理所有接收标记: $count 个');
  }

  /// 正在加载的消息ID集合（用于防止 page_view 加载时重复显示）
  /// Set of message IDs being loaded (to prevent duplicate display during page_view loading)
  final Set<String> _loadingMessageIds = <String>{};

  /// 添加正在加载的消息ID
  /// Add message ID to loading set
  void addLoadingMessageId(String msgId) {
    _loadingMessageIds.add(msgId);
  }

  /// 移除正在加载的消息ID
  /// Remove message ID from loading set
  void removeLoadingMessageId(String msgId) {
    _loadingMessageIds.remove(msgId);
  }

  /// 检查消息是否正在加载
  /// Check if message is being loaded
  bool isLoadingMessage(String msgId) {
    return _loadingMessageIds.contains(msgId);
  }

  /// 最近接收的消息内容哈希（用于检测内容重复但 msg_id 不同的消息）
  /// `Map<String, dynamic>`: contentHash -> (msgId, timestamp)
  final Map<String, _ContentHashEntry> _recentMessageContents =
      <String, _ContentHashEntry>{};

  /// 内容哈希缓存 TTL（10 分钟）
  static const _contentHashTtlMs = 10 * 60 * 1000;

  /// 生成消息内容的哈希值（用于去重）
  /// Generate content hash for deduplication
  ///
  /// 优先使用 msgId 作为唯一标识（最可靠的去重方式）
  /// 只有在没有 msgId 的情况下，才回退到基于内容字段的哈希
  String _generateContentHash(Map<String, dynamic> data) {
    // 优先使用 msgId 进行去重（最可靠）
    final msgId = data['id']?.toString() ?? '';

    if (msgId.isNotEmpty) {
      // 【调试】输出使用 msgId 的情况
      // iPrint('🔑 [生成哈希] 使用msgId: $msgId');
      return msgId;
    }

    // 如果没有 msgId，使用组合字段生成哈希（回退方案）
    final from = data['from']?.toString() ?? '';
    final to = data['to']?.toString() ?? '';
    final type = data['type']?.toString() ?? '';
    final createdAt = data['created_at']?.toString() ?? '';

    // v2.0: 只从顶层读取 msg_type
    final msgType = data['msg_type']?.toString() ?? '';
    final payload = parseModelJsonMap(data['payload']);
    final clientSendTs = payload?['client_send_ts']?.toString() ?? '';

    // 使用关键字段生成哈希（不包含加密的文本内容）
    final hash = '$from:$to:$type:$msgType:$createdAt:$clientSendTs';

    // 【调试】输出使用组合字段的情况（应该很少发生）
    // iPrint('🔑 [生成哈希] 使用组合字段: $hash (msgId为空)');

    return hash;
  }

  /// 添加到缓存
  void _addToContentHashCache(String hash, String msgId) {
    _recentMessageContents[hash] = _ContentHashEntry(
      msgId: msgId,
      timestamp: DateTimeHelper.millisecond(),
    );
  }

  /// 清理过期的内容哈希缓存（TTL 10 分钟）
  void _cleanupExpiredContentHashes() {
    final now = DateTimeHelper.millisecond();
    _recentMessageContents.removeWhere(
      (_, entry) => now - entry.timestamp > _contentHashTtlMs,
    );
  }

  /// 群组信息内存缓存（用于快速显示，减少网络请求）
  /// Group info memory cache (for fast display, reduce network requests)
  final Map<String, GroupModel> _groupCache = {};

  /// 缓存过期时间（5分钟）
  /// Cache expiration time (5 minutes)
  static const _groupCacheExpiration = 5 * 60 * 1000;

  /// 缓存时间戳
  /// Cache timestamps
  final Map<String, int> _groupCacheTime = {};

  /// 处理已读回执
  Future<void> _receiveReadReceipt(Map<String, dynamic> data) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    bool isCurrent() =>
        uid.isNotEmpty &&
        session.currentUid == uid &&
        session.isCurrentSession(generation) &&
        !session.isClearingSession;
    if (!isCurrent()) return;
    final msgId = data['id']?.toString() ?? '';
    if (msgId.isEmpty) return;

    iPrint('📥 [READ_RECEIPT] 收到已读回执: msgId=$msgId');

    // 更新消息状态为已读
    // 使用 updateStatusInAnyTable：按序查找 C2C→C2G→C2S，找到即更新并停止，避免双写
    final found = await MessageRepo.updateStatusInAnyTable(
      msgId,
      IMBoyMessageStatus.seen,
    );

    if (!isCurrent()) return;
    if (!found) {
      iPrint('⚠️ [READ_RECEIPT] 未找到消息: msgId=$msgId');
    }

    // 通知 UI 更新
    AppEventBus.fire(
      MessageStatusUpdateRequestedEvent(
        messageId: msgId,
        messageType: 'C2C', // UI 会根据 ID 匹配
        newStatus: IMBoyMessageStatus.seen,
        ownerUid: uid,
        sessionGeneration: generation,
        notifyUI: true,
      ),
    );
  }

  // 已读回执统一走 JSON action=message_read（chat_network_service 的
  // buildReadReceiptItem，批量 payload.msg_ids）。曾有的 0x26 二进制版
  // sendReadReceipt 因 int.tryParse(Xid) 恒失败从未发出且零调用者，已删除。

  /// 处理消息处理失败的情况
  /// Handle message processing failure
  void _handleMessageProcessingFailure(
    String msgId,
    String chatType,
    ConversationModel tempConv,
    Object error,
  ) {
    try {
      iPrint('🔧 开始清理失败的消息: $msgId');

      // 构造删除消息的事件通知 UI
      // Construct delete message event to notify UI
      final deleteEvent = {
        'action': 'delete_message',
        'msg_id': msgId,
        'conversation_uk3': tempConv.uk3,
        'error_type': error.runtimeType.toString(),
      };

      // 触发 UI 删除该消息
      // Trigger UI to delete this message
      AppEventBus.fireData(deleteEvent);

      // 如果这是最后一条消息，需要回退会话信息
      // If this was the last message, need to rollback conversation
      // 这里发送一个特殊事件让会话列表更新
      AppEventBus.fireData({
        'action': 'rollback_conversation',
        'peer_id': tempConv.peerId,
        'type': chatType,
        'last_msg_id': tempConv.lastMsgId,
      });

      iPrint('✅ 失败消息清理完成: $msgId');
    } on Object catch (e) {
      iPrint('❌ 清理失败消息时出错: ${e.runtimeType}');
    }
  }

  /// 公共方法：手动从 UI 移除指定消息（供 UI 层调用）
  /// Public method: manually remove message from UI (for UI layer to call)
  void removeMessageFromUI(String msgId, String conversationUk3) {
    AppEventBus.fireData({
      'action': 'delete_message',
      'msg_id': msgId,
      'conversation_uk3': conversationUk3,
    });
  }

  /// 并行获取 peer 信息（带缓存优化）
  /// Fetch peer info in parallel with cache optimization
  Future<Map<String, String>> _fetchPeerInfo(
    String chatType,
    Map<String, dynamic> data,
  ) async {
    String peerId, avatar, title;

    if (chatType == 'C2G') {
      peerId = parseModelString(data['to']);

      // 检查内存缓存
      // Check memory cache first
      final nowMs = DateTimeHelper.millisecond();
      final cachedTime = _groupCacheTime[peerId] ?? 0;
      GroupModel? g;

      if (_groupCache.containsKey(peerId) &&
          (nowMs - cachedTime < _groupCacheExpiration)) {
        // 使用缓存的群组信息
        // Use cached group info
        g = _groupCache[peerId];
        iPrint('✅ 使用群组缓存: $peerId');
      } else {
        // 缓存过期或不存在，从数据库/网络获取
        // Cache expired or not exists, fetch from DB/network
        g = GroupJournalTenureStore.hasMessageTenure(data)
            ? await GroupRepo().findById(peerId)
            : await GroupDetailService().detail(gid: peerId);

        // 更新缓存
        // Update cache
        if (g != null) {
          _groupCache[peerId] = g;
          _groupCacheTime[peerId] = nowMs;

          // 限制缓存大小，防止内存泄漏（最多缓存100个群组）
          // Limit cache size to prevent memory leak (max 100 groups)
          // 驱逐最旧的缓存项（基于时间戳排序）
          if (_groupCache.length > 100) {
            final oldestKey = _groupCacheTime.entries
                .reduce((a, b) => a.value < b.value ? a : b)
                .key;
            _groupCache.remove(oldestKey);
            _groupCacheTime.remove(oldestKey);
          }
        }
      }

      avatar = g?.avatar ?? '';
      title = g?.title ?? '群聊';
    } else {
      peerId = resolveConversationPeerId(
        chatType: chatType,
        data: data,
        currentUid: UserRepoLocal.to.currentUid,
      );
      final ct = await _contactRepo.findByUid(peerId);
      avatar = ct?.avatar ?? '';
      title = ct?.title ?? '用户';
    }

    return {'peerId': peerId, 'avatar': avatar, 'title': title};
  }

  /// 清空群组缓存（用于群组信息更新后刷新）
  /// Clear group cache (for refresh after group info update)
  void clearGroupCache({String? groupId}) {
    if (groupId != null) {
      _groupCache.remove(groupId);
      _groupCacheTime.remove(groupId);
      iPrint('🗑️ 清空群组缓存: $groupId');
    } else {
      _groupCache.clear();
      _groupCacheTime.clear();
      iPrint('🗑️ 清空所有群组缓存');
    }
  }

  /// 检查用户当前是否正在浏览指定会话
  ///
  /// 通过 ActiveConversationNotifier Riverpod Provider 跟踪当前活动会话
  Future<bool> _isUserCurrentlyInChat(ConversationModel conv) async {
    try {
      // 使用 Riverpod Provider 访问活跃会话状态
      return _activeConversationNotifier.isConversationActive(conv.uk3);
    } on Object catch (e) {
      iPrint('❌ [ACTIVE_CONVERSATION] 检查失败: $e');
      return false; // 失败时返回 false，保守增加未读数
    }
  }

  /// Q09/G1：群免打扰 KV 读取安全壳（消息热路径专用）。
  ///
  /// [StorageService.getBool] 在服务未初始化时**抛异常**——若在
  /// [_processMessageInBackground] 内裸调，异常会冒泡到外层 on Object
  /// 兜底，导致整条消息按「处理失败」回滚 UI（消息消失）。因此这里
  /// 吞掉一切读取异常并按「未设置免打扰」（false）降级：宁可多弹一条
  /// 通知，不可让消息落库流程失败。
  bool _readGroupNoticeDisabledSafe(String gid) {
    try {
      return readNoticeDisabled(
        gid,
        accountUid: UserRepoLocal.to.currentUid,
        readBool: (key) => StorageService.to.getBool(key),
      );
    } on Object {
      return false;
    }
  }

  /// Handle error codes from server
  /// 处理服务端错误通知
  Future<void> _handleError(Map<String, dynamic> data, int generation) async {
    final code = int.tryParse(data['code']?.toString() ?? '') ?? 0;
    // * Msg2.code = 1 无需弹窗错误，可以记录日志后直接忽略错误 Msg2.payload 可能为空，不需要处理
    // * Msg2.code = 2 带title弹窗，Msg2.payload 不能为空 必须包含 title content 字段
    // * Msg2.code = 3 无title弹窗，Msg2.payload 不能为空 必须包含 content 字段
    if (!ErrorCode.shouldReLogin(code)) return;
    final repo = UserRepoLocal.to;
    if (code == ErrorCode.LOGIN_ELSEWHERE) {
      await repo.quitLogin(expectedGeneration: generation);
    } else {
      await repo.requireReauthentication(expectedGeneration: generation);
    }
    if (repo.isLoggedOutAfter(generation)) {
      navigateToSignIn(source: 'message_service_relogin');
    }
  }

  /// 消息副标题（聊天页内会话摘要等场景）
  ///
  /// 文案收口到 [messagePreviewText]：与个人/工作台会话列表同一条类型链，
  /// 新增消息类型只补 helper 一处，通知与各列表自动生效
  ///（原 _messageTypeLabel 是又一份独立白名单，协作卡/名片等类型漏译）。
  String _getMessageSubtitle(String messageType, Map<String, dynamic> payload) {
    return messagePreviewText(messageType, payload);
  }

  // 便捷转发方法

  /// Add a local WebRTC message record (UI only)
  /// 本地添加一条 WebRTC 消息记录，仅更新 UI
  Future<void> addLocalMsg({
    required String media,
    required bool caller,
    required String msgId,
    required ContactModel peer,
  }) => webrtc.addLocalMsg(
    media: media,
    caller: caller,
    msgId: msgId,
    peer: peer,
  );

  /// Update local WebRTC message state (UI only)
  /// 更新本地 WebRTC 消息状态，仅更新 UI
  Future<void> changeLocalMsgState(
    String msgId,
    int state, {
    int startAt = -1,
    int endAt = -1,
  }) =>
      webrtc.changeLocalMsgState(msgId, state, startAt: startAt, endAt: endAt);

  /// 发送撤回消息请求
  /// Send revoke message request.
  Future<bool> sendRevokeMessage(String messageId, String messageType) =>
      actions.sendRevokeMessage(messageId, messageType);

  /// 发送编辑消息请求
  /// Send edit message request.
  Future<bool> sendEditMessage(
    String messageId,
    String messageType,
    String newContent,
  ) => actions.sendEditMessage(messageId, messageType, newContent);

  /// 发送输入状态
  /// Send input status (typing/stopped).
  Future<void> sendInputStatus({
    required String conversationUk3,
    required String toId,
    required String chatType,
    required TypingStatus status,
  }) => actions.sendInputStatus(
    conversationUk3: conversationUk3,
    toId: toId,
    chatType: chatType,
    status: status,
  );

  /// 检查消息是否可以撤回
  /// Check if message can be revoked.
  bool canRevokeMessage(MessageModel msg) => actions.canRevokeMessage(msg);

  /// 检查消息是否可以编辑
  /// Check if message can be edited.
  bool canEditMessage(MessageModel msg) => actions.canEditMessage(msg);
}

/// 内容哈希缓存条目（带时间戳支持 TTL 清理）
class _ContentHashEntry {
  final String msgId;
  final int timestamp;

  const _ContentHashEntry({required this.msgId, required this.timestamp});
}
