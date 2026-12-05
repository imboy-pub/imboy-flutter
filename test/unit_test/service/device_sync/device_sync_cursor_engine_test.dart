import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/service/device_sync/device_cursor_key.dart';
import 'package:imboy/service/device_sync/device_sync_ack_protocol.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_engine.dart';
import 'package:imboy/service/device_sync/device_sync_cursor_machine.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const _validContracts = <String, dynamic>{
  'journal_device_cursor': <String, dynamic>{
    'version': 1,
    'partitions': <String>['c2c', 'c2g', 's2c'],
  },
};

/// Counting never-call sender for the dormant paths.
class _NeverSender implements DeviceAckSender {
  int calls = 0;

  @override
  Future<DeviceAckOutcome> send(DeviceAckFrame frame) {
    calls += 1;
    throw StateError('dormant engine must not send');
  }
}

class _NoTouchDb implements Database {
  int touches = 0;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    touches += 1;
    throw StateError('dormant engine must not touch the database');
  }
}

class _ScriptedSender implements DeviceAckSender {
  _ScriptedSender(this.outcome);

  final DeviceAckOutcome outcome;
  final List<DeviceAckFrame> received = [];

  @override
  Future<DeviceAckOutcome> send(DeviceAckFrame frame) async {
    received.add(frame);
    return outcome;
  }
}

/// M08 GAP-1: activation gating. The contract is the ONLY switch; with no
/// contract the engine is null, the database is untouched, no ACK frame is
/// built, and the legacy millisecond-cursor path is provably unaffected.
void main() {
  group('dormant gating (contract missing/malformed → zero drift)', () {
    test(
      'no contract → engine is null and neither db nor sender is touched',
      () {
        final db = _NoTouchDb();
        final sender = _NeverSender();
        final runtime = DeviceSyncCursorEngine.maybe(
          <String, dynamic>{},
          db: db,
          sender: sender,
        );
        expect(runtime, isNull);
        expect(db.touches, 0);
        expect(sender.calls, 0);
      },
    );

    test('malformed contract → dormant (same zero-drift guarantees)', () {
      final db = _NoTouchDb();
      final sender = _NeverSender();
      for (final contracts in <Map<String, dynamic>>[
        {'journal_device_cursor': null},
        {
          'journal_device_cursor': {
            'version': 2,
            'partitions': ['c2c'],
          },
        },
        {
          'journal_device_cursor': {
            'version': 1,
            'partitions': <String>['c2s'],
          },
        },
      ]) {
        expect(
          DeviceSyncCursorEngine.maybe(contracts, db: db, sender: sender),
          isNull,
        );
      }
      expect(db.touches, 0);
    });

    test(
      'manifest-level gating: legacy manifests never activate the model',
      () {
        final sender = _NeverSender();
        // The exact shapes a server WITHOUT the device-cursor supply returns.
        for (final raw in <Map<String, dynamic>>[
          <String, dynamic>{},
          {
            'message_contracts': <String, dynamic>{
              'journal_c2c_text': 1,
              'instance_id': 'i',
              'message_id_prefix': 'j0123abcd_',
            },
          },
        ]) {
          final manifest = AppManifest.fromMap(raw);
          expect(manifest.journalDeviceCursorContract, isNull);
          expect(
            DeviceSyncCursorEngine.maybe(
              manifest.messageContracts,
              db: _NoTouchDb(),
              sender: sender,
            ),
            isNull,
          );
        }
      },
    );
  });

  group('active runtime (contract present)', () {
    late Database db;
    setUpAll(() {
      sqfliteFfiInit();
    });
    setUp(() async {
      db = await databaseFactoryFfi.openDatabase(inMemoryDatabasePath);
    });
    tearDown(() async {
      await db.close();
    });

    test('partition coverage follows the contract', () {
      final runtime = DeviceSyncCursorEngine.maybe(
        _validContracts,
        db: db,
        sender: _ScriptedSender(const DeviceAckOutcome.transportError()),
      )!;
      expect(runtime.handlesC2c, isTrue);
      expect(runtime.handlesC2g, isTrue);
      expect(runtime.handlesS2c, isTrue);
      final partial = DeviceSyncCursorEngine.maybe(
        {
          'journal_device_cursor': {
            'version': 1,
            'partitions': ['c2c'],
          },
        },
        db: db,
        sender: _ScriptedSender(const DeviceAckOutcome.transportError()),
      )!;
      expect(partial.handlesC2c, isTrue);
      expect(partial.handlesC2g, isFalse);
      expect(partial.handlesS2c, isFalse);
    });

    test('bootstrap → apply → enqueueAck → CONFIRM advances acked', () async {
      const key = DeviceCursorKey(
        environment: 'dev',
        uid: '100',
        did: 'device-A',
        partitionKey: 'c2c:100:200',
      );
      final sender = _ScriptedSender(
        DeviceAckOutcome.confirmed(
          const DeviceAckConfirmation(
            partitionKey: 'c2c:100:200',
            ackedSeq: 30,
            correlation: 'evt-30',
          ),
        ),
      );
      final runtime = DeviceSyncCursorEngine.maybe(
        _validContracts,
        db: db,
        sender: sender,
      )!;
      await runtime.store.ensureTable();

      final machine = runtime.machineFor(key)
        ..beginBootstrap(committedSeq: 30, bootstrapFrom: 20);
      await db.transaction((txn) async {
        machine.markApplied(30, lastEventId: 'evt-30');
        await runtime.persistMachineInTransaction(txn, machine, updatedAtMs: 1);
      });
      // ACK only after the transaction committed (caller contract).
      runtime.enqueueAck(key, 30, lastEventId: 'evt-30');
      await runtime.ackQueue.pump();

      expect(sender.received, hasLength(1));
      expect(machine.watermarks.ackedSeq, 30);
      expect(machine.phase, DeviceSyncPhase.insync);

      // Revoke tears down machine, queue entry and persisted row.
      await runtime.revoke(key);
      expect(await runtime.store.load(key), isNull);
    });

    test(
      'restore rehydrates persisted machines for the device scope',
      () async {
        const key = DeviceCursorKey(
          environment: 'dev',
          uid: '100',
          did: 'device-A',
          partitionKey: 's2c:100',
        );
        final runtime = DeviceSyncCursorEngine.maybe(
          _validContracts,
          db: db,
          sender: _ScriptedSender(const DeviceAckOutcome.transportError()),
        )!;
        await runtime.store.ensureTable();
        final machine = runtime.machineFor(key)
          ..beginBootstrap(committedSeq: 8, bootstrapFrom: 6);
        await db.transaction((txn) async {
          await runtime.persistMachineInTransaction(
            txn,
            machine,
            updatedAtMs: 1,
          );
        });

        // A fresh runtime for the same scope must see the same watermarks.
        final revived = DeviceSyncCursorEngine.maybe(
          _validContracts,
          db: db,
          sender: _ScriptedSender(const DeviceAckOutcome.transportError()),
        )!;
        final restored = await revived.restore(
          environment: 'dev',
          uid: '100',
          did: 'device-A',
        );
        expect(restored, hasLength(1));
        expect(restored.single.watermarks.appliedSeq, 6);
        expect(restored.single.watermarks.committedSeq, 8);
      },
    );
  });
}
