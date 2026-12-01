/// Widget test for `lib/component/chat/message_video_builder.dart`（A04）。
///
/// 计划 §6（FCH-20261130-V3）：MessageVideoBuilder 接管 Chat Core
/// `VideoMessage`，同时保留 IMBoy `CustomMessage` 路径；锁定契约：
///   - 双路径归一化（VideoMessageAdapter）渲染尺寸/时长角标一致；
///   - 缩略图授权加载失败走占位（videocam icon），异常不进 FlutterError 管道；
///   - 列表**不主动下载完整视频**、不持有任何播放器（点击才经
///     `/video_viewer` 进入 VideoViewerPage 下载并播放，播放器生命周期
///     dispose 由 VideoViewerPage 持有，本 Builder 是无状态预览）；
///   - 默认打开器经 GoRouter 推 `/video_viewer?url=&thumb=`。
library;

import 'dart:async';
import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:video_player/video_player.dart' show VideoPlayer;

import 'package:imboy/component/chat/message_video_builder.dart';

/// 恒失败的 ImageProvider（模拟缩略图授权链重试耗尽，例如
/// object_key → viewUrl 签发后的 DioException）。
class _AlwaysFailImageProvider extends ImageProvider<Object> {
  const _AlwaysFailImageProvider(this.error);

  final Object error;

  @override
  Future<Object> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<Object>(this);

  @override
  ImageStreamCompleter loadImage(Object key, ImageDecoderCallback decode) {
    return MultiFrameImageStreamCompleter(
      codec: Future<ui.Codec>.error(error),
      scale: 1.0,
    );
  }
}

/// 永不完成的 ImageProvider（模拟授权加载进行中，锁定占位态，不触碰缓存管理器）。
class _NeverLoadingImageProvider extends ImageProvider<Object> {
  const _NeverLoadingImageProvider();

  @override
  Future<Object> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<Object>(this);

  @override
  ImageStreamCompleter loadImage(Object key, ImageDecoderCallback decode) {
    return MultiFrameImageStreamCompleter(
      codec: Completer<ui.Codec>().future,
      scale: 1.0,
    );
  }
}

const _user = User(id: 'u_author');

VideoMessage _coreMessage({
  String source = 'obj_video_key',
  double? width = 480,
  double? height = 270,
  Map<String, dynamic>? metadata = const {
    'thumb': 'obj_thumb_key',
    'duration_ms': 12000,
  },
}) {
  return VideoMessage(
    id: 'v_core_1',
    authorId: _user.id,
    source: source,
    width: width,
    height: height,
    name: 'clip.mp4',
    size: 2048,
    metadata: metadata,
  );
}

