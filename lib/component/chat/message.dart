import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/http/browser_received_attachment.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/web_writer_gate.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart'
    hide VideoMessageBuilder, AudioMessageBuilder;
import 'package:octo_image/octo_image.dart';
import 'package:open_file/open_file.dart';
import 'package:imboy/component/ui/shimmer_box.dart';

import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/modules/enterprise_app/public.dart'
    show HostedMessageBubbleDecoration;
import 'package:imboy/plugins/builtin/register_builtin_plugins.dart';
import 'package:imboy/plugins/contracts/message_type_plugin.dart';
import 'package:imboy/plugins/registry/message_type_registry.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/message_type_normalizer.dart';
import 'package:imboy/service/message_preview_text.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/font_types.dart';

import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart'
    show parseModelNullableInt, parseModelString;
import 'package:imboy/store/repository/user_repo_local.dart';

import 'message_spacing.dart';
import 'message_audio_builder.dart';
import 'message_location_builder.dart';
import 'message_revoked_builder.dart';

import 'package:imboy/i18n/strings.g.dart';

/// 构建自定义消息主入口
class CustomMessageBuilder extends StatelessWidget {
  const CustomMessageBuilder({
    super.key,
    required this.type, // C2C C2G
    required this.message,
    this.registry,
    this.onPlayPause,
    // 播放状态参数（用于语音消息）
    this.isPlaying = false,
    this.isPaused = false,
    this.currentPositionMs = 0,
    this.currentDurationMs = 0,
    // 当前会话的所有消息（用于图片预览时获取其他图片）
    this.messages,
    // 点击引用块跳回原消息
    this.onQuoteTap,
  });

  final String type; // C2C C2G
  final CustomMessage message;
  final MessageTypeRegistry? registry;
  final void Function(
    String audioPath,
    CustomMessage msg,
    Duration totalDuration,
  )?
  onPlayPause;
  // 播放状态参数（用于语音消息）
  final bool isPlaying;
  final bool isPaused;
  final int currentPositionMs;
  final int currentDurationMs;
  // 当前会话的所有消息
  final List<dynamic>? messages;
  final void Function(String quotedMessageId)? onQuoteTap;

