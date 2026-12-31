import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/init.dart' as config;
import 'package:imboy/config/local_oa_fixture.dart';
import 'package:imboy/component/web_view.dart';

void main() {
  test('isolated page permits only entry and local callback', () {
    const callback = 'https://127.0.0.1:24143/sso/cb';
    expect(LocalOaFixture.allowsNavigation(LocalOaFixture.url), isTrue);
    expect(LocalOaFixture.allowsNavigation('$callback?code=a&state=b'), isTrue);
    for (final value in [
      'https://imboy.pub/test_oa.html',
      'https://127.0.0.1:24144/test_oa.html',
      'http://127.0.0.1:24143/test_oa.html',
      '$callback?code=a',
      '$callback?code=a&code=b&state=c',
      '$callback?code=a&state=b#fragment',
    ]) {
      expect(LocalOaFixture.allowsNavigation(value), isFalse);
    }
  });
  const normal = 'https://imboy.pub/test_oa.html';
  test('local OA is never a general bridge or device permission origin', () {
    expect(WebViewPageState.isJsBridgeHost(LocalOaFixture.url), isFalse);
    expect(WebViewPageState.isJsBridgeHost(normal), isTrue);
  });

  test('only the isolated QA package can use the fixed fixture', () {
    final saved = config.packageName;
    final platform = debugDefaultTargetPlatformOverride;
    addTearDown(() {
      config.packageName = saved;
      debugDefaultTargetPlatformOverride = platform;
    });
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    config.packageName = 'pub.imboy.app.gzcustomer';
    expect(LocalOaFixture.enabled, isFalse);
    if (const bool.fromEnvironment('TEST_EXPECT_OA_FIXTURE')) {
      expect(LocalOaFixture.requested, isTrue);
    }
    if (!LocalOaFixture.requested) {
      expect(LocalOaFixture.entry(normal), normal);
      return;
    }
    expect(() => LocalOaFixture.entry(normal), throwsStateError);
    config.packageName = LocalOaFixture.package;
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    expect(LocalOaFixture.enabled, isFalse);
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    if (const bool.fromEnvironment('TEST_EXPECT_OA_FIXTURE')) {
      expect(
        LocalOaFixture.entry(normal),
        'https://127.0.0.1:24143/test_oa.html',
      );
    } else {
      expect(() => LocalOaFixture.entry(normal), throwsStateError);
    }
  });
}
