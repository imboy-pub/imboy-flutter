import 'dart:ui' show ImageFilter;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/chat/message_spacing.dart';
import 'package:imboy/component/chat/video_message_adapter.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/plugins/contracts/message_type_plugin.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:octo_image/octo_image.dart';
import 'package:imboy/component/ui/shimmer_box.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/font_types.dart';

export 'package:imboy/component/chat/video_message_adapter.dart'
    show VideoMessageAdapter, VideoMessageViewData, VideoMessageViewSource;

/// 视频消息打开回调：`context` + 归一化视图数据。
typedef VideoMessageOpener = void Function(
  BuildContext context,
  VideoMessageViewData data,
);

/// 默认打开器：统一走 GoRouter `/video_viewer`（对齐
/// channel_detail_page.dart / channel_message_item.dart 的写法）。
///
/// 列表预览**绝不**主动下载完整视频：完整下载只在用户点击进入
/// [VideoViewerPage] 后发生（`IMBoyCacheManager.getSingleFile(
/// validateImageData: false)`，视频文件不走图片魔数校验），
/// 初始化、播放、暂停、恢复、循环、全屏、返回、错误恢复与
/// VideoPlayerController dispose 全部由 VideoViewerPage 持有。
void defaultOpenVideo(BuildContext context, VideoMessageViewData data) {
  if (data.videoUrl.isEmpty) {
    return;
  }
  context.push(
    '/video_viewer?url=${Uri.encodeComponent(data.videoUrl)}'
    '&thumb=${Uri.encodeComponent(data.thumbUrl)}',
  );
}

/// 视频消息构建器（IMBoy Builder，A04）。
///
/// 统一接管两条渲染路径（内部经 [VideoMessageAdapter] 归一化）：
/// - Chat Core `VideoMessage`（[MessageVideoBuilder.chatCore]，A4 中央注册
///   `videoMessageBuilder` 时接入）；
/// - IMBoy `CustomMessage`（[MessageVideoBuilder]，VideoMessageTypePlugin
///   历史入口，metadata uri/url/thumb/width/height/duration_ms）。
///
/// 保留既有行为：缩略图授权缓存加载（[cachedImageProvider]）、列表不主动
/// 下载完整视频（点击才下载）、`/video_viewer` GoRouter 入口、亮暗主题、
/// 尺寸约束与气泡视觉。不再引入第三方 FlyerChatVideoMessage。
class MessageVideoBuilder extends StatelessWidget {
  /// IMBoy CustomMessage 路径（VideoMessageTypePlugin 历史入口）。
  const MessageVideoBuilder({
    super.key,
    required this.type,
    required CustomMessage this.message,
    required this.user,
    this.onOpen,
    this.thumbnailProvider,
  }) : videoMessage = null;

  /// Chat Core `VideoMessage` 路径（A4 的 `videoMessageBuilder` 注册用）。
  ///
  /// `user` 仅保留参数位以对齐插件签名，本 Builder 渲染不依赖它。
  const MessageVideoBuilder.chatCore({
    super.key,
    required VideoMessage this.videoMessage,
    this.type = 'C2C',
    this.onOpen,
    this.thumbnailProvider,
  }) : message = null,
       user = const User(id: 'imboy-chat-core');

  /// 消息类型（C2C/C2G，透传保留）。
  final String type;

  /// CustomMessage 路径消息（与 [videoMessage] 二选一）。
  final CustomMessage? message;

  /// Chat Core 路径消息（与 [message] 二选一）。
  final VideoMessage? videoMessage;

  /// 消息作者（渲染不依赖；保留以兼容插件调用形态）。
  final User user;

  /// 打开视频回调（测试/A4 注入点）；缺省走 [defaultOpenVideo]。
  final VideoMessageOpener? onOpen;

  /// 缩略图 ImageProvider 注入点；缺省 `cachedImageProvider(thumbUrl)`
  /// （view_url 授权 + Garage object_key 异步换取短时 URL 的缓存加载）。
  final ImageProvider<Object>? thumbnailProvider;

