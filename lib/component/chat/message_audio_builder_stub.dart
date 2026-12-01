// 音频消息组件 - Web 平台存根
//
// 此文件是条件导入的存根，用于不支持 audio_waveforms 的平台（如 Web）
// 实际的 AudioMessageBuilder 不会在这些平台使用
//
// 公开 API 必须与 message_audio_builder_mobile.dart 保持一致
//（双路径：Chat Core AudioMessage + 旧 CustomMessage，见 audio_message_adapter.dart）。
// 安全要求：占位提示只显示文案，不渲染 source/object_key/授权 URL。

import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/component/chat/message_spacing.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/font_types.dart';

/// Web 平台占位符音频组件
class AudioMessageBuilder extends StatefulWidget {
  final String type;
  final User user;

  /// 旧 CustomMessage 路径（与 mobile 版一致）。
  final CustomMessage? message;

  /// Chat Core 正式 AudioMessage 路径（与 mobile 版一致）。
  final AudioMessage? audioMessage;

  final Map<String, dynamic>? info;
  final void Function()? onPlay;
  final bool isPlaying;
  final bool isPaused;
  final int currentPositionMs;
  final int currentDurationMs;

  /// 旧路径播放回调（与 mobile 版签名一致）。
  final void Function(
    String audioPath,
    CustomMessage msg,
    Duration totalDuration,
  )?
  onPlayPause;

  /// 正式 AudioMessage 路径播放回调（与 mobile 版签名一致）。
  final void Function(
    String audioPath,
    AudioMessage msg,
    Duration totalDuration,
  )?
  onPlayPauseCore;

  /// 与 mobile 版签名一致的测试注入点；Web 存根不使用。
  @visibleForTesting
  final Future<File> Function(String uri)? loadAudioOverride;

  const AudioMessageBuilder({
    super.key,
    required this.type,
    required this.user,
    this.message,
    this.audioMessage,
    this.info,
    this.onPlay,
    this.isPlaying = false,
    this.isPaused = false,
    this.currentPositionMs = 0,
    this.currentDurationMs = 0,
    this.onPlayPause,
    this.onPlayPauseCore,
    this.loadAudioOverride,
  });

  @override
  State<AudioMessageBuilder> createState() => _AudioMessageBuilderStubState();
}

class _AudioMessageBuilderStubState extends State<AudioMessageBuilder> {
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      constraints: const BoxConstraints(minWidth: 200, minHeight: 60),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.borderRadiusLarge,
      ),
      child: Padding(
        padding: MessageSpacing.bubblePaddingAll,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(CupertinoIcons.music_note, size: 24),
            const SizedBox(width: 12),
            Text(
              t.common.webAudioNotSupported,
              style: context.textStyle(FontSizeType.normal),
            ),
          ],
        ),
      ),
    );
  }
}
