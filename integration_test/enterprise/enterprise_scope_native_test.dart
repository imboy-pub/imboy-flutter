import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart'
    show
        AlertDialog,
        BackButton,
        IconButton,
        ListTile,
        NavigationRail,
        Scrollable,
        Text,
        TextButton,
        TextField;
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:imboy/main.dart' as app;
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/feature_keys.dart';
import 'package:imboy/page/error/init_error_page.dart';
import 'package:imboy/page/settings/e2ee_backup_setup_page.dart'
    show E2EEBackupSetupPage;
import 'package:imboy/page/welcome/welcome_page.dart';
import 'package:imboy/modules/organization/presentation/organization_member_detail_page.dart';
import 'package:imboy/modules/organization/presentation/organization_home_page.dart';
import 'package:imboy/modules/organization/presentation/organization_detail_page.dart';
import 'package:imboy/modules/organization/presentation/organization_picker_page.dart';
import 'package:imboy/modules/organization/presentation/organization_departments_page.dart';
import 'package:imboy/modules/organization/infrastructure/organization_api.dart';
import 'package:imboy/page/group/file/group_file_page.dart';
import 'package:imboy/page/bottom_navigation/bottom_navigation_page.dart';
import 'package:imboy/page/workspace_shell/workspace_shell_page.dart';
import 'package:imboy/page/chat/chat/chat_page.dart';
import 'package:imboy/page/chat/widget/chat_input.dart';
import 'package:imboy/page/channel/channel_detail_page.dart';
import 'package:imboy/page/workspace/workspace_channel_detail_page.dart';
import 'package:imboy/service/group_file_service.dart';
import 'package:imboy/store/api/attachment_direct_api.dart'
    show newClientUploadId;
import 'package:imboy/component/web_view.dart';
import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/component/ui/glass_bottom_bar.dart';
import 'package:imboy/component/ui/badge_widget.dart';
import 'package:imboy/store/api/workspace_api.dart';
import 'package:imboy/store/model/workspace_conversation_model.dart'
    show WorkspaceConversationModel;
import 'package:imboy/config/local_oa_fixture.dart';
import 'package:imboy/config/init.dart' show AppInitializer, navigatorKey;
import 'package:imboy/service/sqlite.dart' show SqliteService;

import 'macos_storage_isolation.dart';

