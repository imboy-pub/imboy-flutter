/// 壳级空间切换抽屉 focused widget 测试（2026-10 空间切换中心改版）。
///
/// 覆盖：
/// - 空间区渲染：个人空间行 + 企业列表（mine 真源），当前项 ✓ 语义唯一
///   （企业模式勾当前企业行、个人模式勾个人行，互斥）；
/// - 行内直接切换：个人→企业走两阶段原子链路（指针/壳/体验模式断言），
///   企业→个人仅切体验模式且保留企业指针；
/// - 底部功能簇跳转（名片/高级功能/创建加入/设置）与退出登录确认；
/// - mine 拉取失败时保留缓存播种（抽屉功能不中断）；
/// - golden 基线（t14_*.png）。
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/domain/organization_models.dart';
import 'package:imboy/modules/organization/infrastructure/current_organization_store.dart';
import 'package:imboy/modules/organization/infrastructure/organization_cache.dart';
import 'package:imboy/modules/organization/presentation/org_invite_qr_page.dart';
import 'package:imboy/page/chat_shell/experience_provider.dart';
import 'package:imboy/page/workspace_shell/workspace_drawer_menu.dart';
import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/theme/default/app_colors.dart';

import '../../../ux_matrix/ux_harness.dart';
import '../../../golden_baseline_guard.dart';
import '../../../uiux/support/golden_font_loader.dart';
import 'workspace_drawer_fixture.dart';