  @override
  Widget build(BuildContext context) {
    final data = VideoMessageAdapter.fromMessage(message ?? videoMessage);

    // 计算显示比例（列表预览按屏宽约束，保持宽高比）
    final double maxWidth = MediaQuery.of(context).size.width * 0.65;
    double displayWidth = data.width;
    double displayHeight = data.height;

    if (displayWidth > maxWidth) {
      final ratio = maxWidth / displayWidth;
      displayWidth = maxWidth;
      displayHeight = displayHeight * ratio;
    }

    return GestureDetector(
      onTap: () {
        final opener = onOpen ?? defaultOpenVideo;
        opener(context, data);
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(MessageSpacing.imageBorderRadius),
        child: SizedBox(
          width: displayWidth,
          height: displayHeight,
          child: Stack(
            alignment: Alignment.center,
            fit: StackFit.expand,
            children: [
              OctoImage(
                image: thumbnailProvider ?? cachedImageProvider(data.thumbUrl),
                fit: BoxFit.cover,
                placeholderBuilder: (context) => ShimmerBox(
                  baseColor: AppColors.shimmerBase,
                  highlightColor: AppColors.shimmerHighlight,
                  child: Container(color: AppColors.mediaScrimWhite),
                ),
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColors.mediaScrimBlack.withValues(alpha: 0.26),
                  child: const Icon(
                    CupertinoIcons.videocam,
                    color: AppColors.mediaScrimWhite,
                  ),
                ),
              ),
              // 底部阴影遮罩，确保时间标签清晰可见
              if (data.durationMs != null)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  height: 40,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          AppColors.mediaScrimBlack.withValues(alpha: 0.4),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              // 经典 iOS 玻璃态播放按钮
              Center(
                child: ClipOval(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                    child: Container(
                      width: MessageSpacing.videoPlayButtonSize,
                      height: MessageSpacing.videoPlayButtonSize,
                      decoration: BoxDecoration(
                        color: AppColors.mediaScrimWhite.withValues(
                          alpha: 0.15,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.mediaScrimWhite.withValues(
                            alpha: 0.3,
                          ),
                          width: 1.5,
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          CupertinoIcons.play_fill,
                          color: AppColors.mediaScrimWhite,
                          size: MessageSpacing.videoPlayButtonIconSize,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (data.durationMs != null)
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.mediaScrimBlack.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      _formatDuration(data.durationMs!),
                      style: context
                          .textStyle(
                            FontSizeType.tiny,
                            color: AppColors.mediaScrimWhite,
                            fontWeight: FontWeight.w600,
                          )
                          .copyWith(fontFamily: 'SF Mono'),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDuration(int ms) {
    final seconds = (ms / 1000).floor();
    final minutes = (seconds / 60).floor();
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }
}

/// Chat Core `videoMessageBuilder` 对接工厂（A4 中央注册用）。
///
/// 签名对齐 flutter_chat_core `VideoMessageBuilder` typedef：
/// `(context, message, index, {required isSentByMe, groupStatus})`。
/// A4 在 chat_page.dart 注册时如需语义化包装（semanticMessage），由 A4 在
/// 调用侧完成；本工厂只交付 Builder 本体。
Widget imboyVideoMessageBuilder(
  BuildContext context,
  VideoMessage message,
  int index, {
  required bool isSentByMe,
  MessageGroupStatus? groupStatus,
  VideoMessageOpener? onOpen,
  ImageProvider<Object>? thumbnailProvider,
}) {
  return MessageVideoBuilder.chatCore(
    videoMessage: message,
    onOpen: onOpen,
    thumbnailProvider: thumbnailProvider,
  );
}

/// 视频消息插件注册（CustomMessage 路径，历史入口保持不变）。
class VideoMessageTypePlugin implements MessageTypePlugin {
  const VideoMessageTypePlugin();

  @override
  String get id => 'builtin:${MessageType.video}';

  @override
  bool get isEnabled => true;

  @override
  MessagePluginSurface get surface => MessagePluginSurface.standalone;

  @override
  String get type => MessageType.video;

  @override
  Widget build(MessageViewModel message, MessageRenderContext context) {
    return MessageVideoBuilder(
      type: context.type,
      message: message,
      user: context.user,
    );
  }
}
