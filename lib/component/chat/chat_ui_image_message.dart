// lib/component/chat/chat_ui_image_message.dart
//
// A4（FCH-20261130-V3）图片气泡 wrapper：flyer_chat_image_message 2.3.1 竞态补偿。
//
// 背景：hosted flyer_chat_image_message 2.3.1 未含 upstream ba7b2eb 的异步竞态
// 修复——其 State 在 source 变化时被复用，`didUpdateWidget` 里
// `precacheImage(newImage).then((_) { if (mounted) _imageProvider = newImage; })`
// 无代际防护：
//   * A→B→A 快速切换时晚到的 precache 回调把旧 source 写回 `_imageProvider`；
//   * 同一消息 width/height 变化不重建 State，AspectRatio 用旧值；
//   * 旧 source 的失败/晚到回调可污染新消息的展示状态。
//
// 方案（不改第三方源码）：在 IMBoy wrapper 的加载状态外层使用
// 稳定 ValueKey（message id + source + width + height）。key 变化 ⇒ Flutter
// 丢弃旧 State、重跑 initState（`_imageProvider = _targetProvider` 直接取新
// source），旧 State dispose 后其任何异步回调 `mounted=false` 不再写入。
// key 稳定（同消息同源同尺寸）时 State 正常复用，预加载/占位行为不变。
// 群附件首帧可能早于服务端消息锚定；失败预览在可信发送确认后仅重载一次。
//
// 授权边界不变：`customImageProvider: cachedImageProvider(...)`（object_key →
// viewUrl 授权 → IMBoyCachedImageProvider）+ `errorBuilder: chatImageErrorBuilder`
// （破图显式占位，DEV-01）。provider 工厂可注入（单测用假 provider 驱动竞态）。

import 'dart:async';

import 'package:flutter/widgets.dart';

import 'package:flutter_chat_core/flutter_chat_core.dart'
    show ImageMessage, MessageStatus;
import 'package:flyer_chat_image_message/flyer_chat_image_message.dart';

import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/page/chat/widget/chat_image_error_builder.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/e2ee/attachment_opener.dart';

/// 图片 provider 工厂签名（默认生产实现 [chatUiDefaultImageProviderFactory]）。
typedef ChatUiImageProviderFactory = ImageProvider<Object> Function(
  ImageMessage message,
);

/// 生产工厂：object_key/授权 URL 统一走 cachedImageProvider（viewUrl 授权链）。
ImageProvider<Object> chatUiDefaultImageProviderFactory(ImageMessage message) {
  return cachedImageProvider(message.source);
}

/// 聊天图片气泡 wrapper（A4）。
///
/// 用稳定 ValueKey 补偿 flyer_chat_image_message 2.3.1 缺失的 ba7b2eb 竞态修复；
/// 保持授权 provider 和错误占位，并在发送确认后恢复一次失败的本地预览。
class ChatUiImageMessage extends StatelessWidget {
  const ChatUiImageMessage({
    super.key,
    required this.message,
    required this.index,
    this.showStatus = false,
    this.showTime = true,
    this.imageProviderFactory = chatUiDefaultImageProviderFactory,
  });

  final ImageMessage message;
  final int index;
  final bool showStatus;
  final bool showTime;

  /// 可注入的 provider 工厂（测试注入假 provider 驱动异步竞态场景）。
  final ChatUiImageProviderFactory imageProviderFactory;

  /// 竞态防护 key：至少覆盖 message ID + source + width + height。
  ///
  /// 稳定性：同消息同源同尺寸重建（rebuild/滚动回收重建）key 不变 ⇒ State 复用；
  /// 源切换（元数据修正、重发）或尺寸修正 key 变化 ⇒ 重建 State、加载新 source。
  static ValueKey<String> raceGuardKey(ImageMessage message) {
    return ValueKey<String>(
      'imboy-chat-image-${message.id}-${message.source}-'
      '${message.width ?? 0}x${message.height ?? 0}',
    );
  }

  @override
  Widget build(BuildContext context) {
    return _ChatImageLoad(key: raceGuardKey(message), configuration: this);
  }
}

class _ChatImageLoad extends StatefulWidget {
  const _ChatImageLoad({super.key, required this.configuration});

  final ChatUiImageMessage configuration;

  @override
  State<_ChatImageLoad> createState() => _ChatImageLoadState();
}