void main() {
  setupDrawerTests();

  for (final width in [320.0, 360.0]) {
    testWidgets('手机抽屉外侧留出触达区并可关闭 ($width)', (tester) async {
      await pumpDrawer(tester, combo: UxCombo(Size(width, 800), textScale: 2));
      final drawer = tester.getRect(find.byType(Drawer));
      expect(width - drawer.right, greaterThanOrEqualTo(44));
      await tester.tapAt(Offset((drawer.right + width) / 2, 200));
      await tester.pumpAndSettle();
      expect(find.byType(Drawer), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (label, combo) in [
    ('360_1_light', UxCombo(const Size(360, 800))),
    (
      '360_2_dark',
      UxCombo(const Size(360, 800), textScale: 2, brightness: Brightness.dark),
    ),
    (
      '1280_1_dark',
      UxCombo(const Size(1280, 900), brightness: Brightness.dark),
    ),
    ('1280_2_light', UxCombo(const Size(1280, 900), textScale: 2)),
  ]) {
    for (final scenario in ['organization', 'neutral', 'long']) {
      testWidgets(
        'golden: T14 $scenario $label',
        skip: !goldenBaselinesReady([
          'test/unit_test/page/workspace_shell/goldens/t14_${scenario}_$label.png',
        ]),
        (tester) async {
          final font = await prepareGoldenFonts(tester);
          final (container, _, experience) = await pumpDrawer(
            tester,
            scenario: scenario,
            combo: combo,
            golden: true,
          );
          expect(find.byType(Drawer), findsOneWidget);
          expectGoldenTextGlyphs(
            tester,
            font,
            sample: find.text(t.workspace.myCard),
          );
          if (scenario == 'long') {
            expect(find.text('合成企业名称' * 12).hitTestable(), findsOneWidget);
          }
          expect(find.text(t.workspace.myCard), findsOneWidget);
          expect(find.text(t.workspace.createOrJoinEnterprise), findsOneWidget);
          expect(find.text(t.main.setting), findsOneWidget);
          // 空间切换收敛：独立「切换到个人」行已删除（个人行取代）。
          expect(find.text(t.workspace.switchToPersonal), findsNothing);
          expect(find.text(t.account.logOut), findsOneWidget);
          expect(experience.selections, isEmpty);
          expect(
            container.read(productExperienceProvider),
            ProductExperience.workspace,
          );
          if (scenario == 'neutral') {
            expect(find.text(t.workspace.advancedFeatures), findsNothing);
          } else {
            expect(find.text(t.workspace.advancedFeatures), findsOneWidget);
          }
          expect(tester.takeException(), isNull);
          await expectLater(
            find.byType(Drawer),
            matchesGoldenFile('goldens/t14_${scenario}_$label.png'),
          );
        },
      );
    }
  }

  testWidgets('长企业名称从 mine 真源进入可见企业行', (tester) async {
    await pumpDrawer(tester, scenario: 'long');
    final longName = find.descendant(
      of: find.byKey(const ValueKey('drawer-space-$drawerOrgA')),
      matching: find.text('合成企业名称' * 12),
    );
    expect(longName, findsOneWidget);
    expect(longName.hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('空间区渲染：个人行 + 企业列表，当前勾选语义唯一（企业模式）', (tester) async {
    await pumpDrawer(tester);
    final personal = find.byKey(const ValueKey('drawer-space-personal'));
    final orgA = find.byKey(const ValueKey('drawer-space-$drawerOrgA'));
    final orgB = find.byKey(const ValueKey('drawer-space-$drawerOrgB'));
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    expect(personal, findsOneWidget);
    expect(orgA, findsOneWidget);
    expect(orgB, findsOneWidget);
    // 企业模式：当前企业行唯一 ✓。
    expect(
      find.descendant(
        of: orgA,
        matching: find.byIcon(CupertinoIcons.check_mark),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: orgB,
        matching: find.byIcon(CupertinoIcons.check_mark),
      ),
      findsNothing,
    );
    expect(
      find.descendant(
        of: personal,
        matching: find.byIcon(CupertinoIcons.check_mark),
      ),
      findsNothing,
    );
  });

  testWidgets('个人模式：个人行 ✓，企业行不亮勾', (tester) async {
    await pumpDrawer(tester, initialExperience: ProductExperience.personal);
    await tester.pumpAndSettle();
    final personal = find.byKey(const ValueKey('drawer-space-personal'));
    expect(
      find.descendant(
        of: personal,
        matching: find.byIcon(CupertinoIcons.check_mark),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('drawer-space-$drawerOrgA')),
        matching: find.byIcon(CupertinoIcons.check_mark),
      ),
      findsNothing,
    );
  });

  testWidgets('企业→个人：行内直接切体验模式，企业指针保留', (tester) async {
    final (container, _, experience) = await pumpDrawer(tester);
    final personal = find.byKey(const ValueKey('drawer-space-personal'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(personal);
    await tester.tap(personal);
    await tester.pumpAndSettle();
    expect(experience.selections, [ProductExperience.personal]);
    expect(
      container.read(productExperienceProvider),
      ProductExperience.personal,
    );
    expect(StorageService.to.getString(Keys.currentUid), drawerAccount);
    expect(
      CurrentOrganizationStore.forAccount(drawerAccount).value?.id,
      drawerOrgA,
    );
    expect(tester.takeException(), isNull);
  });

  for (final (compact, combo) in [
    for (final width in [320.0, 360.0, 390.0])
      for (final scale in [1.0, 1.5, 2.0])
        for (final brightness in Brightness.values)
          (
            false,
            UxCombo(Size(width, 800), textScale: scale, brightness: brightness),
          ),
    (true, const UxCombo(Size(360, 800))),
  ]) {
    testWidgets(
      '个人→企业：两阶段切换移动指针、壳重载并切体验模式 '
      '(compact=$compact, ${combo.viewport.width}×${combo.textScale}×${combo.brightness.name})',
      (tester) async {
        final adapter = DrawerDetailAdapter();
        var closed = 0;
        final (container, _, experience) = await pumpDrawer(
          tester,
          initialExperience: ProductExperience.personal,
          combo: combo,
          workspaces: const [
            WorkspaceModel(
              id: '9002',
              name: 'WS乙',
              ownerId: '1',
              organizationId: drawerOrgB,
            ),
          ],
          httpAdapter: adapter,
          compact: compact,
          onClose: () => closed++,
        );
        final orgB = find.byKey(const ValueKey('drawer-space-$drawerOrgB'));
        await tester.pumpAndSettle();
        await tester.ensureVisible(orgB);
        expect(orgB.hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(orgB);
        await tester.pumpAndSettle();
        expect(adapter.detailCalls, greaterThanOrEqualTo(1));
        expect(experience.selections, [ProductExperience.workspace]);
        expect(
          CurrentOrganizationStore.forAccount(drawerAccount).value?.id,
          drawerOrgB,
        );
        expect(
          container.read(workspaceShellProvider).currentWorkspaceId,
          '9002',
        );
        expect(
          container.read(productExperienceProvider),
          ProductExperience.workspace,
        );
        if (compact) {
          expect(closed, 1);
          expect(find.byType(WorkspaceDrawerMenu), findsNothing);
        }
        expect(tester.takeException(), isNull);
      },
    );
  }

  for (final (label, path) in [
    ('合成用户', '/personal_info/profile'),
    ('合', '/personal_info/profile'),
    (t.workspace.myCard, '/qrcode/user'),
    (t.workspace.advancedFeatures, '/organization/$drawerOrgA/tools'),
    (t.workspace.createOrJoinEnterprise, '/organization/picker'),
    (t.main.setting, '/mine/setting'),
  ]) {
    testWidgets('drawer action $path via $label', (tester) async {
      final (_, router, experience) = await pumpDrawer(tester);
      await tester.pumpAndSettle();
      final target = find.text(label).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await tester.pumpAndSettle();
      expect(
        router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
        path,
      );
      expect(find.text(path), findsOneWidget);
      expect(experience.selections, isEmpty);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('mine 拉取失败：保留缓存播种，抽屉功能不中断', (tester) async {
    OrganizationCache.forAccount(drawerAccount)
        .saveOrgs(const [Organization(id: drawerOrgA, name: '缓存企业')]);
    await pumpDrawer(tester, httpAdapter: DrawerFailAdapter());
    await tester.pumpAndSettle();
    expect(find.text('缓存企业'), findsOneWidget);
    expect(find.text(t.workspace.createOrJoinEnterprise), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('企业二维码入口（出码为治理动作）', () {
    testWidgets('owner：我的名片旁显示企业二维码行并直达出码页', (tester) async {
      await pumpDrawer(
        tester,
        httpAdapter: RouteStubAdapter([
          (
            'organizations/mine',
            [
              (200, drawerMineOf([drawerOrgA, drawerOrgB], role: 'owner')),
            ],
          ),
        ]),
      );
      await tester.pumpAndSettle();
      final row = find.byKey(const ValueKey('drawer-org-qrcode'));
      expect(row, findsOneWidget);
      expect(find.text(t.organization.inviteQr.orgQrcode), findsOneWidget);
      // 与「我的名片」并列在同一功能簇（名片行在上）。
      expect(
        tester.getTopLeft(find.text(t.workspace.myCard)).dy,
        lessThan(tester.getTopLeft(row).dy),
      );
      await tester.ensureVisible(row);
      await tester.tap(row);
      // 抽屉收起 + 根导航器 Cupertino 转场；出码页首帧有加载指示器，用有界
      // pump 推进而非 pumpAndSettle。
      for (
        var i = 0;
        i < 10 && find.byType(OrgInviteQrPage).evaluate().isEmpty;
        i++
      ) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(tester.takeException(), isNull);
      expect(find.byType(OrgInviteQrPage), findsOneWidget);
    });

    testWidgets('member：不显示企业二维码行', (tester) async {
      await pumpDrawer(tester);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('drawer-org-qrcode')), findsNothing);
      expect(find.text(t.workspace.myCard), findsOneWidget);
    });

    testWidgets('个人上下文（无企业 id）：不显示企业二维码行', (tester) async {
      await pumpDrawer(
        tester,
        scenario: 'neutral',
        initialExperience: ProductExperience.personal,
      );
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('drawer-org-qrcode')), findsNothing);
    });
  });

  testWidgets('logout keeps confirmation and cancellation', (tester) async {
    final (_, router, experience) = await pumpDrawer(
      tester,
      scenario: 'long',
      combo: const UxCombo(Size(360, 800), textScale: 2),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(t.account.logOut));
    await tester.tap(find.text(t.account.logOut));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
    expect(find.text(t.account.areYouSureLogOut), findsOneWidget);
    final confirm = tester.widget<CupertinoDialogAction>(
      find.widgetWithText(CupertinoDialogAction, t.common.buttonConfirm),
    );
    expect(confirm.isDestructiveAction, isTrue);
    expect(confirm.onPressed, isNotNull);
    await tester.tap(find.text(t.common.buttonCancel));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsNothing);
    expect(router.routeInformationProvider.value.uri.path, '/');
    expect(StorageService.to.getString(Keys.currentUid), drawerAccount);
    expect(
      CurrentOrganizationStore.forAccount(drawerAccount).value?.id,
      drawerOrgA,
    );
    expect(experience.selections, isEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('logout remains destructive in drawer', (tester) async {
    await pumpDrawer(tester);
    await tester.pumpAndSettle();
    final label = tester.widget<Text>(find.text(t.account.logOut));
    expect(label.style?.color, AppColors.getDestructiveText(Brightness.light));
  });

  testWidgets('long names and large text retain settings navigation', (
    tester,
  ) async {
    final (_, router, _) = await pumpDrawer(
      tester,
      scenario: 'long',
      combo: const UxCombo(Size(360, 800), textScale: 2),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(t.main.setting));
    await tester.tap(find.text(t.main.setting));
    await tester.pumpAndSettle();
    expect(
      router.routerDelegate.currentConfiguration.matches.last.matchedLocation,
      '/mine/setting',
    );
    expect(find.text('/mine/setting'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
