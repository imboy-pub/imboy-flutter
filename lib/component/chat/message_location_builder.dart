import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/store/model/model_parse_utils.dart';

import 'package:map_launcher/map_launcher.dart';
import 'package:octo_image/octo_image.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/chat/message_spacing.dart';
import 'package:imboy/component/image_gallery/image_gallery.dart';
import 'package:imboy/component/ui/shimmer_box.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/plugins/contracts/message_type_plugin.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/message_type_normalizer.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/modules/messaging/infrastructure/message_model_mapper.dart';

class LocationMessageBuilder extends StatefulWidget {
  final User user;
  final CustomMessage? message;
  final Map<String, dynamic>? info;

  final void Function()? onPlay;

  /// 缩略图 ImageProvider 注入点（测试/A4 覆写用）；缺省
  /// `cachedImageProvider(thumb, w: 屏宽)` 走 view_url 授权缓存加载。
  final ImageProvider<Object>? thumbnailProvider;

  /// 地图选择弹层回调注入点；缺省 [LocationMessageBuilderState._showMapsSheet]
  /// （map_launcher 地图选择/打开）。
  final void Function(BuildContext context, CustomMessage msg)? onShowMapsSheet;

  const LocationMessageBuilder({
    super.key,
    required this.user,
    this.message,
    this.info,
    this.onPlay,
    this.thumbnailProvider,
    this.onShowMapsSheet,
  });

  /// Chat Core 消息类型对接工厂（A05）。
  ///
  /// `flyer_chat_location_message` 包移除后，位置消息在 Chat Core 侧仍是
  /// `CustomMessage`（msg_type=location，wire format / metadata 不变）。
  /// A4 未来如需独立的 `locationMessageBuilder` 分支（或 customMessageBuilder
  /// 之外的注册路径），调用本工厂即可；非位置消息返回 null，调用方继续走
  /// 其它分支。UI 逻辑不重写，仍由 [LocationMessageBuilder] 承载。
  static LocationMessageBuilder? fromChatCoreMessage(
    Message message,
    User user,
  ) {
    if (message is! CustomMessage) {
      return null;
    }
    final msgType = MessageTypeNormalizer.renderType(
      effectiveMsgType: message.metadata?['effective_msg_type']?.toString(),
      rawMsgType: message.metadata?['msg_type']?.toString(),
    );
    if (msgType != MessageType.location) {
      return null;
    }
    return LocationMessageBuilder(message: message, user: user);
  }

  @override
  LocationMessageBuilderState createState() => LocationMessageBuilderState();
}

class LocationMessageBuilderState extends State<LocationMessageBuilder> {
  late Future<CustomMessage?> messageFuture;

  @override
  void initState() {
    super.initState();
    messageFuture = _getMessage();
  }

