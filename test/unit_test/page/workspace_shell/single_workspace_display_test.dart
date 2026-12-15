/// T28 (G4) — 单工作区展示测试。
///
/// 覆盖验收口径：
/// 1. `single_active_workspace` 解析：仅 `true` 确认；false/缺失/null/非布尔
///    一律「未确认」。
/// 2. 确认态：顶栏只显示企业名；Overview 切换卡、账户 Sheet 工作区列表与
///    创建入口、组织工具页「更多在工作区壳」行隐藏；工作区上下文（真实
///    默认工作区 ID）不丢。
/// 3. 未确认态（flag=false / 缺失 / 请求失败 / 加载中）：全部入口与两级
///    顶栏保留。
/// 4. 迟到请求：组织或账号在响应前变化时旧响应按世代丢弃，不落到错误
///    组织/账号；冷启动（无账号/无组织）不发请求。
/// 5. 深链：确认态下 /workspace、/workspace/create 落到 /bottom_navigation
///    （回到工作台）；未确认时页面保留；页面停留期间确认到达同样落点。
///
/// Widget 测试一律 ProviderScope 包裹；企业壳与工具页经合成传输
/// （registerEnterpriseShellFixture）隔离网络。
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/domain/organization_models.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/modules/organization/presentation/organization_direct_conversation_provider.dart';
import 'package:imboy/page/mine/setting/setting_page.dart';
import 'package:imboy/modules/organization/infrastructure/organization_api.dart';
import 'package:imboy/modules/organization/presentation/organization_entry_provider.dart'
    show organizationApiProvider;
import 'package:imboy/modules/organization/presentation/organization_tools_page.dart';
import 'package:imboy/modules/enterprise_oa/public.dart';
import 'package:imboy/page/workspace/workspace_access_provider.dart';
import 'package:imboy/page/workspace/widget/workspace_access_guard.dart';
import 'package:imboy/page/workspace/workspace_create_page.dart';
import 'package:imboy/page/workspace/workspace_data_providers.dart';
import 'package:imboy/page/workspace/workspace_group_agenda_views.dart';
import 'package:imboy/page/workspace/workspace_overview_page.dart';
import 'package:imboy/page/workspace/workspace_picker_page.dart';
import 'package:imboy/page/workspace_shell/enterprise_shell_page.dart';
import 'package:imboy/page/workspace_shell/single_workspace_display.dart';
import 'package:imboy/page/workspace_shell/workspace_account_menu.dart';
import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/store/model/user_model.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';

import 'enterprise_shell_test_fixtures.dart'
    show
        EnterpriseOaApi,
        EnterpriseShellFake,
        EnterpriseWorkspaceApi,
        registerEnterpriseShellFixture;

// ==================== 合成夹具 ====================

/// 可控账号：select 模拟账号切换（默认 null = chat 形态/未登录）。
class _AccountNotifier extends Notifier<UserModel?> {
  @override
  UserModel? build() => null;
  void select(String uid) =>
      state = UserModel(uid: uid, account: 'account-$uid', nickname: '员工$uid');
}

final _accountProvider = NotifierProvider<_AccountNotifier, UserModel?>(
  _AccountNotifier.new,
);

/// 组织 10 / 工作区 100 的壳夹具（organization() 模拟组织切换）。
class _ShellFake extends WorkspaceShellNotifier {
  @override
  Future<void> initialize() async {}
  @override
  WorkspaceShellState build() => _state('10', '100');
  static WorkspaceShellState _state(String orgId, String wsId) =>
      WorkspaceShellState(
        organizationId: orgId,
        currentWorkspaceId: wsId,
        workspaces: [
          WorkspaceModel(
            id: wsId,
            name: '工作区$wsId',
            ownerId: '1',
            organizationId: orgId,
          ),
        ],
      );
  void organization(String orgId) => state = _state(
    orgId,
    '$orgId'
    '00',
  );
}

/// 默认指针 API 夹具：handler 立即返回，或 queue 排队（测迟到/加载中）。
class _OrgApi extends OrganizationApi {
  final calls = <EntityId>[];
  final queue = <Completer<DefaultWorkspaceRef>>[];
  DefaultWorkspaceRef Function(EntityId orgId)? handler;
  Object Function(EntityId orgId)? failure;