part 'enterprise_scope_native_business_checks.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  WidgetController.hitTestWarningShouldBeFatal = true;

  testWidgets('真实登录与个人、企业空间切换', (tester) async {
    const api = String.fromEnvironment('API_BASE_URL_OVERRIDE');
    const account = String.fromEnvironment('TEST_SYNTHETIC_ACCOUNT');
    const password = String.fromEnvironment('TEST_SYNTHETIC_PASSWORD');
    const rootDepartment = String.fromEnvironment('TEST_ROOT_DEPARTMENT');
    const childDepartment = String.fromEnvironment('TEST_CHILD_DEPARTMENT');
    expect(Platform.isAndroid || Platform.isMacOS, isTrue);
    expect(app.appEnv, 'local');
    expect(Uri.parse(api).host, '127.0.0.1');
    expect(account, 'synthetic_enterprise_mobile');
    expect(password, isNotEmpty);
    expect(rootDepartment, matches(RegExp(r'^[1-9][0-9]+$')));
    expect(childDepartment, matches(RegExp(r'^[1-9][0-9]+$')));
    final package = await PackageInfo.fromPlatform();
    if (LocalOaFixture.requested) {
      expect(Platform.isAndroid, isTrue);
      expect(package.packageName, LocalOaFixture.package);
    } else {
      expect(
        package.packageName,
        Platform.isMacOS ? 'pub.imboy.app' : 'pub.imboy.app.gzcustomer',
      );
    }

    if (Platform.isMacOS) {
      final root = await tester.runAsync(isolateMacosStorage);
      expect(
        root,
        isNotNull,
        reason: 'Storage isolation must precede bootstrap',
      );
      addTearDown(() async {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.runAsync(() async {
          await AppInitializer.dispose();
          await SqliteService.to.close();
          await clearMacosStorage(root!);
        });
      });
    }

    final testErrorHandler = FlutterError.onError;
    await tester.runAsync(app.bootstrap);
    // Preserve the integration binding's failure reporting after app logging setup.
    FlutterError.onError = testErrorHandler;
    if (LocalOaFixture.requested) {
      expect(LocalOaFixture.enabled, isTrue);
    }
    await waitFor(
      tester,
      find.byWidgetPredicate(
        (widget) =>
            widget is WelcomePage ||
            widget.key == const Key('login_phone_input'),
      ),
    );
    if (find.byType(WelcomePage).evaluate().isNotEmpty) {
      // 真机 r1 实证：启动动画未落定时直 tap 会 miss（落在插图上）且与
      // route 过渡竞态触发 LiveTest 指针断言；先 settle 再 tap hit-testable。
      await tester.pump(const Duration(milliseconds: 900));
      final skip = find.text(t.welcome.skip).hitTestable();
      if (skip.evaluate().isNotEmpty) {
        await tester.tap(skip);
        await tester.pump(const Duration(milliseconds: 700));
      }
    }
    await waitFor(tester, find.byKey(const Key('login_phone_input')));
    expect(find.byType(InitErrorPage), findsNothing);
    if (const bool.fromEnvironment('TEST_NATIVE_GUANGZHOU_PROFILE')) {
      for (final feature in [
        FeatureKeys.project,
        FeatureKeys.channelDiscover,
        FeatureKeys.location,
        FeatureKeys.e2ee,
      ]) {
        expect(AppFeatureRegistry.isEnabled(feature), isFalse);
      }
      for (final feature in [FeatureKeys.channel, FeatureKeys.moment]) {
        expect(AppFeatureRegistry.isEnabled(feature), isTrue);
      }
      debugPrint('NATIVE_GUANGZHOU_PROFILE_PASS');
    }
    const loginContinuation = bool.fromEnvironment(
      'TEST_NATIVE_LOGIN_CONTINUATION',
    );
    const directTarget = '/organization/995101/directory?from=login#org';
    final router = GoRouter.of(navigatorKey.currentContext!);
    if (loginContinuation) {
      router.go(directTarget);
      await tester.pump();
      await waitFor(tester, find.byKey(const Key('login_phone_input')));
    }
    final accountField = find.descendant(
      of: find.byKey(const Key('login_phone_input')),
      matching: find.byType(EditableText),
    );
    await tester.enterText(accountField, account);
    await tester.enterText(
      find.byKey(const Key('login_password_input')),
      password,
    );
    await tester.pump();
    expect(
      tester
          .widget<CupertinoButton>(find.byKey(const Key('login_submit_button')))
          .onPressed,
      isNotNull,
    );
    final loginButton = find.byKey(const Key('login_submit_button'));
    await tester.ensureVisible(loginButton);
    await waitFor(tester, loginButton.hitTestable());
    await tester.tap(loginButton);
    if (loginContinuation) {
      await waitFor(
        tester,
        find.byKey(const Key('org_directory_search_input')),
      );
      expect(
        router.routeInformationProvider.value.uri.toString(),
        directTarget,
      );
      await waitFor(
        tester,
        find.byKey(Key('org-dir-dept-list-$rootDepartment')),
      );
      expect(tester.takeException(), isNull);
      debugPrint('NATIVE_LOGIN_ROUTE_CONTINUATION_PASS');
      router.go('/bottom_navigation');
      await tester.pump();
    }
    await waitFor(
      tester,
      find.byWidgetPredicate(
        (widget) =>
            widget is BottomNavigationPage ||
            widget is WorkspaceShellPage ||
            widget.key == const Key('enterprise-shell-rail') ||
            widget.key == const Key('enterprise-shell-bottom-nav'),
      ),
    );
    await dismissE2eeBackupSetup(tester);
    if (enterpriseNavigation().evaluate().isNotEmpty ||
        find.byType(WorkspaceShellPage).evaluate().isNotEmpty) {
      await selectPersonal(tester);
    }
    await waitForPersonalTab(tester, 'tab_conversations');
    await dismissE2eeBackupSetup(tester);
    for (final key in ['tab_contacts', 'tab_channel', 'tab_mine']) {
      await waitForPersonalTab(tester, key);
      final tab = personalTab(key);
      // 瞬时浮层（snackbar/横幅）可能短暂盖住底栏 tab：等 hitTestable 再点，
      // 与 openPersonalEnterprisePicker 的防浮层模式一致。E2EE 备份引导在主
      // 界面稳定后才异步弹出（首次 tab 等待即被其遮挡，r8 实证）——每次
      // 等待前后都清一次。
      await waitForTabDismissingSetup(tester, tab);
      await tester.tap(tab.hitTestable().first);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }
    expect(find.byKey(const Key('workspace-shell-switcher')), findsNothing);
    await openPersonalEnterprisePicker(tester);
    final enterprise = find.byKey(const Key('drawer-space-995101'));
    await waitFor(tester, enterprise);
    await tester.tap(enterprise);
    await waitFor(tester, enterpriseNavigation());
    await tester.pump(const Duration(milliseconds: 500));
    await selectEnterpriseTab(tester, t.organization.directory.title);
    await tester.pump(const Duration(milliseconds: 500));
    expect(enterpriseSelectedIndex(tester), 1);
    await waitFor(tester, find.byKey(const Key('org_directory_search_input')));
    expect(tester.takeException(), isNull);

    final rootRow = find.byKey(Key('org-dir-dept-list-$rootDepartment'));
    final childRow = find.byKey(Key('org-dir-dept-list-$childDepartment'));
    final member = find.byKey(const Key('org-dir-member-995012'));
    await waitFor(tester, rootRow);
    expect(childRow, findsNothing);
    expect(member, findsNothing);
    await tester.tap(rootRow);
    await waitFor(tester, childRow);
    await tester.tap(childRow);
    await waitFor(tester, member);
    expect(find.text('合成员工甲'), findsWidgets);
    await tester.tap(member);
    await waitFor(tester, find.byType(OrganizationMemberDetailPage));
    expect(
      find.byKey(const Key('org-member-detail-im-profile')),
      findsOneWidget,
    );
    await backDirectory(tester);
    await waitFor(tester, member);
    await backDirectory(tester);
    await waitFor(tester, childRow);
    await backDirectory(tester);
    await waitFor(tester, rootRow);

    if (const bool.fromEnvironment('TEST_NATIVE_ORG_GOVERNANCE')) {
      await checkNativeOrgGovernance(tester);
    }
    if (const bool.fromEnvironment('TEST_NATIVE_OA_SSO')) {
      await checkNativeOa(tester);
    }
    if (const bool.fromEnvironment('TEST_NATIVE_WORKSPACE_UNREAD')) {
      await checkNativeWorkspaceUnread(tester);
    }
    if (const bool.fromEnvironment('TEST_NATIVE_WORKSPACE_CONTENT')) {
      await checkNativeGroupMessage(tester);
      await checkNativeChannelDiscussion(tester);
    }
    if (const bool.fromEnvironment('TEST_NATIVE_GROUP_FILE')) {
      await checkNativeGroupFile(tester);
    }
    await selectPersonal(tester);
    expect(enterpriseNavigation(), findsNothing);
    expect(tester.takeException(), isNull);
    await joinEnterprise(tester);
    await leaveEnterprise(tester);
  }, timeout: const Timeout(Duration(minutes: 6)));
}

