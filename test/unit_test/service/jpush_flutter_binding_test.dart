/// EPGZ-06 W3 — jpush_flutter 接线桥测试（fake 插件通道，零原生依赖）
///
/// 覆盖 [JPushSdkWiring]：
/// - 未启用（构建开关/平台）→ setup/注册整体跳过（优雅降级）；
/// - 启用 → setup(production/channel) + RegistrationID → tokenInjector
///   （即 A7 setToken 注入路径）+ 空 rid 静默等待；
/// - onOpenNotification → extras 提取 → parseNotificationPayload →
///   tapRouter（登录守卫/路由由注入 router 断言，不拉起 GetX）；
/// - 冷启动 getLaunchAppNotification 补投（空 map 不路由）；
/// - 原生异常不外抛（降级语义）；
/// - Q09/G2：启动链安全契约（init.dart `unawaited` 接线依赖
///   initialize 永不外抛——setup/registerHandlers 抛异常也吞掉）。
///
/// 纯函数 [extractJPushRoutingPayload] 矩阵直测。
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/modules/enterprise_announcements/announcement_native_reminders.dart';
import 'package:imboy/service/jpush_flutter_binding.dart';
import 'package:imboy/service/notification_payload_rules.dart';
import 'package:mocktail/mocktail.dart';

class _NativeReminders extends Mock implements AnnouncementNativeReminders {}

class _FakeJPushPlugin implements JPushPluginChannel {
  _FakeJPushPlugin({this.registrationIds = const <String>[]});

  /// 每次 fetchRegistrationId 依次弹出的值（不足重复最后一个）。
  final List<String> registrationIds;
  int _ridIndex = 0;

  Map<dynamic, dynamic>? launchNotification;

  bool setupCalled = false;
  bool? setupProduction;
  String? setupChannel;

  /// registerHandlers 捕获的回调。
  Future<void> Function(Map<String, dynamic>)? onOpenNotification;
  Future<void> Function(Map<String, dynamic>)? onReceiveNotification;
  Future<void> Function(Map<String, dynamic>)? onConnected;

  int registrationIdFetchCount = 0;
  Object? fetchError;

  /// 非空时 registerHandlers 抛出（Q09/G2 启动链安全用例）。
  Object? registerHandlersError;

  @override
  void setup({required bool production, required String channel}) {
    setupCalled = true;
    setupProduction = production;
    setupChannel = channel;
  }

  @override
  void registerHandlers({
    Future<void> Function(Map<String, dynamic> event)? onOpenNotification,
    Future<void> Function(Map<String, dynamic> event)? onReceiveNotification,
    Future<void> Function(Map<String, dynamic> event)? onConnected,
  }) {
    if (registerHandlersError != null) throw registerHandlersError!;
    this.onOpenNotification = onOpenNotification;
    this.onReceiveNotification = onReceiveNotification;
    this.onConnected = onConnected;
  }

  @override
  Future<String> fetchRegistrationId() async {
    if (fetchError != null) throw fetchError!;
    registrationIdFetchCount++;
    if (registrationIds.isEmpty) return '';
    return _ridIndex < registrationIds.length
        ? registrationIds[_ridIndex++]
        : registrationIds.last;
  }

  @override
  Future<Map<dynamic, dynamic>> fetchLaunchNotification() async {
    if (fetchError != null) throw fetchError!;
    return launchNotification ?? <dynamic, dynamic>{};
  }
}

JPushSdkWiring _wiringWith(
  _FakeJPushPlugin plugin, {
  List<String> injectedTokens = const [],
  List<NotificationParseResult> routedResults = const [],
  bool enabled = true,
  int pollAttempts = 1,
}) {
  return JPushSdkWiring.withDefaults(
    plugin: plugin,
    tokenInjector: (String rid) async => injectedTokens.add(rid),
    tapRouter: routedResults.add,
    enabledCheck: () => enabled,
    registrationIdPollAttempts: pollAttempts,
  );
}

/// Q09/G2 启动链安全用例：setup 即抛（原生插件未注册/初始化失败的形态）。
class _ThrowingSetupPlugin implements JPushPluginChannel {
  @override
  void setup({required bool production, required String channel}) {
    throw Exception('native plugin not registered');
  }

