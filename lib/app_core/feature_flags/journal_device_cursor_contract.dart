/// A server-verified device sync cursor contract (M08 GAP-1), scoped by
/// AppManifestService.
///
/// Mirrors [JournalMessageContract] (PR#126 manifest-contract consumption
/// pattern): the manifest advertises a versioned object under
/// `message_contracts.journal_device_cursor`; missing or malformed means the
/// whole three-watermark (committed/applied/acked) client model stays
/// DORMANT and the legacy millisecond cursors (Keys.offlineCursorC2c/S2c)
/// remain authoritative with zero behavior change.
///
/// Contract shape (server-supply lands in a later card; this client only
/// consumes): `{"journal_device_cursor": {"version": 1, "partitions": [...]}}`
/// where partitions is a non-empty subset of {c2c, c2g, s2c} (ADR §7;
/// c2s is deliberately out of scope — T04 §1 / ADR §7).
class JournalDeviceCursorContract {
  const JournalDeviceCursorContract._(this.version, this.partitions);

  final int version;

  /// Channels this device-cursor contract covers (subset of the allowed
  /// partition families, normalized).
  final Set<String> partitions;

  static const int protocolVersion = 1;

  /// Partition families the L4 device cursor may cover (ADR §7). c2s has no
  /// DID and no durable order today and is not admitted.
  static const Set<String> allowedPartitions = <String>{'c2c', 'c2g', 's2c'};

  static JournalDeviceCursorContract? fromMap(
    Map<String, dynamic> messageContracts,
  ) {
    final raw = messageContracts['journal_device_cursor'];
    if (raw is! Map) return null;
    final version = raw['version'];
    if (version is! int || version != protocolVersion) return null;
    final partitions = raw['partitions'];
    if (partitions is! List || partitions.isEmpty) return null;
    final parsed = <String>{};
    for (final entry in partitions) {
      if (entry is! String || !allowedPartitions.contains(entry)) return null;
      parsed.add(entry);
    }
    if (parsed.isEmpty) return null;
    return JournalDeviceCursorContract._(version, Set.unmodifiable(parsed));
  }
}
