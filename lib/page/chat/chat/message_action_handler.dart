/// 聊天消息操作处理器
///
/// 负责处理消息的各种操作（编辑、删除、复制、收藏、转发等）
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:xid/xid.dart';

import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/modules/messaging/public.dart';
import 'package:imboy/modules/social_graph/public.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/page/chat/chat/message_revoke_policy.dart';
import 'package:imboy/page/chat/send_to/send_to_page.dart';
import 'package:imboy/page/chat/widget/chat_input.dart';

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/chat/chat_provider.dart';
import 'package:imboy/theme/default/app_spacing.dart';

/// 消息操作处理器
///
/// 封装消息的编辑、删除、复制、收藏、转发等操作逻辑
class MessageActionHandler {
  /// 构造函数
  const MessageActionHandler({
    required this.type,
    required this.peerId,
    required this.conversation,
    required this.ref,
    required this.chatInputKey,
    required this.onEditingMessageIdChanged,
    this.isMutedCheck,
  });

  /// 聊天类型 [C2C | C2G | C2S]
  final String type;

  /// 对方 ID
  final String peerId;

  /// 当前会话
  final ConversationModel conversation;

  /// Riverpod WidgetRef
  final WidgetRef ref;

  /// 聊天输入框的 GlobalKey
  final GlobalKey<ChatInputState> chatInputKey;

  /// 编辑消息ID变更回调
  final void Function(String?) onEditingMessageIdChanged;

  /// 禁言检查回调 (C13)
  final bool Function()? isMutedCheck;

  /// 获取归一化后的聊天类型，非法值统一回落到 C2C
  String get _chatType => MessageFlowType.normalize(type);

  /// 编辑消息
  Future<void> editMessage(Message message) async {
    if (isMutedCheck != null && isMutedCheck!()) {
      AppLoading.showError(t.chat.youAreMuted);
      return;
    }
    if (message is TextMessage) {
      iPrint(
        '✅ editMessage 被调用: messageId=${message.id}, text="${message.text}"',
      );

      // 通知父组件更新编辑状态
      onEditingMessageIdChanged(message.id);

      iPrint('✅ _editingMessageId 已设置为: ${message.id}');

      // 将消息文本填充到输入框
      chatInputKey.currentState?.setText(message.text);

      // 聚焦输入框
      chatInputKey.currentState?.inputFocusNode.requestFocus();

      iPrint('✅ editMessage 完成');
    }
  }

  /// 添加消息反应
  Future<void> addReaction(
    BuildContext context,
    Message message,
    String emoji,
  ) async {
    if (isMutedCheck != null && isMutedCheck!()) {
      AppLoading.showError(t.chat.youAreMuted);
      return;
    }
    try {
      // ignore: deprecated_member_use
      HapticFeedback.lightImpact();
      final res = await ref
          .read(chatProvider.notifier)
          .toggleReaction(
            chatType: _chatType,
            peerId: peerId,
            messageId: message.id,
            emoji: emoji,
          );
      if (!context.mounted) return;
      if (res == null) return;
      AppLoading.showToast(
        res
            ? '${t.common.reactionAdded} $emoji'
            : '${t.common.reactionCancelled} $emoji',
      );
    } catch (e) {
      iPrint('[message_action_handler] Duration error: $e');
    }
  }

  /// 删除消息（仅自己）
  Future<void> deleteMessageForMe(
    BuildContext context,
    Message msg, {
    bool pop = true,
  }) async {
    final session = authSessionReader.current;
    final owner = AccountLocalTaskOwner.capture();
    bool current() =>
        context.mounted &&
        authSessionReader.isCurrent(session) &&
        AccountLocalTaskOwner.capture() == owner;
    if (!current()) return;
    final nav = Navigator.of(context);
    await ref
        .read(chatProvider.notifier)
        .removeMessageForMe(
          conversation,
          msg,
          isCurrent: current,
          groupSignal: _chatType == MessageFlowType.c2g
              ? {
                  'id': Xid().toString(),
                  'from': owner.uid,
                  'to': msg.metadata?['peer_id'],
                  'type': 'S2C',
                  'payload': {
                    'old_msg_id': msg.id,
                    'to': msg.metadata?['peer_id'],
                    'msg_type': '${_chatType}_DEL_FOR_ME',
                  },
                  'created_at': DateTimeHelper.millisecond(),
                }
              : null,
        );
    if (pop && current() && nav.mounted) nav.pop();
  }

  /// 全员删除只提交请求，原件由服务端的持久删除通知更新。
  Future<void> deleteMessageForEveryone(
    BuildContext context,
    Message msg,
  ) async {
    if (!context.mounted) return;
    if (msg.status == MessageStatus.error) {
      AppLoading.showError(t.common.sendFailed);
      return;
    }
    final session = authSessionReader.current;
    if (!authSessionReader.isCurrent(session) ||
        session.uid != msg.authorId ||
        !const {
          MessageStatus.sent,
          MessageStatus.delivered,
          MessageStatus.seen,
        }.contains(msg.status)) {
      AppLoading.showError(t.common.deleteFailedPleaseTryAgain);
      return;
    }
    try {
      final accepted = await MessagingFacade.instance.sendDeleteForEveryone(
        msg.id,
        _chatType,
        peerId,
      );
      if (!accepted &&
          context.mounted &&
          authSessionReader.isCurrent(session)) {
        AppLoading.showError(t.common.deleteFailedPleaseTryAgain);
      }
    } on Object catch (error) {
      iPrint('[deleteForEveryone] ${error.runtimeType}');
      if (context.mounted && authSessionReader.isCurrent(session)) {
        AppLoading.showError(t.common.operationFailedAgainLater);
      }
    }
  }

