/// 消息长按操作能力决策 —— 纯函数（纯 Dart，零外部依赖）。
///
/// slice-C-3c / T4.2b: `_onMessageLongPress` 中 `isSentByMe` 依赖
/// `UserRepoLocal.to.currentUid` 单例,`canRetry` 为两条件组合,均内联在
/// Widget 方法体中零测试覆盖。提取后注入 currentUid,可独立单测钉死矩阵契约。
///
/// T4.2b: 入参 `messageStatus` 由 `flutter_chat_core.MessageStatus` 改为域
/// [MessageStatus]（边界映射在调用点 chat_page 完成），本文件从而成为纯 Dart
/// 领域策略,归属 domain/policy。
///
/// 仅本人已确认发送的消息可显示撤回和全员删除。消息类型和时限
/// 在执行时由领域实体检查，保留已发送消息的超期提示。
library;

import 'package:imboy/modules/messaging/domain/message_status.dart';

/// 消息长按操作能力集合。
///
/// 由 [resolveLongPressCapabilities] 计算,作为不可变值对象传入 `showMessageActionMenu`。
class LongPressCapabilities {
  const LongPressCapabilities({
    required this.isSentByMe,
    required this.canRetry,
    required this.canRevoke,
    required this.canDeleteForEveryone,
  });

  /// 消息是否由当前用户发出。
  final bool isSentByMe;

  /// 是否可重试(仅自己发送的 error 状态消息)。
  final bool canRetry;

  final bool canRevoke;

  final bool canDeleteForEveryone;
}

/// 计算消息长按操作能力矩阵。
///
/// - [messageAuthorId] 消息的 authorId
/// - [currentUid]      当前登录用户 id(注入以避免 UserRepoLocal.to 单例)
/// - [messageStatus]   消息当前状态(域 [MessageStatus])
LongPressCapabilities resolveLongPressCapabilities({
  required String messageAuthorId,
  required String currentUid,
  required MessageStatus? messageStatus,
  bool supportsEveryoneDelete = true,
  bool outcomeUnknown = false,
}) {
  final isSentByMe = messageAuthorId == currentUid;
  final confirmed =
      isSentByMe &&
      currentUid.isNotEmpty &&
      !outcomeUnknown &&
      const {
        MessageStatus.sent,
        MessageStatus.delivered,
        MessageStatus.seen,
      }.contains(messageStatus);
  return LongPressCapabilities(
    isSentByMe: isSentByMe,
    canRevoke: confirmed,
    canDeleteForEveryone: confirmed && supportsEveryoneDelete,
    canRetry:
        isSentByMe &&
        currentUid.isNotEmpty &&
        !outcomeUnknown &&
        messageStatus == MessageStatus.error,
  );
}
