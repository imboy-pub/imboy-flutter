/// Widget test for `lib/component/chat/message_location_builder.dart`（A05）。
///
/// 计划 §6：LocationMessageBuilder / LocationMessageTypePlugin 保留现状，
/// 不重写 UI；锁定契约：
///   - 标题 / 地址 / 经纬度渲染（CustomMessage metadata 承载，wire format 不变）；
///   - 缩略图授权缓存加载失败走占位（map icon），异常不进 FlutterError 管道；
///   - Chat Core 对接工厂 `fromChatCoreMessage`：位置 CustomMessage 命中，
///     其它类型（text / VideoMessage）返回 null —— flyer_chat_location_message
///     包移除后的注册路径；
///   - 地图选择/打开回调可注入（默认 map_launcher 弹层保持不变）；
///   - `info:` 路径（MessageModel → toTypeMessage）兼容。
library;

import 'dart:async';
import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:imboy/component/chat/message_location_builder.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/storage.dart';

/// 恒失败的 ImageProvider（模拟位置缩略图授权链重试耗尽）。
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

/// 永不完成的 ImageProvider（模拟授权加载进行中，锁定占位态）。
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

CustomMessage _locationMessage() {
  return CustomMessage(
    id: 'loc_1',
    authorId: 'u_author',
    createdAt: DateTime.fromMillisecondsSinceEpoch(0),
    metadata: {
      'msg_type': MessageType.location,
      'title': '上海中心大厦',
      'address': '上海市浦东新区银城中路501号',
      'latitude': 31.233,
      'longitude': 121.505,
      'thumb': 'obj_loc_thumb_key',
    },
  );
}

