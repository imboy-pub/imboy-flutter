// 路由烟雾测试共享框架 / Shared smoke-test harness
//
// 职责 / Responsibilities:
//   1. prepareSmokeEnv  —— mock 登录态 + 原生 channel（在 setUp 调用）
//   2. buildRouterApp   —— 构建带真实 GoRouter 的测试 App（镜像 run.dart 的 IMBoyApp）
//   3. renderRoute      —— 对单条路由 go() 并 pump 固定帧，返回捕获的异常（null=通过）
//
// 设计要点 / Design notes:
//   - 全程 pump(Duration) 固定帧，绝不 pumpAndSettle（页面 initState 异步加载会挂死）
//   - 每条路由独立 ProviderContainer，避免页面间 provider 脏状态串扰
//   - 登录态仅通过 StorageService 写 currentUid，不 hack UserRepoLocal

import 'package:imboy/modules/talk_record/application/talk_record_local_binding.dart';
import 'package:imboy/modules/talk_record/application/talk_record_recording_coordinator.dart';
import 'package:imboy/modules/talk_record/presentation/talk_record_providers.dart';
import 'package:imboy/modules/talk_record/presentation/detail/talk_record_detail_page.dart';
import 'package:imboy/modules/attachments/organization_attachments_page.dart';
import 'package:imboy/modules/talk_record/presentation/talk_record_pending_uploads.dart';

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
// 原生边界测试复用 webview_flutter 已锁定的平台接口。
// ignore: depend_on_referenced_packages
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart'
    show WebViewPlatform;
import 'package:imboy/component/location/widget.dart';
import 'package:imboy/page/live_room/publisher/publisher_page.dart';
import 'package:imboy/page/live_room/subscriber/subscriber_page.dart';

import '../helper/fake_webview_platform.dart';

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/page/mine/setting/setting_page.dart';
import 'package:imboy/page/chat/send_to/send_to_page.dart';
import 'package:imboy/theme/theme_manager.dart';
import 'package:imboy/app_core/routing/route_feature_guard.dart';
import 'package:imboy/page/mine/account_security/account_security_page.dart';
import 'package:imboy/page/qrcode/user_qrcode_page.dart';
import 'package:imboy/page/qrcode/group_qrcode_page.dart';
import 'package:imboy/page/qrcode/channel_qrcode_page.dart';
import 'package:imboy/page/mine/feedback/feedback_detail_page.dart';
import 'package:imboy/modules/enterprise_announcements/enterprise_announcements_page.dart';
import 'package:imboy/page/group/announcement/group_announcement_page.dart';
import 'package:imboy/page/chat/chat/chat_page.dart';
import 'package:imboy/page/group/group_detail/group_detail_page.dart';
import 'package:imboy/page/group/file/group_file_page.dart';
import 'package:imboy/page/workspace/workspace_members_page.dart';
import 'package:imboy/page/personal_info/profile/profile_page.dart';
import 'package:imboy/page/bottom_navigation/bottom_navigation_page.dart';
import 'package:imboy/page/passport/login_page.dart';
import 'package:imboy/page/passport/web_login_page.dart';
import 'package:imboy/page/moment/moment_feed_page.dart';
import 'package:imboy/page/moment/moment_create_page.dart';
import 'package:imboy/page/moment/moment_detail_page.dart';
import 'package:imboy/page/contact/people_nearby/people_nearby_page.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/app_core/feature_flags/feature_scope.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/generated_product_features.dart';
import 'package:imboy/component/http/http_client.dart' as api;
import 'package:imboy/component/ui/app_loading.dart';

import '../../secure_storage_test_pin.dart';

import 'package:imboy/config/router/app_router.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/billing/billing_provider.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_message_queue.dart';

import '../helper/sqflite_test_helper.dart';
import 'route_registry.dart';

/// 安装全局网络拦截：所有 HTTP（Dio 底层 dart:io HttpClient）立即返回空 200。
/// 防止页面 initState 发起的网络请求在无网络环境下挂起，其 Future 在后续用例
/// 才 resolve/抛错而污染其它用例（级联失败的根因）。
/// 在 setUpAll 调用一次即可。
void installSmokeHttpOverrides() {
  HttpOverrides.global = _SmokeHttpOverrides();
}

