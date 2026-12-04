import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/config/init.dart' show currentEnv;
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/mine/setting/setting_page.dart';

/// UP-08 语义：环境切换入口仅在移动原生（Android/iOS）渲染——
/// switchNativeEnvironment 的登出清理绑定旧环境端点，桌面/web 宿主
/// 不提供该入口（NativeEnvironmentSelection.canRequest 同门）。
/// 切换清理期间使用旧环境的时序断言由
/// native_environment_switch_auth_cases / native_environment_selection_test
/// 在仓库级覆盖；本文件锁定「桌面宿主不渲染切换入口」这一 UI 合同。
class _UserRepo extends Mock implements UserRepoLocal {}

void main() {
  testWidgets('桌面宿主不渲染环境切换入口', (tester) async {
    final repo = _UserRepo();
    final previousEnv = currentEnv;
    currentEnv = 'dev';
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(500, 3000);
    addTearDown(() {
      currentEnv = previousEnv;
      tester.view.resetDevicePixelRatio();
      tester.view.resetPhysicalSize();
    });
    await tester.pumpWidget(
      ProviderScope(
        overrides: [userRepoProvider.overrideWithValue(repo)],
        child: TranslationProvider(
          child: const MaterialApp(home: SettingPage()),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.byType(DropdownButton<String>),
      findsNothing,
      reason: '非移动原生宿主（macOS/linux CI）不提供环境切换 UI',
    );
  });
}