  @override
  void registerHandlers({
    Future<void> Function(Map<String, dynamic> event)? onOpenNotification,
    Future<void> Function(Map<String, dynamic> event)? onReceiveNotification,
    Future<void> Function(Map<String, dynamic> event)? onConnected,
  }) {}

  @override
  Future<String> fetchRegistrationId() async => 'rid-never-reached';

  @override
  Future<Map<dynamic, dynamic>> fetchLaunchNotification() async =>
      <dynamic, dynamic>{};
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'announcement taps check eligibility and clear only their own ID',
    () async {
      const channel = MethodChannel('jpush');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final clears = <MethodCall>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        clears.add(call);
        return true;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final routes = <NotificationParseResult>[];
      final checks = <String>[];
      final wiring = JPushSdkWiring.withDefaults(
        plugin: _FakeJPushPlugin(),
        tapRouter: routes.add,
        authorizeAnnouncement: (route) async {
          checks.add(route.messageId);
          if (route.organizationId != '9001') {
            return JPushAnnouncementTapAccess.denied;
          }
          return switch (route.messageId) {
            '9002' => JPushAnnouncementTapAccess.read,
            '9004' => JPushAnnouncementTapAccess.unread,
            _ => JPushAnnouncementTapAccess.denied,
          };
        },
      );
      const payload = {
        'notify_type': 'organization_announcement',
        'organization_id': '9001',
        'message_id': '9002',
      };
      await wiring.handleOpenNotification({
        'extras': {
          'cn.jpush.android.EXTRA': payload,
          'cn.jpush.android.NOTIFICATION_ID': 37,
        },
      });
      await wiring.handleOpenNotification({
        ...payload,
        'message_id': '9003',
        'cn.jpush.android.NOTIFICATION_ID': '38',
      });
      await wiring.handleOpenNotification({
        ...payload,
        'message_id': '9004',
        'cn.jpush.android.NOTIFICATION_ID': 39,
      });
      await wiring.handleOpenNotification({
        ...payload,
        'cn.jpush.android.NOTIFICATION_ID': 0,
      });
      await wiring.handleOpenNotification({
        'extras': {
          'notify_type': 'message',
          'peer_id': '123',
          'chat_type': 'c2c',
          'cn.jpush.android.NOTIFICATION_ID': 99,
        },
      });
      expect(checks, ['9002', '9003', '9004', '9002']);
      expect(routes.whereType<NotificationAnnouncementRoute>().length, 3);
      expect(routes.last, isA<NotificationMessageRoute>());
      expect(clears.map((call) => call.method), [
        'clearNotification',
        'clearNotification',
      ]);
      expect(clears.map((call) => call.arguments), [37, 38]);
    },
  );

  test('stopping JPush invalidates an in-flight announcement tap', () async {
    final authorization = Completer<JPushAnnouncementTapAccess>();
    final routes = <NotificationParseResult>[];
    final wiring = JPushSdkWiring.withDefaults(
      plugin: _FakeJPushPlugin(),
      tapRouter: routes.add,
      authorizeAnnouncement: (_) => authorization.future,
      enabledCheck: () => true,
      registrationIdPollAttempts: 1,
    );
    await wiring.initialize();
    final tap = wiring.handleOpenNotification({
      'notify_type': 'organization_announcement',
      'organization_id': '9001',
      'message_id': '9002',
    });
    await wiring.stop();
    authorization.complete(JPushAnnouncementTapAccess.read);
    await tap;
    expect(routes, isEmpty);
  });

  test(
    'receiving a native announcement records coordinates without routing',
    () async {
      const route = NotificationAnnouncementRoute(
        organizationId: '9001',
        messageId: '9002',
      );
      registerFallbackValue(route);
      final reminders = _NativeReminders();
      final plugin = _FakeJPushPlugin();
      final seen = <NotificationParseResult>[];
      final wiring = JPushSdkWiring.withDefaults(
        plugin: plugin,
        nativeReminders: reminders,
        tapRouter: seen.add,
        enabledCheck: () => true,
        registrationIdPollAttempts: 1,
      );
      await wiring.initialize();
      await plugin.onReceiveNotification!({
        'title': 'unused test title',
        'extras': {
          'cn.jpush.android.NOTIFICATION_ID': 37,
          'cn.jpush.android.EXTRA': route.toPayload(),
        },
      });
      await plugin.onReceiveNotification!({
        'notify_type': 'message',
        'peer_id': '42',
        'cn.jpush.android.NOTIFICATION_ID': 12,
      });
      const direct = {
        'notify_type': 'organization_direct',
        'read_key':
            '1e7dd42e6975ce62c9a47f2565435b7b51956284f102bdfab486e2b64ce0f783',
      };
      await plugin.onReceiveNotification!({
        'extras': {
          'cn.jpush.android.NOTIFICATION_ID': 44,
          'cn.jpush.android.EXTRA': direct,
        },
      });
      verify(() => reminders.forget(37)).called(1);
      verify(() => reminders.forget(12)).called(1);
      verify(() => reminders.forget(44)).called(1);
      verify(() => reminders.rememberDirect(44, direct)).called(1);
      final recorded =
          verify(() => reminders.remember(37, captureAny())).captured.single
              as NotificationAnnouncementRoute;
      expect(recorded.toPayload(), route.toPayload());
      expect(seen, isEmpty);
      await wiring.stop();
      verify(() => reminders.invalidate()).called(1);
      verifyNoMoreInteractions(reminders);
    },
  );

  group('initialize — 优雅降级', () {
    test('未启用 → setup/注册/冷启动查询全部跳过', () async {
      final plugin = _FakeJPushPlugin(registrationIds: <String>['rid-1']);
      final tokens = <String>[];
      final wiring = JPushSdkWiring.withDefaults(
        plugin: plugin,
        tokenInjector: (String rid) async => tokens.add(rid),
        tapRouter: (_) {},
        enabledCheck: () => false,
      );
      await wiring.initialize();
      expect(plugin.setupCalled, isFalse);
      expect(tokens, isEmpty);
      expect(plugin.registrationIdFetchCount, 0);
    });

    test('默认平台判定在 macos 测试环境为 false（iOS 一期不接）', () {
      // 测试宿主是 macOS：defaultJPushEnabledCheck 必为 false
      // （JPush 一期仅 Android）。构建开关本身是编译期常量，此处
      // 以平台分支断言语义。
      expect(defaultJPushEnabledCheck(), isFalse);
    });
  });

  group('initialize — 启用链路', () {
    test('setup 参数形态 + RegistrationID 注入 A7 setToken 路径', () async {
      final plugin = _FakeJPushPlugin(registrationIds: <String>['rid-abc']);
      final tokens = <String>[];
      final wiring = _wiringWith(plugin, injectedTokens: tokens);
      await wiring.initialize();
      // 预热轮询为 unawaited 后台任务：冲刷微任务队列再断言注入结果。
      await pumpEventQueue();

      expect(plugin.setupCalled, isTrue);
      expect(plugin.setupChannel, 'developer-default');
      expect(tokens, <String>['rid-abc']);
    });

    test('rid 为空 → 静默等待，不注入空 token', () async {
      final plugin = _FakeJPushPlugin(); // fetch 恒空
      final tokens = <String>[];
      await _wiringWith(plugin, injectedTokens: tokens).initialize();
      await pumpEventQueue();
      expect(tokens, isEmpty);
    });

    test('fetch 异常 → 不外抛（降级语义）', () async {
      final plugin = _FakeJPushPlugin()
        ..fetchError = Exception('channel not ready');
      final tokens = <String>[];
      await _wiringWith(plugin, injectedTokens: tokens).initialize();
      await pumpEventQueue();
      expect(tokens, isEmpty);
    });

    test('幂等：重复 initialize 不再 setup', () async {
      final plugin = _FakeJPushPlugin(registrationIds: <String>['rid-1']);
      final tokens = <String>[];
      final wiring = _wiringWith(plugin, injectedTokens: tokens);
      await wiring.initialize();
      await wiring.initialize();
      await pumpEventQueue();
      expect(plugin.setupCalled, isTrue);
      expect(tokens, hasLength(1), reason: '重复 initialize 不重复注入');
    });

    test('onConnected 回调已挂接且可安全触发（连接后注入幂等）', () async {
      final plugin = _FakeJPushPlugin(registrationIds: <String>['rid-1']);
      final tokens = <String>[];
      final wiring = _wiringWith(plugin, injectedTokens: tokens);
      await wiring.initialize();
      await pumpEventQueue();
      expect(tokens, <String>['rid-1']);
      // 连接回调再触发：rid 未变 → 幂等跳过（不重复 setToken）。
      await plugin.onConnected!(<String, dynamic>{'result': true});
      expect(tokens, <String>['rid-1']);
    });

    // FULL-06：JPush 会在服务端重新签发 RegistrationID（同一安装内也会变）。
    // 只按「注入过一次就永久跳过」判据，新 rid 永远不上报 → 服务端继续按旧
    // rid 推送，表现为「重连后收不到通知」。
    test('onConnected 后 rid 变化 → 重新注入（生命周期刷新路径）', () async {
      final plugin = _FakeJPushPlugin(
        registrationIds: <String>['rid-old', 'rid-new'],
      );
      final tokens = <String>[];
      final wiring = _wiringWith(plugin, injectedTokens: tokens);
      await wiring.initialize();
      await pumpEventQueue();
      expect(tokens, <String>['rid-old']);

      await plugin.onConnected!(<String, dynamic>{'result': true});
      await pumpEventQueue();
      expect(tokens, <String>['rid-old', 'rid-new'], reason: '新 rid 必须重新上报');

      // 再触发一次（rid 仍为 rid-new）→ 幂等，不重复上报
      await plugin.onConnected!(<String, dynamic>{'result': true});
      await pumpEventQueue();
      expect(tokens, <String>['rid-old', 'rid-new']);
    });

    test('onConnected 时 rid 变空 → 不注入空值（等下一轮）', () async {
      final plugin = _FakeJPushPlugin(registrationIds: <String>['rid-1', '']);
      final tokens = <String>[];
      final wiring = _wiringWith(plugin, injectedTokens: tokens);
      await wiring.initialize();
      await pumpEventQueue();
      expect(tokens, <String>['rid-1']);
      await plugin.onConnected!(<String, dynamic>{'result': true});
      await pumpEventQueue();
      expect(tokens, <String>['rid-1'], reason: '空 rid 不得注入');
    });
  });

  /// Q09/G2（AC23 Android 前置）：启动链接入安全性契约。
  ///
  /// init.dart `_initializeServices` 以 `unawaited(JPushSdkWiring().initialize())`
  /// 接线（PushNotificationService.initialize 之后）。unawaited 的前提是
  /// **initialize 的 Future 永不抛错**——否则变成 uncaught async error 污染
  /// 启动链。这里固化各环节原生异常都被吞掉（降级 = 无推送）的契约。
  group('initialize — 启动链安全（Q09/G2）', () {
    test('setup 抛 Exception → 吞掉不外抛（失败 = 无推送，不阻断启动）', () async {
      final plugin = _ThrowingSetupPlugin();
      final tokens = <String>[];
      final wiring = JPushSdkWiring.withDefaults(
        plugin: plugin,
        tokenInjector: (String rid) async => tokens.add(rid),
        tapRouter: (_) {},
        enabledCheck: () => true,
        registrationIdPollAttempts: 1,
      );
      // 若 initialize 外抛，此 await 直接 fail 测试（即启动链被污染）。
      await wiring.initialize();
      await pumpEventQueue();
      expect(tokens, isEmpty, reason: 'setup 失败后不得继续注入 token');
    });

    test('registerHandlers 抛 Exception → 同样吞掉不外抛', () async {
      final plugin = _FakeJPushPlugin(registrationIds: <String>['rid-1'])
        ..registerHandlersError = Exception('handler registration failed');
      final tokens = <String>[];
      final wiring = _wiringWith(plugin, injectedTokens: tokens);
      await wiring.initialize();
      await pumpEventQueue();
      expect(tokens, isEmpty);
    });
  });

  group('handleOpenNotification — 点击路由', () {
    test('extras 嵌套路由键 → parse → tapRouter 收到 message 路由', () async {
      final routed = <NotificationParseResult>[];
      final plugin = _FakeJPushPlugin();
      final wiring = _wiringWith(plugin, routedResults: routed);
      await wiring.initialize();

      await plugin.onOpenNotification!(<String, dynamic>{
        'title': '新消息',
        'alert': '你有一条新消息',
        'extras': <dynamic, dynamic>{
          'notify_type': 'message',
          'peer_id': '123456789',
          'chat_type': 'C2C',
        },
      });

      expect(routed, hasLength(1));
      final result = routed.single;
      expect(result, isA<NotificationMessageRoute>());
      expect((result as NotificationMessageRoute).peerId, '123456789');
      expect(result.chatType, 'C2C');
    });

    test('flat 形态（无 extras）→ 直接透传', () async {
      final routed = <NotificationParseResult>[];
      final wiring = _wiringWith(_FakeJPushPlugin(), routedResults: routed);
      await wiring.handleOpenNotification(<String, dynamic>{
        'notify_type': 'friend_request',
      });
      expect(routed.single, isA<NotificationFriendRequestRoute>());
    });

    test('org_invite（组织邀请触达 extras）→ 我的邀请页路由', () async {
      final routed = <NotificationParseResult>[];
      final plugin = _FakeJPushPlugin();
      final wiring = _wiringWith(plugin, routedResults: routed);
      await wiring.initialize();

      await plugin.onOpenNotification!(<String, dynamic>{
        'title': '组织邀请',
        'alert': '你收到一条新的组织邀请',
        'extras': <dynamic, dynamic>{'notify_type': 'org_invite'},
      });

      expect(routed, hasLength(1));
      expect(routed.single, isA<NotificationOrgInvitationRoute>());
    });

    test('空 payload → skip 结果（不路由）', () async {
      final routed = <NotificationParseResult>[];
      final wiring = _wiringWith(_FakeJPushPlugin(), routedResults: routed);
      await wiring.handleOpenNotification(<String, dynamic>{
        'title': 't',
        'extras': <dynamic, dynamic>{},
      });
      expect(routed.single, isA<NotificationParseSkip>());
      expect((routed.single as NotificationParseSkip).reason, 'empty_payload');
    });
  });

  group('冷启动点击补投 — getLaunchAppNotification', () {
    test('通知拉起 App → 补投路由', () async {
      final routed = <NotificationParseResult>[];
      final plugin = _FakeJPushPlugin()
        ..launchNotification = <dynamic, dynamic>{
          'extras': <dynamic, dynamic>{
            'notify_type': 'group_invite',
            'group_id': '987654321',
          },
        };
      await _wiringWith(plugin, routedResults: routed).initialize();
      expect(routed, hasLength(1));
      expect(routed.single, isA<NotificationGroupInviteRoute>());
    });

    test('非通知拉起（空 map）→ 不路由', () async {
      final routed = <NotificationParseResult>[];
      await _wiringWith(_FakeJPushPlugin(), routedResults: routed).initialize();
      expect(routed, isEmpty);
    });
  });

  group('extractJPushRoutingPayload — 纯函数矩阵', () {
    test('extras Map → 键值字符串化透传', () {
      final payload = extractJPushRoutingPayload(<dynamic, dynamic>{
        'extras': <dynamic, dynamic>{
          'notify_type': 'message',
          'peer_id': 123456789,
        },
      });
      expect(payload['notify_type'], 'message');
      expect(payload['peer_id'], 123456789);
    });

    test('Android 原生通知拆出公告坐标，拒绝缺坐标的公告', () {
      Map<String, dynamic> event(String message) => {
        'extras': {
          'cn.jpush.android.NOTIFICATION_ID': 37,
          'cn.jpush.android.EXTRA': {
            'notify_type': 'organization_announcement',
            'organization_id': '9001',
            'message_id': message,
          },
        },
      };

      final payload = extractJPushRoutingPayload(event('9002'));
      expect(
        parseNotificationPayload(payload),
        isA<NotificationAnnouncementRoute>()
            .having((route) => route.organizationId, 'organization', '9001')
            .having((route) => route.messageId, 'message', '9002'),
      );
      expect(payload.containsKey('cn.jpush.android.NOTIFICATION_ID'), isFalse);
      expect(
        parseNotificationPayload(extractJPushRoutingPayload(event('invalid'))),
        isA<NotificationParseSkip>(),
      );
    });

    test('无 extras → 顶层透传', () {
      final payload = extractJPushRoutingPayload(<dynamic, dynamic>{
        'notify_type': 'message',
        'peer_id': '42',
      });
      expect(payload['peer_id'], '42');
    });

    test('extras 非 Map → 顶层透传', () {
      final payload = extractJPushRoutingPayload(<dynamic, dynamic>{
        'extras': 'garbage',
        'peer_id': '42',
      });
      expect(payload['peer_id'], '42');
    });
  });
}
