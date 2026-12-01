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
import 'dart:io';
import 'dart:ui' as ui;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:provider/provider.dart' as flutter_provider;

import 'package:flyer_chat_image_message/flyer_chat_image_message.dart';
import 'package:imboy/component/chat/chat_ui_image_message.dart';
import 'package:imboy/component/chat/message_image_multi_builder.dart';
import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/ui/imboy_cached_image_provider.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/asset_url_resolver.dart';
import 'package:imboy/service/e2ee/attachment_opener.dart';
import 'package:imboy/service/storage.dart';

class _ImagePaths extends PathProviderPlatform {
  _ImagePaths(this.root);
  final Directory root;

  @override
  Future<String?> getApplicationCachePath() async => '${root.path}/cache';

  @override
  Future<String?> getTemporaryPath() async => '${root.path}/temporary';
}

/// The same provider key first fails, then becomes readable after server ACK.
/// Deliberately retain failed streams, like the original production provider.
class _AckImageProvider extends ImageProvider<Object> {
  _AckImageProvider(this.image, {this.firstLoad, Object? failure})
    : failure = failure ?? ImageNotFoundException('403');

  final ui.Image image;
  final Completer<ImageInfo>? firstLoad;
  final Object failure;
  bool authorized = false;
  int loadCount = 0;
  int evictions = 0;
  Future<void>? evictionGate;

  @override
  Future<Object> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture<Object>(this);

  @override
  ImageStreamCompleter loadImage(Object key, ImageDecoderCallback decode) {
    loadCount++;
    return OneFrameImageStreamCompleter(
      loadCount == 1 && firstLoad != null
          ? firstLoad!.future
          : authorized
          ? SynchronousFuture(ImageInfo(image: image.clone()))
          : Future<ImageInfo>.error(failure),
    );
  }

  @override
  Future<bool> evict({
    ImageCache? cache,
    ImageConfiguration configuration = ImageConfiguration.empty,
  }) async {
    evictions++;
    await (evictionGate ?? Future<void>.value());
    return super.evict(cache: cache, configuration: configuration);
  }
}

Future<Object> _resolveFailure(ImageProvider<Object> provider) async {
  final failure = Completer<Object>();
  final stream = provider.resolve(ImageConfiguration.empty);
  final listener = ImageStreamListener((image, _) {
    image.dispose();
    failure.completeError(StateError('Expected an unauthorized image'));
  }, onError: (Object error, StackTrace? stack) => failure.complete(error));
  stream.addListener(listener);
  try {
    return await failure.future;
  } finally {
    stream.removeListener(listener);
  }
}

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

