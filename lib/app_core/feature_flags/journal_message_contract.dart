import 'dart:convert';

/// A server-verified Journal namespace, scoped by AppManifestService.
class JournalMessageContract {
  const JournalMessageContract._(this.instanceId, this.messageIdPrefix);

  final String instanceId;
  final String messageIdPrefix;

  static JournalMessageContract? fromMap(Map<String, dynamic> contracts) {
    final version = contracts['journal_c2c_text'];
    final instance = contracts['instance_id'];
    final prefix = contracts['message_id_prefix'];
    if (version is! int ||
        version != 1 ||
        instance is! String ||
        instance.isEmpty ||
        utf8.encode(instance).length > 128 ||
        prefix is! String ||
        prefix.length != 10 ||
        !RegExp(r'^j[0-9a-f]{8}_$').hasMatch(prefix)) {
      return null;
    }
    return JournalMessageContract._(instance, prefix);
  }

  /// Call only when creating a new message, before draft/SQLite/E2EE binding.
  /// Existing retry IDs must keep their original identity across manifest changes.
  String newTextMessageId(
    String candidate, {
    required String type,
    required bool burnEnabled,
    required bool isQuote,
  }) {
    if (type != 'C2C' ||
        burnEnabled ||
        isQuote ||
        candidate.length != 20 ||
        !RegExp(r'^[0-9a-v]{20}$').hasMatch(candidate)) {
      return candidate;
    }
    return '$messageIdPrefix$candidate';
  }
}