Finder enterpriseNavigation() => find.byWidgetPredicate(
  (widget) =>
      widget.key == const Key('enterprise-shell-rail') ||
      widget.key == const Key('enterprise-shell-bottom-nav'),
);

int enterpriseSelectedIndex(WidgetTester tester) {
  final nav = tester.widget(enterpriseNavigation());
  if (nav is NavigationRail) return nav.selectedIndex!;
  return (nav as GlassBottomNavigationBar).currentIndex;
}

Future<void> selectEnterpriseTab(WidgetTester tester, String label) async {
  final nav = enterpriseNavigation();
  await waitFor(tester, nav);
  final tab = find.descendant(of: nav, matching: find.text(label));
  await waitFor(tester, tab.hitTestable());
  await tester.tap(tab);
}

Future<void> selectPersonal(WidgetTester tester) async {
  // 手机企业壳只在消息 tab 的顶栏暴露全局空间入口；其他 tab 先切到消息。
  if (enterpriseNavigation().evaluate().isNotEmpty) {
    await selectEnterpriseTab(tester, t.chat.titleMessage);
    await tester.pump(const Duration(milliseconds: 300));
  }
  final switcher =
      find
          .byKey(const Key('enterprise-shell-menu-button'))
          .evaluate()
          .isNotEmpty
      ? find.byKey(const Key('enterprise-shell-menu-button'))
      : find.byKey(const Key('workspace-shell-switcher'));
  await waitFor(tester, switcher.hitTestable());
  await tester.tap(switcher.hitTestable());
  await tester.pump(const Duration(milliseconds: 300));
  final personal = find.byKey(const Key('drawer-space-personal'));
  await waitFor(tester, personal);
  await tester.tap(personal);
  await waitFor(tester, find.byType(BottomNavigationPage));
  await waitFor(tester, personalTab('tab_conversations'));
}

