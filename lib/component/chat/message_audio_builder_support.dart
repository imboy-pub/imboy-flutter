// 语音消息 Builder 纯逻辑支撑件（A03；从 message_audio_builder_mobile.dart
// 下沉，保持移动端音频 Builder 与纯逻辑支撑职责分离。
//
// 只放无 State 依赖的纯逻辑与绘制器；播放控制、下载授权、生命周期仍归
// message_audio_builder_mobile.dart 的 State。mobile 与本文件同目录、
// 条件导入合同不变（stub 不消费本文件）。

import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/helper/func.dart';

/// mm:ss 时长格式化（语音气泡时长显示；播放中为 "当前/总" 两段拼接）。
String formatAudioDuration(Duration duration) {
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$minutes:$seconds';
}

/// 按文件大小估算音频时长（码率近似 64kbps；元数据时长缺失时的兜底）。
Duration estimateAudioDuration(String audioPath) {
  try {
    final file = File(audioPath);
    if (!file.existsSync()) {
      iPrint('音频文件不存在，使用默认时长');
      return const Duration(seconds: 1);
    }

    final fileSize = file.lengthSync();
    final estimatedDurationMs = (fileSize * 64 / 1000).round();
    final duration = Duration(milliseconds: estimatedDurationMs);

    iPrint('根据文件大小估算音频时长: ${duration.inMilliseconds}ms');

    if (duration.inSeconds == 0) {
      return const Duration(seconds: 1);
    }

    return duration;
  } catch (e) {
    iPrint('获取音频时长失败: ${e.runtimeType}');
    return const Duration(seconds: 1);
  }
}

/// 简单的波形绘制器，用于音频波形插件不可用时（支持动态声波与进度流光动画）
class SimpleWaveformPainter extends CustomPainter {
  const SimpleWaveformPainter({
    required this.isActive,
    required this.color,
    required this.inactiveColor,
    this.progress = 0.0,
  });

  final bool isActive;
  final Color color;
  final Color inactiveColor;
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final waveCount = 35;
    final waveWidth = size.width / waveCount;
    final paint = Paint()
      ..strokeWidth = waveWidth * 0.55
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < waveCount; i++) {
      // 1. 根据正弦波与余弦波动效计算实时动态波形高度
      double heightFactor;
      if (isActive) {
        // 利用 progress 加上水平索引偏置，形成非常自然的律动流光效果
        heightFactor =
            0.35 +
            0.55 *
                (0.5 * math.sin(progress * 2 * math.pi + i * 0.45) +
                    0.5 * math.cos(progress * 4 * math.pi - i * 0.2));
      } else {
        // 静止状态下的基础音浪特征
        heightFactor =
            0.2 +
            0.45 * (0.5 + 0.5 * (i % 3 == 0 ? 1.0 : (i % 5 == 0 ? 0.8 : 0.3)));
      }

      final waveHeight = size.height * heightFactor;

      // 2. 音频播放进度条流动高亮效果：
      // 如果当前音浪柱位置在播放进度比例内，就高亮为 active color，否则为 inactiveColor
      final x = i * waveWidth + waveWidth / 2;
      final currentProgressRatio = x / size.width;

      final isHighlighted = isActive
          ? (currentProgressRatio <= progress)
          : false;

      paint.color = isHighlighted ? color : inactiveColor;

      final y1 = (size.height - waveHeight) / 2;
      final y2 = (size.height + waveHeight) / 2;

      canvas.drawLine(Offset(x, y1), Offset(x, y2), paint);
    }
  }

  @override
  bool shouldRepaint(SimpleWaveformPainter oldDelegate) {
    return oldDelegate.isActive != isActive || oldDelegate.progress != progress;
  }
}
