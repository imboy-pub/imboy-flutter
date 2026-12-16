// lib/page/chat/chat/chat_ui_media_builders.dart
//
// A4（FCH-20261130-V3）audio/video Chat builders 闭包下沉 + 双击注入域。
//
// 行数 ratchet（chat_page.dart 基线 2946 行，只许减不许增）：把
// audioMessageBuilder/videoMessageBuilder 两个闭包体与双击 Provider 注入
// 块平移为顶层函数，chat_page 只留一行调用。行为语义逐字节不变：
//   * voicePlaybackServiceProvider 的 watch 仍发生在消息项 build 期
//     （chat_page 闭包内 watch 后传值），onPlay 转发同一个 .play 调用
//     （真实消息 ID、毫秒时长）；
//   * video 路径仍 semanticMessage 包装 + A3 直调；
//   * 双击注入仍 Provider<OnMessageDoubleTapCallback?>.value（hosted
//     2.12.0 Chat 构造器无该参数，ChatMessage 端经 Provider 读取；
//     Vendor 形态下就近遮蔽 Vendor 自己注入的 null Provider）。
// 不改 wire / 回调参数 / 排序 / 回执 / 附件引用。

import 'package:flutter/widgets.dart';

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart'
    show OnMessageDoubleTapCallback, ScrollToBottom;
import 'package:flyer_chat_file_message/flyer_chat_file_message.dart';
import 'package:flyer_chat_system_message/flyer_chat_system_message.dart';
import 'package:flyer_chat_text_message/flyer_chat_text_message.dart'
    show FlyerChatTextMessage;
import 'package:imboy/component/chat/chat_web_links.dart';
import 'package:imboy/component/chat/chat_ui_text_decoration.dart';
import 'package:imboy/component/chat/message_agent_task_builder.dart';
import 'package:imboy/component/chat/message_audio_builder.dart' as imboy_audio;
import 'package:imboy/component/chat/mention_text_reducer.dart'
    show MentionTextReducer;
import 'package:imboy/component/chat/message_video_builder.dart'
    show imboyVideoMessageBuilder;
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/enterprise_app/public.dart'
    show HostedMessageBubbleDecoration;
import 'package:imboy/page/chat/widget/message_semantics.dart';
import 'package:imboy/service/voice_playback_service.dart';
import 'package:provider/provider.dart' as flutter_provider;

/// chat_page `audioMessageBuilder` 闭包体：正式 AudioMessage 路径直调 A2 的
/// [imboy_audio.AudioMessageBuilder]（A03 双路径参数，deda2b1fb，依据 A2
/// RESULT a4_wiring_point / e70b46442）。
///
/// [playbackState] 由调用方在闭包内 `ref.watch(voicePlaybackServiceProvider)`
/// 后传入——watch 时机与迁移前一致（每条语音消息项 build 期）。
/// [onPlay] 转发 `voicePlaybackServiceProvider.notifier.play`，携带真实
/// 消息 ID；旧 CustomMessage 路径仍走 VoiceMessageTypePlugin 不变。
Widget chatUiAudioMessageBuilder(
  AudioMessage message, {
  required bool isSentByMe,
  required String chatType,
  required User currentUser,
  required VoicePlaybackState playbackState,
  required void Function({
    required String path,
    required String messageId,
    required int durationMs,
  })
  onPlay,
}) {
  bool isThis(String id) => playbackState.currentMessageId == id;
  return semanticMessage(
    isSentByMe: isSentByMe,
    kind: t.chat.voice,
    child: imboy_audio.AudioMessageBuilder(
      type: chatType,
      user: currentUser,
      audioMessage: message,
      isPlaying: isThis(message.id) && playbackState.isPlaying,
      isPaused: isThis(message.id) && playbackState.isPaused,
      currentPositionMs: isThis(message.id) ? playbackState.currentPosition : 0,
      currentDurationMs: isThis(message.id) ? playbackState.currentDuration : 0,
      onPlayPauseCore: (audioPath, msg, totalDuration) {
        onPlay(
          path: audioPath,
          messageId: msg.id,
          durationMs: totalDuration.inMilliseconds,
        );
      },
    ),
  );
}

/// chat_page `fileMessageBuilder` 闭包体：hosted flyer_chat_file_message
/// （A1 保留包）原样渲染，semanticMessage 读屏包装；时间戳/状态开关与
/// 迁移前逐参数一致。
Widget chatUiFileMessageBuilder(
  FileMessage message,
  int index, {
  required bool isSentByMe,
}) {
  return semanticMessage(
    isSentByMe: isSentByMe,
    kind: t.chat.file,
    child: FlyerChatFileMessage(
      message: message,
      index: index,
      showStatus: false,
      showTime: true,
    ),
  );
}

/// 超过这个长度就不再判断"是否纯 emoji"（放大渲染对长文本没意义，
/// 而 isOnlyEmoji 的正则会扫全文，每条可见消息每帧都跑）。
/// 与 chat_page 原常量同值同语义（闭包平移，行数 ratchet 下沉）。
const int kOnlyEmojiScanMaxChars = 64;