/// 等待个人空间目标 tab 就位：tab 循环中段 App 可能被路由切走（r5 实证
/// 检查 tab_channel 时 BottomNavigationPage 已不在树上，疑似残留的
/// 企业空间/深链导航在异步初始化完成后抢占路由）——若企业壳出现则切回
/// 个人空间重等；仍失败则 dump 页面栈取证后再断言。
Future<void> waitForPersonalTab(WidgetTester tester, String key) async {
  Finder tab = personalTab(key);
  final deadline = DateTime.now().add(const Duration(seconds: 30));
  while (tab.evaluate().isEmpty && DateTime.now().isBefore(deadline)) {
    if (find.byType(E2EEBackupSetupPage).evaluate().isNotEmpty) {
      await dismissE2eeBackupSetup(tester);
    }
    if (enterpriseNavigation().evaluate().isNotEmpty) {
      debugPrint('NATIVE_PERSONAL_TAB_HEAL $key enterprise-shell-detected');
      await selectPersonal(tester);
    }
    await tester.pump(const Duration(milliseconds: 200));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
    tab = personalTab(key);
  }
  if (tab.evaluate().isEmpty) {
    final pages = find.byWidgetPredicate(
      (widget) => widget.runtimeType.toString().endsWith('Page'),
    );
    debugPrint(
      'NATIVE_PERSONAL_TAB_STUCK $key '
      'bottomNav=${find.byType(BottomNavigationPage).evaluate().length} '
      'rail=${find.byType(NavigationRail).evaluate().length} '
      'pages=${pages.evaluate().map((e) => e.widget.runtimeType).join(',')}',
    );
  }
  debugPrint(
    'NATIVE_UI_CHECK $key count=${tab.evaluate().length} '
    'channel=${AppFeatureRegistry.isEnabled(FeatureKeys.channel)} '
    'e2ee=${AppFeatureRegistry.isEnabled(FeatureKeys.e2ee)}',
  );
  expect(tab, findsOneWidget);
}

/// 等待目标 tab 可命中的同时，持续清理异步弹出的 E2EE 备份引导（fresh
/// 安装每次启动触发、整页盖住主界面，r8 实证首个 tab 等待被其遮挡）。
Future<void> waitForTabDismissingSetup(WidgetTester tester, Finder tab) async {
  final deadline = DateTime.now().add(const Duration(seconds: 60));
  while (DateTime.now().isBefore(deadline)) {
    if (find.byType(E2EEBackupSetupPage).evaluate().isNotEmpty) {
      await dismissE2eeBackupSetup(tester);
    }
    if (tab.hitTestable().evaluate().isNotEmpty) {
      return;
    }
    await tester.pump(const Duration(milliseconds: 200));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
  }
}

/// E2EE 备份引导（fresh 安装每次启动触发）会整页盖住主界面——点「稍后再说」
/// 并在确认框里确认离开，让主旅程继续。
Future<void> dismissE2eeBackupSetup(WidgetTester tester) async {
  if (find.byType(E2EEBackupSetupPage).evaluate().isEmpty) {
    return;
  }
  final later = find.text(t.common.e2eeBackupSetupLater).hitTestable();
  await waitFor(tester, later);
  await tester.tap(later.first);
  final confirm = find.text(t.common.e2eeBackupSetupLaterConfirmLeave);
  await waitFor(tester, confirm.hitTestable());
  await tester.tap(confirm.first);
  await tester.pump(const Duration(milliseconds: 400));
  debugPrint('NATIVE_E2EE_BACKUP_SETUP_DISMISSED');
}