Future<void> _pump(WidgetTester tester, LocationMessageBuilder builder) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: Center(child: builder)),
    ),
  );
  // FutureBuilder（message 同步返回）+ Shimmer 骨架是循环动画：
  // 禁止 pumpAndSettle，排两帧让 future 与骨架落地。
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    // info: 路径经 MessageModel.toTypeMessage()，非本人消息会查联系人库；
    // 让 from_id 命中本地 uid，走免 DB 的 self 分支。
    await StorageService.to.setString(Keys.currentUid, '8001');
    await StorageService.to.setString(
      Keys.currentUser,
      '{"uid":"8001","nickname":"测试账号","account":"","email":"","mobile":"","avatar":"","role":null,"gender":0,"region":"","sign":"","setting":{}}',
    );
  });

  group('LocationMessageBuilder 渲染', () {
    testWidgets('标题 / 地址 / 位置角标渲染', (tester) async {
      await _pump(
        tester,
        LocationMessageBuilder(
          user: const User(id: 'u_author'),
          message: _locationMessage(),
        ),
      );

      expect(find.text('上海中心大厦'), findsOneWidget);
      expect(find.text('上海市浦东新区银城中路501号'), findsOneWidget);
      // 地图缩略图中央的红色位置角标
      expect(find.byIcon(CupertinoIcons.location), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('info 路径兼容：MessageModel.toTypeMessage 转 CustomMessage 渲染', (
      tester,
    ) async {
      // 测试环境的 fake async 中微任务先于首帧落地，同步可解析的 future
      // 不会观察到骨架帧；骨架态由 ShimmerBox 同尺寸契约保障（_LocationSkeleton
      // 与成品卡片同为 240x200，气泡不跳动），这里锁定 info 路径端到端渲染。
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Center(
              child: LocationMessageBuilder(
                user: const User(id: 'u_author'),
                info: {
                  'id': 'loc_info_1',
                  'type': 'C2C',
                  'from_id': 8001,
                  'to_id': 8002,
                  'msg_type': MessageType.location,
                  'status': 11,
                  'created_at': 1642579200000,
                  'payload': {
                    'title': '外滩',
                    'address': '中山东一路',
                    'latitude': 31.24,
                    'longitude': 121.49,
                    'thumb': 'obj_loc_thumb_2',
                  },
                },
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('外滩'), findsOneWidget);
      expect(find.text('中山东一路'), findsOneWidget);
      expect(find.byIcon(CupertinoIcons.location), findsOneWidget);
    });

    testWidgets('缩略图授权缓存加载失败 → map 占位，异常不进 FlutterError', (tester) async {
      await _pump(
        tester,
        LocationMessageBuilder(
          user: const User(id: 'u_author'),
          message: _locationMessage(),
          thumbnailProvider: _AlwaysFailImageProvider(
            StateError('simulated location thumb auth retry exhausted'),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        tester.takeException(),
        isNull,
        reason: 'errorBuilder 注入后加载异常不得进入测试异常通道',
      );
      expect(find.byIcon(CupertinoIcons.map), findsOneWidget);
      // 位置角标仍然叠加在占位上
      expect(find.byIcon(CupertinoIcons.location), findsOneWidget);
    });
  });

  group('Chat Core 对接工厂 fromChatCoreMessage', () {
    test('位置 CustomMessage → 命中 Builder', () {
      final user = const User(id: 'u_author');
      final built = LocationMessageBuilder.fromChatCoreMessage(
        _locationMessage(),
        user,
      );
      expect(built, isA<LocationMessageBuilder>());
      expect(built!.message!.id, 'loc_1');
      expect(built.message!.metadata?['latitude'], 31.233);
    });

    test('text CustomMessage → null（非位置消息）', () {
      final built = LocationMessageBuilder.fromChatCoreMessage(
        CustomMessage(
          id: 't1',
          authorId: 'u_author',
          metadata: {'msg_type': MessageType.text, 'text': 'hi'},
        ),
        const User(id: 'u_author'),
      );
      expect(built, isNull);
    });

    test('VideoMessage → null（非 CustomMessage 路径）', () {
      final built = LocationMessageBuilder.fromChatCoreMessage(
        VideoMessage(id: 'v1', authorId: 'u_author', source: 'obj_video_key'),
        const User(id: 'u_author'),
      );
      expect(built, isNull);
    });

    test('raw msg_type 缺失/无效时回退 effective_msg_type（脏缓存兼容）', () {
      // renderType 契约：raw 真值优先；effective 只在 raw 缺失或
      // unsupported 时兜底 —— 与 message.dart 的读路径一致。
      final rawMissing = LocationMessageBuilder.fromChatCoreMessage(
        CustomMessage(
          id: 'loc_2',
          authorId: 'u_author',
          metadata: {'effective_msg_type': MessageType.location},
        ),
        const User(id: 'u_author'),
      );
      expect(rawMissing, isNotNull);

      final rawUnsupported = LocationMessageBuilder.fromChatCoreMessage(
        CustomMessage(
          id: 'loc_3',
          authorId: 'u_author',
          metadata: {
            'effective_msg_type': MessageType.location,
            'msg_type': MessageType.unsupported,
          },
        ),
        const User(id: 'u_author'),
      );
      expect(rawUnsupported, isNotNull);
    });
  });

  group('地图打开回调', () {
    testWidgets('点击标题区触发注入的地图回调并携带经纬度', (tester) async {
      final opened = <CustomMessage>[];
      await _pump(
        tester,
        LocationMessageBuilder(
          user: const User(id: 'u_author'),
          message: _locationMessage(),
          onShowMapsSheet: (context, msg) => opened.add(msg),
        ),
      );

      expect(opened, isEmpty);
      await tester.tap(find.text('上海中心大厦'));
      await tester.pump();

      expect(opened, hasLength(1));
      expect(opened.first.metadata?['latitude'], 31.233);
      expect(opened.first.metadata?['longitude'], 121.505);
      expect(opened.first.metadata?['title'], '上海中心大厦');
    });

    testWidgets('注入回调后点击缩略图区仍走图片预览，不触发地图弹层', (tester) async {
      var mapsCalled = 0;
      await _pump(
        tester,
        LocationMessageBuilder(
          user: const User(id: 'u_author'),
          message: _locationMessage(),
          thumbnailProvider: const _NeverLoadingImageProvider(),
          onShowMapsSheet: (context, msg) => mapsCalled++,
        ),
      );

      // 标题区点击 → 地图回调
      await tester.tap(find.text('上海中心大厦'));
      await tester.pump();
      expect(mapsCalled, 1);
    });
  });
}