  Future<CustomMessage?> _getMessage() async {
    if (widget.message != null) {
      return widget.message;
    } else if (widget.info != null) {
      return await MessageModel.fromJson(widget.info!).toTypeMessage()
          as CustomMessage;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<CustomMessage?>(
      future: messageFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          // 骨架尺寸与最终卡片 240×200 完全一致：原来是居中的
          // CircularProgressIndicator，尺寸和成品对不上，加载完成时
          // 整条气泡会跳一下。
          return const _LocationSkeleton();
        }
        final msg = snapshot.data;
        if (msg == null) {
          return const _LocationSkeleton();
        }
        // 构建消息视图
        return _buildMessageView(context, msg);
      },
    );
  }

  void _showMapsSheet(BuildContext context, CustomMessage msg) {
    final lat = double.tryParse(msg.metadata?['latitude']?.toString() ?? '');
    final lng = double.tryParse(msg.metadata?['longitude']?.toString() ?? '');
    if (lat == null || lng == null) return;
    final title = msg.metadata?['title']?.toString() ?? '';

    // map_launcher 7 要求显式列出地图，保持原有地图选择范围。
    // 先构建 marker 请求，再查询当前
    // 设备可用的地图（含已安装原生 app 与支持 universal link 的地图）。
    final request = MapLauncher.marker(LocationCoords(lat, lng, title: title));

    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => Container(
        color: Theme.of(context).colorScheme.surface,
        child: FutureBuilder<List<SupportedMap>>(
          future: request.getSupportedMaps(const [
            MapApp.apple,
            MapApp.google,
            MapApp.waze,
            MapApp.yandexMaps,
            MapApp.doubleGis,
            MapApp.here,
            MapApp.mapyCz,
            MapApp.mappls,
            MapApp.googleGo,
            MapApp.amap,
            MapApp.baidu,
            MapApp.yandexNavi,
            MapApp.citymapper,
            MapApp.mapswithme,
            MapApp.osmand,
            MapApp.osmandplus,
            MapApp.tencent,
            MapApp.petal,
            MapApp.tomtomgo,
            MapApp.tomtomgofleet,
            MapApp.copilot,
            MapApp.sygicTruck,
            MapApp.flitsmeister,
            MapApp.naver,
            MapApp.kakao,
            MapApp.tmap,
            MapApp.moovit,
            MapApp.neshan,
            MapApp.airnavPro,
            MapApp.magicEarth,
          ]),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CupertinoActivityIndicator());
            }
            final maps = snapshot.data!;
            if (maps.isEmpty) {
              return Center(child: Text(t.common.notInstallAnyMapApp));
            }
            return SingleChildScrollView(
              child: Wrap(
                children: maps.map<Widget>((m) {
                  return ListTile(
                    onTap: () => m.show(),
                    title: Text(m.name),
                    leading: Image.memory(
                      m.iconBytes,
                      height: 30.0,
                      width: 30.0,
                    ),
                  );
                }).toList(),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildMessageView(BuildContext context, CustomMessage msg) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isSentByMe = widget.user.id == msg.authorId;

    final borderRadius = MessageSpacing.getBubbleBorderRadius(isSentByMe);
    final backgroundColor = AppColors.getChatBubbleBackground(
      isSentByMe,
      false,
      theme.brightness,
    );

    final titleColor = isSentByMe
        ? AppColors.sentMessageText
        : AppColors.getTextColor(theme.brightness);
    final addressColor = isSentByMe
        ? AppColors.sentMessageText.withValues(alpha: 0.7)
        : AppColors.getTextColor(theme.brightness, isSecondary: true);

    String thumb = parseModelString(msg.metadata?['thumb']);

    return Container(
      width: 240,
      height: 200,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius,
        border: AppColors.getReceivedBubbleDivider(
          isSentByMe,
          theme.brightness,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: () => widget.onShowMapsSheet != null
                ? widget.onShowMapsSheet!(context, msg)
                : _showMapsSheet(context, msg),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 12.0,
                vertical: 8.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    msg.metadata?['title']?.toString() ?? '',
                    style: context.textStyle(
                      FontSizeType.normal,
                      color: titleColor,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    msg.metadata?['address']?.toString() ?? '',
                    style: context.textStyle(
                      FontSizeType.caption2,
                      color: addressColor,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () async {
                zoomInPhotoView(context, thumb);
              },
              child: Stack(
                fit: StackFit.expand,
                children: [
                  OctoImage(
                    fit: BoxFit.cover,
                    image:
                        widget.thumbnailProvider ??
                        cachedImageProvider(
                          thumb,
                          w: MediaQuery.of(context).size.width,
                        ),
                    errorBuilder: (context, error, stacktrace) => Container(
                      color: isDark
                          ? AppColors.placeholderSurfaceDark
                          : AppColors.placeholderSurfaceLight,
                      child: Icon(
                        CupertinoIcons.map,
                        color: isDark
                            ? AppColors.mediaScrimWhite.withValues(alpha: 0.3)
                            : AppColors.mediaScrimBlack.withValues(alpha: 0.26),
                        size: 36,
                      ),
                    ),
                  ),
                  Center(
                    child: Icon(
                      CupertinoIcons.location,
                      color: AppColors.getIosRed(theme.brightness),
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 位置卡骨架：与成品卡片同尺寸，避免加载完成时气泡跳动
class _LocationSkeleton extends StatelessWidget {
  const _LocationSkeleton();

  @override
  Widget build(BuildContext context) {
    return ShimmerBox(
      baseColor: AppColors.shimmerBase,
      highlightColor: AppColors.shimmerHighlight,
      child: Container(
        width: 240,
        height: 200,
        decoration: BoxDecoration(
          color: AppColors.shimmerBase,
          borderRadius: BorderRadius.circular(
            MessageSpacing.bubbleBorderRadius,
          ),
        ),
      ),
    );
  }
}

class LocationMessageTypePlugin implements MessageTypePlugin {
  const LocationMessageTypePlugin();

  @override
  String get id => 'builtin:${MessageType.location}';

  @override
  bool get isEnabled => true;

  @override
  MessagePluginSurface get surface => MessagePluginSurface.standalone;

  @override
  String get type => MessageType.location;

  @override
  Widget build(MessageViewModel message, MessageRenderContext context) {
    return LocationMessageBuilder(message: message, user: context.user);
  }
}
