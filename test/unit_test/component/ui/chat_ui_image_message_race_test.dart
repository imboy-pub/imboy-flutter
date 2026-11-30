// test/unit_test/component/ui/chat_ui_image_message_race_test.dart
//
// A4（FCH-20261130-V3）图片竞态回归（计划 §7 场景 1–6）：
// hosted flyer_chat_image_message 2.3.1 缺 upstream ba7b2eb 竞态修复
// （didUpdateWidget 的 precacheImage(...).then 无代际防护 + State 复用）。
// IMBoy wrapper（ChatUiImageMessage）用稳定 ValueKey(id+source+w×h) 补偿：
// key 变化 ⇒ 旧 State dispose（其一切异步回调 mounted=false 不再写入），
// 新 State 以新 source 重新初始化 provider。
//
// 六个场景：
//   1. A→B 图片源切换；
//   2. A→B→A 快速切换；
//   3. 同一消息尺寸变化；
//   4. A 异步加载晚于 B，不得覆盖 B；
//   5. 旧请求失败/晚到不污染新消息状态；
//   6. 授权下载失败走 chatImageErrorBuilder 占位（生产 errorBuilder 接线）。
// 另附：key 稳定性（同消息 rebuild State 复用）与生产默认 provider 工厂类型。

import 'dart:async';
import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart' as flutter_provider;

import 'package:flyer_chat_image_message/flyer_chat_image_message.dart';
import 'package:imboy/component/chat/chat_ui_image_message.dart';
import 'package:imboy/component/ui/imboy_cached_image_provider.dart';

/// 永不完成的 provider（把异步加载挂起，驱动"晚到"场景）。
class _PendingImageProvider extends ImageProvider<Object> {
  final _codec = Completer<ui.Codec>();
  int loadCount = 0;

  void completeLateWithError(Object error) => _codec.completeError(error);

  @override
  Future<Object> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<Object>(this);

  @override
  ImageStreamCompleter loadImage(Object key, ImageDecoderCallback decode) {
    loadCount++;
    return MultiFrameImageStreamCompleter(codec: _codec.future, scale: 1.0);
  }
}

/// 恒失败 provider（模拟授权下载重试耗尽 rethrow，如 object_key → viewUrl 的
/// DioException）。
class _AlwaysFailImageProvider extends ImageProvider<Object> {
  const _AlwaysFailImageProvider();

  @override
  Future<Object> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<Object>(this);

  @override
  ImageStreamCompleter loadImage(Object key, ImageDecoderCallback decode) {
    return MultiFrameImageStreamCompleter(
      codec: Future<ui.Codec>.error(StateError('auth download failed')),
      scale: 1.0,
    );
  }
}

/// FlyerChatImageMessage.initState 无条件 `context.read<ChatController>()`；
/// 测试里消息始终带 width/height，不会走到 updateMessage。
class _NoopChatController implements ChatController {
  @override
  Future<void> insertMessage(Message message, {int? index}) async {}

  @override
  Future<void> insertAllMessages(List<Message> messages, {int? index}) async {}

  @override
  Future<void> updateMessage(Message oldMessage, Message newMessage) async {}

  @override
  Future<void> removeMessage(Message message) async {}

  @override
  Future<void> setMessages(List<Message> messages) async {}

  @override
  List<Message> get messages => const <Message>[];

  @override
  Stream<ChatOperation> get operationsStream =>
      const Stream<ChatOperation>.empty();

  @override
  void dispose() {}
}

Widget _host(ImageMessage message, ChatUiImageProviderFactory factory) {
  return flutter_provider.MultiProvider(
    providers: [
      flutter_provider.Provider<ChatController>.value(
        value: _NoopChatController(),
      ),
      flutter_provider.Provider<UserID>.value(value: 'peer'),
      flutter_provider.Provider<ChatTheme>.value(value: ChatTheme.light()),
      flutter_provider.Provider<DateFormat>.value(value: DateFormat('HH:mm')),
    ],
    child: MaterialApp(
      theme: ThemeData.light(),
      home: Scaffold(
        body: Center(
          child: SizedBox(
            width: 240,
            child: ChatUiImageMessage(
              message: message,
              index: 0,
              showStatus: false,
              showTime: true,
              imageProviderFactory: factory,
            ),
          ),
        ),
      ),
    ),
  );
}

