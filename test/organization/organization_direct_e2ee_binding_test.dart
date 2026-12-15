/// T22 organization direct E2EE domain binding tests (no native crypto).
library;

import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/service/e2ee/e2ee_outbound_router.dart';
import 'package:imboy/service/e2ee/e2ee_protocol.dart';
import 'package:imboy/service/e2ee/protected_frame_v3.dart';
import 'package:imboy/service/e2ee_service.dart' show E2EEService;

class _FakeProtocol implements E2eeSessionProtocol {
  _FakeProtocol(this._suite);

  final ProtocolSuite _suite;

  @override
  ProtocolSuite get suite => _suite;

  @override
  Future<void> initialize({
    required String userId,
    required String deviceId,
  }) async {}

  @override
  Future<E2eeCiphertext> encrypt({
    required String plaintext,
    required List<RecipientDevice> recipients,
    required E2eeContext context,
  }) async => const E2eeCiphertext('ciphertext', {'session_id': 'sess-1'});

  @override
  Future<String> decrypt({
    required String ciphertext,
    required Map<String, dynamic> metadata,
    E2eeContext? context,
  }) async => throw StateError('decrypt should not be reached');

  @override
  Future<void> clearAll() async {}
}

Future<Map<String, dynamic>> _encryptedEnvelope({
  required String? conversationId,
  String senderUid = '100',
  String destination = '200',
  String messageId = 'm1',
}) async {
  final encrypted = await E2eeOutboundRouter.encryptV3(
    suite: ProtocolSuite.megolm,
    plaintext: '{"text":"hello"}',
    recipients: const [],
    context: E2eeContext(
      gid: 'g',
      conversationId: conversationId,
      scope: 'c2c',
    ),
    messageId: messageId,
    senderUid: senderUid,
    senderDid: 'did-s',
    destination: destination,
    messageType: 'text',
    action: 'message',
    sessionRef: 'sess-1',
    createdAtMs: 123456,
    persistOutbox: false,
  );
  return {'meta_version': 3, ...encrypted.metadata};
}

Map<String, dynamic> _frame(
  Map<String, dynamic> envelope, {
  Map<String, dynamic> extra = const {},
}) => {
  'id': 'm1',
  'type': 'C2C',
  'from': '100',
  'to': '200',
  'msg_type': 'text',
  'sender_did': 'did-s',
  'e2ee': envelope,
  'payload': '',
  ...extra,
};

void main() {
  setUp(() {
    E2eeProtocolRegistry.resetForTest();
    E2eeProtocolRegistry.register(_FakeProtocol(ProtocolSuite.megolm));
  });
  tearDown(E2eeProtocolRegistry.resetForTest);

  group('organization direct PFv3 conversation binding', () {
    test(
      'outbound header uses organization_direct:<id> when provided',
      () async {
        final envelope = await _encryptedEnvelope(
          conversationId: 'organization_direct:123',
        );
        final verified = ProtectedFrameV3.verifyOuterEnvelope(envelope);
        expect(verified.isValid, isTrue);
        expect(
          verified.decodedHeader?['conversation_id'],
          'organization_direct:123',
        );
      },
    );

    test('personal outbound header keeps the sorted uid pair', () async {
      final envelope = await _encryptedEnvelope(conversationId: null);
      final verified = ProtectedFrameV3.verifyOuterEnvelope(envelope);
      expect(verified.isValid, isTrue);
      expect(verified.decodedHeader?['conversation_id'], '100:200');
    });

    test(
      'inbound rejects organization keys that do not match header id',
      () async {
        final envelope = await _encryptedEnvelope(
          conversationId: 'organization_direct:123',
        );
        final result = await E2EEService.decryptInboundV3(
          data: _frame(
            envelope,
            extra: {
              'conversation_kind': 'organization_direct',
              'conversation_id': '124',
            },
          ),
        );
        expect(result?['_e2ee_failed'], isTrue);
        expect(result?['_e2ee_reason'], 'context_mismatch_conversation_id');
      },
    );

    test(
      'inbound rejects org-bound ciphertext without org frame keys',
      () async {
        final envelope = await _encryptedEnvelope(
          conversationId: 'organization_direct:123',
        );
        final result = await E2EEService.decryptInboundV3(
          data: _frame(envelope),
        );
        expect(result?['_e2ee_failed'], isTrue);
        expect(result?['_e2ee_reason'], 'context_mismatch_conversation_id');
      },
    );

    test('inbound rejects malformed organization key pair', () async {
      final envelope = await _encryptedEnvelope(
        conversationId: 'organization_direct:123',
      );
      final result = await E2EEService.decryptInboundV3(
        data: _frame(
          envelope,
          extra: {
            'conversation_kind': 'organization_direct',
            'conversation_id': 'abc',
          },
        ),
      );
      expect(result?['_e2ee_failed'], isTrue);
      expect(result?['_e2ee_reason'], 'context_mismatch_conversation_id');
    });
  });
}
