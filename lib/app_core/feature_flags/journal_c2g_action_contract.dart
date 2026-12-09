/// Server-verified WAL action lane for group read / revoke / edit.
///
/// `message_contracts.journal_c2g_actions == 1` means the server admits the
/// three group actions through the ordered Journal WAL (`c2gact:` sequence)
/// instead of the legacy PG read model. Anything else — missing, malformed,
/// any other version — keeps the legacy action names, so an old server never
/// receives an action name it cannot route.
class JournalC2gActionContract {
  const JournalC2gActionContract._();

  /// Legacy action name → WAL action name. The keys are the C2SAction values
  /// the client sends today; a kind absent here has no WAL lane.
  static const Map<String, String> _walActions = {
    'message_read': 'journal_message_read',
    'message_revoke': 'journal_message_revoke',
    'message_edit': 'journal_message_edit',
  };

  static JournalC2gActionContract? fromMap(Map<String, dynamic> contracts) {
    final version = contracts['journal_c2g_actions'];
    // Exactly integer 1: `true`, "1" and 2 stay dormant, like every other
    // Journal contract in this app.
    if (version is! int || version != 1) return null;
    return const JournalC2gActionContract._();
  }

  /// The WAL action name for [legacyAction], or null when this kind has no
  /// WAL lane (the caller then keeps the legacy name).
  String? actionFor(String legacyAction) => _walActions[legacyAction];
}