  @override
  Future<DefaultWorkspaceRef> defaultWorkspace(EntityId orgId) {
    calls.add(orgId);
    final fail = failure;
    if (fail != null) return Future.error(fail(orgId));
    final make = handler;
    if (make != null) return Future<DefaultWorkspaceRef>.value(make(orgId));
    final c = Completer<DefaultWorkspaceRef>();
    queue.add(c);
    return c.future;
  }

  @override
  Future<Organization> detail(EntityId orgId) async =>
      Organization(id: orgId, name: '合成企业资料', memberRole: 'member');
}

DefaultWorkspaceRef _pointer(
  EntityId orgId, {
  bool? single,
  String workspaceId = '100',
}) => DefaultWorkspaceRef(
  organizationId: orgId,
  defaultWorkspaceId: workspaceId,
  singleActiveWorkspace: single,
);

/// 基线容器（纯 provider/Sheet/深链用例共用）。
/// 注意：overrides 字面量保持无类型注解（riverpod 3.3.1 未导出 Override
/// 类型，见 project_page_test.dart 同款注释），元素类型经构造参数推断。
ProviderContainer _testContainer(_OrgApi orgApi) => ProviderContainer(
  overrides: [
    currentUserProvider.overrideWith((ref) => ref.watch(_accountProvider)),
    workspaceShellProvider.overrideWith(_ShellFake.new),
    organizationApiProvider.overrideWithValue(orgApi),
    // 账户 Sheet 角色徽标数据源（uid 非空时被 watch）。
    workspaceMembersProvider('100').overrideWith(
      (ref) async => const WorkspacePageResult<WorkspaceMemberModel>(),
    ),
  ],
);

// ==================== 测试 ====================

