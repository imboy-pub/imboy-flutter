import 'dart:convert';

import 'browser_notification_stub.dart'
    if (dart.library.js_interop) 'browser_notification_web.dart';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/notification_payload_rules.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/login_account_history_service.dart';
import 'package:synchronized/synchronized.dart';

void navigateToOrganizationAnnouncement(
  BuildContext context,
  NotificationAnnouncementRoute announcement,
) {
  if (!authSessionReader.isCurrent(authSessionReader.current)) return;
  final router = GoRouter.of(context);
  final path = announcement.toRoutePath();
  if (router.routeInformationProvider.value.uri.path != path) {
    router.go(path);
  }
}

/// 通知点击响应回调类型
typedef NotificationTapCallback = void Function(String? payload);

/// 通知服务
///
/// 负责本地通知的显示和管理
/// 使用 flutter_local_notifications 插件实现
///
/// 迁移说明（2026-01-16）:
/// - 从 GetX 迁移到 Riverpod
/// - 移除单例模式，使用 Provider 管理
/// - 所有功能保持不变
///
/// 2026-03-14 更新:
/// - 添加通知点击跳转支持
/// - 添加会话消息通知专用方法
class NotificationService {
  static final _notificationLock = Lock();
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;
  bool get isInitialized => _isInitialized;

  /// 通知点击回调（可选）
  NotificationTapCallback? onTapCallback;

  /// 初始化通知服务
  ///
  /// 必须在使用前调用此方法
  Future<void> initialize() async {
    if (_isInitialized) {
      return;
    }

    // Android 初始化设置
    const androidSettings = AndroidInitializationSettings(
      'ic_imboy_notification',
    );

    // iOS 初始化设置
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
      macOS: iosSettings,
    );

