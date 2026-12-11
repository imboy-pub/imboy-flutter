import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/service/event_bus.dart' show AppEventBus;
import 'package:imboy/service/events/user_events.dart';

/// 用户在线状态 S2C 派发（user_online / user_offline / user_hide）。
///
/// 自 message_s2c.dart 纯搬移（file_size_ratchet「超限只许缩小」合规，
/// 该文件基线 1653 行已超 1200 限）：行为零变化，仍经 AppEventBus 派发
/// [UserStatusChangeEvent]。
Future<void> handleUserOnline(
  Map<String, dynamic> data,
  Map<String, dynamic> payload,
) => _handleUserStatusChange(data, payload, 'online');

Future<void> handleUserOffline(
  Map<String, dynamic> data,
  Map<String, dynamic> payload,
) => _handleUserStatusChange(data, payload, 'offline');

Future<void> handleUserHide(
  Map<String, dynamic> data,
  Map<String, dynamic> payload,
) => _handleUserStatusChange(data, payload, 'hide');

/// 处理用户状态变更（上线/下线/隐身）
Future<void> _handleUserStatusChange(
  Map<String, dynamic> data,
  Map<String, dynamic> payload,
  String status,
) async {
  final userId = data['from']?.toString() ?? '';
  final nickname = payload['nickname']?.toString();

  iPrint('[S2C] $status: userId=$userId, nickname=$nickname');

  AppEventBus.fire(
    UserStatusChangeEvent(userId: userId, status: status, nickname: nickname),
  );
}
