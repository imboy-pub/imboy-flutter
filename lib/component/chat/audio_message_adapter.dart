// 语音消息统一视图模型 / Unified audio message view model (A03 工作包)。
//
// 目标：让自有 `AudioMessageBuilder` 同时适配两条数据路径，避免复制两套 UI：
//   (a) Chat Core 正式 `AudioMessage`（flyer chat hosted 迁移后由
//       chatMessageWidget 的 audioMessageBuilder 分发进来；字段：source /
//       duration / waveform / id / authorId / metadata）
//   (b) 旧 `CustomMessage`（收藏消息、引用上下文、VoiceMessageTypePlugin
//       插件链路；字段在 metadata：uri / duration_ms / waveform / played）
//
// 硬规则：播放回调必须携带真实消息 ID（两条路径的 messageId 都取自
// `Message.id`，不得用索引、时间戳或伪造 ID 代替）。

import 'package:flutter/foundation.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';

/// 语音消息的统一内部视图模型。
///
/// 由 [AudioMessageViewModel.fromCore]（正式 AudioMessage）或
/// [AudioMessageViewModel.fromCustom]（旧 CustomMessage）构造，
/// UI 层只消费本模型，不感知来源差异。
@immutable
class AudioMessageViewModel {
  const AudioMessageViewModel({
    required this.messageId,
    required this.authorId,
    required this.sourceUri,
    this.durationMs = 0,
    this.waveform,
    this.metadata,
  });

  /// 正式 Chat Core `AudioMessage` 路径。
  ///
  /// `source` 是 Garage object_key 或授权后的完整 URL（message_model_mapper
  /// 写入时已经过 `AssetsService.viewUrl` 授权拼装）；下载仍由
  /// AudioMessageBuilder 走 `IMBoyCacheManager`（object_key 短时签发）。
  factory AudioMessageViewModel.fromCore(AudioMessage message) {
    final metadata = message.metadata;
    final metaDurationMs = parseDurationMs(metadata?['duration_ms']);
    final coreDurationMs = message.duration.inMilliseconds;
    return AudioMessageViewModel(
      messageId: message.id,
      authorId: message.authorId,
      sourceUri: message.source,
      // metadata.duration_ms（落库 payload 原值）优先，core duration 兜底
      durationMs: metaDurationMs > 0 ? metaDurationMs : coreDurationMs,
      waveform: _waveformFromDynamic(message.waveform),
      metadata: metadata,
    );
  }

  /// 旧 `CustomMessage` 路径（metadata.uri / duration_ms / waveform）。
  factory AudioMessageViewModel.fromCustom(CustomMessage message) {
    final metadata = message.metadata;
    return AudioMessageViewModel(
      messageId: message.id,
      authorId: message.authorId,
      sourceUri: parseStringOrEmpty(metadata?['uri']),
      durationMs: parseDurationMs(metadata?['duration_ms']),
      waveform: _waveformFromDynamic(metadata?['waveform']),
      metadata: metadata,
    );
  }

  /// 按消息运行时类型分发；既不是 AudioMessage 也不是 CustomMessage 时返回
  /// null（调用方自行进入错误占位，不得伪造语音 UI）。
  static AudioMessageViewModel? tryFromMessage(Message message) {
    if (message is AudioMessage) {
      return AudioMessageViewModel.fromCore(message);
    }
    if (message is CustomMessage) {
      return AudioMessageViewModel.fromCustom(message);
    }
    return null;
  }

  /// 真实消息 ID（播放状态同步 / MessageRepo 已读标记的 key）。
  final String messageId;

  /// 发送者 ID（用于 isSentByMe 判定与气泡配色）。
  final String authorId;

  /// 音频资源地址：object_key 或完整 URL；空串表示不可下载（错误占位）。
  final String sourceUri;

  /// 元数据时长（毫秒）；0 表示未知，UI 层回退到播放器上报或估算。
  final int durationMs;

  /// 波形数据（0.0~1.0 归一化由来源保证；插件不可用时的降级绘制可用）。
  final List<double>? waveform;

  /// 原始 metadata（played / msg_type / peer_id 等原样透传）。
  final Map<String, dynamic>? metadata;

  /// 是否已播放（未读红点消失条件，两条路径同构：metadata.played）。
  bool get played => metadata?['played'] == true;

  /// metadata 里可容忍脏数据的解析结果（JSON 反序列化可能是 int/double/String）。
  static int parseDurationMs(Object? raw) {
    if (raw is int) return raw;
    if (raw is num) return raw.round();
    if (raw is String) return int.tryParse(raw) ?? 0;
    return 0;
  }

  static String parseStringOrEmpty(Object? raw) =>
      raw is String ? raw : (raw?.toString() ?? '');

  static List<double>? _waveformFromDynamic(Object? raw) {
    if (raw is List<double>) return raw;
    if (raw is Iterable<dynamic>) {
      try {
        return List<double>.from(raw);
      } catch (_) {
        return null;
      }
    }
    return null;
  }
}