Future<ProviderContainer> _pumpShell(
  WidgetTester tester,
  _OrgApi orgApi,
) async {
  tester.view.physicalSize = const Size(430, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final container = ProviderContainer(
    overrides: [
      workspaceShellProvider.overrideWith(EnterpriseShellFake.new),
      organizationApiProvider.overrideWithValue(orgApi),
      workspaceMembersProvider('100').overrideWith(
        (ref) async => const WorkspacePageResult<WorkspaceMemberModel>(),
      ),
      currentUserProvider.overrideWithValue(
        UserModel(uid: '1', account: 'synthetic-account', nickname: '合成员工'),
      ),
      workspaceApiProvider.overrideWithValue(EnterpriseWorkspaceApi()),
      oaWorkbenchApiProvider.overrideWithValue(EnterpriseOaApi()),
      // 日程聚合走独立 HTTP（合成 200 空 payload 解析失败会留下 riverpod
      // retry 退避 Timer）→ 直接以空集覆盖，聚焦 T28 断言。
      workspaceGroupSchedulesProvider('100')
          .overrideWith((ref) async => const <Map<String, dynamic>>[]),
      workspaceGroupSchedulesProvider('200')
          .overrideWith((ref) async => const <Map<String, dynamic>>[]),
      // 组织单聊列表（T23）在壳内按 (uid, 组织) 拉取；本文件聚焦 T28 顶栏
      // 与入口可见性，直接给空集避免遗留异步请求 Timer。
      organizationDirectConversationsProvider((
        uid: '1',
        organizationId: '10',
      )).overrideWith((ref) async => const <OrganizationDirectConversation>[]),
      organizationDirectConversationsProvider((
        uid: '1',
        organizationId: '20',
      )).overrideWith((ref) async => const <OrganizationDirectConversation>[]),
      workspaceAccessContextReaderProvider.overrideWith((ref) {
        final uid = ref.watch(currentUserProvider)?.uid ?? '';
        return () => (
          origin: 'https://workspace.invalid',
          uid: uid,
          session: 1,
          featureScope: 'workspace:$uid',
          featureEpoch: 1,
          featureRevision: 1,
          channelEnabled: true,
        );
      }),
      workspaceAccessNetworkProvider.overrideWith((ref) => Stream.value(true)),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    TranslationProvider(
      child: UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          home: EnterpriseShellPage(
            key: ValueKey('1-10-100'),
            accountKey: '1',
            organizationId: '10',
          ),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 100));
  return container;
}

void main() {
  registerEnterpriseShellFixture();

  group('模型解析 single_active_workspace', () {
    test('true → 确认', () {
      final ref = DefaultWorkspaceRef.fromJson({
        'organization_id': 10,
        'default_workspace_id': 100,
        'single_active_workspace': true,
      });
      expect(ref.singleActiveWorkspace, isTrue);
    });

    test('false → 明确未确认（非 null）', () {
      final ref = DefaultWorkspaceRef.fromJson({
        'organization_id': 10,
        'default_workspace_id': 100,
        'single_active_workspace': false,
      });
      expect(ref.singleActiveWorkspace, isFalse);
    });

    test('缺失 / null / 非布尔 → null（未确认）', () {
      expect(
        DefaultWorkspaceRef.fromJson({
          'organization_id': 10,
          'default_workspace_id': 100,
        }).singleActiveWorkspace,
        isNull,
      );
      expect(
        DefaultWorkspaceRef.fromJson({
          'organization_id': 10,
          'default_workspace_id': 100,
          'single_active_workspace': null,
        }).singleActiveWorkspace,
        isNull,
      );
      expect(
        DefaultWorkspaceRef.fromJson({
          'organization_id': 10,
          'default_workspace_id': 100,
          'single_active_workspace': 'true',
        }).singleActiveWorkspace,
        isNull,
      );
      expect(
        DefaultWorkspaceRef.fromJson({
          'organization_id': 10,
          'default_workspace_id': 100,
          'single_active_workspace': 1,
        }).singleActiveWorkspace,
        isNull,
      );
    });
  });

  group('provider 状态机（账号+组织世代）', () {
    test('flag=true → 确认且按组织作用域', () async {
      final api = _OrgApi()..handler = (orgId) => _pointer(orgId, single: true);
      final container = _testContainer(api);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');

      final state = container.read(singleWorkspaceDisplayProvider);
      expect(state.organizationId, '10');
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      final confirmed = container.read(singleWorkspaceDisplayProvider);
      expect(confirmed.isActive, isTrue);
      expect(confirmed.confirmedFor('10'), isTrue);
      // 其他组织不受影响（不误隐藏）。
      expect(confirmed.confirmedFor('99'), isFalse);
    });

    test('flag=false / 缺失 → 不确认', () async {
      for (final single in [false, null]) {
        final api = _OrgApi()
          ..handler = (orgId) => _pointer(orgId, single: single);
        final container = _testContainer(api);
        addTearDown(container.dispose);
        container.read(_accountProvider.notifier).select('1');
        container.read(singleWorkspaceDisplayProvider);
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);
        expect(
          container.read(singleWorkspaceDisplayProvider).isActive,
          isFalse,
        );
      }
    });

    test('请求失败 → 不确认（保守退路）', () async {
      final api = _OrgApi()..failure = (_) => const WorkspaceApiFailureStub();
      final container = _testContainer(api);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      container.read(singleWorkspaceDisplayProvider);
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);
      expect(container.read(singleWorkspaceDisplayProvider).isActive, isFalse);
      expect(api.calls, ['10']);
    });

    test('chat 形态 / 未登录（无账号或无组织）→ 不发请求', () {
      final api = _OrgApi()..handler = (orgId) => _pointer(orgId, single: true);
      final container = _testContainer(api);
      addTearDown(container.dispose);
      // 账号 null（chat 形态）。
      container.read(singleWorkspaceDisplayProvider);
      expect(api.calls, isEmpty);
      expect(container.read(singleWorkspaceDisplayProvider).isActive, isFalse);
    });

    test('迟到响应：组织切换后旧组织响应丢弃', () async {
      final api = _OrgApi();
      final container = _testContainer(api);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      container.read(singleWorkspaceDisplayProvider);
      // 旧组织（10）响应尚未返回时切到组织 20。
      (container.read(workspaceShellProvider.notifier) as _ShellFake)
          .organization('20');
      var state = container.read(singleWorkspaceDisplayProvider);
      expect(state.organizationId, '20');
      expect(state.confirmed, isFalse);

      // 旧响应迟到且为 true：按世代丢弃。
      api.queue.removeAt(0).complete(_pointer('10', single: true));
      await Future<void>.delayed(Duration.zero);
      state = container.read(singleWorkspaceDisplayProvider);
      expect(state.confirmed, isFalse);

      // 新组织响应 true：确认落到组织 20。
      api.queue
          .removeAt(0)
          .complete(_pointer('20', single: true, workspaceId: '2000'));
      await Future<void>.delayed(Duration.zero);
      state = container.read(singleWorkspaceDisplayProvider);
      expect(state.confirmedFor('20'), isTrue);
      expect(state.confirmedFor('10'), isFalse);
    });

    test('迟到响应：账号切换后旧账号响应丢弃', () async {
      final api = _OrgApi();
      final container = _testContainer(api);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      container.read(singleWorkspaceDisplayProvider);
      container.read(_accountProvider.notifier).select('2');

      api.queue.removeAt(0).complete(_pointer('10', single: true));
      await Future<void>.delayed(Duration.zero);
      var state = container.read(singleWorkspaceDisplayProvider);
      expect(state.accountId, '2');
      expect(state.confirmed, isFalse);

      api.queue.removeAt(0).complete(_pointer('10', single: true));
      await Future<void>.delayed(Duration.zero);
      state = container.read(singleWorkspaceDisplayProvider);
      expect(state.confirmed, isTrue);
      expect(state.accountId, '2');
    });

    test('冷启动：账号后到 → 组织齐备后才发请求', () async {
      final api = _OrgApi();
      final container = _testContainer(api);
      addTearDown(container.dispose);
      container.read(singleWorkspaceDisplayProvider);
      expect(api.calls, isEmpty);
      container.read(_accountProvider.notifier).select('1');
      container.read(singleWorkspaceDisplayProvider);
      await Future<void>.delayed(Duration.zero);
      expect(api.calls, ['10']);
    });
  });

  group('企业壳顶栏（确认→企业名；未确认→两级）', () {
    testWidgets('确认态：顶栏只显示企业名，工作区上下文消失，真实工作区 ID 保留', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      final container = await _pumpShell(tester, orgApi);
      // 确认到达后重排。
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('合成企业资料'), findsOneWidget);
      expect(find.text('合成企业资料 · 工作区：合成企业'), findsNothing);
      // 工作区上下文保留真实默认工作区 ID（不伪造、不丢失）。
      expect(container.read(currentWorkspaceProvider)?.id, '100');
      expect(tester.takeException(), isNull);
    });

    testWidgets('未确认（flag=false）：两级上下文保留（回归）', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: false);
      await _pumpShell(tester, orgApi);
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('合成企业资料 · 工作区：合成企业'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('组织切换：确认态失效恢复两级，不落错误组织', (tester) async {
      final orgApi = _OrgApi();
      final container = await _pumpShell(tester, orgApi);
      _apiQueueCompleteSingle(orgApi, '10');
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('合成企业资料'), findsOneWidget);

      // 切到组织 20（响应未返回）：立即恢复两级上下文。
      (container.read(workspaceShellProvider.notifier) as EnterpriseShellFake)
          .organization('20');
      await tester.pump(const Duration(milliseconds: 50));
      // 组织 20 未确认 → 两级（新组织 detail 名 + 其工作区段）。
      expect(find.text('合成企业资料 · 工作区：合成企业 20'), findsOneWidget);
      expect(container.read(currentWorkspaceProvider)?.id, '200');
      expect(tester.takeException(), isNull);
    });

    testWidgets('确认态：壳级空间入口（全局切换空间）保留', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      await _pumpShell(tester, orgApi);
      await tester.pump(const Duration(milliseconds: 50));

      // 窄屏顶栏的空间入口（打开个人↔企业切换菜单）不是工作区级入口，
      // 单工作区模式不得隐藏（退路保留）。
      expect(
        find.byKey(const ValueKey('enterprise-shell-menu-button')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('入口隐藏（确认才隐藏，未确认全保留）', () {
    testWidgets('Overview 切换卡：确认隐藏 / 未确认保留', (tester) async {
      Future<void> pump(bool single) async {
        final orgApi = _OrgApi()
          ..handler = (orgId) => _pointer(orgId, single: single);
        final container = ProviderContainer(
          overrides: [
            workspaceShellProvider.overrideWith(_ShellFake.new),
            organizationApiProvider.overrideWithValue(orgApi),
            currentUserProvider.overrideWithValue(
              UserModel(uid: '1', account: 'a', nickname: 'n'),
            ),
            workspaceOverviewProvider('100')
                .overrideWith((ref) async => const WorkspaceOverview()),
          ],
        );
        addTearDown(container.dispose);
        await tester.pumpWidget(
          TranslationProvider(
            child: UncontrolledProviderScope(
              container: container,
              child: const MaterialApp(
                home: Scaffold(body: WorkspaceOverviewPage()),
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
        await tester.pump(const Duration(milliseconds: 50));
        expect(
          find.byKey(const ValueKey('workspace-overview-switcher')),
          single ? findsNothing : findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      }

      await pump(true);
      await pump(false);
    });

    testWidgets('账户 Sheet（未确认）：工作区列表与创建入口保留', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: false);
      final container = _testContainer(orgApi);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      _seedSheetWorkspaces(container);
      await tester.pumpWidget(
        TranslationProvider(
          child: UncontrolledProviderScope(
            container: container,
            child: const MaterialApp(
              home: Scaffold(body: Center(child: WorkspaceAccountButton())),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(
        find.byKey(const ValueKey('workspace-shell-account-entry')),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('workspace-account-sheet-ws-101')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('workspace-account-sheet-create-entry')),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('账户 Sheet（确认）：列表与创建入口隐藏，全局切换空间入口保留', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      final container = _testContainer(orgApi);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      _seedSheetWorkspaces(container);
      await tester.pumpWidget(
        TranslationProvider(
          child: UncontrolledProviderScope(
            container: container,
            child: const MaterialApp(
              home: Scaffold(body: Center(child: WorkspaceAccountButton())),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 50));
      await tester.tap(
        find.byKey(const ValueKey('workspace-shell-account-entry')),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('workspace-account-sheet-ws-101')),
        findsNothing,
      );
      expect(
        find.byKey(const ValueKey('workspace-account-sheet-create-entry')),
        findsNothing,
      );
      // 全局「切换空间」（个人 ↔ 企业）入口是 chat/个人形态的退路，
      // 单工作区确认时必须保留（C0 补强 2）。
      expect(find.text(t.workspace.switchToPersonal), findsOneWidget);
      expect(find.text(t.organization.picker.joinEnterprise), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('组织工具页：按页面 orgId 隐藏，壳组织不误伤其他组织页', (tester) async {
      // 壳确认组织 10；页面 orgId=10 → 行隐藏；页面 orgId=99 → 行保留。
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      final container = _testContainer(orgApi);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      container.read(singleWorkspaceDisplayProvider);

      Future<void> pumpTools(String orgId) async {
        await tester.pumpWidget(
          TranslationProvider(
            child: UncontrolledProviderScope(
              container: container,
              child: MaterialApp(home: OrganizationToolsPage(orgId: orgId)),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 100));
      }

      await pumpTools('10');
      expect(
        find.text(t.organization.tools.moreInWorkspaceShell),
        findsNothing,
      );

      await pumpTools('99');
      expect(
        find.text(t.organization.tools.moreInWorkspaceShell),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('深链落点（确认→回到工作台；未确认→保留页面）', () {
    GoRouter buildRouter({String initialLocation = '/workspace'}) => GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: '/workspace',
          builder: (_, _) => const WorkspacePickerPage(),
        ),
        GoRoute(
          path: '/workspace/create',
          builder: (_, _) => const WorkspaceCreatePage(),
        ),
        GoRoute(
          path: '/bottom_navigation',
          builder: (_, _) => const _ProbePage(
            key: ValueKey('probe-shell'),
            label: 'probe-shell',
          ),
        ),
      ],
    );

    Future<ProviderContainer> pumpRouter(
      WidgetTester tester,
      _OrgApi orgApi, {
      String initialLocation = '/workspace',
    }) async {
      tester.view.physicalSize = const Size(430, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final container = _testContainer(orgApi);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      final router = buildRouter(initialLocation: initialLocation);
      addTearDown(router.dispose);
      await tester.pumpWidget(
        TranslationProvider(
          child: UncontrolledProviderScope(
            container: container,
            child: MaterialApp.router(routerConfig: router),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      return container;
    }

    testWidgets('/workspace 确认态：重定向到工作台', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      await pumpRouter(tester, orgApi);
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('probe-shell')), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('/workspace 未确认（flag=false）：页面保留', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: false);
      await pumpRouter(tester, orgApi);
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byKey(const ValueKey('workspace-picker-tile-100')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('probe-shell')), findsNothing);
    });

    testWidgets('/workspace 加载中：页面保留（未确认不隐藏）', (tester) async {
      final orgApi = _OrgApi(); // pending，不完成
      await pumpRouter(tester, orgApi);
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byKey(const ValueKey('workspace-picker-tile-100')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('probe-shell')), findsNothing);
    });

    testWidgets('/workspace 停留中确认到达：重定向到工作台', (tester) async {
      final orgApi = _OrgApi(); // 先 pending
      await pumpRouter(tester, orgApi);
      expect(
        find.byKey(const ValueKey('workspace-picker-tile-100')),
        findsOneWidget,
      );

      orgApi.queue.removeAt(0).complete(_pointer('10', single: true));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('probe-shell')), findsOneWidget);
    });

    testWidgets('/workspace/create 确认态：重定向到工作台', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      await pumpRouter(tester, orgApi, initialLocation: '/workspace/create');
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey('probe-shell')), findsOneWidget);
    });

    testWidgets('/workspace/create 未确认：页面保留', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: false);
      await pumpRouter(tester, orgApi, initialLocation: '/workspace/create');
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.byKey(const ValueKey('workspace-create-submit')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey('probe-shell')), findsNothing);
    });
  });

  group('失效重验（确认态会过期：新增第二工作区后必须恢复退路）', () {
    test('revalidate：同一 (uid,orgId) true→false → 确认撤销', () async {
      final api = _OrgApi();
      final container = _testContainer(api);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      container.read(singleWorkspaceDisplayProvider);
      api.queue.removeAt(0).complete(_pointer('10', single: true));
      await Future<void>.delayed(Duration.zero);
      expect(container.read(singleWorkspaceDisplayProvider).isActive, isTrue);

      // 服务端同一 (uid,orgId) 重取到 false（企业新增了第二个工作区）。
      final pending = container
          .read(singleWorkspaceDisplayProvider.notifier)
          .revalidate();
      api.queue.removeAt(0).complete(_pointer('10', single: false));
      await pending;
      final state = container.read(singleWorkspaceDisplayProvider);
      expect(state.isActive, isFalse);
      expect(state.accountId, '1');
      expect(state.organizationId, '10');
      expect(api.calls, ['10', '10']);
    });

    test('工作区集合签名变化（创建/加入）触发重取；同内容操作不触发', () async {
      final api = _OrgApi();
      final container = _testContainer(api);
      addTearDown(container.dispose);
      container.read(_accountProvider.notifier).select('1');
      container.read(singleWorkspaceDisplayProvider);
      api.queue.removeAt(0).complete(_pointer('10', single: true));
      await Future<void>.delayed(Duration.zero);
      expect(container.read(singleWorkspaceDisplayProvider).isActive, isTrue);
      expect(api.calls, ['10']);

      // 工作区级操作（切换选中项）不改变集合签名 → 不重取。
      container.read(workspaceShellProvider.notifier).selectWorkspace('100');
      await Future<void>.delayed(Duration.zero);
      expect(api.calls, ['10']);

      // 创建/加入回填（集合签名变化）→ 世代重取；重取完成前已按未确认
      // 处理（入口即时恢复，不等服务端）。
      container
          .read(workspaceShellProvider.notifier)
          .applyCreated(
            WorkspaceCreateResult(
              workspace: const WorkspaceModel(
                id: '101',
                name: '工作区101',
                ownerId: '1',
                organizationId: '10',
              ),
              channelId: '',
              groupId: '',
              status: 'created',
            ),
          );
      // Notifier 对壳的依赖是惰性重建：读取一次触发 build（新世代+重取）。
      container.read(singleWorkspaceDisplayProvider);
      await Future<void>.delayed(Duration.zero);
      expect(api.calls, ['10', '10']);
      expect(container.read(singleWorkspaceDisplayProvider).isActive, isFalse);
      api.queue.removeAt(0).complete(_pointer('10', single: false));
      await Future<void>.delayed(Duration.zero);
      expect(container.read(singleWorkspaceDisplayProvider).isActive, isFalse);
    });

    testWidgets('前台恢复（resumed）：true→false 顶栏两级恢复', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      final container = await _pumpShell(tester, orgApi);
      await tester.pump(const Duration(milliseconds: 50));
      expect(find.text('合成企业资料'), findsOneWidget);

      // 同一 (uid,orgId) 服务端翻转为 false；App 回到前台触发重验。
      orgApi.handler = (orgId) => _pointer(orgId, single: false);
      // 合法状态序列：resumed→inactive→hidden→inactive→resumed。
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump(const Duration(milliseconds: 20));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      await tester.pump(const Duration(milliseconds: 20));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump(const Duration(milliseconds: 20));
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('合成企业资料 · 工作区：合成企业'), findsOneWidget);
      expect(container.read(singleWorkspaceDisplayProvider).isActive, isFalse);
      expect(tester.takeException(), isNull);
    });
  });

  group('备用入口保留（单工作区=true 时退路仍在）', () {
    testWidgets('设置内「切换空间」入口保留（DESIGN §8.8/§8.12 备用路径）', (tester) async {
      final orgApi = _OrgApi()
        ..handler = (orgId) => _pointer(orgId, single: true);
      final container = ProviderContainer(
        overrides: [
          workspaceShellProvider.overrideWith(_ShellFake.new),
          organizationApiProvider.overrideWithValue(orgApi),
          currentUserProvider.overrideWithValue(
            UserModel(uid: '1', account: 'a', nickname: 'n'),
          ),
        ],
      );
      addTearDown(container.dispose);
      await tester.pumpWidget(
        TranslationProvider(
          child: UncontrolledProviderScope(
            container: container,
            child: const MaterialApp(home: SettingPage()),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.text(t.organization.experienceUi.switchSpace),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  });
}

/// 组织 10 的排队响应立即补一个 true（壳级用例辅助）。

/// Sheet 用例工作区播种：101 置为当前之外的第二行。
void _seedSheetWorkspaces(ProviderContainer container) {
  container
      .read(workspaceShellProvider.notifier)
      .applyCreated(
        WorkspaceCreateResult(
          workspace: const WorkspaceModel(
            id: '100',
            name: '工作区100',
            ownerId: '1',
            organizationId: '10',
          ),
          channelId: '',
          groupId: '',
          status: 'created',
        ),
      );
  container
      .read(workspaceShellProvider.notifier)
      .applyCreated(
        WorkspaceCreateResult(
          workspace: const WorkspaceModel(
            id: '101',
            name: '工作区101',
            ownerId: '1',
            organizationId: '10',
          ),
          channelId: '',
          groupId: '',
          status: 'created',
        ),
      );
}

void _apiQueueCompleteSingle(_OrgApi api, String orgId) {
  api.queue.removeAt(0).complete(_pointer(orgId, single: true));
}

class WorkspaceApiFailureStub implements Exception {
  const WorkspaceApiFailureStub();
}

class _ProbePage extends StatelessWidget {
  const _ProbePage({super.key, required this.label});
  final String label;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(label)),
    body: const SizedBox.shrink(),
  );
}