class _ChatImageLoadState extends State<_ChatImageLoad> {
  late final AccountLocalTaskOwner _owner;
  late final AuthSessionScope _session;
  late final int _cacheGeneration;
  late final bool _startedSending;
  late ImageProvider<Object> _provider;
  bool _failed = false;
  bool _retryConsumed = false;
  int _retryEpoch = 0;

  @override
  void initState() {
    super.initState();
    final configuration = widget.configuration;
    _owner = AccountLocalTaskOwner.capture();
    _session = authSessionReader.current;
    _cacheGeneration = IMBoyCacheManager().generationFor(_owner);
    _startedSending =
        configuration.message.status == MessageStatus.sending &&
        configuration.message.authorId == _owner.uid;
    _provider = configuration.imageProviderFactory(configuration.message);
  }

  bool get _confirmed => const {
    MessageStatus.sent,
    MessageStatus.delivered,
    MessageStatus.seen,
  }.contains(widget.configuration.message.status);

  bool get _current =>
      mounted &&
      authSessionReader.isCurrent(_session) &&
      AccountLocalTaskOwner.capture() == _owner &&
      IMBoyCacheManager().generationFor(_owner) == _cacheGeneration &&
      widget.configuration.message.authorId == _owner.uid;

  @override
  void didUpdateWidget(_ChatImageLoad oldWidget) {
    super.didUpdateWidget(oldWidget);
    _retryAfterConfirmation();
  }

  void _retryAfterConfirmation() {
    if (!_startedSending ||
        !_failed ||
        !_confirmed ||
        _retryConsumed ||
        !_current) {
      return;
    }
    _retryConsumed = true;
    // Local echo precedes the group attachment's server anchor. Its first grant
    // may fail; the existing trusted ACK path updates only message.status.
    // Also called by errorBuilder when that old request fails after the ACK.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_reloadConfirmedImage());
    });
  }

  Future<void> _reloadConfirmedImage() async {
    if (!_current || !_confirmed) {
      return;
    }
    try {
      // A failed pending ImageStream can survive in Flutter's image cache.
      // Evict before rebuilding Flyer, whose State ignores provider changes.
      await _provider.evict();
      if (!_current || !_confirmed) {
        return;
      }
      setState(() {
        _failed = false;
        _retryEpoch++;
        final configuration = widget.configuration;
        _provider = configuration.imageProviderFactory(configuration.message);
      });
    } on Object {
      // Keep the explicit error placeholder if cache eviction is unavailable.
    }
  }

  Widget _errorBuilder(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    _failed =
        error is! AttachmentOpenException &&
        error is! AccountLocalTaskCancelledException &&
        error is! MediaCacheCleanupException;
    _retryAfterConfirmation();
    return chatImageErrorBuilder(context, error, stackTrace);
  }

  @override
  Widget build(BuildContext context) {
    final configuration = widget.configuration;
    return FlyerChatImageMessage(
      // 竞态补偿核心：key 变化 ⇒ 旧 State dispose、新 State 以新 source 初始化。
      key: ValueKey(_retryEpoch),
      message: configuration.message,
      index: configuration.index,
      showStatus: configuration.showStatus,
      showTime: configuration.showTime,
      // ponytail: message.source 是 Garage object_key（非 URL），必须走
      // cachedImageProvider → IMBoyCachedImageProvider → viewUrl 授权；
      // 否则 FlyerChatImageMessage 默认用 CachedNetworkImage 直传 object_key，
      // cross_cache 无法识别 scheme → "Invalid source: cannot be processed"。
      // 上限：每个渲染附件的第三方 widget 都得单独注入授权 provider，漏一处
      // 就是一个大叉叉（历史上 flyer_chat 的 Avatar、audio/video message 都栽过）。
      // 无升级路径（设计约束，非延期）：附件在 Garage、source 存 object_key、
      // 访问需 AssetsService.viewUrl 授权（见根 CLAUDE.md「附件 URL 必须授权」），
      // 任何 widget 的默认网络加载都不可用。换掉 flyer_chat 也仍要注入。
      customImageProvider: _provider,
      // 破图显式容错：provider 重试耗尽 rethrow（如 DioException）时渲染占位
      // 而非走 reportError —— integration_test 下异常会进入
      // _pendingExceptionDetails 挂死用例（DEV-01 修复）。
      errorBuilder: _errorBuilder,
    );
  }
}
