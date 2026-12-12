import 'package:flutter/foundation.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart' as rtc;
import 'package:permission_handler/permission_handler.dart';

import 'package:imboy/component/webrtc/media_permission.dart';

/// Mobile platforms support permission_handler. Desktop and web need an
/// actual local track to prove access. Never publish this temporary track.
Future<bool> checkP2pMediaAccess(MediaPermissionTarget target) async {
  final camera = target == MediaPermissionTarget.camera;
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.iOS ||
          defaultTargetPlatform == TargetPlatform.android)) {
    if (await isMediaPermissionGranted(target)) return true;
    final permission = camera ? Permission.camera : Permission.microphone;
    return (await permission.request()).isGranted;
  }
  final stream = await rtc.navigator.mediaDevices.getUserMedia({
    'audio': !camera,
    'video': camera,
  });
  try {
    final tracks = camera ? stream.getVideoTracks() : stream.getAudioTracks();
    return tracks.any((track) => track.enabled);
  } finally {
    try {
      for (final track in stream.getTracks()) {
        await track.stop();
      }
    } finally {
      await stream.dispose();
    }
  }
}
