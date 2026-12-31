import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/upload/attachment_digest.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('imboy/attachment_digest');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final bytes = Uint8List(256 * 1024)..last = 42;
  final expected = sha256.convert(bytes);

  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.android);
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(channel, null);
  });

  test(
    'large Android upload passes exact bytes and returns lowercase SHA-256',
    () async {
      var calls = 0;
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls++;
        expect(call.method, 'sha256');
        expect(call.arguments, bytes);
        return Uint8List.fromList(expected.bytes);
      });
      expect(await attachmentDigest(bytes), expected.toString());
      expect(calls, 1);
    },
  );

  test('small payloads and absent native plugin retain Dart digest', () async {
    messenger.setMockMethodCallHandler(
      channel,
      (call) async => fail('unexpected native call'),
    );
    expect(await attachmentDigest(Uint8List(0)), sha256.convert([]).toString());
    messenger.setMockMethodCallHandler(channel, null);
    expect(await attachmentDigest(bytes), expected.toString());
  });

  test('malformed platform digest cannot enter upload metadata', () async {
    messenger.setMockMethodCallHandler(channel, (call) async => Uint8List(31));
    await expectLater(attachmentDigest(bytes), throwsStateError);
  });
}