Future<void> waitFor(WidgetTester tester, Finder finder) async {
  final deadline = DateTime.now().add(const Duration(seconds: 40));
  while (finder.evaluate().isEmpty && DateTime.now().isBefore(deadline)) {
    await tester.pump(const Duration(milliseconds: 100));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
  }
  if (finder.evaluate().isEmpty) {
    final pages = find.byWidgetPredicate(
      (widget) => widget.runtimeType.toString().endsWith('Page'),
    );
    debugPrint(
      'NATIVE_UI_WAIT pages=${pages.evaluate().map((e) => e.widget.runtimeType).join(',')}',
    );
  }
  expect(finder, findsWidgets);
}

Future<void> backDirectory(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  final back = find.byType(BackButton);
  await waitFor(tester, back);
  await tester.tap(back.last);
  await tester.pump(const Duration(milliseconds: 500));
}

Finder personalTab(String key) {
  final mobile = find.byKey(Key(key));
  if (mobile.evaluate().isNotEmpty) return mobile;
  final label = switch (key) {
    'tab_conversations' => t.chat.titleMessage,
    'tab_contacts' => t.organization.directory.title,
    'tab_channel' => t.channel.title,
    'tab_mine' => t.common.me,
    _ => throw ArgumentError.value(key),
  };
  final rail = find.descendant(
    of: find.byType(BottomNavigationPage),
    matching: find.byType(NavigationRail),
  );
  if (rail.evaluate().isNotEmpty) {
    expect(
      (rail.evaluate().single.widget as NavigationRail).destinations,
      hasLength(4),
    );
  }
  return find.descendant(of: rail, matching: find.text(label));
}

Future<void> openPersonalEnterprisePicker(WidgetTester tester) async {
  // 个人壳的共享空间入口（GZAPP-04 G9 后 MinePage 不再承载切换企业）：
  // 点会话 tab 的个人头像按钮打开 WorkspaceDrawerMenu，再选企业或
  // 「创建 / 加入企业」。
  if (find.byKey(const Key('org-picker-join-entry')).evaluate().isNotEmpty ||
      find
          .byKey(const Key('org-picker-personal-entry'))
          .evaluate()
          .isNotEmpty) {
    return;
  }
  await tester.tap(personalTab('tab_conversations'));
  final avatar = find.byKey(const ValueKey('personal-shell-drawer-avatar'));
  await waitFor(tester, avatar.hitTestable());
  await tester.tap(avatar);
  await tester.pump(const Duration(milliseconds: 300));
}

Future<void> joinEnterprise(WidgetTester tester) async {
  const code = String.fromEnvironment('TEST_JOIN_CODE');
  expect(code, matches(RegExp(r'^[A-Z0-9]{8}$')));
  await openPersonalEnterprisePicker(tester);
  final joinEntry = find.text(t.workspace.createOrJoinEnterprise);
  await waitFor(tester, joinEntry.hitTestable());
  await tester.tap(joinEntry);
  final join = find.byKey(const Key('org-picker-join-entry'));
  await waitFor(tester, join);
  // 手机屏折叠区外的底部入口：先滚动进可视区再要求 hit-testable
  // （r3 实证 hitTestable 永假 → waitFor 超时）。
  debugPrint(
    'N3_JOIN_DEBUG inTree=${join.evaluate().length} '
    'hit=${join.hitTestable().evaluate().length}',
  );
  await tester.ensureVisible(join);
  debugPrint(
    'N3_JOIN_DEBUG afterEnsure inTree=${join.evaluate().length} '
    'hit=${join.hitTestable().evaluate().length} '
    'center=${join.evaluate().isNotEmpty ? tester.getCenter(join) : 'n/a'}',
  );
  await waitFor(tester, join.hitTestable());
  // 隔离 fixture 的 org-B 为 995102（intbe02-org-b）。
  expect(find.byKey(const Key('org-picker-tile-995102')), findsNothing);
  // 诊断轮：默认 warnIfMissed=true，若仍有遮挡，框架会打印覆盖者清单。
  await tester.tap(join, warnIfMissed: true);
  final input = find.byKey(const Key('org-join-code-field'));
  await waitFor(tester, input.hitTestable());
  await tester.enterText(input, code);
  final submit = find.byKey(const Key('org-join-submit'));
  await tester.tap(submit);
  await waitFor(tester, find.byKey(const Key('org-join-org-name')));
  expect(find.textContaining('intbe02-org-b'), findsWidgets);
  await waitFor(tester, submit.hitTestable());
  await tester.tap(submit);
  final nav = enterpriseNavigation();
  await waitFor(tester, nav);
  for (
    var i = 0;
    i < 50 && find.byType(OrganizationPickerPage).evaluate().isNotEmpty;
    i++
  ) {
    await tester.pump(const Duration(milliseconds: 200));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 200)),
    );
  }
  if (find.byType(OrganizationPickerPage).evaluate().isNotEmpty) {
    final texts = find
        .byType(Text)
        .evaluate()
        .map((e) => (e.widget as Text).data)
        .whereType<String>()
        .take(30)
        .toList();
    debugPrint('JOIN_PICKER_STILL_OPEN texts=$texts');
  }
  await waitFor(tester, nav.hitTestable());
}

