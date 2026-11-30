// test/unit_test/component/ui/flutter_chat_media_ui_context_test.dart
//
// 冲突并集解决（A4 rebase onto task/flyer-chat-v3/integration@345091c08）：
// 本文件在三方合并中承载两股改动——
//   * A2（e70b46442）：audio 用例重指向 IMBoy AudioMessageBuilder
//     （真实媒体基础设施：账号缓存 seed、波形 channel mock、播放异常吞噬）；
//   * A4（4ab7c0a7f）：ChatUiMediaBridge 接线合同用例（占位零网络/精确
//     委托/registry reset）。
// 原文件里的 FlyerChatVideoMessage 真路由用例随 flyer_chat_video_message
// 包删除而不可编译，真实视频行为覆盖已由 A3 的
// test/unit_test/component/chat/video_message_builder_test.dart 承接，
// 故此处仅保留其基础设施中被 audio 用例复用的部分。
// 注：A4 接线收口提交将改 chat_page 直调 A2/A3 builder（bridge 退役），
// 届时 bridge 用例随之移除，见 chat_ui_media_bridge.dart 退役说明。

import 'dart:io';
import 'dart:typed_data';

import 'package:cross_cache/cross_cache.dart';
import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/services.dart' show MethodCall, MethodChannel;
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/chat/chat_ui_media_bridge.dart';
import 'package:imboy/component/chat/message_audio_builder_mobile.dart'
    as owned_audio;
import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/account_media_cache_store.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/theme/providers/theme_provider.dart';
import 'package:imboy/theme/theme_manager.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _audioChannel = MethodChannel('simform_audio_waveforms_plugin/methods');
const _signature =
    'X-Amz-Algorithm=AWS4-HMAC-SHA256&'
    'X-Amz-Credential=synthetic&X-Amz-Signature=synthetic';
const _audioUrl = 'https://media.example.test/voice.m4a?$_signature';
final _mediaBytes = Uint8List.fromList([1, 4, 9, 16, 25, 36, 49, 64]);

class _MediaPaths extends PathProviderPlatform {
  _MediaPaths(this.root);
  final Directory root;

  @override
  Future<String?> getApplicationCachePath() async => '${root.path}/cache';

  @override
  Future<String?> getTemporaryPath() async => '${root.path}/temp';
}

class _NoNetwork extends HttpOverrides {
  int attempts = 0;

  @override
  HttpClient createHttpClient(SecurityContext? context) {
    attempts++;
    throw StateError('Media UI fixtures must use their owned local cache');
  }
}

Widget _host(ProviderContainer container, Widget child) {
  // This pinned Flyer fork uses the app's ThemeManager, not a ChatTheme lookup.
  // Supply the actual app provider plus only the extracted UI root/delegates.
  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      theme: container.read(themeProvider.notifier).currentTheme,
      locale: const Locale('zh', 'CN'),
      supportedLocales: const [Locale('zh', 'CN')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      home: Scaffold(
        body: Center(child: SizedBox(width: 360, child: child)),
      ),
    ),
  );
}

Widget _plainHost(Widget child) {
  return MaterialApp(
    theme: ThemeData.light(),
    home: Scaffold(
      body: Center(child: SizedBox(width: 320, child: child)),
    ),
  );
}

Future<void> _seedMedia(String url) async {
  final uri = Uri.parse(url);
  final resource = '${uri.scheme}://${uri.host}:${uri.port}${uri.path}';
  final cache = CrossCache();
  try {
    await cache.set(
      AccountMediaCacheStore.cacheKey(
        AccountLocalTaskOwner.capture(),
        resource,
      ),
      _mediaBytes,
    );
  } finally {
    cache.dispose();
  }
  // Finish real filesystem materialization in setUp's real async zone before
  // the widget starts its cache lookup inside FakeAsync.
  final file = await IMBoyCacheManager().getSingleFile(
    url,
    validateImageData: false,
  );
  expect(await file.readAsBytes(), orderedEquals(_mediaBytes));
}

Future<void> _waitForMedia(
  WidgetTester tester,
  bool Function() ready, {
  String phase = 'load its local fixture',
}) async {
  // The real account cache performs filesystem I/O outside FakeAsync. Yield to
  // that I/O and pump its FutureBuilder without waiting for an endless spinner.
  for (var attempt = 0; attempt < 200; attempt++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 16));
    if (ready()) return;
  }
  fail('The real media widget did not $phase');
}

