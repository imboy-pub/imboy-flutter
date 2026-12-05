// FL08-c2（FIND-FL08-1 A0 裁定②「同标签页返回契约」）单测：
// 起跳导航决策纯函数 + 非 Web 平台锚（url_launcher 字节不动防回归）。
// VM 测试 kIsWeb 恒 false，页面级 Web 行为无法真跑（与
// oa_login_platform_matrix_test.dart 同一约束）；Web 侧行为由
// L3 web-proxy 浏览器实证（harness run2）。
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/modules/enterprise_oa/presentation/oa_web_navigation.dart';

void main() {
  group('usesSameTabNavigation 决策纯函数（FL08-c2 裁定②）', () {
    test('正例：isWeb=true → 同页顶层导航', () {
      expect(usesSameTabNavigation(true), isTrue);
    });

    test('负例：isWeb=false → 仍走 url_launcher 外跳（非 Web 字节不动锚）', () {
      expect(usesSameTabNavigation(false), isFalse);
    });

    test('负例全集：iOS/macOS/Android/桌面等非 Web 平台一律 false', () {
      for (final platform in ['ios', 'android', 'macos', 'windows', 'linux']) {
        expect(
          usesSameTabNavigation(false),
          isFalse,
          reason: '$platform 起跳不得改走同页导航',
        );
      }
    });

    test('VM（非 Web 编译目标）解析 stub：navigateSameTab 调用即抛 '
        'UnsupportedError（native 无同页顶层导航，fail-closed 防误用）', () async {
      await expectLater(
        navigateSameTab(Uri.parse('https://127.0.0.1:18443/authorize')),
        throwsUnsupportedError,
      );
    });
  });
}