  Widget _wrapWithDefaultBubble(
    BuildContext context,
    Widget child,
    bool isSentByMe,
  ) {
    final theme = Theme.of(context);
    final borderRadius = MessageSpacing.getBubbleBorderRadius(isSentByMe);
    // DESIGN.md 第 9/10 章：气泡背景统一走 AppColors，
    // 发送=品牌蓝 / 接收=surface（暗色映射对应 darkSurface）
    final backgroundColor = AppColors.getChatBubbleBackground(
      isSentByMe,
      false,
      theme.brightness,
    );

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: borderRadius,
        // DESIGN.md §9.1 聊天气泡：iOS 气泡 **不带阴影**（与 message_bubble_style 一致）；
        // 接收方亮色加 0.5pt iosGray5 发丝边框区分白底气泡，发送方/暗色无边框。
        border: AppColors.getReceivedBubbleDivider(
          isSentByMe,
          theme.brightness,
        ),
      ),
      padding: MessageSpacing.bubblePaddingSymmetric,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = User(
      id: UserRepoLocal.to.currentUid,
      name: UserRepoLocal.to.current.nickname,
      imageSource: UserRepoLocal.to.current.avatar,
    );
    bool isSentByMe = message.authorId == user.id;
    Widget content = const SizedBox.shrink();
    try {
      // effective_msg_type 是 WS 回显时的写时缓存，旧版本曾把
      // redPacket/transfer/groupSchedule 归一化成 unsupported 并持久化，
      // 渲染层优先读它会把脏缓存渲染成「不支持的消息类型」；
      // msg_type 原值才是真值，见 MessageTypeNormalizer.renderType。
      final effectiveMsgType = MessageTypeNormalizer.renderType(
        effectiveMsgType: message.metadata?['effective_msg_type']?.toString(),
        rawMsgType: message.metadata?['msg_type']?.toString(),
      );
      // status 从 WS 回显 / SQLite 回来不保证是 int（旧版本曾把转账的
      // status 以 String 持久化），`as int?` 强转会抛 TypeError 被 catch
      // 兜底成「不支持的消息类型」。parseModelNullableInt 与 chat_page 同款防御。
      final status = parseModelNullableInt(message.metadata?['status']);

      // 方案 D: 检查 status 字段（撤回状态 30-39）
      if (IMBoyMessageStatus.isRevokedStatus(status)) {
        // status = 30 (peer_revoked) 或 31 (my_revoked)
        content = _wrapWithDefaultBubble(
          context,
          RevokedMessageBuilder(message: message, user: user),
          isSentByMe,
        );
      } else {
        final messageType = effectiveMsgType.toString();
        // G 消费（ECC-074 O3.2）：取消系统提示（服务端 text +
        // payload.system_tip=true）居中灰字渲染，不进气泡/无头像；
        // 老版本无此分支 → 按普通文本气泡降级（可读，向后兼容安全）。
        final metadata = message.metadata ?? const <String, dynamic>{};
        if (effectiveMsgType == MessageType.text &&
            metadata['system_tip'] == true) {
          content = _SystemTipText(text: metadata['text']?.toString() ?? '');
        } else {
          final pluginRegistry = registry ?? defaultMessageTypeRegistry;
          final renderContext = MessageRenderContext(
            context: context,
            type: type,
            user: user,
            isSentByMe: isSentByMe,
            bubbleWrapper: (child) =>
                _wrapWithDefaultBubble(context, child, isSentByMe),
            onPlayPause: onPlayPause,
            isPlaying: isPlaying,
            isPaused: isPaused,
            currentPositionMs: currentPositionMs,
            currentDurationMs: currentDurationMs,
            messages: messages,
            onQuoteTap: onQuoteTap,
          );
          final plugin = pluginRegistry.resolve(
            messageType.isEmpty ? MessageType.unsupported : messageType,
          );
          final builtContent = plugin.build(message, renderContext);
          content = plugin.surface == MessagePluginSurface.bubble
              ? _wrapWithDefaultBubble(context, builtContent, isSentByMe)
              : builtContent;
        }
      }
    } catch (e) {
      iPrint("> on CustomMessageBuilder error: ${e.runtimeType}");
      final fallbackPlugin = (registry ?? defaultMessageTypeRegistry).resolve(
        MessageType.unsupported,
      );
      final fallbackContext = MessageRenderContext(
        context: context,
        type: type,
        user: user,
        isSentByMe: isSentByMe,
        bubbleWrapper: (child) =>
            _wrapWithDefaultBubble(context, child, isSentByMe),
        onPlayPause: onPlayPause,
        isPlaying: isPlaying,
        isPaused: isPaused,
        currentPositionMs: currentPositionMs,
        currentDurationMs: currentDurationMs,
        messages: messages,
      );
      final fallbackContent = fallbackPlugin.build(message, fallbackContext);
      content = fallbackPlugin.surface == MessagePluginSurface.bubble
          ? _wrapWithDefaultBubble(context, fallbackContent, isSentByMe)
          : fallbackContent;
    }
    // FULL-05：企业托管（Application 代发 / 人工经应用）消息在气泡上叠加来源
    // 事实与「非 E2EE」标记——企业托管消息不得被渲染成普通 Human 直发的加密
    // 消息（判定唯一入口见 enterprise_app/domain/enterprise_message_origin.dart）。
    // 普通 Human 消息原样返回，Human-Human E2EE 渲染链零改动（返回 == content）。
    return HostedMessageBubbleDecoration.decorate(
      context: context,
      metadata: message.metadata,
      child: content,
    );
  }
}

/// 取消系统提示（G）：居中灰字，无气泡/头像/状态图标——与群系统事件行的
/// 视觉约定一致；文本为服务端下发（"XX 取消了日程「…」"）。
class _SystemTipText extends StatelessWidget {
  final String text;

  const _SystemTipText({required this.text});

