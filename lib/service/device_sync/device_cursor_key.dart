/// Device sync cursor key, frozen by T04 §1:
///
///   cursor_key := (environment, uid, did, partition_key)
///
/// `environment` is the account environment domain (client Keys already scope
/// persisted cursors by env+uid, message_offline.dart — same scope as the
/// server contract); `did` is the server-authenticated device identity (never
/// trusted from a client payload field, T04 §3); `partition_key` follows the
/// channel basis frozen in ADR §7. C2S is deliberately not covered (no DID,
/// no durable order — T04 §1 / ADR §7).
class DeviceCursorKey {
  const DeviceCursorKey({
    required this.environment,
    required this.uid,
    required this.did,
    required this.partitionKey,
  });

  final String environment;
  final String uid;
  final String did;
  final String partitionKey;

  /// Stable single-string identity used as the storage primary key component
  /// and for map/map-key dedup. U+001F separates components and can never
  /// appear in uid/did/partition tokens.
  String get storageId => '$environment\x1F$uid\x1F$did\x1F$partitionKey';

  Map<String, dynamic> toMap() => <String, dynamic>{
    'environment': environment,
    'uid': uid,
    'did': did,
    'partition_key': partitionKey,
  };

  @override
  bool operator ==(Object other) =>
      other is DeviceCursorKey && other.storageId == storageId;

  @override
  int get hashCode => storageId.hashCode;

  @override
  String toString() => storageId.replaceAll('\x1F', '/');
}

/// C2C partition basis: the canonical conversation domain
/// `c2c:{min_uid}:{max_uid}` (ADR §7).
String c2cPartitionKey(String uidA, String uidB) {
  final pair = <String>[uidA, uidB]..sort();
  return 'c2c:${pair[0]}:${pair[1]}';
}

/// C2G partition basis: the group domain `c2g:{gid}` (ADR §7).
String c2gPartitionKey(String gid) => 'c2g:$gid';

/// S2C partition basis: the uid domain `s2c:{uid}` (ADR §7 recommendation;
/// stable order key is a pending V2.5-internal decision, ADR §9.3).
String s2cPartitionKey(String uid) => 's2c:$uid';