/// 在 setUp 中调用：mock 登录态 + 原生 channel。
/// StorageService 已由 test/flutter_test_config.dart 全局初始化。
/// 烟雾测试会话令牌钉：WebSocketService.openSocket → _getValidToken 在
/// 惰性空存储下拿到空 token，走 _refreshAccessToken（mock HTTP 抛异常）
/// → quitLoginAndNavigateToSignIn，把 /moment 等受守卫路由重定向回
/// /bottom_navigation（route_smoke 5 例稳定复现）。这里在 prepare 阶段
/// 覆盖 secure_storage handler，提供一枚远期过期的哑 JWT，使
/// tokenExpired() 为 false、直接返回 token，不触发刷新/登出链。
void pinSmokeSessionToken() {
  const smokeJwt =
      'eyJhbGciOiAiSFMyNTYiLCAidHlwIjogIkpXVCJ9'
      '.eyJzdWIiOiAic21va2VfdGVzdF91aWQiLCAiZXhwIjogOTk5OTk5OTk5OX0'
      '.smoke_sig';
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(secureStorageChannel, (call) async {
        switch (call.method) {
          case 'read':
            return switch (call.arguments['key'] as String?) {
              'secure_token' || 'secure_refresh_token' => smokeJwt,
              _ => null,
            };
          case 'readAll':
            return const <String, String>{
              'secure_token': smokeJwt,
              'secure_refresh_token': smokeJwt,
            };
          case 'containsKey':
            return true;
          default:
            return null;
        }
      });
}

List<String> mockSmokeVideoRenderer({Future<void>? createRendererGate}) {
  final calls = <String>[];
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(
    const MethodChannel('FlutterWebRTC.Method'),
    (call) async {
      calls.add(call.method);
      if (call.method == 'createVideoRenderer' && createRendererGate != null) {
        await createRendererGate;
      }
      return switch (call.method) {
        'initialize' ||
        'videoRendererSetSrcObject' ||
        'videoRendererDispose' => null,
        'createVideoRenderer' => {'textureId': 42},
        _ => throw UnsupportedError('Unexpected WebRTC call: ${call.method}'),
      };
    },
  );
  messenger.setMockMethodCallHandler(
    const MethodChannel('FlutterWebRTC/Texture42'),
    (_) async => null,
  );
  messenger.setMockMethodCallHandler(
    const MethodChannel('FlutterWebRTC.Event'),
    (_) async => null,
  );
  return calls;
}

Future<void> prepareSmokeEnv() async {
  mockSqfliteSqlcipher();
  pinInertSecureStorage();
  pinSmokeSessionToken();
  if (!serviceContainer.isRegistered<api.HttpClient>()) {
    serviceContainer.put(api.HttpClient());
  }
  await StorageService.to.setString(Keys.currentUid, 'smoke_test_uid');
  // 登录守卫与页面必须读取同一份完整合成会话。
  await StorageService.setMap(Keys.currentUser, {
    'uid': 'smoke_test_uid',
    'account': 'smoke_fixture',
    'nickname': 'Smoke Fixture',
    'avatar': '',
    'setting': <String, dynamic>{},
  });
  // FeatureScope 未绑定时 AppManifestService.loadFromCache 在 _checkScope
  // 早退（_scope=null → manifest=null → RouteFeatureGuard 保守拦截受
  // app_entries 守卫的 moment/people_nearby 路由）。绑定 smoke scope 后
  // 按 scope cacheKey 写入再加载，守卫读到 entries 才放行。
  FeatureScope.bind(endpoint: 'http://smoke.test', uid: 'smoke_test_uid');
  await StorageService.setMap(FeatureScope.cacheKey(Keys.appManifest), {
    // loadFromCache 读 envelope{body, etag} 两层结构
    'body': {
      'manifest_hash': productFeatureManifestHash,
      'manifest_schema_version': productFeatureSchemaVersion,
      'compiled_features': compiledProductFeatures.toList(),
      'features': {
        for (final feature in compiledProductFeatures) feature: true,
      },
      'app_entries': smokeRoutes
          .map((route) => RouteFeatureGuard.appEntryForPath(route.location))
          .nonNulls
          .toSet()
          .toList(),
    },
    'etag': null,
  });
  AppManifestService.loadFromCache();
  AppFeatureRegistry.replaceSnapshotForTest({
    for (final feature in compiledProductFeatures) feature: true,
  });
}