  @override
  Widget build(BuildContext context) {
    final style = context.textStyle(
      FontSizeType.caption2,
      color: AppColors.iosGray,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      child: Center(
        child: Text(
          text,
          style: style,
          textAlign: TextAlign.center,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }
}

/// 构建被引用消息Widget
Widget messageMsgWidget(BuildContext context, Message msg, {Color? txtColor}) {
  final user = User(
    id: UserRepoLocal.to.currentUid,
    name: UserRepoLocal.to.current.nickname,
    imageSource: UserRepoLocal.to.current.avatar,
  );

  // DESIGN.md §3.4：中文正文行高 1.4（多行预览可读性）
  final textStyle = context
      .textStyle(FontSizeType.normal, color: txtColor)
      .copyWith(height: 1.4);

  // 【重构】WebSocket API v2.0: msg_type 原值优先（见 renderType 注释：
  // 旧版本脏缓存 effective_msg_type=unsupported 曾挡住 transfer/redPacket 渲染）
  final effectiveMsgType = MessageTypeNormalizer.renderType(
    effectiveMsgType: msg.metadata?['effective_msg_type']?.toString(),
    rawMsgType: msg.metadata?['msg_type']?.toString(),
  );

  Widget content;
  switch (effectiveMsgType) {
    case 'voice':
      return AudioMessageBuilder(
        type: parseModelString(msg.metadata?['type'], defaultValue: 'C2C'),
        user: user,
        message: msg as CustomMessage,
      );
    case 'location':
      content = LocationMessageBuilder(
        user: user,
        message: msg as CustomMessage,
      );
      break;
    case 'quote':
      final txt = msg.metadata?['quote_text'] ?? '';
      content = Text(
        "[${t.main.quote}] $txt",
        style: textStyle,
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
      );
      break;
    default:
      // 普通消息类型
      if (msg is TextMessage) {
        content = Text(
          msg.text,
          style: textStyle,
          maxLines: 4,
          overflow: TextOverflow.ellipsis,
        );
      } else if (msg is FileMessage) {
        // 防止 size 为空
        final sizeStr = msg.size == null
            ? ''
            : '(${formatBytes(msg.size!.truncate())})';
        content = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(CupertinoIcons.doc, size: 16, color: txtColor),
                const SizedBox(width: 8),
                Text(
                  "[${t.chat.file}] $sizeStr",
                  style: context.textStyle(FontSizeType.small, color: txtColor),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              msg.name,
              style: context.textStyle(
                FontSizeType.normal,
                color: txtColor,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        );
      } else if (msg is ImageMessage) {
        final thumb = msg.thumbhash ?? msg.source;
        content = OctoImage(
          width: MediaQuery.of(context).size.width * 0.618,
          fit: BoxFit.cover,
          image: cachedImageProvider(
            thumb,
            w: MediaQuery.of(context).size.width,
          ),
          placeholderBuilder: (context) => ShimmerBox(
            child: Container(
              color: AppColors.getShimmerBase(Theme.of(context).brightness),
            ),
          ),
          errorBuilder: (context, error, stacktrace) =>
              const Icon(CupertinoIcons.exclamationmark_circle),
        );
      } else if (msg is CustomMessage) {
        // 卡片类（频道名片/频道内容分享/红包/转账/群协作…）在引用块里没有
        // 专属分支，此前一律渲染空占位 —— 引用一条卡片消息时引用区一片空白。
        // 统一走 messagePreviewText（与会话列表同一可读摘要真源）。
        content = Text(
          messagePreviewText(effectiveMsgType, msg.metadata),
          style: textStyle,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        );
      } else {
        content = const SizedBox.shrink();
      }
      break;
  }
  // 新增：所有引用消息都包裹圆角
  return ClipRRect(
    borderRadius: BorderRadius.circular(MessageSpacing.bubbleBorderRadius),
    child: content,
  );
}

/// 双击文本消息的时候全屏显示文本消息
void showTextMessage(String text) {
  // 注意：此函数需要传入 BuildContext，这里暂时保留原有签名
  // 使用时需要从调用方传入 context
  // 建议改用带 context 参数的版本
}

/// 确认是否打开文件
///
/// 并集实现：
/// - 默认路径（web MVP 车道）：AccountLocalTaskOwner / session / generation 全程
///   校验；web 走 getBytes + 浏览器下载保存，原生走 getSingleFile + OpenFile。
/// - 注入路径（main 侧 history_bundle_detail 与单测使用）：调用方提供
///   cacheManager / openFile / canOpen 任一注入时，走确定性下载+打开流程，
///   失败以 operationFailedAgainLater 对话框反馈（不采集任务所有权）。
Future<void> confirmOpenFile(
  BuildContext context,
  String uri, {
  String? fileName,
  IMBoyCacheManager? cacheManager,
  Future<OpenResult> Function(String)? openFile,
  bool Function()? canOpen,
  bool revalidate = false,
}) async {
  final injected = cacheManager != null || openFile != null || canOpen != null;
  final owner = injected ? null : AccountLocalTaskOwner.capture();
  final session = injected ? null : authSessionReader.current;
  final generation = injected ? 0 : IMBoyCacheManager().generationFor(owner!);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      content: Text(t.chat.sureOpenTheFile),
      actions: [
        CupertinoButton(
          child: Text(t.common.buttonCancel),
          onPressed: () => Navigator.of(context).pop(false),
        ),
        CupertinoButton(
          child: Text(t.common.buttonConfirm),
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    ),
    barrierDismissible: true,
  );
  if (confirmed != true || !context.mounted) return;
  if (injected) {
    await _openInjectedFile(
      context,
      uri,
      cacheManager: cacheManager,
      openFile: openFile,
      canOpen: canOpen,
    );
    return;
  }
  await _openReceivedFile(
    uri,
    fileName ?? t.chat.unknownFile,
    owner!,
    session!,
    generation,
    revalidate: revalidate,
  );
}

/// 注入路径：main 侧确定性下载+打开（单测与 history_bundle_detail 使用）。
Future<void> _openInjectedFile(
  BuildContext context,
  String uri, {
  IMBoyCacheManager? cacheManager,
  Future<OpenResult> Function(String)? openFile,
  bool Function()? canOpen,
}) async {
  try {
    if (canOpen != null && !canOpen()) {
      throw StateError('Attachment unavailable');
    }
    final File file = await (cacheManager ?? IMBoyCacheManager()).getSingleFile(
      uri,
      validateImageData: false,
    );
    if (!context.mounted) return;
    if (canOpen != null && !canOpen()) {
      throw StateError('Attachment unavailable');
    }
    final result = await (openFile ?? OpenFile.open)(file.path);
    if (result.type == ResultType.done) return;
  } catch (_) {
    // Keep download and platform errors visible without exposing private URLs.
  }
  if (!context.mounted) return;
  await showCupertinoDialog<void>(
    context: context,
    builder: (context) => CupertinoAlertDialog(
      content: Text(t.common.operationFailedAgainLater),
      actions: [
        CupertinoButton(
          child: Text(t.common.buttonConfirm),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    ),
  );
}

/// 默认路径：车道 web MVP 实现（任务所有权 + 会话作用域校验）。
Future<void> _openReceivedFile(
  String uri,
  String name,
  AccountLocalTaskOwner owner,
  AuthSessionScope session,
  int generation, {
  required bool revalidate,
}) async {
  final cache = IMBoyCacheManager();
  void check() {
    requireWebWriter();
    if (!authSessionReader.isCurrent(session) ||
        owner != AccountLocalTaskOwner.capture() ||
        cache.generationFor(owner) != generation) {
      throw const MediaCacheCleanupException();
    }
  }

  try {
    check();
    if (kIsWeb) {
      final bytes = await cache.getBytes(
        uri,
        validateImageData: false,
        revalidate: true,
        owner: owner,
      );
      check();
      _saveOwnedBytes(bytes, name, owner, check);
    } else {
      final tmpF = await cache.getSingleFile(
        uri,
        revalidate: revalidate,
        validateImageData: false,
        owner: owner,
      );
      check();
      await OpenFile.open(tmpF.path);
    }
  } on Object {
    if (authSessionReader.isCurrent(session)) {
      AppLoading.showError(t.common.groupFileOpenFailed);
    }
  }
}

void _saveOwnedBytes(
  Uint8List bytes,
  String name,
  AccountLocalTaskOwner owner,
  void Function() check,
) {
  final saving = AccountLocalTaskRegistry.instance.register(owner);
  try {
    saveBrowserResourceBytes(
      bytes,
      name,
      requireCurrent: () {
        saving.throwIfCancelled();
        check();
        saving.throwIfCancelled();
      },
    );
  } finally {
    saving.finish();
  }
}
