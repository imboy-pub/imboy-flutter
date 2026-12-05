import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/app_core/feature_flags/journal_device_cursor_contract.dart';

/// M08 GAP-1 contract-consumer tests: `journal_device_cursor` under
/// message_contracts. Missing/malformed → null → the whole three-watermark
/// model stays dormant (legacy ms cursors authoritative, zero drift).
void main() {
  const valid = <String, dynamic>{
    'journal_device_cursor': <String, dynamic>{
      'version': 1,
      'partitions': <String>['c2c', 'c2g', 's2c'],
    },
  };

  group('JournalDeviceCursorContract', () {
    test('exact versioned contract parses and round-trips', () {
      final contract = JournalDeviceCursorContract.fromMap(valid);
      expect(contract, isNotNull);
      expect(contract!.version, 1);
      expect(contract.partitions, <String>{'c2c', 'c2g', 's2c'});
    });

    test('subset partitions are admitted', () {
      final contract = JournalDeviceCursorContract.fromMap({
        'journal_device_cursor': {
          'version': 1,
          'partitions': ['c2c'],
        },
      });
      expect(contract!.partitions, <String>{'c2c'});
    });

    for (final version in <Object?>[null, false, true, '1', 0, 2, 1.0]) {
      test('unknown version $version (${version.runtimeType}) → dormant', () {
        final body = <String, dynamic>{
          'partitions': <String>['c2c'],
        };
        if (version != null) body['version'] = version;
        expect(
          JournalDeviceCursorContract.fromMap({
            ...valid,
            'journal_device_cursor': body,
          }),
          isNull,
        );
      });
    }

    test('missing contract key → dormant (legacy zero drift)', () {
      expect(JournalDeviceCursorContract.fromMap(<String, dynamic>{}), isNull);
    });

    test('malformed contract object → dormant', () {
      for (final raw in <Object?>[
        null,
        'journal_device_cursor',
        1,
        <String, dynamic>{},
        <String, dynamic>{'version': 1},
        <String, dynamic>{'version': 1, 'partitions': <String>[]},
        <String, dynamic>{'version': 1, 'partitions': 'c2c'},
        <String, dynamic>{
          'version': 1,
          'partitions': <Object?>[1],
        },
        // c2s is not an L4 partition family (ADR §7) — fail closed.
        <String, dynamic>{
          'version': 1,
          'partitions': ['c2c', 'c2s'],
        },
        <String, dynamic>{
          'version': 1,
          'partitions': ['C2C'],
        },
      ]) {
        expect(
          JournalDeviceCursorContract.fromMap({'journal_device_cursor': raw}),
          isNull,
          reason: '$raw must keep the model dormant',
        );
      }
    });
  });
}
