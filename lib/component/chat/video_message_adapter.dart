import 'package:flutter/foundation.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/store/model/model_parse_utils.dart';

/// 视频消息视图数据来源。
enum VideoMessageViewSource {
  /// Chat Core `VideoMessage`（pub.dev Hosted flutter_chat_core）。
  chatCoreVideoMessage,

  /// IMBoy `CustomMessage`（metadata uri/url/thumb/width/height/duration_ms）。
  imboyCustomMessage,
}

/// 视频消息统一视图数据。
///
/// MessageVideoBuilder 接管双路径（Chat Core `VideoMessage` 与 IMBoy
/// `CustomMessage`），两路字段差异在本 adapter 内归一化，渲染层只看 [VideoMessageViewData]。
@immutable
class VideoMessageViewData {
  const VideoMessageViewData({
    required this.source,
    required this.videoUrl,
    required this.thumbUrl,
    required this.width,
    required this.height,
    this.durationMs,
    this.name = '',
    this.size,
  });

  /// 来源路径（Chat Core / CustomMessage）。
  final VideoMessageViewSource source;

  /// 完整视频地址（仅用户点击后才经 VideoViewerPage 下载）。
  final String videoUrl;

  /// 缩略图地址（经 cachedImageProvider 授权缓存加载）。
  final String thumbUrl;

  /// 显示宽度（已带兜底默认值）。
  final double width;

  /// 显示高度（已带兜底默认值）。
  final double height;

  /// 视频时长（毫秒）；metadata 缺失时为 null（列表不显示时长角标）。
  final int? durationMs;

  /// 视频文件名（Chat Core `VideoMessage.name`；CustomMessage 路径可为空）。
  final String name;

  /// 视频字节数（Chat Core `VideoMessage.size`；CustomMessage 路径可为 null）。
  final int? size;
}

/// VideoMessage / CustomMessage → [VideoMessageViewData] 归一化 adapter。
abstract final class VideoMessageAdapter {
  /// 按运行时类型分流；不支持的消息类型抛 [ArgumentError]。
  static VideoMessageViewData fromMessage(Object? message) {
    if (message is VideoMessage) {
      return fromChatCore(message);
    }
    if (message is CustomMessage) {
      return fromCustom(message);
    }
    throw ArgumentError.value(
      message,
      'message',
      'VideoMessageAdapter 仅支持 VideoMessage / CustomMessage',
    );
  }

  /// Chat Core 路径：source / width / height / name / size + metadata thumb / duration_ms。
  static VideoMessageViewData fromChatCore(VideoMessage message) {
    final metadata = message.metadata ?? const <String, dynamic>{};
    return VideoMessageViewData(
      source: VideoMessageViewSource.chatCoreVideoMessage,
      videoUrl: message.source,
      thumbUrl: thumbUrlOf(metadata),
      width: dimensionOf(message.width, fallback: _defaultWidth),
      height: dimensionOf(message.height, fallback: _defaultHeight),
      durationMs: durationMsOf(metadata),
      name: message.name ?? '',
      size: message.size,
    );
  }

  /// IMBoy CustomMessage 路径：metadata uri/url/thumb/width/height/duration_ms。
  static VideoMessageViewData fromCustom(CustomMessage message) {
    final metadata = message.metadata ?? const <String, dynamic>{};
    return VideoMessageViewData(
      source: VideoMessageViewSource.imboyCustomMessage,
      videoUrl: parseModelString(metadata['uri'] ?? metadata['url']),
      thumbUrl: thumbUrlOf(metadata),
      width: dimensionOf(metadata['width'], fallback: _defaultWidth),
      height: dimensionOf(metadata['height'], fallback: _defaultHeight),
      durationMs: durationMsOf(metadata),
      name: parseModelString(metadata['name']),
      size: parseModelNullableInt(metadata['size']),
    );
  }

  /// 缩略图地址兼容：`thumb` 可能是 `{uri|url}` Map 或裸字符串。
  static String thumbUrlOf(Map<String, dynamic> metadata) {
    final thumb = metadata['thumb'];
    if (thumb is Map) {
      return parseModelString(thumb['uri'] ?? thumb['url']);
    }
    return thumb?.toString() ?? '';
  }

  /// 时长毫秒：非正数 / 非数字返回 null（列表不显示时长角标）。
  static int? durationMsOf(Map<String, dynamic> metadata) {
    final ms = metadata['duration_ms'];
    if (ms is! num || ms <= 0) {
      return null;
    }
    return ms.toInt();
  }

  /// 尺寸归一：非数字或非正数回退默认值。
  static double dimensionOf(dynamic value, {required double fallback}) {
    if (value is! num || value <= 0) {
      return fallback;
    }
    return value.toDouble();
  }

  static const double _defaultWidth = 320;
  static const double _defaultHeight = 180;
}
