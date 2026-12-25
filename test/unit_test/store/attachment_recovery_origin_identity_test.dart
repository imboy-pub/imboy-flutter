import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';

void main() {
  group('AttachmentRecoveryOrigin 源标识持久化', () {
    test('assetId 与 sourcePath 编码解码往返一致', () {
      const origin = AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
        name: 'IMG_6033.PNG',
        width: 3024,
        height: 4032,
        assetId: 'ABCD-1234/L0/001',
        sourcePath: '/var/mobile/Media/DCIM/100APPLE/IMG_6033.HEIC',
      );

      final decoded = AttachmentRecoveryOrigin.decode(origin.encode());

      expect(decoded, isNotNull);
      expect(decoded!.surface, AttachmentRecoverySurface.channelPublish);
      expect(decoded.name, 'IMG_6033.PNG');
      expect(decoded.width, 3024);
      expect(decoded.height, 4032);
      expect(decoded.assetId, 'ABCD-1234/L0/001');
      expect(
        decoded.sourcePath,
        '/var/mobile/Media/DCIM/100APPLE/IMG_6033.HEIC',
      );
    });

    test('旧版 JSON 未含源标识时字段为 null 且不抛异常', () {
      final decoded = AttachmentRecoveryOrigin.decode(
        '{"surface":"channelPublish","name":"a.png"}',
      );

      expect(decoded, isNotNull);
      expect(decoded!.assetId, isNull);
      expect(decoded.sourcePath, isNull);
    });

    test('未提供源标识时不写入冗余键', () {
      final encoded = const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.momentCreate,
      ).encode();

      expect(encoded, isNot(contains('asset_id')));
      expect(encoded, isNot(contains('source_path')));
    });
  });
}