Future<void> leaveEnterprise(WidgetTester tester) async {
  await selectEnterpriseTab(tester, t.common.me);
  // 入口 tile 对所有成员恒在，但标签按角色门控（canManage 才显示
  // 「企业管理」，普通成员显示企业 tab 文案）——按 key 定位，不断言文案。
  final manage = find.byKey(const Key('enterprise-mine-organization-entry'));
  // join 刚落地的导航过渡期入口暂不可命中（r8/r9 实证）：settle 重试窗口。
  for (var i = 0; i < 8 && manage.hitTestable().evaluate().isEmpty; i++) {
    await tester.pump(const Duration(milliseconds: 400));
  }
  await waitFor(tester, manage.hitTestable());
  await tester.tap(manage);
  await waitFor(tester, find.text('intbe02-org-b'));
  final detailScroll = find.descendant(
    of: find.byType(OrganizationDetailPage),
    matching: find.byType(Scrollable),
  );
  // 当前详情页把「退出企业」放在「企业信息」底部 Sheet 的 danger zone；
  // 主列表只到信息入口，先滚到信息入口并打开 Sheet。
  final info = find.byKey(const Key('organization-detail-info'));
  for (var i = 0; i < 30 && info.hitTestable().evaluate().isEmpty; i++) {
    final scrolls = detailScroll.hitTestable();
    if (scrolls.evaluate().isNotEmpty) {
      await tester.drag(scrolls.first, const Offset(0, -400));
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  await waitFor(tester, info.hitTestable());
  await tester.tap(info);
  await tester.pump(const Duration(milliseconds: 300));
  final leave = find.byKey(const Key('organization-detail-leave'));
  for (var i = 0; i < 30 && leave.hitTestable().evaluate().isEmpty; i++) {
    final scrolls = find.byType(Scrollable).hitTestable();
    if (scrolls.evaluate().isNotEmpty) {
      await tester.drag(scrolls.last, const Offset(0, -300));
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  await waitFor(tester, leave.hitTestable());
  await tester.tap(leave);
  final dialog = find.byType(AlertDialog);
  await waitFor(tester, dialog);
  await tester.tap(
    find.descendant(of: dialog, matching: find.byType(TextButton)).last,
  );
  await waitFor(tester, find.byType(OrganizationHomePage));
  await assertDeparture(tester);
  expect(tester.takeException(), isNull);
}

Future<void> assertDeparture(WidgetTester tester) async {
  await tester.runAsync(() async {
    final api = OrganizationApi();
    final mine = await api.allMine();
    expect(mine.map((org) => org.id), contains('995101'));
    // 离开 org-B（995102，intbe02-org-b）后：成员列表不再含它，detail 403。
    expect(mine.map((org) => org.id), isNot(contains('995102')));
    await expectLater(
      api.detail('995102'),
      throwsA(
        isA<OrganizationApiException>().having(
          (e) => e.code,
          'permission',
          403,
        ),
      ),
    );
  });
  expect(tester.takeException(), isNull);
}