/// 构建带真实 GoRouter 的测试 App（镜像 lib/run.dart 的 IMBoyApp 关键结构）。
///
/// 固定窄屏 designSize(375,812)：
///   - 让 ScreenUtil 正常工作（页面用 .w/.h/.sp 否则崩）
///   - 让 /sign_in 走 LoginPage 而非 WebLoginPage（宽度 > 800 才切换）
Widget buildRouterApp(GoRouter router) {
  return TranslationProvider(
    child: ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (_, _) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        builder: AppLoading.init(),
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocaleUtils.supportedLocales,
      ),
    ),
  );
}

/// 渲染单条路由并返回捕获到的异常（null = 通过）。
///
/// 关键设计：用 createAppRouter 把 initialLocation 直接设为目标路由，
/// 跳过 splash（避免其定时器污染）；并注入独立 navigatorKey，避免跨用例
/// 复用全局 GlobalKey 导致 `_elements.contains` 断言失败。
///
/// 仅捕获「同步 build 期」异常：pumpWidget 渲染目标页 → 固定 pump 若干帧。
/// 结尾 pumpWidget(SizedBox) 卸载页面，触发各 State.dispose() 取消其
/// 订阅/定时器，规避 teardown 的 `Timer still pending` 不变量失败。
Future<Object?> renderRoute(WidgetTester tester, SmokeRoute route) async {
  if (route.name == 'map_location_picker') {
    final previous = WebViewPlatform.instance;
    WebViewPlatform.instance = FakeWebViewPlatform();
    if (previous != null) {
      addTearDown(() => WebViewPlatform.instance = previous);
    }
  }
  final container = ProviderContainer(
    overrides: [
      billingProvider.overrideWith(_SmokeBillingNotifier.new),
      talkRecordRecordingRuntimeProvider.overrideWith(
        (ref) => Completer<TalkRecordRecordingCoordinator>().future,
      ),
      // Route smoke never inspects real local audio or invokes capture runtime.
      talkRecordPendingAccountProvider.overrideWithValue(
        const TalkRecordAccount('http://127.0.0.1', ''),
      ),
    ],
  );

  // 每个用例独立 navigatorKey + 直接落在目标路由（无 splash）
  final router = createAppRouter(
    initialLocation: route.extra == null ? route.location : '/welcome',
    navigatorKeyOverride: GlobalKey<NavigatorState>(),
  );

  if (route.extra != null) router.go(route.location, extra: route.extra);
  ThemeManager.instance.setProviderContainer(container);

  Object? captured;

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: buildRouterApp(router),
    ),
  );

  // 固定帧 pump —— 绝不 pumpAndSettle（页面 initState 异步加载会挂死）
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
  captured = tester.takeException();
  captured ??= _targetRenderError(tester, route, router);

  // 卸载页面树：触发 State.dispose 取消页面自身的订阅/定时器
  await tester.pumpWidget(const SizedBox.shrink());

  // 清理失败必须使测试失败，不能被解释为路由渲染通过。
  // Cleanup failures must fail the test rather than certify the route.
  try {
    container.dispose();
  } finally {
    ThemeManager.instance.dispose();
    router.dispose();
  }

  // A blocked route can initialize the home page's process-wide queue.
  // Release its synthetic test state before Flutter checks pending timers.
  PersistentMessageQueue.to.dispose();

  // 冲刷本页遗留的一次性定时器（Future.delayed 等），把泄漏限制在本用例内。
  await tester.pump(const Duration(seconds: 5));

  if (route.name.startsWith('live_room_')) {
    // EventChannel 取消订阅需要宿主事件循环完成原生释放回调。
    await tester.runAsync(() async {
      await Future<void>.delayed(Duration.zero);
    });
    await tester.pump();
  }
  // The test owns the app-wide reconnect timer beyond page disposal.
  await WebSocketService.instanceOrNull?.closeSocket(permanent: true);
  return captured;
}

