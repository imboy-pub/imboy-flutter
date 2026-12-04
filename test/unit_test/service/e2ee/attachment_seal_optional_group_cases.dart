part of 'attachment_seal_wiring_test.dart';

void _registerOptionalGroupAttachmentTests() {
  test(
    'optional group attachment requires authoritative mode before sealing',
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      FlutterSecureStorage.setMockInitialValues({});
      EncryptionModeService.debugSet(
        mode: EncryptionMode.plaintext,
        initialized: true,
        groupEncryptionAvailable: true,
      );
      addTearDown(() {
        debugOutboundGroupDetailLoader = null;
        EncryptionModeService.debugSet(
          mode: EncryptionMode.plaintext,
          initialized: false,
        );
      });
      final handler = _handler(type: 'C2G', peerId: '2001', selfUid: '1001');
      debugOutboundGroupDetailLoader = (gid) async => {'id': gid};
      await expectLater(
        handler.sealRequestForTest('msg-1', 'image'),
        throwsA(isA<E2eeSecurityException>()),
      );

      debugOutboundGroupDetailLoader = (gid) async => {
        'id': gid,
        'e2ee_mode': 0,
      };
      expect(await handler.sealRequestForTest('msg-1', 'image'), isNull);
      debugOutboundGroupDetailLoader = (gid) async => {
        'id': gid,
        'e2ee_mode': 1,
      };
      expect(await handler.sealRequestForTest('msg-1', 'image'), isNotNull);
    },
  );
}
