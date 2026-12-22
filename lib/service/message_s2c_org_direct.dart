part of 'message_s2c.dart';

/// 组织单聊（organization direct）的 message_read_sync 分发门。
///
/// 2026-12-22 从 message_s2c.dart 原样拆出（文件尺寸棘轮：该文件触顶其
/// ceiling 2800，CI run 51006761281）。行为逐行等价迁移。
///
/// Organization direct read sync belongs to the enterprise domain only.
/// Malformed or half-key frames are ignored (fail-closed) and never fall
/// through to the personal conversation provider.
Future<void> _handleOrganizationDirectReadSync(
  Map<String, dynamic> payload,
  AccountPreferences owner,
) async {
  MessageS2CService._requireReadOwner(owner, null);
  final kind = parseModelString(payload['conversation_kind']);
  if (kind != 'organization_direct') return;
  final orgId = parseModelString(payload['organization_id']);
  final convId = parseModelString(payload['conversation_id']);
  if (!_isPositiveDecimal(orgId) || !_isPositiveDecimal(convId)) return;
  final rawIds = payload['msg_ids'];
  final ids = <String>[];
  if (rawIds is List) {
    for (final item in rawIds) {
      final id = parseModelString(item);
      if (id.isNotEmpty && id.length <= 80) ids.add(id);
    }
  }
  if (ids.isEmpty) return;
  final rawReadAt = payload['read_at'];
  final readAt = rawReadAt is int
      ? rawReadAt
      : int.tryParse(parseModelString(rawReadAt)) ?? 0;
  if (!owner.isCurrent) return;
  AppEventBus.fireData({
    'organization_id': orgId,
    'conversation_id': convId,
    'msg_ids': ids,
    'read_at': readAt,
  }, 'OrganizationDirectReadSync');
}

bool _isPositiveDecimal(String value) {
  if (!RegExp(r'^[0-9]{1,19}$').hasMatch(value)) return false;
  final parsed = BigInt.tryParse(value);
  return parsed != null && parsed > BigInt.zero;
}