ImageMessage _msg({
  String id = 'race-msg',
  String source = 'chat/2026/11/a.img',
  double? width = 100,
  double? height = 80,
}) {
  return ImageMessage(
    id: id,
    authorId: 'peer',
    source: source,
    width: width,
    height: height,
  );
}

State _imageState(WidgetTester tester) =>
    tester.state<State>(find.byType(FlyerChatImageMessage));

Image _innerImage(WidgetTester tester) =>
    tester.widget<Image>(find.byType(Image).last);

void main() {
  testWidgets('生产默认工厂返回授权 provider（object_key 不直连网络）', (tester) async {
    final message = _msg(source: 'chat/2026/11/key.img');
    expect(
      chatUiDefaultImageProviderFactory(message),
      isA<IMBoyCachedImageProvider>(),
      reason: '默认工厂必须走 IMBoyCachedImageProvider（viewUrl 授权链）',
    );
  });

  testWidgets('场景 0 前置：同消息 rebuild key 稳定，State 复用', (tester) async {
    final message = _msg();
    await tester.pumpWidget(_host(message, (_) => _PendingImageProvider()));
    final stateBefore = _imageState(tester);

    // 重建（等价于父级重排/滚动回收后的 rebuild）：message 相同 ⇒ key 相同。
    await tester.pumpWidget(_host(message, (_) => _PendingImageProvider()));
    expect(
      identical(_imageState(tester), stateBefore),
      isTrue,
      reason: 'key 稳定时 State 必须复用（不重建即无竞态窗口）',
    );
    expect(
      ChatUiImageMessage.raceGuardKey(message),
      ChatUiImageMessage.raceGuardKey(_msg()),
      reason: '同 id+source+尺寸 ⇒ key 稳定',
    );
  });

  testWidgets('场景 1：A→B 图片源切换重建 State 并加载新 source', (tester) async {
    final providerA = _PendingImageProvider();
    final providerB = _PendingImageProvider();
    final bySource = <String, ImageProvider<Object>>{
      'chat/2026/11/a.img': providerA,
      'chat/2026/11/b.img': providerB,
    };
    ImageProvider<Object> factory(ImageMessage m) => bySource[m.source]!;

    final messageA = _msg(source: 'chat/2026/11/a.img');
    await tester.pumpWidget(_host(messageA, factory));
    final stateA = _imageState(tester);
    expect(_innerImage(tester).image, same(providerA));

    final messageB = _msg(source: 'chat/2026/11/b.img');
    await tester.pumpWidget(_host(messageB, factory));
    await tester.pump();

    expect(providerA.loadCount, 1, reason: 'A 只加载过一次');
    expect(providerB.loadCount, 1, reason: '切换后立刻加载 B');
    expect(
      identical(_imageState(tester), stateA),
      isFalse,
      reason: 'source 变化 ⇒ key 变化 ⇒ State 重建（旧 State dispose）',
    );
    expect(
      _innerImage(tester).image,
      same(providerB),
      reason: '展示的 provider 必须是 B（不残留 A）',
    );
    expect(
      find.byWidgetPredicate(
        (w) => w is Image && identical(w.image, providerA),
      ),
      findsNothing,
    );
  });

  testWidgets('场景 2：A→B→A 快速切换，最终回到 A 且无中间残留', (tester) async {
    final providerA = _PendingImageProvider();
    final providerB = _PendingImageProvider();
    final bySource = <String, ImageProvider<Object>>{
      'chat/2026/11/a.img': providerA,
      'chat/2026/11/b.img': providerB,
    };
    ImageProvider<Object> factory(ImageMessage m) => bySource[m.source]!;

    final messageA = _msg(source: 'chat/2026/11/a.img');
    final messageB = _msg(source: 'chat/2026/11/b.img');
    await tester.pumpWidget(_host(messageA, factory));
    await tester.pumpWidget(_host(messageB, factory));
    await tester.pumpWidget(_host(messageA, factory));
    await tester.pump();

    expect(_innerImage(tester).image, same(providerA), reason: '最终回到 A');
    expect(
      find.byWidgetPredicate(
        (w) => w is Image && identical(w.image, providerB),
      ),
      findsNothing,
      reason: 'B 的加载不得残留在树里',
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('场景 3：同一消息尺寸变化触发 State 重建（AspectRatio 重算）', (tester) async {
    final provider = _PendingImageProvider();
    final messageBefore = _msg(width: 100, height: 80);
    await tester.pumpWidget(_host(messageBefore, (ImageMessage _) => provider));
    final stateBefore = _imageState(tester);

    // 服务端修正尺寸（同 id 同 source，width/height 变化）。
    final messageAfter = _msg(width: 200, height: 120);
    expect(
      ChatUiImageMessage.raceGuardKey(messageBefore),
      isNot(ChatUiImageMessage.raceGuardKey(messageAfter)),
      reason: '尺寸进入 key：修正后必须重建',
    );
    await tester.pumpWidget(_host(messageAfter, (ImageMessage _) => provider));
    await tester.pump();

    expect(
      identical(_imageState(tester), stateBefore),
      isFalse,
      reason: '尺寸变化 ⇒ key 变化 ⇒ State 重建、AspectRatio 用新值',
    );
    expect(_innerImage(tester).image, same(provider));
  });

  testWidgets('场景 4：A 异步加载晚于 B 完成，不得覆盖 B', (tester) async {
    final providerA = _PendingImageProvider();
    final providerB = _PendingImageProvider();
    final bySource = <String, ImageProvider<Object>>{
      'chat/2026/11/a.img': providerA,
      'chat/2026/11/b.img': providerB,
    };
    ImageProvider<Object> factory(ImageMessage m) => bySource[m.source]!;
    final messageA = _msg(source: 'chat/2026/11/a.img');
    final messageB = _msg(source: 'chat/2026/11/b.img');

    await tester.pumpWidget(_host(messageA, factory));
    await tester.pumpWidget(_host(messageB, factory));
    await tester.pump();

    // A 的异步加载此刻才"完成"（旧 State 已 dispose，回调不得触达新树）。
    providerA.completeLateWithError(StateError('late A arrived'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      _innerImage(tester).image,
      same(providerB),
      reason: '晚到的 A 不得覆盖正在展示的 B',
    );
    expect(tester.takeException(), isNull, reason: '晚到失败不得进入异常管道');
  });

  testWidgets('场景 5：旧请求失败/晚到不污染新消息状态', (tester) async {
    final providerA = _PendingImageProvider();
    // B 也是慢加载（尚未成功）：验证"失败晚到"与"慢加载新消息"互不干扰。
    final providerB = _PendingImageProvider();
    final bySource = <String, ImageProvider<Object>>{
      'chat/2026/11/a.img': providerA,
      'chat/2026/11/b.img': providerB,
    };
    ImageProvider<Object> factory(ImageMessage m) => bySource[m.source]!;
    final messageA = _msg(source: 'chat/2026/11/a.img');
    final messageB = _msg(source: 'chat/2026/11/b.img');

    await tester.pumpWidget(_host(messageA, factory));
    final stateA = _imageState(tester);
    await tester.pumpWidget(_host(messageB, factory));
    await tester.pump();

    // 旧 A 请求失败（晚到）：不得抛异常、不得影响 B 的加载状态。
    providerA.completeLateWithError(StateError('stale request failed'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(
      identical(_imageState(tester), stateA),
      isFalse,
      reason: 'A 的失败不得复活 A 的 State',
    );
    expect(_innerImage(tester).image, same(providerB));
    expect(tester.takeException(), isNull);

    // B 正常继续加载（新 State 未被 A 的失败波及）。
    expect(providerB.loadCount, 1);
  });

  testWidgets('场景 6：授权下载失败走 chatImageErrorBuilder 占位', (tester) async {
    final message = _msg(source: 'chat/2026/11/broken.img');
    await tester.pumpWidget(_host(message, _alwaysFailFactory));
    // 排帧：让 ImageStream 错误回调与 errorBuilder 的 setState 落地。
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(
      tester.takeException(),
      isNull,
      reason: 'errorBuilder 已注入，异常不得进入 FlutterError 管道（DEV-01）',
    );
    expect(
      find.byIcon(CupertinoIcons.photo),
      findsOneWidget,
      reason: '授权下载失败应渲染 chatImageErrorBuilder 占位图标',
    );
  });
}

/// 场景 6 的工厂（顶层函数满足 const 化）。
ImageProvider<Object> _alwaysFailFactory(ImageMessage message) =>
    const _AlwaysFailImageProvider();
