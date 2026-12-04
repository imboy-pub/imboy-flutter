import 'dart:convert';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/enterprise_oa/enterprise_oa_runtime_config.dart';
import 'package:imboy/modules/enterprise_oa/domain/oa_login_attempt.dart';
import 'package:imboy/modules/enterprise_oa/presentation/enterprise_workbench_page.dart';
import 'package:imboy/modules/enterprise_oa/presentation/oa_login_page.dart';
import 'package:imboy/service/deep_link_router_bridge.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/storage_secure.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// FL09 / ADR-000-15 G-8（属主拍板 2026-12-03）：OA 入站登录全平台放开后的
/// 平台矩阵测试。
///
/// - 跳转腿：`_start` 平台门移除后，Android/iOS/macOS 均可达且 PKCE launch
///   合同不变（state/S256 challenge/redirect_uri/verifier 不出本机）；
///   Web 在测试虚拟机 `kIsWeb` 恒 false 无法真跳，但门内已无任何平台分支
///   （结构同 iOS/macOS 同一路径），Web 新标签页跳转由 url_launcher_web 承接。
/// - 回跳腿：`DeepLinkRouterBridge` Dart 侧平台中立（Android/iOS/macOS 消费
///   `imboy/deep_link`）；iOS/macOS 原生转发尚未落地（EXTERNAL_BLOCKED），
///   本组测试钉住：原生转发落地即全通、缺失时 no-op 不炸、host 守卫随平台
///   一致生效。Web 回跳（imboy:// 自定义 scheme 无法回跳进浏览器）同样
///   EXTERNAL_BLOCKED，见 RESULTS/FL09/receipt.md。
/// - fail-closed：`inboundLoginEnabled` 配置门不因平台放开而放水。
/// - ADR-000-17（属主 2026-12-04 拍板，OA 部署侧方向授权）：Web 回跳腿
///   客户端合同落地——redirect_uri 平台参数化（Web 由运行时 origin 派生，
///   零新增 dart-define；非 Web 字节不动）+ `callbackTicket` Web 分支
///   exact-origin 校验（既有七项 fail-closed 不变式逐字保留）。OA 部署侧
///   注册 Web 回跳目标与真实浏览器端到端仍属 EXTERNAL/QA 腿（FL08 合成
///   gate 同源代理拓扑承接）。
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final TestDefaultBinaryMessengerBinding binding =
      TestWidgetsFlutterBinding.instance;
  const deepChannel = MethodChannel('imboy/deep_link');

  EnterpriseOaRuntimeConfig enabledConfig() =>
      EnterpriseOaRuntimeConfig.fromMap(<String, dynamic>{
        'IMBOY_WL_OA_ORIGIN': 'https://oa.example',
        'IMBOY_WL_OA_APPLICATION_KEY': 'oa-source-key',
        'IMBOY_WL_OA_LOGIN_START_URI': 'https://oa.example/login',
      });

  /// 入站配置残缺（缺 start_uri）→ inboundLoginEnabled=false（fail-closed）。
  EnterpriseOaRuntimeConfig disabledConfig() =>
      EnterpriseOaRuntimeConfig.fromMap(<String, dynamic>{
        'IMBOY_WL_OA_ORIGIN': 'https://oa.example',
        'IMBOY_WL_OA_APPLICATION_KEY': 'oa-source-key',
      });

  Future<void> settle(WidgetTester tester) async {
    for (var turn = 0; turn < 100; turn++) {
      await tester.runAsync(() async {
        await Future<void>.delayed(const Duration(milliseconds: 1));
      });
      await tester.pump(const Duration(milliseconds: 10));
      if (find.byType(CupertinoActivityIndicator).evaluate().isEmpty) break;
    }
    await tester.pumpAndSettle();
  }

  GoRouter probeRouter() => GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, _) => const Text('home-probe')),
      GoRoute(
        path: '/oa/login',
        builder: (_, _) => const Text('oa-callback-landed'),
      ),
    ],
  );

  /// 桥的 consumeInitialLink 会 await push 完成（路由 pop 才返回），
  /// 直接 await 会悬挂；且 mock channel 全程微任务驱动、无真 I/O，
  /// 不需要 runAsync。fire-and-forget + FakeAsync 泵帧轮询 + pop 收尾。
  Future<void> consumeAndLand(WidgetTester tester, GoRouter router) async {
    final consuming = DeepLinkRouterBridge.consumeInitialLink(router);
    for (
      var i = 0;
      i < 40 && find.text('oa-callback-landed').evaluate().isEmpty;
      i++
    ) {
      await tester.pump(const Duration(milliseconds: 10));
    }
    expect(
      find.text('oa-callback-landed'),
      findsOneWidget,
      reason: 'OA 回调应落地 /oa/login 探针路由',
    );
    expect(router.canPop(), isTrue, reason: 'push 后必须可 pop');
    router.pop();
    await tester.pumpAndSettle();
    await consuming.timeout(
      const Duration(seconds: 5),
      onTimeout: () => throw StateError('consumeInitialLink pop 后未 settle'),
    );
    expect(find.text('home-probe'), findsOneWidget);
  }

  /// 热启动链路（watchIncomingLinks）：channel handler 同样 await push，
  /// handlePlatformMessage 不 await，泵帧轮询落地后 pop 收尾。
  Future<void> deliverAndLand(
    WidgetTester tester,
    GoRouter router,
    MethodCall call,
  ) async {
    binding.defaultBinaryMessenger.handlePlatformMessage(
      deepChannel.name,
      const StandardMethodCodec().encodeMethodCall(call),
      (data) {},
    );
    for (
      var i = 0;
      i < 40 && find.text('oa-callback-landed').evaluate().isEmpty;
      i++
    ) {
      await tester.pump(const Duration(milliseconds: 10));
    }
    expect(
      find.text('oa-callback-landed'),
      findsOneWidget,
      reason: 'onDeepLink 推送应落地 /oa/login 探针路由',
    );
    expect(router.canPop(), isTrue, reason: 'push 后必须可 pop');
    router.pop();
    await tester.pumpAndSettle();
    expect(find.text('home-probe'), findsOneWidget);
  }

  String oaCallback({String host = 'imboy.pub'}) =>
      'imboy://$host/oa/login?state=synthetic-state&ticket=${'t' * 43}';

  // ==================== 跳转腿：平台矩阵 start 可达性 ====================
  for (final platform in <TargetPlatform>[
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    testWidgets('G-8 平台门移除后 start 在 $platform 可达且 PKCE launch 合同不变', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      await StorageService.init();
      FlutterSecureStorage.setMockInitialValues({});
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      Uri? launched;
      await tester.pumpWidget(
        TranslationProvider(
          child: CupertinoApp(
            home: OaLoginPage(
              callback: Uri.parse('/oa/login'),
              config: enabledConfig(),
              deviceInfo: () async => {'did': 'matrix-device'},
              launch: (uri) async {
                launched = uri;
                return true;
              },
            ),
          ),
        ),
      );
      await settle(tester);
      expect(find.byType(CupertinoActivityIndicator), findsNothing);
      await tester.runAsync(
        () => tester.tap(find.byType(CupertinoButton).first),
      );
      await settle(tester);
      expect(launched, isNotNull, reason: '$platform start 必须发出跳转');
      final uri = launched!;
      expect(uri.scheme, 'https');
      expect(uri.host, 'oa.example');
      expect(uri.queryParameters['redirect_uri'], 'imboy://imboy.pub/oa/login');
      expect(uri.queryParameters['code_challenge_method'], 'S256');
      expect(uri.queryParameters['code_verifier'], isNull);
      final raw = await StorageSecureService.to.read(
        key: 'oa_inbound_login_attempt',
      );
      expect(raw, isNotNull, reason: '$platform start 必须先落 attempt');
      final attempt = OaLoginAttempt.fromJson(
        (jsonDecode(raw!) as Map<String, dynamic>)['attempt']
            as Map<String, dynamic>,
      );
      expect(attempt.state, uri.queryParameters['state']);
      expect(attempt.deviceId, 'matrix-device');
      expect(uri.queryParameters['code_challenge'], attempt.challenge);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  // ==================== fail-closed：配置残缺不因平台放开而放水 ====================
  for (final platform in <TargetPlatform>[
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    testWidgets('inboundLoginEnabled=false 时 $platform start 诚实失败且零跳转', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      await StorageService.init();
      FlutterSecureStorage.setMockInitialValues({});
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      var launched = 0;
      await tester.pumpWidget(
        TranslationProvider(
          child: CupertinoApp(
            home: OaLoginPage(
              callback: Uri.parse('/oa/login'),
              config: disabledConfig(),
              deviceInfo: () async => {'did': 'matrix-device'},
              launch: (uri) async {
                launched++;
                return true;
              },
            ),
          ),
        ),
      );
      await settle(tester);
      await tester.runAsync(
        () => tester.tap(find.byType(CupertinoButton).first),
      );
      await settle(tester);
      expect(launched, 0, reason: '配置残缺的部署在任何平台都不得外跳');
      expect(find.text(t.enterpriseOa.statusErrorHint), findsOneWidget);
      expect(
        await StorageSecureService.to.read(key: 'oa_inbound_login_attempt'),
        isNull,
      );
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  // ==================== 回跳腿：DeepLinkRouterBridge 平台中立 ====================
  for (final platform in <TargetPlatform>[
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    testWidgets(
      'consumeInitialLink 在 $platform 落地 OA 回调（Android 既有链回归 + iOS/macOS 原生落地即通）',
      (tester) async {
        debugDefaultTargetPlatformOverride = platform;
        addTearDown(() => debugDefaultTargetPlatformOverride = null);
        final router = probeRouter();
        addTearDown(router.dispose);
        binding.defaultBinaryMessenger.setMockMethodCallHandler(
          deepChannel,
          (call) async => call.method == 'getInitialLink' ? oaCallback() : null,
        );
        addTearDown(
          () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
            deepChannel,
            null,
          ),
        );
        await tester.pumpWidget(
          TranslationProvider(child: CupertinoApp.router(routerConfig: router)),
        );
        await tester.pump();
        await consumeAndLand(tester, router);
      },
    );

    testWidgets('外来 host 的 /oa/login 回调在 $platform 被桥守卫拒绝', (tester) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final router = probeRouter();
      addTearDown(router.dispose);
      binding.defaultBinaryMessenger.setMockMethodCallHandler(
        deepChannel,
        (call) async => call.method == 'getInitialLink'
            ? oaCallback(host: 'evil.example')
            : null,
      );
      addTearDown(
        () => binding.defaultBinaryMessenger.setMockMethodCallHandler(
          deepChannel,
          null,
        ),
      );
      await tester.pumpWidget(
        TranslationProvider(child: CupertinoApp.router(routerConfig: router)),
      );
      await tester.pump();
      await tester.runAsync(
        () => DeepLinkRouterBridge.consumeInitialLink(router).timeout(
          const Duration(seconds: 5),
          onTimeout: () => throw StateError('拒绝路径不应 await push'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('home-probe'), findsOneWidget);
      expect(find.text('oa-callback-landed'), findsNothing);
    });
  }

  testWidgets('iOS/macOS 原生转发缺失时桥 no-op（EXTERNAL_BLOCKED 腿的诚实现状）', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final router = probeRouter();
    addTearDown(router.dispose);
    // 不注册 'imboy/deep_link' mock：invokeMethod 抛 MissingPluginException
    // → 桥必须吞掉并保持 no-op（与旧 Android 壳未注册语义一致）。
    await tester.pumpWidget(
      TranslationProvider(child: CupertinoApp.router(routerConfig: router)),
    );
    await tester.pump();
    await tester.runAsync(
      () => DeepLinkRouterBridge.consumeInitialLink(router).timeout(
        const Duration(seconds: 5),
        onTimeout: () => throw StateError('MissingPluginException 未被吞掉'),
      ),
    );
    DeepLinkRouterBridge.watchIncomingLinks(router);
    await tester.pumpAndSettle();
    expect(find.text('home-probe'), findsOneWidget);
    expect(find.text('oa-callback-landed'), findsNothing);
  });

  testWidgets('watchIncomingLinks 热启动 push OA 回调（iOS 新消费平台）', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final router = probeRouter();
    addTearDown(router.dispose);
    await tester.pumpWidget(
      TranslationProvider(child: CupertinoApp.router(routerConfig: router)),
    );
    await tester.pump();
    DeepLinkRouterBridge.watchIncomingLinks(router);
    await deliverAndLand(
      tester,
      router,
      MethodCall('onDeepLink', oaCallback()),
    );
  });

  // ==================== ADR-000-17：Web 回跳合同（redirect 派生 + exact-origin + 七项不变式） ====================
  // 说明：VM 测试 kIsWeb 恒 false，页面级 Web 行为无法真跑；本组以
  // `webRedirectUri` / `launchUri(redirectUri:)` / `callbackTicket(webOrigin:)`
  // 三个注入式纯合同面钉住 ADR-000-17——页面内 Web 分支仅为
  // `kIsWeb ? 派生 : null` 的一行条件（oa_login_page.dart 两处）。
  final webNow = DateTime.now();
  final webTicket = 't' * 43;
  final validWebQuery = 'state=web-branch-state&ticket=$webTicket';
  OaLoginAttempt webAttempt() => OaLoginAttempt(
    state: 'web-branch-state',
    verifier: 'v' * 43,
    intent: 'login',
    createdAt: webNow,
  );

  /// exact-origin 回调构造（默认全合法；负例逐字段破坏）。
  String webCallback(
    String query, {
    String scheme = 'https',
    String host = 'app.example.com',
    int? port,
    String path = '/oa/login',
    String fragment = '',
  }) => '$scheme://$host${port == null ? '' : ':$port'}$path?$query$fragment';

  group('ADR-000-17 redirect_uri 平台参数化', () {
    test('Web 生产形态：https origin 派生 <origin>/oa/login（无 query/fragment）', () {
      final redirect = OaLoginAttempt.webRedirectUri(
        Uri.parse('https://app.example.com'),
      );
      expect(redirect.toString(), 'https://app.example.com/oa/login');
      expect(redirect.hasQuery, isFalse);
      expect(redirect.hasFragment, isFalse);
    });

    test('QA 同源代理拓扑：显式端口的 http origin 端口保留', () {
      expect(
        OaLoginAttempt.webRedirectUri(Uri.parse('http://127.0.0.1:8000'))
            .toString(),
        'http://127.0.0.1:8000/oa/login',
      );
    });

    test('基址携带路径/query/fragment（Uri.base 真实形态）时仅取 origin 三元组', () {
      expect(
        OaLoginAttempt.webRedirectUri(
          Uri.parse('https://app.example.com/oa/login?ticket=x&state=y#z'),
        ).toString(),
        'https://app.example.com/oa/login',
      );
    });

    test('非 web origin（非 http(s) scheme / 空 host）派生抛错（fail-closed：宁可不跳不发 imboy 形态）', () {
      expect(
        () => OaLoginAttempt.webRedirectUri(Uri.parse('ftp://app.example.com')),
        throwsArgumentError,
      );
      expect(
        () => OaLoginAttempt.webRedirectUri(Uri.parse('https://')),
        throwsArgumentError,
      );
    });

    test('launchUri 缺省 redirect_uri = FL01 冻结值（非 Web 平台字节不动锚）', () {
      final launch = webAttempt().launchUri(
        Uri.parse('https://oa.example/login?source=im'),
      );
      expect(
        launch.queryParameters['redirect_uri'],
        'imboy://imboy.pub/oa/login',
      );
      expect(launch.queryParameters['source'], 'im');
    });

    test(
      'launchUri 注入 Web 派生值：redirect_uri=派生值，PKCE 其余字段不变且 verifier 不出本机',
      () {
        final attempt = webAttempt();
        final launch = attempt.launchUri(
          Uri.parse('https://oa.example/login?source=im'),
          redirectUri: OaLoginAttempt.webRedirectUri(
            Uri.parse('https://app.example.com'),
          ),
        );
        expect(
          launch.queryParameters['redirect_uri'],
          'https://app.example.com/oa/login',
        );
        expect(launch.queryParameters['state'], attempt.state);
        expect(launch.queryParameters['code_challenge_method'], 'S256');
        expect(launch.queryParameters['code_challenge'], attempt.challenge);
        expect(launch.queryParameters['code_verifier'], isNull);
        expect(launch.queryParameters['intent'], 'login');
        expect(launch.queryParameters['source'], 'im');
      },
    );
  });

  group('ADR-000-17 callbackTicket Web 分支（exact-origin + 七项不变式）', () {
    final webOrigin = Uri.parse('https://app.example.com');

    test('exact-origin https 回调（生产形态）通过并返回 ticket', () {
      expect(
        webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery)),
          webNow,
          webOrigin: webOrigin,
        ),
        webTicket,
      );
    });

    test('exact-origin http 回调（QA 同源代理拓扑）通过', () {
      expect(
        webAttempt().callbackTicket(
          Uri.parse(
            webCallback(
              validWebQuery,
              scheme: 'http',
              host: '127.0.0.1',
              port: 8000,
            ),
          ),
          webNow,
          webOrigin: Uri.parse('http://127.0.0.1:8000'),
        ),
        webTicket,
      );
    });

    test('显式默认端口与 origin 规范端口等价（effectivePort origin 级比较）', () {
      expect(
        webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery, port: 443)),
          webNow,
          webOrigin: webOrigin,
        ),
        webTicket,
      );
    });

    test('冻结 imboy 形态在 Web 分支仍接受（既有不变式全保留）', () {
      expect(
        webAttempt().callbackTicket(
          Uri.parse('imboy://imboy.pub/oa/login?$validWebQuery'),
          webNow,
          webOrigin: webOrigin,
        ),
        webTicket,
      );
    });

    test('跨源 host 回调拒绝（exact-origin 负例）', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery, host: 'evil.example')),
          webNow,
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('同源子域仿冒（非 exact 相等）拒绝', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery, host: 'xapp.example.com')),
          webNow,
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('同 host 异端口拒绝', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery, port: 8443)),
          webNow,
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('同 host 异 scheme（http 冒充 https origin）拒绝', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery, scheme: 'http')),
          webNow,
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('外来 host 的 imboy 形态在 Web 分支仍拒绝（冻结 host 校验不变）', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse('imboy://evil.example/oa/login?$validWebQuery'),
          webNow,
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('webOrigin 非法（非 http(s) scheme）时 Web 分支不放水', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery)),
          webNow,
          webOrigin: Uri.parse('ftp://app.example.com'),
        ),
        throwsFormatException,
      );
    });

    test('webOrigin 缺省（原生路径）不接受 https 形态（非 Web 字节不动）', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery)),
          webNow,
        ),
        throwsFormatException,
      );
    });

    test('不变式① attempt 10 分钟有效窗：exact-origin 回调过期拒绝', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery)),
          webNow.add(const Duration(minutes: 10)),
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('不变式② 路径恒 /oa/login：exact-origin 异路径拒绝', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery, path: '/other')),
          webNow,
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('不变式③ 禁 fragment：exact-origin 带 fragment 拒绝', () {
      expect(
        () => webAttempt().callbackTicket(
          Uri.parse(webCallback(validWebQuery, fragment: '#frag')),
          webNow,
          webOrigin: webOrigin,
        ),
        throwsFormatException,
      );
    });

    test('不变式⑥ state 单值精确匹配：伪造/重复/缺失 state 拒绝', () {
      final cases = [
        'state=forged&ticket=$webTicket',
        'state=web-branch-state&state=web-branch-state&ticket=$webTicket',
        'ticket=$webTicket',
      ];
      for (final query in cases) {
        expect(
          () => webAttempt().callbackTicket(
            Uri.parse(webCallback(query)),
            webNow,
            webOrigin: webOrigin,
          ),
          throwsFormatException,
          reason: query,
        );
      }
    });

    test('不变式⑦ ticket 单值 43 字符 base64url 且无 code_verifier：违例拒绝', () {
      final cases = [
        'state=web-branch-state&ticket=$webTicket&ticket=$webTicket',
        'state=web-branch-state&ticket=short',
        'state=web-branch-state&ticket=${'a' * 42}+',
        'state=web-branch-state&ticket=$webTicket&code_verifier=external',
      ];
      for (final query in cases) {
        expect(
          () => webAttempt().callbackTicket(
            Uri.parse(webCallback(query)),
            webNow,
            webOrigin: webOrigin,
          ),
          throwsFormatException,
          reason: query,
        );
      }
    });
  });

  // ==================== 工作台 OA 入站登录入口（跳转腿 UI 面） ====================
  for (final platform in <TargetPlatform>[
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  ]) {
    testWidgets('G-8 后工作台 OA 入站登录入口在 $platform 渲染（inbound 配置齐备）', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: EnterpriseWorkbenchPage(
                entries: [enabledConfig()],
                accountKey: 'synthetic-account',
                organizationId: '1',
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.text(t.enterpriseOa.confirmLink), findsOneWidget);
      expect(
        find.byKey(const ValueKey('workbench-apps-entry')),
        findsOneWidget,
      );
    });
    testWidgets('inbound 配置残缺时工作台 OA 入口在 $platform 保持隐藏（fail-closed）', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = platform;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      await tester.pumpWidget(
        TranslationProvider(
          child: MaterialApp(
            home: Scaffold(
              body: EnterpriseWorkbenchPage(
                entries: [disabledConfig()],
                accountKey: 'synthetic-account',
                organizationId: '1',
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.text(t.enterpriseOa.confirmLink), findsNothing);
      expect(
        find.byKey(const ValueKey('workbench-apps-entry')),
        findsOneWidget,
      );
    });
  }
}