void main() {
  late Directory temporary;
  late PathProviderPlatform previousPaths;
  late HttpOverrides? previousHttp;
  late _NoNetwork network;
  late ProviderContainer container;
  late ProviderSubscription<ThemeState> themeSubscription;
  final waveformCalls = <MethodCall>[];

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      Keys.currentUid: 'media-ui-owner',
      'theme_follow_system': false,
      'theme_is_dark_mode': true,
    });
    await StorageService.init();
    temporary = await Directory.systemTemp.createTemp('media-ui-context-');
    previousPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _MediaPaths(temporary);
    previousHttp = HttpOverrides.current;
    network = _NoNetwork();
    HttpOverrides.global = network;
    waveformCalls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_audioChannel, (call) async {
          waveformCalls.add(call);
          return switch (call.method) {
            'getDuration' => 15000,
            'extractWaveformData' => [0.1, 0.4, 0.8, 0.4, 0.1],
            'stopExtraction' => null,
            'preparePlayer' || 'stopPlayer' || 'releasePlayer' => true,
            _ => throw StateError(
              'Unexpected waveform operation: ${call.method}',
            ),
          };
        });
    container = ProviderContainer();
    themeSubscription = container.listen(themeProvider, (_, _) {});
    ThemeManager.instance.setProviderContainer(container);
    final notifier = container.read(themeProvider.notifier);
    await notifier.detectDynamicColorSupport();
    await notifier.loadThemePreference();
    await container.pump();
    await _seedMedia(_audioUrl);
    expect(network.attempts, 0);
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_audioChannel, null);
    HttpOverrides.global = previousHttp;
    PathProviderPlatform.instance = previousPaths;
    themeSubscription.close();
    container.dispose();
    ChatUiMediaBuilderRegistry.reset();
    await temporary.delete(recursive: true);
  });

  // A03 接管：audio 用例重指向 IMBoy 自有 AudioMessageBuilder
  //（flyer_chat_audio_message 依赖已删除）。错误呈现契约不同：
  // FlyerChatAudioMessage 用 ScaffoldMessenger SnackBar，IMBoy Builder
  // 捕获回调异常后经 AppLoading toast 呈现、保证不崩溃。
  testWidgets(
    'real audio playback error is swallowed by IMBoy AudioMessageBuilder',
    (tester) async {
      const message = AudioMessage(
        id: 'audio-ui-fixture',
        authorId: 'media-ui-owner',
        source: _audioUrl,
        duration: Duration(seconds: 15),
        // Already-played fixtures keep this UI boundary independent of SQLite.
        metadata: {'played': true, 'duration_ms': 15000},
      );
      String? playedPath;
      Duration? requestedDuration;
      var playRequests = 0;
      try {
        await tester.pumpWidget(
          _host(
            container,
            owned_audio.AudioMessageBuilder(
              type: 'C2C',
              user: const User(id: 'media-ui-owner', name: 'fixture'),
              audioMessage: message,
              onPlayPauseCore: (path, requested, duration) {
                expect(requested, same(message));
                playedPath = path;
                requestedDuration = duration;
                playRequests++;
                throw StateError('synthetic playback failure');
              },
            ),
          ),
        );
        await _waitForMedia(
          tester,
          () =>
              waveformCalls.any((call) => call.method == 'extractWaveformData'),
        );
        expect(find.byType(owned_audio.AudioMessageBuilder), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.tap(find.byType(owned_audio.AudioMessageBuilder));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        expect(playRequests, 1);
        expect(requestedDuration, const Duration(seconds: 15));
        expect(File(playedPath!).readAsBytesSync(), orderedEquals(_mediaBytes));
        // 回调抛出的 StateError 被 Builder 捕获（toast 呈现），不得冒泡崩溃
        expect(tester.takeException(), isNull);
        final context = tester.element(
          find.byType(owned_audio.AudioMessageBuilder),
        );
        expect(MaterialLocalizations.of(context).closeButtonTooltip, '关闭');
        expect(Theme.of(context).brightness, Brightness.dark);
        expect(network.attempts, 0);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump();
      }
    },
  );

  // ── A4：ChatUiMediaBridge 接线合同（占位零网络 / 精确委托 / reset） ──

  testWidgets('audio bridge 未注册工厂时渲染静态占位且零网络', (tester) async {
    const message = AudioMessage(
      id: 'audio-bridge-unwired',
      authorId: 'peer',
      source: 'chat/2026/11/audio.m4a',
      duration: Duration(seconds: 15),
    );
    await tester.pumpWidget(
      _plainHost(
        const ChatUiAudioMessageBridge(message: message, isSentByMe: false),
      ),
    );
    await tester.pump();

    expect(network.attempts, 0);
    expect(tester.takeException(), isNull);
    expect(
      find.bySemanticsLabel('audio builder pending A2 integration'),
      findsOneWidget,
      reason: 'A2 工厂注册前渲染可识别的诚实占位（Semantics label 可查）',
    );
  });

  testWidgets('audio bridge 注册工厂后精确委托（消息与 isSentByMe 透传）',
      (tester) async {
    const message = AudioMessage(
      id: 'audio-bridge-delegate',
      authorId: 'me',
      source: 'chat/2026/11/voice.m4a',
      duration: Duration(seconds: 3),
    );
    AudioMessage? received;
    bool? receivedSentByMe;
    ChatUiMediaBuilderRegistry.registerAudio(
      (context, msg, {required isSentByMe}) {
        received = msg;
        receivedSentByMe = isSentByMe;
        return const SizedBox(key: ValueKey('imboy-audio-factory'));
      },
    );
    await tester.pumpWidget(
      _plainHost(ChatUiAudioMessageBridge(message: message, isSentByMe: true)),
    );
    await tester.pump();

    expect(received?.id, 'audio-bridge-delegate');
    expect(identical(received, message), isTrue, reason: '消息对象原样透传');
    expect(receivedSentByMe, isTrue);
    expect(find.byKey(const ValueKey('imboy-audio-factory')), findsOneWidget);
    expect(network.attempts, 0);
  });

  test('registry reset 清空工厂（无跨用例泄漏）', () {
    ChatUiMediaBuilderRegistry.registerAudio(
      (context, msg, {required isSentByMe}) => const SizedBox.shrink(),
    );
    ChatUiMediaBuilderRegistry.reset();
    expect(ChatUiMediaBuilderRegistry.audioFactory, isNull);
    expect(ChatUiMediaBuilderRegistry.videoFactory, isNull);
  });
}
