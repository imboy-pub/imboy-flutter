import 'package:flutter/foundation.dart';
import 'package:imboy/config/init.dart' show packageName;
import 'package:imboy/config/local_external_services_policy.dart';

/// The isolated OA page is served by the Android debug fixture only.
/// Its TLS certificate is supplied by the test build's debug overlay.
abstract final class LocalOaFixture {
  static const url = 'https://127.0.0.1:24143/test_oa.html';
  static const package = 'pub.imboy.app.rc22oa204';
  static const requested =
      kDebugMode && bool.fromEnvironment('IMBOY_LOCAL_OA_FIXTURE');

  static bool get enabled =>
      kDebugMode &&
      !kIsWeb &&
      requested &&
      defaultTargetPlatform == TargetPlatform.android &&
      const bool.fromEnvironment('IMBOY_ANDROID_QA_BUILD') &&
      const bool.fromEnvironment('IMBOY_TEST_ISOLATED') &&
      packageName == package &&
      LocalExternalServicesPolicy.suppressed;

  // Only the entry gets the bridge. The callback is navigation-only.
  static bool allowsNavigation(String value) {
    if (value == url) return true;
    final uri = Uri.tryParse(value);
    if (uri == null ||
        uri.hasFragment ||
        !value.startsWith('https://127.0.0.1:24143/sso/cb?')) {
      return false;
    }
    final query = uri.queryParametersAll;
    return query.length == 2 &&
        ['code', 'state'].every((name) {
          final parts = query[name];
          return parts != null && parts.length == 1 && parts.single.isNotEmpty;
        });
  }

  static String entry(String normalUrl) {
    if (!requested) return normalUrl;
    if (!enabled) throw StateError('Isolated Android OA fixture required');
    return url;
  }
}