Object? _targetRenderError(
  WidgetTester tester,
  SmokeRoute route,
  GoRouter router,
) {
  final targets = switch (route.name) {
    'map_location_picker' => <Type>[MapLocationPicker],
    'live_room_publisher' => <Type>[PublisherPage],
    'live_room_subscriber' => <Type>[SubscriberPage],
    'group_announcement' => <Type>[GroupAnnouncementPage],
    'organization_announcement' => <Type>[EnterpriseAnnouncementDetailRoute],
    'feedback_detail' => <Type>[FeedbackDetailPage],
    'qrcode_group' => <Type>[GroupQrCodePage],
    'qrcode_channel' => <Type>[ChannelQrCodePage],
    'account_security' => <Type>[AccountSecurityPage],
    'qrcode' || 'qrcode_user' => <Type>[UserQrCodePage],
    'chat' => <Type>[ChatPage],
    'send_to' => <Type>[SendToPage],
    'group_detail' => <Type>[GroupDetailPage],
    'group_file' => <Type>[GroupFilePage],
    'workspace_members' => <Type>[WorkspaceMembersPage],
    'profile' => <Type>[ProfilePage],
    'bottom_navigation' => <Type>[BottomNavigationPage],
    'sign_in' => <Type>[LoginPage, WebLoginPage],
    'settings' => <Type>[SettingPage],
    'moment_feed' => <Type>[MomentFeedPage],
    'moment_create' => <Type>[MomentCreatePage],
    'moment_detail' => <Type>[MomentDetailPage],
    'people_nearby' => <Type>[PeopleNearbyPage],
    'talk_record_card_locator' => <Type>[TalkRecordDetailPage],
    'organization_attachments' => <Type>[OrganizationAttachmentsPage],
    _ => <Type>[],
  };
  final actualPath = router.routeInformationProvider.value.uri.path;
  final expectedPath = route.name == 'qrcode'
      ? '/qrcode/user'
      : Uri.parse(route.expectedLocation ?? route.location).path;
  final expectedName = route.name == 'qrcode'
      ? 'qrcode_user'
      : route.expectedRouteName ?? route.name;
  final targetCount = targets.fold<int>(
    0,
    (count, type) => count + find.byType(type).evaluate().length,
  );
  final matches = router.routerDelegate.currentConfiguration.matches;
  final matchedName = matches.isEmpty
      ? null
      : (matches.last.route as GoRoute).name;
  if ((targets.isEmpty || targetCount == 1) &&
      (route.name == 'splash' ||
          (actualPath == expectedPath && matchedName == expectedName)) &&
      find.byType(ErrorWidget).evaluate().isEmpty &&
      find.text('Page not found').evaluate().isEmpty) {
    return null;
  }
  return StateError(
    '${route.name}: expected $targets at $expectedPath, got $actualPath',
  );
}

/// 账单页 initState 会同时拉取套餐与订阅；烟雾测试只验证渲染，不应连接真实
/// API。覆盖这两个入口，仍保留页面、路由及 Provider 的真实构建路径。
class _SmokeBillingNotifier extends BillingNotifier {
  @override
  BillingState build() => const BillingState();

  @override
  Future<void> loadPlans() async {}

  @override
  Future<void> loadSubscription() async {}
}

// ---------------------------------------------------------------------------
// 网络拦截 / HTTP stubbing —— 所有请求即时返回空 200，避免挂起 Future
// ---------------------------------------------------------------------------

class _SmokeHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _SmokeHttpClient();
}

class _SmokeHttpClient implements HttpClient {
  @override
  bool autoUncompress = true;
  @override
  Duration? connectionTimeout;
  @override
  Duration idleTimeout = const Duration(seconds: 15);
  @override
  int? maxConnectionsPerHost;
  @override
  String? userAgent;

  Future<HttpClientRequest> _request(Uri url) async =>
      _SmokeHttpClientRequest(url);

