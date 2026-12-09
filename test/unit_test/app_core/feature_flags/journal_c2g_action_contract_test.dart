import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/app_core/feature_flags/journal_c2g_action_contract.dart';

const _contracts = <String, dynamic>{'journal_c2g_actions': 1};

Map<String, dynamic> _frame({
  required String type,
  required String action,
  Object? e2ee = '',
}) => <String, dynamic>{
  'id': 'req-1',
  'type': type,
  'from': '1001',
  'to': '2002',
  'msg_type': 'custom',
  'action': action,
  'e2ee': e2ee,
  'payload': <String, dynamic>{},
};

void main() {
  setUp(() {
    AppFeatureRegistry.bindScope(endpoint: 'http://localhost:29941', uid: 'a');
    AppManifestService.replaceForTest({'message_contracts': _contracts});
  });

  tearDown(() async {
    await AppManifestService.clear();
  });

  for (final version in <Object?>[null, false, true, '1', 0, 2, 1.0, -1]) {
    test(
      'journal_c2g_actions=$version (${version.runtimeType}) stays dormant',
      () {
        expect(
          JournalC2gActionContract.fromMap({'journal_c2g_actions': version}),
          isNull,
        );
      },
    );
  }

  test('integer 1 enables the lane for read, revoke and edit only', () {
    final contract = JournalC2gActionContract.fromMap(_contracts);
    expect(contract, isNotNull);
    expect(contract!.actionFor('message_read'), 'journal_message_read');
    expect(contract.actionFor('message_revoke'), 'journal_message_revoke');
    expect(contract.actionFor('message_edit'), 'journal_message_edit');
    for (final unsupported in [
      'read',
      'ack',
      'message_read_ack',
      'message_reaction',
    ]) {
      expect(contract.actionFor(unsupported), isNull);
    }
  });

  test('a C2G action frame switches name and drops the empty e2ee marker', () {
    for (final (legacy, wal) in <(String, String)>[
      ('message_read', 'journal_message_read'),
      ('message_revoke', 'journal_message_revoke'),
      ('message_edit', 'journal_message_edit'),
    ]) {
      final frame = _frame(type: 'C2G', action: legacy);
      expect(AppManifestService.applyC2gJournalAction(frame), isTrue);
      expect(frame['action'], wal);
      // `e2ee: ''` still reads as "encrypted field present" to the WAL entry,
      // which refuses the frame; the lane needs JSON null.
      expect(frame['e2ee'], isNull);
    }
  });

  test('non-C2G frames and dormant manifests keep the legacy action', () {
    for (final type in ['C2C', 'C2S', 'S2C', '']) {
      final frame = _frame(type: type, action: 'message_read');
      expect(AppManifestService.applyC2gJournalAction(frame), isFalse);
      expect(frame['action'], 'message_read');
      expect(frame['e2ee'], '');
    }
    AppManifestService.replaceForTest({
      'message_contracts': <String, dynamic>{},
    });
    final frame = _frame(type: 'C2G', action: 'message_revoke');
    expect(AppManifestService.applyC2gJournalAction(frame), isFalse);
    expect(frame['action'], 'message_revoke');
    expect(frame['e2ee'], '');
  });

  test('an encrypted edit keeps the legacy route (lane is plaintext only)', () {
    final frame = _frame(
      type: 'C2G',
      action: 'message_edit',
      e2ee: <String, dynamic>{'ciphertext': 'v2:...'},
    );
    expect(AppManifestService.applyC2gJournalAction(frame), isFalse);
    expect(frame['action'], 'message_edit');
    expect(frame['e2ee'], isA<Map<String, dynamic>>());
  });

  test('applying twice is a no-op: the WAL name has no second mapping', () {
    final frame = _frame(type: 'C2G', action: 'message_edit');
    expect(AppManifestService.applyC2gJournalAction(frame), isTrue);
    final switched = Map<String, dynamic>.from(frame);
    expect(AppManifestService.applyC2gJournalAction(frame), isFalse);
    expect(frame, switched);
  });
}
