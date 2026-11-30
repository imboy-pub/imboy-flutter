// lib/component/chat/chat_ui_media_bridge.dart
//
// A4（FCH-20261130-V3）音频/视频消息 Chat builders 注册接线适配层。
//
// 背景：Vendor 的 `FlyerChatAudioMessage`/`FlyerChatVideoMessage`（gitee fork
// 仓内 501/418 行）**本来就是 IMBoy 自有实现**（import package:imboy 的授权
// 缓存/主题/已播未读），只是顶着 Flyer 包名。迁移后这两份代码由 A2
// （message_audio_builder*.dart 接管正式 AudioMessage）与 A3
// （message_video_builder.dart 接管正式 VideoMessage）承载，依赖被删除。
//
// A4 的职责只是把 chat_page.dart builders 的注册点从 Vendor widget 换到
// IMBoy Builder。当 A2/A3 的正式 AudioMessage/VideoMessage 工厂尚未落到本
// 分支时，本适配层提供唯一接线点（registry 工厂注入），未注册时渲染诚实
// 的占位（不碰网络、不假装能播放）。
//
// TODO(A2-integration): A2 的 AudioMessageBuilder 接管正式 AudioMessage 后，
//   在 ChatPage 初始化处调用 ChatUiMediaBuilderRegistry.registerAudio(...)
//   （或直接把 chat_page 的 audioMessageBuilder 改为直连 A2 工厂）并删除
//   本占位路径。缺口明细见 RUN_ROOT/agents/A4/RESULT.json.api_drift_notes。
// TODO(A3-integration): 同上，video 侧对接 MessageVideoBuilder 的
//   VideoMessage 分支。

import 'package:flutter/widgets.dart';

import 'package:flutter_chat_core/flutter_chat_core.dart'
    show AudioMessage, VideoMessage;
import 'package:material_ui/material_ui.dart'
    show Icons, Icon, Theme, Brightness, IconData, Semantics;

import 'package:imboy/theme/default/app_colors.dart';

/// IMBoy 音频 Builder 工厂签名（A2 落地后由其提供实现）。
typedef ChatUiAudioMessageFactory = Widget Function(
  BuildContext context,
  AudioMessage message, {
  required bool isSentByMe,
});

/// IMBoy 视频 Builder 工厂签名（A3 落地后由其提供实现）。
typedef ChatUiVideoMessageFactory = Widget Function(
  BuildContext context,
  VideoMessage message, {
  required bool isSentByMe,
});

/// audio/video Chat builder 的中央接线点。
///
/// 只在 ChatPage 侧读取；A2/A3 集成时注册（或 A0 集成时替换为直连工厂）。
/// 不持状态、不并发安全诉求（单线程 UI 注册发生在 ChatPage 挂载前）。
abstract final class ChatUiMediaBuilderRegistry {
  static ChatUiAudioMessageFactory? _audio;
  static ChatUiVideoMessageFactory? _video;

  static ChatUiAudioMessageFactory? get audioFactory => _audio;
  static ChatUiVideoMessageFactory? get videoFactory => _video;

  /// A2 集成点：注册接管正式 [AudioMessage] 的 IMBoy 音频工厂。
  static void registerAudio(ChatUiAudioMessageFactory factory) =>
      _audio = factory;

  /// A3 集成点：注册接管正式 [VideoMessage] 的 IMBoy 视频工厂。
  static void registerVideo(ChatUiVideoMessageFactory factory) =>
      _video = factory;

  /// 测试/集成重置。
  static void reset() {
    _audio = null;
    _video = null;
  }
}

/// 音频消息注册接线（chat_page audioMessageBuilder 使用）。
///
/// 已注册 A2 工厂 → 委托；未注册 → 渲染不碰网络的静态占位。
class ChatUiAudioMessageBridge extends StatelessWidget {
  const ChatUiAudioMessageBridge({
    super.key,
    required this.message,
    required this.isSentByMe,
  });

  final AudioMessage message;
  final bool isSentByMe;

  @override
  Widget build(BuildContext context) {
    final factory = ChatUiMediaBuilderRegistry.audioFactory;
    if (factory != null) {
      return factory(context, message, isSentByMe: isSentByMe);
    }
    return const _UnwiredMediaPlaceholder(
      iconData: Icons.graphic_eq,
      semanticLabel: 'audio builder pending A2 integration',
    );
  }
}

/// 视频消息注册接线（chat_page videoMessageBuilder 使用）。
class ChatUiVideoMessageBridge extends StatelessWidget {
  const ChatUiVideoMessageBridge({
    super.key,
    required this.message,
    required this.isSentByMe,
  });

  final VideoMessage message;
  final bool isSentByMe;

  @override
  Widget build(BuildContext context) {
    final factory = ChatUiMediaBuilderRegistry.videoFactory;
    if (factory != null) {
      return factory(context, message, isSentByMe: isSentByMe);
    }
    return const _UnwiredMediaPlaceholder(
      iconData: Icons.videocam_outlined,
      semanticLabel: 'video builder pending A3 integration',
    );
  }
}

/// 未接线占位：静态、零网络、零播放副作用（诚实降级，不假装可用）。
class _UnwiredMediaPlaceholder extends StatelessWidget {
  const _UnwiredMediaPlaceholder({
    required this.iconData,
    required this.semanticLabel,
  });

  final IconData iconData;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Semantics(
      label: semanticLabel,
      button: false,
      child: Container(
        height: 56,
        width: 160,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.placeholderSurfaceDark
              : AppColors.placeholderSurfaceLight,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Icon(
          iconData,
          size: 24,
          color: isDark
              ? AppColors.mediaScrimWhite.withValues(alpha: 0.5)
              : AppColors.mediaScrimBlack.withValues(alpha: 0.4),
        ),
      ),
    );
  }
}