  @override
  Future<HttpClientRequest> open(
    String method,
    String host,
    int port,
    String path,
  ) => _request(Uri(scheme: 'https', host: host, port: port, path: path));
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) => _request(url);
  @override
  Future<HttpClientRequest> get(String host, int port, String path) =>
      _request(Uri(scheme: 'https', host: host, port: port, path: path));
  @override
  Future<HttpClientRequest> getUrl(Uri url) => _request(url);
  @override
  Future<HttpClientRequest> post(String host, int port, String path) =>
      _request(Uri(scheme: 'https', host: host, port: port, path: path));
  @override
  Future<HttpClientRequest> postUrl(Uri url) => _request(url);
  @override
  Future<HttpClientRequest> put(String host, int port, String path) =>
      _request(Uri(scheme: 'https', host: host, port: port, path: path));
  @override
  Future<HttpClientRequest> putUrl(Uri url) => _request(url);
  @override
  Future<HttpClientRequest> delete(String host, int port, String path) =>
      _request(Uri(scheme: 'https', host: host, port: port, path: path));
  @override
  Future<HttpClientRequest> deleteUrl(Uri url) => _request(url);
  @override
  Future<HttpClientRequest> patch(String host, int port, String path) =>
      _request(Uri(scheme: 'https', host: host, port: port, path: path));
  @override
  Future<HttpClientRequest> patchUrl(Uri url) => _request(url);
  @override
  Future<HttpClientRequest> head(String host, int port, String path) =>
      _request(Uri(scheme: 'https', host: host, port: port, path: path));
  @override
  Future<HttpClientRequest> headUrl(Uri url) => _request(url);

  @override
  void close({bool force = false}) {}

  // 其余回调/认证接口在 smoke 测试中无需实现
  @override
  set authenticate(
    Future<bool> Function(Uri url, String scheme, String? realm)? f,
  ) {}
  @override
  set authenticateProxy(
    Future<bool> Function(String host, int port, String scheme, String? realm)?
    f,
  ) {}
  @override
  void addCredentials(
    Uri url,
    String realm,
    HttpClientCredentials credentials,
  ) {}
  @override
  void addProxyCredentials(
    String host,
    int port,
    String realm,
    HttpClientCredentials credentials,
  ) {}
  @override
  set connectionFactory(
    Future<ConnectionTask<Socket>> Function(
      Uri url,
      String? proxyHost,
      int? proxyPort,
    )?
    f,
  ) {}
  @override
  set findProxy(String Function(Uri url)? f) {}
  @override
  set keyLog(void Function(String line)? callback) {}
  @override
  set badCertificateCallback(
    bool Function(X509Certificate cert, String host, int port)? callback,
  ) {}
}

class _SmokeHttpClientRequest implements HttpClientRequest {
  _SmokeHttpClientRequest(this.uri);
  @override
  final Uri uri;
  @override
  final HttpHeaders headers = _SmokeHttpHeaders();

  @override
  Future<HttpClientResponse> close() async => _SmokeHttpClientResponse(
    body: uri.host == 'restapi.amap.com'
        ? utf8.encode('{"status":"1","pois":[]}')
        : _isImageUri(uri)
        ? _kOnePxTransparentPng
        : const <int>[],
    contentType: uri.host == 'restapi.amap.com' ? 'application/json' : null,
  );
  @override
  Future<HttpClientResponse> get done async => close();

  @override
  void add(List<int> data) {}
  @override
  void write(Object? object) {}
  @override
  void writeln([Object? object = '']) {}
  @override
  void writeCharCode(int charCode) {}
  @override
  void writeAll(Iterable<dynamic> objects, [String separator = '']) {}
  @override
  void addError(Object error, [StackTrace? stackTrace]) {}
  @override
  Future<void> addStream(Stream<List<int>> stream) async {}
  @override
  Future<void> flush() async {}
  @override
  bool bufferOutput = true;
  @override
  int contentLength = -1;
  @override
  Encoding encoding = utf8;
  @override
  bool followRedirects = true;
  @override
  int maxRedirects = 5;
  @override
  bool persistentConnection = true;
  @override
  String method = 'GET';
  @override
  List<Cookie> get cookies => <Cookie>[];
  @override
  HttpConnectionInfo? get connectionInfo => null;
  @override
  void abort([Object? exception, StackTrace? stackTrace]) {}
}

