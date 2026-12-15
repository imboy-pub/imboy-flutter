/// Account- and organization-scoped display cache for organization direct
/// conversations. Keys embed uid + organization id (+ conversation id) so the
/// cache can never mix with personal C2C/S2C entries or another organization.
library;

import 'dart:convert';

import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/service/storage.dart';

class OrganizationDirectConversationCache {
  const OrganizationDirectConversationCache();

  static const String _prefix = 'orgdm_v1_';

  String _listKey(String uid, String orgId) => '${_prefix}list_${uid}_$orgId';

  String _historyKey(String uid, String orgId, String convId) =>
      '${_prefix}history_${uid}_${orgId}_$convId';

  String _orgKey(String uid, String convId) => '${_prefix}org_${uid}_$convId';

  Future<void> rememberOrganization(
    String uid,
    String orgId,
    String convId,
  ) async {
    if (uid.isEmpty || orgId.isEmpty || convId.isEmpty) return;
    if (!StorageService.initialized) return;
    try {
      await StorageService.to.setString(_orgKey(uid, convId), orgId);
    } on Object {
      // Mapping cache only; server authority remains the source.
    }
  }

  String readOrganizationForConversation(String uid, String convId) {
    if (uid.isEmpty || convId.isEmpty || !StorageService.initialized) {
      return '';
    }
    try {
      return StorageService.to.getString(_orgKey(uid, convId));
    } on Object {
      return '';
    }
  }

  List<OrganizationDirectConversation> readList(String uid, String orgId) {
    if (uid.isEmpty || orgId.isEmpty || !StorageService.initialized) {
      return const [];
    }
    try {
      final raw = StorageService.to.getString(_listKey(uid, orgId));
      if (raw.isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(OrganizationDirectConversation.fromJson)
          .where((row) => row.id.isNotEmpty)
          .toList(growable: false);
    } on Object {
      return const [];
    }
  }

  Future<void> writeList(
    String uid,
    String orgId,
    List<OrganizationDirectConversation> rows,
  ) async {
    if (uid.isEmpty || orgId.isEmpty || !StorageService.initialized) return;
    try {
      await StorageService.to.setString(
        _listKey(uid, orgId),
        jsonEncode(rows.map((row) => row.toJson()).toList(growable: false)),
      );
      for (final row in rows) {
        await StorageService.to.setString(_orgKey(uid, row.id), orgId);
      }
    } on Object {
      // Display cache only; network remains authoritative.
    }
  }

  List<OrganizationDirectHistoryMessage> readHistory(
    String uid,
    String orgId,
    String convId,
  ) {
    if (uid.isEmpty || orgId.isEmpty || convId.isEmpty) return const [];
    if (!StorageService.initialized) return const [];
    try {
      final raw = StorageService.to.getString(_historyKey(uid, orgId, convId));
      if (raw.isEmpty) return const [];
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return decoded
          .whereType<Map<String, dynamic>>()
          .map(OrganizationDirectHistoryMessage.fromJson)
          .where((row) => row.msgId.isNotEmpty)
          .toList(growable: false);
    } on Object {
      return const [];
    }
  }

  Future<void> clearConversation(
    String uid,
    String orgId,
    String convId,
  ) async {
    if (uid.isEmpty || orgId.isEmpty || convId.isEmpty) return;
    if (!StorageService.initialized) return;
    try {
      await StorageService.to.remove(_historyKey(uid, orgId, convId));
      await StorageService.to.remove(_orgKey(uid, convId));
    } on Object {
      // Best-effort display cache purge; auth authority stays server-side.
    }
  }

  /// Clears every known org direct cache entry for one account + organization.
  /// Used when the server refuses access (removed/suspended member) so stale
  /// list/history/mapping rows cannot resurrect old conversations.
  Future<void> clearOrganization(String uid, String orgId) async {
    if (uid.isEmpty || orgId.isEmpty || !StorageService.initialized) return;
    final knownIds = <String>{for (final row in readList(uid, orgId)) row.id};
    try {
      await StorageService.to.remove(_listKey(uid, orgId));
      for (final convId in knownIds) {
        await StorageService.to.remove(_historyKey(uid, orgId, convId));
        await StorageService.to.remove(_orgKey(uid, convId));
      }
    } on Object {
      // Best-effort display cache purge.
    }
  }

  Future<void> writeHistory(
    String uid,
    String orgId,
    String convId,
    List<OrganizationDirectHistoryMessage> rows,
  ) async {
    if (uid.isEmpty || orgId.isEmpty || convId.isEmpty) return;
    if (!StorageService.initialized) return;
    final bounded = rows.length > 200 ? rows.sublist(rows.length - 200) : rows;
    try {
      await StorageService.to.setString(
        _historyKey(uid, orgId, convId),
        jsonEncode(bounded.map((row) => row.toJson()).toList(growable: false)),
      );
      await StorageService.to.setString(_orgKey(uid, convId), orgId);
    } on Object {
      // Display cache only.
    }
  }
}
