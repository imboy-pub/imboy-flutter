import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:imboy/app_core/feature_flags/feature_scope.dart';
import 'package:imboy/store/api/group_api.dart';
import 'package:imboy/service/e2ee/ai_plaintext_gate.dart';
import 'package:imboy/service/e2ee/policy_gate.dart';
import 'package:imboy/service/encryption_mode.dart';
import 'package:imboy/service/group_session_service.dart';

@visibleForTesting
Future<Map<String, dynamic>> Function(String gid)?
debugOutboundGroupDetailLoader;

/// Deployment policy is required before any chat content operation. Optional
/// groups need a confirmed mode before callers can upload or send plaintext.
/// The AI exception only works in a C2C session with an authorized identity.
Future<bool> shouldEncryptOutgoingContent(
  String chatType, {
  String? toId,
  bool interactiveConfirm = false,
}) async {
  final normalizedType = chatType.toUpperCase();
  var decision = PolicyGate.requireReadyForSend(normalizedType);
  if (normalizedType == 'C2G' &&
      decision is! EncryptRequired &&
      EncryptionModeService.groupEncryptionAvailable) {
    if (toId == null || toId.isEmpty) {
      throw const E2eeSecurityException('group_encryption_mode_unavailable');
    }
    final scope = FeatureScope.key;
    final epoch = FeatureScope.epoch;
    final groupEnabled = await _resolveOutboundGroupEncryption(toId);
    if (scope != FeatureScope.key || epoch != FeatureScope.epoch) {
      throw const E2eeSecurityException('outbound_scope_changed');
    }
    decision = PolicyGate.requireReadyForSend(normalizedType);
    if (groupEnabled && EncryptionModeService.groupEncryptionAvailable) {
      return true;
    }
  }
  if (decision is! EncryptRequired) return false;
  if (toId != null &&
      await AiPlaintextGate.plaintextChannelAuthorized(
        chatType: chatType,
        toId: toId,
        interactive: interactiveConfirm,
      )) {
    return false;
  }
  return true;
}

/// The sticky 1 flag proves encryption is required. A missing flag does not
/// prove that it is safe to upload or send plaintext.
Future<bool> _resolveOutboundGroupEncryption(String gid) async {
  try {
    if (await GroupSessionService.to.isGroupE2EE(gid)) return true;
    final detail =
        await (debugOutboundGroupDetailLoader ??
            (gid) => GroupApi().detail(
              gid: gid,
              strict: true,
              syncEncryptionMode: false,
            ))(gid);
    final group = detail['group'];
    final fields = group is Map ? group : detail;
    final mode = fields['e2ee_mode']?.toString();
    if (fields['id']?.toString() == gid) {
      if (mode == '1') return true;
      // An enable event may have arrived while the detail was in flight.
      if (mode == '0') return await GroupSessionService.to.isGroupE2EE(gid);
    }
  } on Exception {
    // A failed metadata read cannot authorize a plaintext operation.
  }
  throw const E2eeSecurityException('group_encryption_mode_unavailable');
}