/// chat_page `textMessageBuilder` 闭包体：
///   * Phase 4 T4.2：agent_task 群消息渲染为可观测/审批卡片；
///   * C1 Z 路径：用群当前活跃成员名集合对消息文本做降级投影
///     （被 @ 用户已退群 → `~~@已退群成员~~`）；
///   * 纯 emoji 消息去掉气泡、放大到 48px（metadata.isOnlyEmoji），
///     长度短路：超过 [kOnlyEmojiScanMaxChars] 不扫正则；
///   * A4：Vendor b71de59 的接收方浅色 0.5pt 发丝边框迁到 IMBoy 外层
///     装饰（chat_ui_text_decoration.dart 唯一真源）。
/// [activeNames] 由调用方在闭包内 watch(mentionNotifierProvider) 后传入。
Widget chatUiTextMessageBuilder(
  BuildContext context,
  TextMessage message,
  int index, {
  required bool isSentByMe,
  required Set<String> activeNames,
}) {
  if (message.metadata?['agent_task'] != null) {
    return MessageAgentTaskBuilder(message: message);
  }
  final projected = ChatWebLinks.project(
    MentionTextReducer.applyTo(message, activeNames),
  );
  final maybeOnlyEmoji =
      projected.text.length <= kOnlyEmojiScanMaxChars &&
      isOnlyEmoji(projected.text);
  final bubble = wrapWithReceivedHairline(
    context,
    FlyerChatTextMessage(
      message: maybeOnlyEmoji
          ? projected.copyWith(
              metadata: {...?projected.metadata, 'isOnlyEmoji': true},
            )
          : projected,
      index: index,
      showStatus: false,
      showTime: true,
      onLinkTap: ChatWebLinks.onTap(context),
    ),
    isSentByMe: isSentByMe,
    isOnlyEmoji: maybeOnlyEmoji,
    shape: flutter_provider.Provider.of<ChatTheme>(context).shape,
  );
  return HostedMessageBubbleDecoration.decorate(
    context: context,
    metadata: message.metadata,
    child: bubble,
  );
}

/// chat_page `systemMessageBuilder` tearoff：hosted flyer_chat_system_message
/// （A1 保留包）原样渲染，参数与迁移前逐字段一致。
Widget chatUiSystemMessageBuilder(
  BuildContext context,
  SystemMessage message,
  int index, {
  required bool isSentByMe,
  MessageGroupStatus? groupStatus,
}) {
  return FlyerChatSystemMessage(message: message, index: index);
}

/// chat_page `scrollToBottomBuilder` tearoff：ScrollToBottom 定位参数与
/// 迁移前逐字段一致（right:16 / bottom:20 / 不随 composer 高度 / mini）。
Widget chatUiScrollToBottomBuilder(
  BuildContext context,
  Animation<double> animation,
  VoidCallback onPressed,
) {
  return ScrollToBottom(
    animation: animation,
    onPressed: onPressed,
    right: 16,
    bottom: 20,
    useComposerHeightForBottomOffset: false,
    mini: true,
  );
}

/// chat_page `videoMessageBuilder` 闭包体：正式 VideoMessage 路径直调 A3 的
/// [imboyVideoMessageBuilder]（MessageVideoBuilder.chatCore：缩略图授权缓存
/// + 按需下载 + 默认 GoRouter /video_viewer 开启器）；旧 CustomMessage 路径
/// 仍走 VideoMessageTypePlugin 不变。依据 A3 RESULT catalog / dd2020595。
Widget chatUiVideoMessageBuilder(
  BuildContext context,
  VideoMessage message,
  int index, {
  required bool isSentByMe,
  MessageGroupStatus? groupStatus,
}) {
  return semanticMessage(
    isSentByMe: isSentByMe,
    kind: t.chat.video,
    child: imboyVideoMessageBuilder(
      context,
      message,
      index,
      isSentByMe: isSentByMe,
      groupStatus: groupStatus,
    ),
  );
}

/// chat_page `chatAnimatedListBuilder` 的双击注入域：hosted flutter_chat_ui
/// 2.12.0 的 Chat 构造器没有 onMessageDoubleTap 参数，但其 ChatMessage.build
/// 用 `context.read<OnMessageDoubleTapCallback?>()` 从 provider 读取。在
/// Chat 子树内部（ChatAnimatedList 之上）注入本页 handler：
///   * Vendor 形态：Vendor Chat 自己注入的 null Provider 在更上层，
///     就近原则命中本注入；
///   * hosted 形态：本注入是唯一来源。
/// 不改第三方源码；与 Vendor/hosted 依赖形态解耦。
Widget chatUiDoubleTapScope({
  required OnMessageDoubleTapCallback? onMessageDoubleTap,
  required Widget child,
}) {
  return flutter_provider.Provider<OnMessageDoubleTapCallback?>.value(
    value: onMessageDoubleTap,
    child: child,
  );
}