Widget _multiHost(
  CustomMessage message,
  ImageProvider<Object> Function(String) factory,
) => MaterialApp(
  home: Scaffold(
    body: Center(
      child: ImageMultiMessageBuilder(
        type: 'C2G',
        message: message,
        user: const User(id: 'peer'),
        imageProviderFactory: factory,
      ),
    ),
  ),
);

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
  late ui.Image image;
  late String previousUid;
  late bool previousDebugLog;
  late Directory root;
  late PathProviderPlatform previousPaths;

  setUpAll(() async {
    image = await createTestImage(cache: false);
  });
  tearDownAll(() => image.dispose());
  setUp(() async {
    previousUid = StorageService.to.getString(Keys.currentUid);
    previousDebugLog = IMBoyCacheManager.debugLogEnabled;
    IMBoyCacheManager.debugLogEnabled = false;
    await StorageService.to.setString(Keys.currentUid, 'peer');
    root = await Directory.systemTemp.createTemp('imboy-chat-image-');
    previousPaths = PathProviderPlatform.instance;
    PathProviderPlatform.instance = _ImagePaths(root);
  });
  tearDown(() async {
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
    await StorageService.to.setString(Keys.currentUid, previousUid);
    IMBoyCacheManager.debugLogEnabled = previousDebugLog;
    PathProviderPlatform.instance = previousPaths;
    await root.delete(recursive: true);
  });

  testWidgets('403 then ACK reloads the same image key once', (tester) async {
    final provider = _AckImageProvider(image);
    final sending = _msg().copyWith(status: MessageStatus.sending);
    ImageProvider<Object> factory(ImageMessage _) => provider;
    await tester.pumpWidget(_host(sending, factory));
    await tester.pump();
    expect(find.byIcon(CupertinoIcons.photo), findsOneWidget);
    final failedState = _imageState(tester);
    expect(provider.loadCount, 1);

    provider.authorized = true;
    await tester.pumpWidget(
      _host(sending.copyWith(status: MessageStatus.sent), factory),
    );
    await tester.pump();
    await tester.pump();
    expect(provider.loadCount, 2);
    expect(provider.evictions, 1);
    expect(_imageState(tester), isNot(same(failedState)));
    expect(find.byIcon(CupertinoIcons.photo), findsNothing);
    expect(tester.widget<RawImage>(find.byType(RawImage)).image, isNotNull);

    final recoveredState = _imageState(tester);
    for (final status in [
      MessageStatus.sent,
      MessageStatus.delivered,
      MessageStatus.seen,
    ]) {
      await tester.pumpWidget(_host(sending.copyWith(status: status), factory));
      await tester.pump();
      expect(_imageState(tester), same(recoveredState));
      expect(provider.loadCount, 2);
    }
    expect(tester.takeException(), isNull);
  });

  for (final publishesSending in [true, false]) {
    testWidgets(
      'reopened failed image recovers after retry (sending=$publishesSending)',
      (tester) async {
        final provider = _AckImageProvider(image);
        final failed = _msg().copyWith(status: MessageStatus.error);
        ImageProvider<Object> factory(ImageMessage _) => provider;
        await tester.pumpWidget(_host(failed, factory));
        await tester.pump();
        expect(find.byIcon(CupertinoIcons.photo), findsOneWidget);
        expect(provider.loadCount, 1);

        if (publishesSending) {
          await tester.pumpWidget(
            _host(failed.copyWith(status: MessageStatus.sending), factory),
          );
          await tester.pump();
          expect(provider.loadCount, 1);
        }
        provider.authorized = true;
        await tester.pumpWidget(
          _host(failed.copyWith(status: MessageStatus.sent), factory),
        );
        await tester.pump();
        await tester.pump();
        expect(provider.loadCount, 2);
        expect(provider.evictions, 1);
        expect(find.byIcon(CupertinoIcons.photo), findsNothing);
        expect(tester.widget<RawImage>(find.byType(RawImage)).image, isNotNull);
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final ackFirst in [false, true]) {
    testWidgets('multi-image ACK retries failed tiles (first=$ackFirst)', (
      tester,
    ) async {
      final firstLoad = ackFirst ? Completer<ImageInfo>() : null;
      final failed = _AckImageProvider(image, firstLoad: firstLoad);
      final successful = _AckImageProvider(image)..authorized = true;
      final providers = <String, ImageProvider<Object>>{
        'group/failed.png': failed,
        'group/ready.png': successful,
      };
      ImageProvider<Object> factory(String source) => providers[source]!;
      final sending = CustomMessage(
        id: 'multi-ack',
        authorId: 'peer',
        status: MessageStatus.sending,
        metadata: {
          'images': providers.keys
              .map((uri) => {'uri': uri, 'width': 100, 'height': 80})
              .toList(),
        },
      );
      await tester.pumpWidget(_multiHost(sending, factory));
      await tester.pump();
      expect(failed.loadCount, 1);
      expect(successful.loadCount, 1);
      if (!ackFirst) {
        expect(find.byIcon(CupertinoIcons.photo), findsOneWidget);
      }

      failed.authorized = true;
      await tester.pumpWidget(
        _multiHost(sending.copyWith(status: MessageStatus.sent), factory),
      );
      firstLoad?.completeError(ImageNotFoundException('403'));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(failed.loadCount, 2);
      expect(failed.evictions, 1);
      expect(successful.loadCount, 1);
      expect(successful.evictions, 0);
      expect(find.byIcon(CupertinoIcons.photo), findsNothing);
      expect(
        tester
            .widgetList<RawImage>(find.byType(RawImage))
            .where((widget) => widget.image != null),
        hasLength(2),
      );

      for (final status in [MessageStatus.delivered, MessageStatus.seen]) {
        await tester.pumpWidget(
          _multiHost(sending.copyWith(status: status), factory),
        );
        await tester.pump();
      }
      expect(failed.loadCount, 2);
      expect(successful.loadCount, 1);
      expect(tester.takeException(), isNull);
    });
  }

  for (final remount in [false, true]) {
    testWidgets('ACK before pending failure recovers once (remount=$remount)', (
      tester,
    ) async {
      final firstLoad = Completer<ImageInfo>();
      final provider = _AckImageProvider(image, firstLoad: firstLoad);
      final sending = _msg().copyWith(status: MessageStatus.sending);
      ImageProvider<Object> factory(ImageMessage _) => provider;
      await tester.pumpWidget(_host(sending, factory));
      if (remount) {
        final state = _imageState(tester);
        await tester.pumpWidget(const SizedBox.shrink());
        expect(state.mounted, isFalse);
      }
      provider.authorized = true;
      await tester.pumpWidget(
        _host(sending.copyWith(status: MessageStatus.sent), factory),
      );
      expect(provider.loadCount, 1, reason: 'reuse the pre-ACK pending stream');
      firstLoad.completeError(ImageNotFoundException('403'));
      await tester.pump();
      await tester.pump();
      await tester.pump();
      expect(provider.loadCount, 2);
      expect(provider.evictions, 1);
      expect(find.byIcon(CupertinoIcons.photo), findsNothing);
      expect(tester.widget<RawImage>(find.byType(RawImage)).image, isNotNull);
      expect(tester.takeException(), isNull);
    });
  }

  for (final message in [
    _msg(),
    _msg().copyWith(status: MessageStatus.sending),
    _msg().copyWith(status: MessageStatus.error),
    _msg().copyWith(authorId: 'other', status: MessageStatus.sent),
  ]) {
    testWidgets(
      'no preview retry for ${message.authorId}/${message.status}',
      (tester) async {
        final provider = _AckImageProvider(image);
        await tester.pumpWidget(_host(message, (_) => provider));
        await tester.pump();
        await tester.pump();
        expect(provider.loadCount, 1);
        expect(provider.evictions, 0);
        expect(find.byIcon(CupertinoIcons.photo), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('a confirmed failure retries only once', (tester) async {
    final provider = _AckImageProvider(image);
    final sent = _msg().copyWith(status: MessageStatus.sent);
    ImageProvider<Object> factory(ImageMessage _) => provider;
    await tester.pumpWidget(_host(sent, factory));
    await tester.pump();
    await tester.pump();
    await tester.pump();
    for (final status in [MessageStatus.delivered, MessageStatus.seen]) {
      await tester.pumpWidget(_host(sent.copyWith(status: status), factory));
      await tester.pump();
    }
    expect(provider.loadCount, 2);
    expect(provider.evictions, 1);
    expect(find.byIcon(CupertinoIcons.photo), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a successful image keeps its State and cache after ACK', (
    tester,
  ) async {
    final provider = _AckImageProvider(image)..authorized = true;
    final sending = _msg().copyWith(status: MessageStatus.sending);
    ImageProvider<Object> factory(ImageMessage _) => provider;
    await tester.pumpWidget(_host(sending, factory));
    await tester.pump();
    final state = _imageState(tester);
    await tester.pumpWidget(
      _host(sending.copyWith(status: MessageStatus.sent), factory),
    );
    await tester.pump();
    expect(_imageState(tester), same(state));
    expect(provider.loadCount, 1);
    expect(provider.evictions, 0);
  });

  for (final boundary in ['account switch', 'media cleanup']) {
    testWidgets('$boundary cancels an ACK reload awaiting eviction', (
      tester,
    ) async {
      final eviction = Completer<void>();
      final provider = _AckImageProvider(image)..evictionGate = eviction.future;
      final sending = _msg().copyWith(status: MessageStatus.sending);
      ImageProvider<Object> factory(ImageMessage _) => provider;
      await tester.pumpWidget(_host(sending, factory));
      await tester.pump();
      provider.authorized = true;
      await tester.pumpWidget(
        _host(sending.copyWith(status: MessageStatus.sent), factory),
      );
      expect(provider.evictions, 1);
      if (boundary == 'account switch') {
        await StorageService.to.setString(Keys.currentUid, 'different-peer');
      } else {
        final owner = AccountLocalTaskOwner.capture();
        await tester.runAsync(() => IMBoyCacheManager().clearAccount(owner));
      }
      eviction.complete();
      await tester.pump();
      await tester.pump();
      expect(provider.loadCount, 1);
      expect(find.byIcon(CupertinoIcons.photo), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final failure in [
    AttachmentOpenException('integrity check failed'),
    const AccountLocalTaskCancelledException(),
    const MediaCacheCleanupException(),
  ]) {
    testWidgets('ACK does not retry ${failure.runtimeType}', (tester) async {
      final provider = _AckImageProvider(image, failure: failure);
      final sending = _msg().copyWith(status: MessageStatus.sending);
      ImageProvider<Object> factory(ImageMessage _) => provider;
      await tester.pumpWidget(_host(sending, factory));
      await tester.pump();
      await tester.pumpWidget(
        _host(sending.copyWith(status: MessageStatus.sent), factory),
      );
      await tester.pump();
      expect(provider.loadCount, 1);
      expect(provider.evictions, 0);
      expect(find.byIcon(CupertinoIcons.photo), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  test(
    'a failed production provider permits a fresh gallery authorization',
    () async {
      final resolver = AssetUrlResolver.instance;
      resolver.clear();
      var grants = 0;
      resolver.fetcherOverride = (_) async {
        grants++;
        throw Exception('attachment grant failed: 403');
      };
      addTearDown(() {
        resolver.fetcherOverride = null;
        resolver.clear();
      });
      final provider = IMBoyCachedImageProvider(
        'u101/group/failed.png',
        const {},
      );
      expect(await _resolveFailure(provider), isA<ImageNotFoundException>());
      expect(
        PaintingBinding.instance.imageCache.statusForKey(provider).pending,
        isFalse,
      );
      // Gallery uses the same logical source/provider key as the chat bubble.
      final gallery = IMBoyCachedImageProvider(
        'u101/group/failed.png',
        const {},
      );
      expect(gallery, provider);
      expect(await _resolveFailure(gallery), isA<ImageNotFoundException>());
      expect(grants, 2);
    },
  );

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