/// 1×1 透明 PNG：图片类 URL 返回它，让 cached_network_image 一次解码成功，
/// 避免「空 200 → 解码失败 → 内部重试 Timer」在 testWidgets 结束时挂起。
const List<int> _kOnePxTransparentPng = <int>[
  0x89,
  0x50,
  0x4E,
  0x47,
  0x0D,
  0x0A,
  0x1A,
  0x0A,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x48,
  0x44,
  0x52,
  0x00,
  0x00,
  0x00,
  0x01,
  0x00,
  0x00,
  0x00,
  0x01,
  0x08,
  0x06,
  0x00,
  0x00,
  0x00,
  0x1F,
  0x15,
  0xC4,
  0x89,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x44,
  0x41,
  0x54,
  0x78,
  0x9C,
  0x62,
  0x00,
  0x01,
  0x00,
  0x00,
  0x05,
  0x00,
  0x01,
  0x0D,
  0x0A,
  0x2D,
  0xB4,
  0x00,
  0x00,
  0x00,
  0x00,
  0x49,
  0x45,
  0x4E,
  0x44,
  0xAE,
  0x42,
  0x60,
  0x82,
];

bool _isImageUri(Uri url) {
  final path = url.path.toLowerCase();
  return path.endsWith('.png') ||
      path.endsWith('.jpg') ||
      path.endsWith('.jpeg') ||
      path.endsWith('.gif') ||
      path.endsWith('.webp');
}

class _SmokeHttpClientResponse extends Stream<List<int>>
    implements HttpClientResponse {
  _SmokeHttpClientResponse({this.body = const <int>[], String? contentType})
    : headers = _SmokeHttpHeaders(contentType: contentType);
  final List<int> body;
  @override
  int statusCode = 200;
  @override
  String reasonPhrase = 'OK';
  @override
  int get contentLength => body.length;
  @override
  final HttpHeaders headers;
  @override
  HttpClientResponseCompressionState get compressionState =>
      HttpClientResponseCompressionState.notCompressed;
  @override
  bool get isRedirect => false;
  @override
  bool get persistentConnection => false;
  @override
  List<Cookie> get cookies => <Cookie>[];
  @override
  List<RedirectInfo> get redirects => <RedirectInfo>[];
  @override
  HttpConnectionInfo? get connectionInfo => null;
  @override
  X509Certificate? get certificate => null;

  @override
  StreamSubscription<List<int>> listen(
    void Function(List<int> event)? onData, {
    Function? onError,
    void Function()? onDone,
    bool? cancelOnError,
  }) {
    // 图片占位响应体流出 PNG 字节；其余仍为空响应体
    if (body.isEmpty) {
      return const Stream<List<int>>.empty().listen(
        onData,
        onError: onError,
        onDone: onDone,
        cancelOnError: cancelOnError,
      );
    }
    return Stream<List<int>>.fromIterable(<List<int>>[body]).listen(
      onData,
      onError: onError,
      onDone: onDone,
      cancelOnError: cancelOnError,
    );
  }

  @override
  Future<HttpClientResponse> redirect([
    String? method,
    Uri? url,
    bool? followLoops,
  ]) async => this;
  @override
  Future<Socket> detachSocket() => throw UnsupportedError('smoke stub');
}

// utf8 来自 dart:convert

class _SmokeHttpHeaders implements HttpHeaders {
  _SmokeHttpHeaders({String? contentType}) {
    if (contentType != null) {
      set(HttpHeaders.contentTypeHeader, contentType);
      this.contentType = ContentType.parse(contentType);
    }
  }
  final Map<String, List<String>> _h = {};
  @override
  bool chunkedTransferEncoding = false;
  @override
  int contentLength = 0;
  @override
  ContentType? contentType;
  @override
  DateTime? date;
  @override
  DateTime? expires;
  @override
  String? host;
  @override
  DateTime? ifModifiedSince;
  @override
  bool persistentConnection = false;
  @override
  int? port;

  @override
  List<String>? operator [](String name) => _h[name.toLowerCase()];
  @override
  void add(String name, Object value, {bool preserveHeaderCase = false}) =>
      _h.putIfAbsent(name.toLowerCase(), () => []).add('$value');
  @override
  void set(String name, Object value, {bool preserveHeaderCase = false}) =>
      _h[name.toLowerCase()] = ['$value'];
  @override
  void remove(String name, Object value) {}
  @override
  void removeAll(String name) => _h.remove(name.toLowerCase());
  @override
  void forEach(void Function(String name, List<String> values) action) =>
      _h.forEach(action);
  @override
  void noFolding(String name) {}
  @override
  void clear() => _h.clear();
  @override
  String? value(String name) => _h[name.toLowerCase()]?.first;
}