CustomMessage _customMessage({
  Map<String, dynamic>? extra,
  Map<String, dynamic>? metadata,
}) {
  return CustomMessage(
    id: 'v_custom_1',
    authorId: _user.id,
    metadata:
        metadata ??
        {
          'msg_type': 'video',
          'uri': 'obj_custom_video_key',
          'thumb': {'uri': 'obj_custom_thumb_key'},
          'width': 480,
          'height': 270,
          'duration_ms': 12000,
          ...?extra,
        },
  );
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: Center(child: child)),
    ),
  );
  // ShimmerBox 占位是循环动画，禁止 pumpAndSettle，只排固定帧。
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  group('MessageVideoBuilder 双路径归一化渲染', () {
    testWidgets('Chat Core VideoMessage：尺寸 + 时长角标', (tester) async {
      await _pump(
        tester,
        MessageVideoBuilder.chatCore(videoMessage: _coreMessage()),
      );

      // 测试屏 800x600 → maxWidth=520，480 未超限
      final size = tester.getSize(find.byType(MessageVideoBuilder));
      expect(size.width, 480);
      expect(size.height, 270);
      // 12s → 00:12
      expect(find.text('00:12'), findsOneWidget);
    });

    testWidgets('Chat Core 超宽视频按 0.65 屏宽缩放', (tester) async {
      await _pump(
        tester,
        MessageVideoBuilder.chatCore(
          videoMessage: _coreMessage(width: 1600, height: 900),
        ),
      );

      final size = tester.getSize(find.byType(MessageVideoBuilder));
      expect(size.width, 520); // 800 * 0.65
      expect(size.height, closeTo(292.5, 0.5));
    });

    testWidgets('Chat Core 缺省尺寸回退 320x180，无时长角标', (tester) async {
      await _pump(
        tester,
        MessageVideoBuilder.chatCore(
          videoMessage: _coreMessage(width: null, height: null, metadata: null),
        ),
      );

      final size = tester.getSize(find.byType(MessageVideoBuilder));
      expect(size.width, 320);
      expect(size.height, 180);
      expect(find.text('00:00'), findsNothing);
      expect(find.text('00:12'), findsNothing);
    });

    testWidgets('CustomMessage uri 路径：thumb Map 兼容 + 时长角标', (tester) async {
      await _pump(
        tester,
        MessageVideoBuilder(
          type: 'C2C',
          message: _customMessage(),
          user: _user,
        ),
      );

      final size = tester.getSize(find.byType(MessageVideoBuilder));
      expect(size.width, 480);
      expect(size.height, 270);
      expect(find.text('00:12'), findsOneWidget);
    });

    testWidgets('CustomMessage url 兜底 + 字符串 thumb', (tester) async {
      await _pump(
        tester,
        MessageVideoBuilder(
          type: 'C2C',
          message: _customMessage(
            metadata: {
              'msg_type': 'video',
              'url': 'https://example.com/v.mp4',
              'thumb': 'https://example.com/t.jpg',
              'width': 320,
              'height': 180,
              'duration_ms': 65000,
            },
          ),
          user: _user,
        ),
      );

      expect(find.text('01:05'), findsOneWidget);
      final size = tester.getSize(find.byType(MessageVideoBuilder));
      expect(size.width, 320);
      expect(size.height, 180);
    });
  });

  group('MessageVideoBuilder 点击才下载 / 播放器生命周期', () {
    testWidgets('列表零播放器、零下载；未点击不触发打开回调', (tester) async {
      final opened = <VideoMessageViewData>[];
      await _pump(
        tester,
        MessageVideoBuilder.chatCore(
          videoMessage: _coreMessage(),
          onOpen: (_, data) => opened.add(data),
        ),
      );

      // 列表态断言一：不触发完整视频打开/下载
      expect(opened, isEmpty);
      // 列表态断言二：不持有任何视频播放器（生命周期归 VideoViewerPage）
      expect(find.byType(VideoPlayer), findsNothing);
      expect(tester.takeException(), isNull);

      // 用户点击后 → 打开回调携带归一化数据（完整下载发生在 viewer 内）
      await tester.tap(find.byType(MessageVideoBuilder));
      await tester.pump();
      expect(opened, hasLength(1));
      expect(opened.first.videoUrl, 'obj_video_key');
      expect(opened.first.thumbUrl, 'obj_thumb_key');
      expect(opened.first.durationMs, 12000);
      expect(opened.first.source, VideoMessageViewSource.chatCoreVideoMessage);
    });

    testWidgets('Builder 卸载无异常（无控制器需 dispose）', (tester) async {
      await _pump(
        tester,
        MessageVideoBuilder.chatCore(videoMessage: _coreMessage()),
      );
      expect(find.byType(VideoPlayer), findsNothing);

      // 直接卸载换页：Builder 是无状态预览，卸载不得有任何播放器清理异常
      await tester.pumpWidget(
        MaterialApp(home: Scaffold(body: const SizedBox.shrink())),
      );
      await tester.pump();
      expect(tester.takeException(), isNull);
    });

    testWidgets('默认打开器经 GoRouter 推 /video_viewer 携带 url+thumb', (tester) async {
      Uri? pushed;
      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => Scaffold(
              body: Center(
                child: MessageVideoBuilder.chatCore(
                  videoMessage: _coreMessage(),
                  thumbnailProvider: const _NeverLoadingImageProvider(),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/video_viewer',
            builder: (context, state) {
              pushed = state.uri;
              return const Scaffold(body: Text('VIDEO_VIEWER_PAGE'));
            },
          ),
        ],
      );
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pump(const Duration(milliseconds: 50));

      await tester.tap(find.byType(MessageVideoBuilder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('VIDEO_VIEWER_PAGE'), findsOneWidget);
      expect(pushed, isNotNull);
      expect(pushed!.path, '/video_viewer');
      expect(pushed!.queryParameters['url'], 'obj_video_key');
      expect(pushed!.queryParameters['thumb'], 'obj_thumb_key');
    });

    testWidgets('videoUrl 为空时不触发默认打开器', (tester) async {
      Uri? pushed;
      final router = GoRouter(
        initialLocation: '/',
        routes: [
          GoRoute(
            path: '/',
            builder: (context, state) => Scaffold(
              body: Center(
                child: MessageVideoBuilder.chatCore(
                  videoMessage: _coreMessage(source: ''),
                  thumbnailProvider: const _NeverLoadingImageProvider(),
                ),
              ),
            ),
          ),
          GoRoute(
            path: '/video_viewer',
            builder: (context, state) {
              pushed = state.uri;
              return const Scaffold(body: Text('VIDEO_VIEWER_PAGE'));
            },
          ),
        ],
      );
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pump(const Duration(milliseconds: 50));

      await tester.tap(find.byType(MessageVideoBuilder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('VIDEO_VIEWER_PAGE'), findsNothing);
      expect(pushed, isNull);
    });
  });

  group('MessageVideoBuilder 缩略图占位与工厂', () {
    testWidgets('缩略图授权加载失败 → videocam 占位，异常不进 FlutterError', (tester) async {
      await _pump(
        tester,
        MessageVideoBuilder.chatCore(
          videoMessage: _coreMessage(),
          thumbnailProvider: _AlwaysFailImageProvider(
            StateError('simulated thumb auth retry exhausted'),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        tester.takeException(),
        isNull,
        reason: 'errorBuilder 注入后加载异常不得进入测试异常通道',
      );
      expect(find.byIcon(CupertinoIcons.videocam), findsOneWidget);
    });

    testWidgets('imboyVideoMessageBuilder 工厂返回 chatCore Builder（A4 接线）', (
      tester,
    ) async {
      Widget? built;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              built = imboyVideoMessageBuilder(
                context,
                _coreMessage(),
                0,
                isSentByMe: true,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(built, isA<MessageVideoBuilder>());
    });

    test('adapter 归一化：CustomMessage size/name 字段', () {
      final data = VideoMessageAdapter.fromMessage(
        _customMessage(
          metadata: {
            'msg_type': 'video',
            'uri': 'obj_uri',
            'width': 100,
            'height': 50,
            'name': 'a.mp4',
            'size': 4096,
            'duration_ms': 500,
          },
        ),
      );
      expect(data.videoUrl, 'obj_uri');
      expect(data.name, 'a.mp4');
      expect(data.size, 4096);
      expect(data.durationMs, 500);
      expect(data.source, VideoMessageViewSource.imboyCustomMessage);
    });

    test('adapter 拒绝不支持的类型', () {
      expect(
        () => VideoMessageAdapter.fromMessage(
          TextMessage(id: 't1', authorId: 'u1', text: 'hi'),
        ),
        throwsArgumentError,
      );
    });
  });
}
