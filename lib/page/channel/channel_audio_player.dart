import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/service/voice_playback_service.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

/// 频道消息卡片内的原地语音播放控件。
///
/// 2026-12-22 从 channel_message_item.dart 原样拆出（文件尺寸棘轮：该文件
/// 1210 行越过其「不得增长」基线 1205，CI run 51006761281）。行为逐行等价
/// 迁移，仅私有类升为公开组件。
class ChannelAudioPlayer extends ConsumerStatefulWidget {
  final String uri;
  final String messageId;
  final int durationSec;
  final int durationMs;
  final Color textColor;

  const ChannelAudioPlayer({
    super.key,
    required this.uri,
    required this.messageId,
    required this.durationSec,
    required this.durationMs,
    required this.textColor,
  });

  @override
  ConsumerState<ChannelAudioPlayer> createState() => _ChannelAudioPlayerState();
}

class _ChannelAudioPlayerState extends ConsumerState<ChannelAudioPlayer> {
  bool _isLoading = false;

  Future<void> _togglePlay() async {
    if (_isLoading) return;

    final playbackState = ref.read(voicePlaybackServiceProvider);
    final notifier = ref.read(voicePlaybackServiceProvider.notifier);

    if (playbackState.currentAudioPath == widget.uri &&
        playbackState.isPlaying) {
      await notifier.pause();
      return;
    }

    if (playbackState.currentAudioPath == widget.uri &&
        playbackState.isPaused) {
      await notifier.resume();
      return;
    }

    setState(() => _isLoading = true);
    try {
      final file = await IMBoyCacheManager().getSingleFile(
        widget.uri,
        validateImageData: false,
      );

      if (await file.exists() && mounted) {
        await notifier.play(
          path: file.path,
          messageId: widget.messageId,
          durationMs: widget.durationMs,
        );
      }
    } catch (e) {
      iPrint('播放频道语音失败: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final playbackState = ref.watch(voicePlaybackServiceProvider);
    final isThis = playbackState.currentMessageId == widget.messageId;
    final isPlaying = isThis && playbackState.isPlaying;

    return GestureDetector(
      onTap: _togglePlay,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CupertinoActivityIndicator(color: widget.textColor),
                  )
                : Icon(
                    isPlaying
                        ? CupertinoIcons.pause_circle_fill
                        : CupertinoIcons.play_circle_fill,
                    color: widget.textColor,
                    size: 20,
                  ),
            AppSpacing.horizontalSmall,
            Text(
              "${widget.durationSec}''",
              style: context
                  .textStyle(
                    FontSizeType.normal,
                    fontWeight: FontWeight.bold,
                    color: widget.textColor,
                  )
                  .copyWith(fontFamily: 'monospace'),
            ),
          ],
        ),
      ),
    );
  }
}
