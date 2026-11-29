import 'package:imboy/modules/identity/domain/value/user_id.dart';
import 'package:imboy/modules/messaging/domain/message_status.dart';
import 'package:imboy/modules/messaging/domain/value/message_id.dart';

/// 消息充血实体 / Message rich entity（T1.4）。
///
/// 撤回和编辑都要求本人消息、允许的类型及操作时间窗。
/// 已发送、已投递和已读都允许提交操作，最终由服务端裁定。
/// 判定注入当前用户和时间，便于独立验证规则。
/// 不可变：markRevoked/markRead 返回新实例。
/// 纯 Dart——禁止 import flutter/* 与 repository/*。
class Message {
  const Message({
    required this.id,
    required this.fromId,
    required this.msgType,
    required this.createdAt,
    required this.status,
  });

  final MessageId id;
  final UserId fromId;
  final String msgType;
  final DateTime createdAt;
  final MessageStatus status;

  /// 撤回时间窗（2 分钟）。
  static const Duration revokeWindow = Duration(minutes: 2);

  /// 编辑时间窗（15 分钟）。
  static const Duration editWindow = Duration(minutes: 15);

  /// 可撤回的消息类型。
  static const Set<String> revocableTypes = {
    'text',
    'image',
    'voice',
    'video',
    'file',
    'location',
  };

  static const _sentStatuses = {
    MessageStatus.sent,
    MessageStatus.delivered,
    MessageStatus.seen,
  };

  /// 是否可撤回（纯函数，注入 now）。
  bool canRevoke({required UserId currentUid, required DateTime now}) {
    if (fromId != currentUid) return false;
    if (!revocableTypes.contains(msgType)) return false;
    if (now.difference(createdAt) > revokeWindow) return false;
    return _sentStatuses.contains(status);
  }

  /// 是否可编辑（纯函数，注入 now）。
  bool canEdit({required UserId currentUid, required DateTime now}) {
    if (fromId != currentUid) return false;
    if (msgType != 'text') return false;
    if (now.difference(createdAt) > editWindow) return false;
    return _sentStatuses.contains(status);
  }

  /// 标记为已撤回（返回新实例）。
  Message markRevoked() => _copyWith(status: MessageStatus.revoked);

  /// 标记为已读（返回新实例）。
  Message markRead() => _copyWith(status: MessageStatus.seen);

  Message _copyWith({MessageStatus? status}) => Message(
    id: id,
    fromId: fromId,
    msgType: msgType,
    createdAt: createdAt,
    status: status ?? this.status,
  );
}
