import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const _digestChannel = MethodChannel('imboy/attachment_digest');

bool supportsAndroidAttachmentDigest(int length) =>
    !kIsWeb &&
    defaultTargetPlatform == TargetPlatform.android &&
    length >= 256 * 1024 &&
    length <= 8 * 1024 * 1024;

/// Bound channel copies. Larger sources keep the existing Dart path.
Future<String> attachmentDigest(Uint8List bytes) async {
  if (supportsAndroidAttachmentDigest(bytes.length)) {
    try {
      final result = await _digestChannel.invokeMethod<Uint8List>(
        'sha256',
        bytes,
      );
      if (result == null || result.length != 32) {
        throw StateError('Invalid SHA-256 result length');
      }
      return Digest(result).toString();
    } on MissingPluginException {
      // Headless engines may not have an Activity.
    }
  }
  return sha256.convert(bytes).toString();
}