  /// 复制消息文本
  void copyMessageText(TextMessage msg) {
    Clipboard.setData(ClipboardData(text: msg.text));
    AppLoading.showToast(t.main.copied);
  }

  /// 保存消息内容
  Future<void> saveMessageContent(Message msg) async {
    if (msg is CustomMessage) {
      final images = msg.metadata?['images'];
      if (images is List) {
        // 多图（imageMulti）：逐张保存，uri 为 object_key 走授权下载链路
        for (final img in images.whereType<Map<dynamic, dynamic>>()) {
          final name = parseModelString(img['file_hash256']);
          await ref
              .read(chatProvider.notifier)
              .saveFile(
                name.isEmpty ? Xid().toString() : name,
                parseModelString(img['uri']),
              );
        }
        return;
      }
      await ref
          .read(chatProvider.notifier)
          .saveFile(
            parseModelString(
              msg.metadata?['file_hash256'] ?? msg.metadata?['md5'],
            ),
            parseModelString(msg.metadata?['uri']),
          );
    } else if (msg is ImageMessage) {
      await ref
          .read(chatProvider.notifier)
          .saveFile(msg.text ?? Xid().toString(), msg.source);
    } else if (msg is FileMessage) {
      await ref.read(chatProvider.notifier).saveFile(msg.name, msg.source);
    }
  }

  /// 收藏消息
  Future<void> collectMessage(Message msg) async {
    String tb = MessageRepo.getTableName(_chatType);
    final collectNotifier = UserCollectNotifier();
    bool res = await collectNotifier.add(tb: tb, msg: msg);
    // B1#16：失败时错误文案由 UserCollectApi.add 的
    // AppLoading.showError(resp.msg) 透出后端中文消息，页面层不再叠加
    // 兜底文案，避免双提示覆盖。
    if (res) {
      AppLoading.showToast(t.main.collected);
    }
  }

  /// 撤回消息
  Future<void> revokeMessage(Message msg) async {
    // 菜单打开后状态可能变化。未确认送出的消息没有可撤回的时间窗。
    if (msg.status == MessageStatus.error) {
      AppLoading.showError(t.common.sendFailed);
      return;
    }
    final createdAtMs = msg.createdAt?.millisecondsSinceEpoch ?? 0;
    if (createdAtMs <= 0 ||
        (msg.status != MessageStatus.sent &&
            msg.status != MessageStatus.delivered &&
            msg.status != MessageStatus.seen)) {
      AppLoading.showError(t.common.revokeFailed);
      return;
    }
    if (!canRevokeMessage(
      createdAtMs: createdAtMs,
      nowMs: DateTimeHelper.millisecond(),
    )) {
      AppLoading.showError(t.common.revokeExpired);
      return;
    }

    try {
      // 显示加载状态
      AppLoading.show(status: t.common.revoking);

      iPrint('🔍 撤回消息: msgId=${msg.id}, type=$_chatType');

      // 通过 messaging module 公共边界发送撤回动作。
      bool result = await MessagingFacade.instance.sendRevokeMessage(
        msg.id,
        _chatType,
      );
      iPrint('🔍 撤回消息发送结果: $result');

      AppLoading.dismiss();

      if (result) {
        iPrint('🔍 撤回请求发送完成，等待服务端确认');
      } else {
        AppLoading.showError(
          '${t.common.revokeFailed}, ${t.common.pleaseCheckNetworkConnection}',
        );
      }
    } catch (e) {
      iPrint('[MessageActionHandler] 撤回消息失败: $e');
      AppLoading.dismiss();
      AppLoading.showError(t.common.operationFailedAgainLater);
    }
  }

  /// 转发消息
  void forwardMessage(BuildContext context, Message msg) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.only(top: AppSpacing.xLarge),
        child: SendToPage(msg: msg),
      ),
    );
  }

  /// 批量转发消息（chat_multi_select_v1 / W2-F）
  ///
  /// 多选 action bar 的逐条转发入口：打开批量模式 SendToPage（目标多选 +
  /// 协调器串行调度 + 进度/汇总/仅失败重试）。50 条消息上限等入口校验
  /// 由多选状态（100 条上限）与调用方负责；单条路径 [forwardMessage]
  /// 行为保持不变。
  void forwardMessages(BuildContext context, List<Message> messages) {
    if (messages.isEmpty) return;
    showCupertinoModalPopup<void>(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.only(top: AppSpacing.xLarge),
        child: SendToPage.batch(messages: messages),
      ),
    );
  }
}
