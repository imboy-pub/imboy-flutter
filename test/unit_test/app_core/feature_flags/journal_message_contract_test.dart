import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/journal_message_contract.dart';

const _contracts = <String, dynamic>{
  'journal_c2c_text': 1,
  'instance_id': 'isolated-journal-1',
  'message_id_prefix': 'j0123abcd_',
};
const _xid = 'd5rj2k4m6n8p0q2s4u6v';

void main() {
  test('manifest persists the exact versioned message contract', () {
    final manifest = AppManifest.fromMap({'message_contracts': _contracts});
    final restored = AppManifest.fromMap(manifest.toMap());
    expect(restored.journalC2cTextContract?.instanceId, 'isolated-journal-1');
    expect(restored.journalC2cTextContract?.messageIdPrefix, 'j0123abcd_');
    expect(restored.toMap()['message_contracts'], _contracts);
    expect(AppManifest.fromMap({}).journalC2cTextContract, isNull);
    expect(
      AppManifest.fromMap({'message_contracts': 'invalid'})
          .journalC2cTextContract,
      isNull,
    );
  });

  for (final version in <Object?>[null, false, true, '1', 0, 2, 1.0]) {
    test('unknown version $version (${version.runtimeType}) is disabled', () {
      expect(
        JournalMessageContract.fromMap({
          ..._contracts,
          'journal_c2c_text': version,
        }),
        isNull,
      );
    });
  }

  test('invalid identity and namespace cannot change message IDs', () {
    for (final prefix in <Object?>[
      null,
      '',
      'j0123ABCd_',
      'j0123abcd_\n',
      'j0123abc_',
      'j0123abcd_x',
      '../unsafe_',
      1,
    ]) {
      expect(
        JournalMessageContract.fromMap({
          ..._contracts,
          'message_id_prefix': prefix,
        }),
        isNull,
      );
    }
    for (final instance in <Object?>[null, '', 1, 'x' * 129, '字' * 43]) {
      expect(
        JournalMessageContract.fromMap({
          ..._contracts,
          'instance_id': instance,
        }),
        isNull,
      );
    }
  });

  test('only newly composed ordinary C2C text gets the reserved prefix', () {
    final contract = JournalMessageContract.fromMap(_contracts)!;
    final id = contract.newTextMessageId(
      _xid,
      type: 'C2C',
      burnEnabled: false,
      isQuote: false,
    );
    expect(id, 'j0123abcd_$_xid');
    expect(id.length, 30);
    for (final type in ['C2G', 'C2S', 'S2C', 'c2c']) {
      expect(
        contract.newTextMessageId(
          _xid,
          type: type,
          burnEnabled: false,
          isQuote: false,
        ),
        _xid,
      );
    }
    for (final flags in [(true, false), (false, true), (true, true)]) {
      expect(
        contract.newTextMessageId(
          _xid,
          type: 'C2C',
          burnEnabled: flags.$1,
          isQuote: flags.$2,
        ),
        _xid,
      );
    }
  });

  test('existing IDs survive retries and a changed Journal namespace', () {
    final contract = JournalMessageContract.fromMap({
      ..._contracts,
      'instance_id': 'isolated-journal-2',
      'message_id_prefix': 'j9876abcd_',
    })!;
    for (final existing in ['j0123abcd_$_xid', '$_xid\n', 'legacy-id']) {
      expect(
        contract.newTextMessageId(
          existing,
          type: 'C2C',
          burnEnabled: false,
          isQuote: false,
        ),
        existing,
      );
    }
  });

  test('switching account or server clears the advertised namespace', () async {
    AppFeatureRegistry.bindScope(endpoint: 'http://localhost:29931', uid: 'a');
    AppManifestService.replaceForTest({'message_contracts': _contracts});
    expect(AppManifestService.manifest?.journalC2cTextContract, isNotNull);
    expect(
      AppManifestService.newTextMessageId(
        _xid,
        type: 'C2C',
        burnEnabled: false,
        isQuote: false,
      ),
      'j0123abcd_$_xid',
    );
    AppFeatureRegistry.bindScope(endpoint: 'http://localhost:29931', uid: 'b');
    expect(AppManifestService.manifest, isNull);
    expect(
      AppManifestService.newTextMessageId(
        _xid,
        type: 'C2C',
        burnEnabled: false,
        isQuote: false,
      ),
      _xid,
    );
    AppManifestService.replaceForTest({'message_contracts': _contracts});
    AppFeatureRegistry.bindScope(endpoint: 'http://localhost:29932', uid: 'b');
    expect(AppManifestService.manifest, isNull);
    await AppManifestService.clear();
  });
}
