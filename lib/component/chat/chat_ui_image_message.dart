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

import 'package:flutter/widgets.dart';

import 'package:flutter_chat_core/flutter_chat_core.dart' show ImageMessage;
import 'package:flyer_chat_image_message/flyer_chat_image_message.dart';

import 'package:imboy/component/chat/chat_image_load.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/page/chat/widget/chat_image_error_builder.dart';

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
    return ChatImageLoad(
      key: raceGuardKey(message),
      message: message,
      imageProviderFactory: () => imageProviderFactory(message),
      errorBuilder: chatImageErrorBuilder,
      builder: (provider, errorBuilder) => FlyerChatImageMessage(
        message: message,
        index: index,
        showStatus: showStatus,
        showTime: showTime,
        // object_key 必须经授权 provider；不能用第三方默认网络加载。
        customImageProvider: provider,
        // 重试耗尽后保留显式占位，避免异常进入 FlutterError 管道。
        errorBuilder: errorBuilder,
      ),
    );
  }
}