    // 初始化插件
    await _plugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: _handleNotificationResponse,
    );

    _isInitialized = true;
    iPrint('🔔 [Notification] 服务初始化完成');
  }

  Future<NotificationAnnouncementRoute?>
  organizationAnnouncementLaunch() async {
    if (!_supportsActiveNotifications) return null;
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch == null || !launch.didNotificationLaunchApp) return null;
    final payload = launch.notificationResponse?.payload;
    if (payload == null) return null;
    try {
      final decoded = jsonDecode(payload);
      if (decoded is Map<String, dynamic>) {
        final result = parseNotificationPayload(decoded);
        if (result is NotificationAnnouncementRoute) return result;
      }
    } on FormatException {
      return null;
    }
    return null;
  }

  /// 处理通知点击响应
  void _handleNotificationResponse(NotificationResponse response) {
    final payload = response.payload;
    iPrint('🔔 [Notification] 通知被点击: payload=$payload');

    // 先调用自定义回调
    onTapCallback?.call(payload);

    // 处理通知点击跳转
    if (payload != null && payload.isNotEmpty) {
      _handleNavigation(payload);
    }
  }

  /// 处理通知点击后的导航
  ///
  /// 委托纯函数 [parseNotificationPayload] 解析（多键兼容 snake_case /
  /// camelCase），根据 sealed [NotificationParseResult] 分发路由。
  void _handleNavigation(String payload) {
    Map<String, dynamic> data;
    try {
      data = json.decode(payload) as Map<String, dynamic>;
    } on FormatException catch (e) {
      iPrint('❌ [Notification] 解析 payload JSON 失败: $e');
      return;
    } on TypeError catch (e) {
      iPrint('❌ [Notification] payload 不是 Map<String, dynamic>: $e');
      return;
    }

    final result = parseNotificationPayload(data);

    final context = navigatorKey.currentContext;
    if (context == null) {
      iPrint('⚠️ [Notification] 无法获取导航上下文');
      return;
    }

    switch (result) {
      case NotificationMessageRoute(:final peerId, :final chatType):
        iPrint('🔔 [Notification] 路由到聊天: peerId=$peerId chatType=$chatType');
        _navigateToChat(context, peerId, chatType);
      case NotificationFriendRequestRoute():
        iPrint('🔔 [Notification] 路由到新朋友页');
        context.push(result.toRoutePath());
      case NotificationGroupInviteRoute(:final groupId):
        iPrint('🔔 [Notification] 路由到群详情: groupId=$groupId');
        context.push(result.toRoutePath());
      case NotificationOrgInvitationRoute():
        iPrint('🔔 [Notification] 路由到我的组织邀请页');
        context.push(result.toRoutePath());
      case NotificationAnnouncementRoute():
        navigateToOrganizationAnnouncement(context, result);
      case NotificationParseSkip(:final reason):
        iPrint('🔔 [Notification] 跳过路由: reason=$reason');
    }
  }

  /// 导航到聊天页面
  ///
  /// 路径格式：`/chat/$peerId?type=$chatType`
  /// 路由配置见 `app_router.dart` 的 `/chat/:peerId`，type 通过 query 参数传递。
  void _navigateToChat(dynamic context, String peerId, String chatType) {
    try {
      final path = '/chat/$peerId?type=$chatType';
      iPrint('🔔 [Notification] 导航到聊天页面: $path');
      if (context != null && context.mounted == true) {
        context.push(path);
      }
    } on Object catch (e) {
      iPrint('❌ [Notification] 导航到聊天页面失败: $e');
    }
  }

  /// 显示通知
  ///
  /// [title] 通知标题
  /// [body] 通知内容
  /// [id] 账号内通知标识；平台通知 ID 按账号隔离，默认使用时间戳
  /// [payload] 通知负载，用于传递额外数据
  /// Account messages retain the session captured before upstream async work.
  /// Only explicitly public device notices may be shown without a login.
  Future<void> show({
    required String title,
    required String body,
    int? id,
    String? payload,
    AuthSessionScope? session,
    AccountLocalTaskOwner? owner,
    bool devicePublic = false,
    Future<bool> Function()? isStillEligible,
    NotificationAnnouncementRoute? organizationAnnouncement,
  }) async {
    final capturedSession = session ?? authSessionReader.current;
    final account = devicePublic
        ? AccountLocalTaskOwner.capture(uid: '')
        : owner ?? AccountLocalTaskOwner.capture(uid: capturedSession.uid);
    void requireCurrent(AccountLocalTask? task) {
      task?.throwIfCancelled();
      if (!devicePublic &&
          (!authSessionReader.isCurrent(capturedSession) ||
              account.uid != capturedSession.uid ||
              account != AccountLocalTaskOwner.capture())) {
        throw const AccountLocalTaskCancelledException();
      }
    }

    requireCurrent(null);
    Future<void> showOwned(AccountLocalTask? task) =>
        _notificationLock.synchronized(() async {
          requireCurrent(task);
          await _showOwned(
            account,
            () => requireCurrent(task),
            title: title,
            body: body,
            id: id,
            payload: payload,
            isStillEligible: isStillEligible,
            organizationAnnouncement: organizationAnnouncement,
          );
        });
    if (devicePublic) {
      await showOwned(null);
    } else {
      await AccountLocalTaskRegistry.instance.run<void>(
        account,
        operation: showOwned,
      );
    }
  }

  /// A schedule must stay pending until the selected platform accepts it.
  Future<void> showScheduleReminder({
    required String title,
    required String body,
    required String eventId,
    required AuthSessionScope session,
    required AccountLocalTaskOwner owner,
  }) async {
    final digest = sha256.convert(utf8.encode(eventId));
    if (!kIsWeb) {
      final bytes = digest.bytes;
      final id =
          (bytes[0] & 0x7f) << 24 | bytes[1] << 16 | bytes[2] << 8 | bytes[3];
      await show(
        title: title,
        body: body,
        id: id,
        session: session,
        owner: owner,
      );
      return;
    }
    await AccountLocalTaskRegistry.instance.run<void>(
      owner,
      operation: (task) => _notificationLock.synchronized(() async {
        await showBrowserNotification(
          title: title,
          body: body,
          group: _accountGroup(owner),
          id: digest.toString(),
          requireCurrent: () {
            task.throwIfCancelled();
            if (!authSessionReader.isCurrent(session) ||
                owner != AccountLocalTaskOwner.capture()) {
              throw const AccountLocalTaskCancelledException();
            }
          },
        );
      }),
    );
  }

  Future<void> _showOwned(
    AccountLocalTaskOwner owner,
    void Function() requireCurrent, {
    required String title,
    required String body,
    int? id,
    String? payload,
    required Future<bool> Function()? isStillEligible,
    required NotificationAnnouncementRoute? organizationAnnouncement,
  }) async {
    if (!_isInitialized) {
      await initialize();
    }
    requireCurrent();
    final group = owner.uid.isEmpty ? 'imboy-device' : _accountGroup(owner);
    final announcement = organizationAnnouncement;
    final String? announcementPayload = announcement == null
        ? null
        : jsonEncode(announcement.toPayload());
    final tag = announcement == null
        ? group
        : _organizationAnnouncementTag(group, announcement);
    final seed = announcement == null
        ? '$group:${id ?? DateTime.now().microsecondsSinceEpoch}'
        : tag;
    var notificationId =
        int.parse(
          sha256.convert(utf8.encode(seed)).toString().substring(0, 8),
          radix: 16,
        ) &
        0x7fffffff;
    if (_supportsActiveNotifications) {
      final active = await _plugin.getActiveNotifications();
      if (announcement != null) {
        for (final item in active) {
          if (item.id != null &&
              _isOrganizationAnnouncement(
                item,
                group,
                tag,
                announcementPayload!,
              )) {
            notificationId = item.id!;
            break;
          }
        }
      }
      while (active.any(
        (item) =>
            item.id == notificationId &&
            (announcement == null
                ? item.groupKey != group
                : !_isOrganizationAnnouncement(
                    item,
                    group,
                    tag,
                    announcementPayload!,
                  )),
      )) {
        notificationId = (notificationId + 1) & 0x7fffffff;
      }
    }
    requireCurrent();

    // 构建通知详情
    final androidDetails = AndroidNotificationDetails(
      'imboy_notification_channel',
      'ImBoy 通知',
      channelDescription: 'ImBoy 应用的通知频道',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
      groupKey: group,
      tag: tag,
    );

    final iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      threadIdentifier: group,
    );

    final details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
      macOS: iosDetails,
    );

    if (isStillEligible != null && !await isStillEligible()) {
      throw const AccountLocalTaskCancelledException();
    }
    requireCurrent();
    await _plugin.show(
      id: notificationId,
      title: title,
      body: body,
      notificationDetails: details,
      payload: announcementPayload ?? payload,
    );
    try {
      if (isStillEligible != null && !await isStillEligible()) {
        throw const AccountLocalTaskCancelledException();
      }
      requireCurrent();
    } on Object {
      // The OS may finish an already-entered write after cancellation. Remove
      // that exact account notification before releasing the task barrier.
      await _plugin.cancel(id: notificationId, tag: tag);
      rethrow;
    }
  }

  /// 显示消息通知（专用方法）
  ///
  /// 用于在收到新消息时显示系统通知
  ///
  /// [senderName] 发送者昵称
  /// [content] 消息内容（已格式化）
  /// [conversationUk3] 会话 UK3
  /// [peerId] 对方 ID（用户 ID 或群组 ID）
  /// [chatType] 会话类型（C2C 或 C2G）
  /// [senderAvatar] 发送者头像（可选）
  Future<void> showMessageNotification({
    required String senderName,
    required String content,
    required String conversationUk3,
    required String peerId,
    required String chatType,
    String? senderAvatar,
    AuthSessionScope? session,
    AccountLocalTaskOwner? owner,
    Future<bool> Function()? isStillEligible,
  }) async {
    // 构建通知负载（用于点击跳转）
    // payload key `chatType` 与 `_handleNavigation` 消费端保持同步
    final payload = json.encode({
      'type': 'message',
      'conversationUk3': conversationUk3,
      'peerId': peerId,
      'chatType': chatType,
    });

    // 使用会话 UK3 的哈希值作为通知 ID（同一会话的消息复用通知）
    final notificationId = conversationUk3.hashCode;

    await show(
      id: notificationId,
      title: senderName,
      body: content,
      payload: payload,
      session: session,
      owner: owner,
      isStillEligible: isStillEligible,
    );

    iPrint(
      '🔔 [Notification] 消息通知已显示: sender=$senderName, '
      'uk3=$conversationUk3, id=$notificationId',
    );
  }

  /// 显示好友请求通知
  ///
  /// [requesterName] 请求者昵称
  /// [requesterId] 请求者 ID
  Future<void> showFriendRequestNotification({
    required String requesterName,
    required String requesterId,
  }) async {
    final payload = json.encode({
      'type': 'friend_request',
      'requesterId': requesterId,
    });

    await show(
      id: requesterId.hashCode,
      title: t.common.notificationFriendRequest,
      body: t.common.notificationFriendRequestBody(
        requesterName: requesterName,
      ),
      payload: payload,
    );
  }

  /// 显示群邀请通知
  ///
  /// [groupName] 群名称
  /// [inviterName] 邀请者昵称
  /// [groupId] 群 ID
  Future<void> showGroupInviteNotification({
    required String groupName,
    required String inviterName,
    required String groupId,
  }) async {
    final payload = json.encode({
      'type': 'group_invite',
      // 使用 group_id 显式键，避免与 message 通知的 peerId 语义混淆；
      // parseNotificationPayload 同时识别 group_id / groupId / peer_id 兜底。
      'group_id': groupId,
    });

    await show(
      id: groupId.hashCode,
      title: t.common.notificationGroupInvite,
      body: t.common.notificationGroupInviteBody(
        inviterName: inviterName,
        groupName: groupName,
      ),
      payload: payload,
    );
  }

  /// 取消指定ID的通知
  ///
  /// [id] 通知ID
  Future<void> cancel(int id) async {
    await _plugin.cancel(id: id);
  }

  /// 取消所有通知
  Future<void> cancelAll() async {
    await _plugin.cancelAll();
  }

  static bool get _supportsActiveNotifications =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.macOS);

  static String _accountGroup(AccountLocalTaskOwner owner) =>
      'imboy-account:${owner.storageDigest}';

  static String _organizationAnnouncementTag(
    String group,
    NotificationAnnouncementRoute announcement,
  ) =>
      '$group:announcement:${announcement.organizationId}:${announcement.messageId}';

  static bool _isOrganizationAnnouncement(
    ActiveNotification item,
    String group,
    String tag,
    String payload,
  ) => item.groupKey == group && (item.tag == tag || item.payload == payload);

  Future<void> cancelOrganizationAnnouncement(
    NotificationAnnouncementRoute announcement,
  ) async {
    if (!_supportsActiveNotifications) return;
    final session = authSessionReader.current;
    if (!authSessionReader.isCurrent(session)) return;
    final owner = AccountLocalTaskOwner.capture(uid: session.uid);
    final group = _accountGroup(owner);
    final tag = _organizationAnnouncementTag(group, announcement);
    final payload = jsonEncode(announcement.toPayload());
    await _notificationLock.synchronized(() async {
      for (final item in await _plugin.getActiveNotifications()) {
        if (!authSessionReader.isCurrent(session) ||
            owner != AccountLocalTaskOwner.capture()) {
          return;
        }
        if (item.id != null &&
            _isOrganizationAnnouncement(item, group, tag, payload)) {
          await _plugin.cancel(id: item.id!, tag: item.tag);
        }
      }
    });
  }

  Future<void> validateAccountRemoval() =>
      _notificationLock.synchronized(() async {
        if (!_supportsActiveNotifications) return;
        for (final item in await _plugin.getActiveNotifications()) {
          if (item.groupKey == 'imboy-device') continue;
          if (item.id == null ||
              !RegExp(r'^imboy-account:[a-f0-9]{64}$')
                  .hasMatch(item.groupKey ?? '')) {
            throw const AccountLocalDataOwnershipException();
          }
        }
      });

  Future<void> cancelAccount(AccountLocalTaskOwner owner) =>
      _notificationLock.synchronized(() async {
        final group = _accountGroup(owner);
        if (kIsWeb) {
          closeBrowserNotifications(group);
          return;
        }
        if (!_supportsActiveNotifications) return;
        for (final item in await _plugin.getActiveNotifications()) {
          if (item.groupKey != group) continue;
          if (item.id == null) throw const AccountLocalDataOwnershipException();
          await _plugin.cancel(id: item.id!, tag: item.tag);
        }
        // Android acknowledges cancel before its active-notification list
        // necessarily reflects the removal. Verify within a bounded window.
        for (var attempt = 0; attempt < 10; attempt++) {
          if (!(await _plugin.getActiveNotifications()).any(
            (item) => item.groupKey == group,
          )) {
            return;
          }
          if (attempt < 9) {
            await Future<void>.delayed(const Duration(milliseconds: 100));
          }
        }
        throw StateError('Account notifications could not be removed');
      });

  /// 获取平台支持的活跃通知列表（Android / iOS / macOS）。
  Future<List<ActiveNotification>> getActiveNotifications() async {
    return _plugin.getActiveNotifications();
  }

  /// 释放资源
  Future<void> dispose() async {
    await _plugin.cancelAll();
    _isInitialized = false;
  }
}
