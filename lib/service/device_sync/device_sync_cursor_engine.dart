import 'package:sqflite_common/sqlite_api.dart' show Database, Transaction;

import '../../app_core/feature_flags/journal_device_cursor_contract.dart';
import 'device_cursor_key.dart';
import 'device_sync_ack_protocol.dart';
import 'device_sync_ack_queue.dart';
import 'device_sync_cursor_machine.dart';
import 'device_sync_cursor_store.dart';

/// Activation seam for the L4 device-cursor machine (M08 GAP-1).
///
/// The machine exists only while the server advertises the
/// `journal_device_cursor` manifest contract
/// ([JournalDeviceCursorContract.fromMap]). With no contract — today's
/// production reality, since the server supply lands in a later card after
/// C-04 freezes — [maybe] returns null and the whole model is DORMANT: the
/// legacy millisecond cursors (Keys.offlineCursorC2c/S2c) stay authoritative
/// with zero behavior change.
///
/// This is the manifest-contract progressive-activation pattern of
/// journal_message_contract.dart (PR#126), NOT a journal-engine feature flag.
abstract final class DeviceSyncCursorEngine {
  /// Non-null only when the manifest carries a valid contract. Never throws
  /// for a missing/malformed contract — dormancy is the safe default.
  static DeviceSyncCursorRuntime? maybe(
    Map<String, dynamic> messageContracts, {
    required Database db,
    required DeviceAckSender sender,
    void Function(DeviceCursorKey key, int refusedSeq)? onReprepare,
  }) {
    final contract = JournalDeviceCursorContract.fromMap(messageContracts);
    if (contract == null) return null;
    return DeviceSyncCursorRuntime(
      partitions: contract.partitions,
      db: db,
      ackSender: sender,
      onReprepare: onReprepare,
    );
  }
}

/// Live runtime facade bound to an ACTIVE contract. Owns the store, the ACK
/// queue, and the per-cursor_key machines of the current scope.
class DeviceSyncCursorRuntime {
  DeviceSyncCursorRuntime({
    required this.partitions,
    required Database db,
    required DeviceAckSender ackSender,
    void Function(DeviceCursorKey key, int refusedSeq)? onReprepare,
  }) : store = DeviceSyncCursorStore(db) {
    ackQueue = DeviceAckRetryQueue(
      ackSender: ackSender,
      onConfirmed: (key, acked) => machineFor(key).confirmAcked(acked),
      onReprepare: onReprepare,
    );
  }

  final DeviceSyncCursorStore store;
  final Set<String> partitions;
  final Map<String, DeviceSyncCursorMachine> _machines = {};

  late final DeviceAckRetryQueue ackQueue;

  bool get handlesC2c => partitions.contains('c2c');
  bool get handlesC2g => partitions.contains('c2g');
  bool get handlesS2c => partitions.contains('s2c');

  /// Resolve (create-if-absent, in-memory only) the machine for [key]. A
  /// machine created here starts in BOOTSTRAP with zero watermarks; it must
  /// be [DeviceSyncCursorMachine.beginBootstrap]-ed from a server response
  /// before any applied progress is legal (T04 §5).
  DeviceSyncCursorMachine machineFor(DeviceCursorKey key) {
    return _machines.putIfAbsent(
      key.storageId,
      () => DeviceSyncCursorMachine(key: key),
    );
  }

  /// Resolve (never create) the machine for a device-scoped partition.
  /// Read side for DOWNLINK CONFIRM/REJECT routing: those frames carry only
  /// `partition_key`; the device scope (env/uid/did) comes from the local
  /// authenticated session. Returns null when this scope has no machine.
  DeviceSyncCursorMachine? machineForPartition(
    String partitionKey, {
    required String environment,
    required String uid,
    required String did,
  }) => _machines['$environment\x1F$uid\x1F$did\x1F$partitionKey'];

  /// Restore machines persisted for this device scope.
  Future<List<DeviceSyncCursorMachine>> restore({
    required String environment,
    required String uid,
    required String did,
  }) async {
    await store.ensureTable();
    final machines = await store.loadForDevice(
      environment: environment,
      uid: uid,
      did: did,
    );
    for (final machine in machines) {
      _machines[machine.key.storageId] = machine;
    }
    return machines;
  }

  /// Flush the machine state inside the caller's message-persisting
  /// transaction (T08 G2). Call AFTER the message inserts, BEFORE the
  /// transaction commits; then call [enqueueAck] only once the transaction
  /// has committed successfully.
  Future<void> persistMachineInTransaction(
    Transaction txn,
    DeviceSyncCursorMachine machine, {
    required int updatedAtMs,
  }) => store.persistInTransaction(txn, machine, updatedAtMs: updatedAtMs);

  /// Queue the DEVICE_ACK for a committed applied position. Caller contract:
  /// the local transaction that produced [appliedSeq] has committed; a local
  /// failure must never reach this method (no applied advance, no ACK).
  void enqueueAck(
    DeviceCursorKey key,
    int appliedSeq, {
    String lastEventId = '',
  }) {
    ackQueue.enqueue(key, appliedSeq, lastEventId: lastEventId);
  }

  /// Drop everything for a revoked cursor: machine + persisted row + pending
  /// ACK claims.
  Future<void> revoke(DeviceCursorKey key) async {
    machineFor(key).markRevoked();
    ackQueue.dropCursor(key);
    _machines.remove(key.storageId);
    await store.delete(key);
  }

  /// Full teardown (logout / account switch): drop every in-memory machine
  /// and every pending ACK claim. Persisted rows stay for the same-scope
  /// re-login restore.
  void dispose() {
    ackQueue.clear();
    _machines.clear();
  }
}
