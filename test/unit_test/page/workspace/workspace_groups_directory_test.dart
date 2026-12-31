/// W05（channel-group-ux-v2.2 F10/J14）工作区群目录与建群入口测试。
///
/// 离线合成：假 WorkspaceApi 经 workspaceApiProvider 覆盖注入；键less
/// 回退载荷经 HttpClient.adapterForTest 捕获。零真实网络、零真实用户、
/// 零外发。覆盖：
/// - 目录渲染与客户端搜索（关键词保留，J14.b）；
/// - 准确空态 + 创建 CTA（J14.a：合法下一步，不越权补资源）；
/// - 搜索无结果空态（不显示创建 CTA）；
/// - 建群选人页：真实工作区成员 API 加载、错误重试、选择计数、搜索过滤；
/// - 能力关闭时的键less workspace 建群回退载荷（member_uids/scope/
///   workspace_id，不带 request_id；成员集语义不变）。
library;

import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoSearchTextField;
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/service/creation_receipt/creation_intent_store.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/workspace/workspace_data_providers.dart';
import 'package:imboy/page/group/group_detail/add_member_page.dart';
import 'package:imboy/page/workspace/workspace_group_create_page.dart';
import 'package:imboy/page/workspace/workspace_groups_page.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/api/workspace_api.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/store/model/user_model.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';

class _Account extends Notifier<UserModel?> {
  @override
  UserModel? build() => UserModel.fromJson({'uid': '91001'});
}

final _account = NotifierProvider<_Account, UserModel?>(_Account.new);

class _Api extends WorkspaceApi {
  @override
  Future<WorkspaceModel> detail(EntityId workspaceId) async => WorkspaceModel(
    id: workspaceId,
    name: 'Fixture workspace',
    ownerId: '1',
    organizationId: organizationId,
  );

  _Api({
    this.groupRows = const [],
    this.memberList,
    this.membersException,
    this.organizationId = '',
  });

  final EntityId organizationId;

  final List<GroupModel> groupRows;
  final List<WorkspaceMemberModel>? memberList;
  final Object? membersException;
  int memberCalls = 0;
  int groupCalls = 0;

  @override
  Future<List<GroupModel>> memberGroups(EntityId workspaceId) async {
    groupCalls++;
    return List.of(groupRows);
  }

  @override
  Future<WorkspacePageResult<WorkspaceMemberModel>> members(
    EntityId workspaceId, {
    int page = 1,
    int size = 20,
  }) async {
    memberCalls++;
    final ex = membersException;
    if (ex != null) throw ex;
    final list = memberList ?? const <WorkspaceMemberModel>[];
    return WorkspacePageResult(list: list, total: list.length);
  }
}

GroupModel _group(int id, String title) =>
    GroupModel.fromJson({'id': id, 'title': title});

WorkspaceMemberModel _member(String uid, String nickname) =>
    WorkspaceMemberModel.fromJson({
      'workspace_id': '100',
      'user_id': uid,
      'nickname': nickname,
      'account': 'acct-$uid',
      'role': 'member',
    });

Future<void> _pumpDirectory(
  WidgetTester tester,
  ProviderContainer container,
) async {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) =>
            Scaffold(body: const WorkspaceGroupsPage(workspaceId: '100')),
      ),
      GoRoute(
        path: '/chat/:groupId',
        builder: (context, state) => Scaffold(
          body: Text(
            'Chat ${state.pathParameters['groupId']} ${(state.extra as Map)['type']} ${(state.extra as Map)['title'] ?? ''}',
          ),
        ),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    TranslationProvider(
      child: UncontrolledProviderScope(
        container: container,
        child: MaterialApp.router(
          routerConfig: router,
          builder: EasyLoading.init(),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Future<void> _pumpCreatePage(
  WidgetTester tester,
  ProviderContainer container, {
  EntityId workspaceId = '100',
}) async {
  await tester.pumpWidget(
    TranslationProvider(
      child: UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          // 页面创建流程使用 AppLoading（EasyLoading），测试宿主需挂其
          // builder 才不会在 show 时抛 Bad state（rtc_room_test 同款）。
          builder: EasyLoading.init(),
          home: WorkspaceGroupCreatePage(workspaceId: workspaceId),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

void main() {
  setUp(() {
    // 安全存储通道 mock 为「无数据」：避免 token_decryption_failed 标记
    // 把请求拦在 _setDefaultConfig（W04.d.g 套件同款防护）。
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (call) async => null,
        );
    StorageService.to.setBool('token_decryption_failed', false);
  });

  tearDown(() {
    HttpClient.adapterForTest = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          null,
        );
  });

  testWidgets('目录渲染已加入群；搜索过滤且关键词保留（J14.b）', (tester) async {
    final api = _Api(groupRows: [_group(1, '产品群'), _group(2, '研发群')]);
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpDirectory(tester, container);

    expect(find.text('产品群'), findsOneWidget);
    expect(find.text('研发群'), findsOneWidget);

    await tester.enterText(find.byType(CupertinoSearchTextField), '产品');
    await tester.pump();
    expect(find.text('产品群'), findsOneWidget);
    expect(find.text('研发群'), findsNothing);
    // 关键词保留在输入框（J14.b：搜索无结果/刷新期间关键词不清）。
    expect(
      tester
          .widget<CupertinoSearchTextField>(
            find.byType(CupertinoSearchTextField),
          )
          .controller!
          .text,
      '产品',
    );

    await tester.enterText(find.byType(CupertinoSearchTextField), '不存在');
    await tester.pump();
    expect(find.text(t.common.searchNoResults), findsOneWidget);
    // 搜索无结果不显示创建 CTA（避免在「查无此群」语境诱导建群）。
    expect(find.text(t.organization.manage.createGroup), findsNothing);
  });

  testWidgets('空目录给准确空态与创建 CTA（J14.a），不越权补资源', (tester) async {
    final api = _Api(groupRows: const []);
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpDirectory(tester, container);

    expect(find.text(t.workspace.groupsEmptyTitle), findsOneWidget);
    expect(find.text(t.workspace.groupsEmptySubtitle), findsOneWidget);
    // 创建 CTA 是合法下一步；只导航到选人页，不自动建任何资源。
    expect(find.text(t.organization.manage.createGroup), findsOneWidget);
  });

  testWidgets('建群页：成员来自真实工作区成员 API，可搜索、选择计数', (tester) async {
    final api = _Api(
      memberList: [_member('880014', '张三'), _member('880015', '李四')],
    );
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpCreatePage(tester, container);

    expect(api.memberCalls, 1);
    expect(find.text('张三'), findsOneWidget);
    expect(find.text('李四'), findsOneWidget);

    // 未选时按钮无计数；选一人后计数含创建者自身 (+1)。
    await tester.tap(find.text('张三'));
    await tester.pump();
    expect(
      find.textContaining('${t.organization.manage.createGroup}(2)'),
      findsOneWidget,
    );

    // 成员搜索过滤。
    await tester.enterText(find.byType(CupertinoSearchTextField), '李四');
    await tester.pump();
    // 搜索词本身也会出现在输入框里，故断言「成员行消失」而非成员行存在。
    expect(find.text('张三'), findsNothing);
    expect(find.textContaining('李四'), findsWidgets);
  });

  testWidgets('企业建群页批量查资格并区分可选和不可选成员', (tester) async {
    final adapter = _EnterprisePickerAdapter();
    HttpClient.adapterForTest = adapter;
    final api = _Api(organizationId: '84');
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpCreatePage(tester, container);
    await tester.pumpAndSettle();

    expect(api.memberCalls, 0);
    expect(adapter.eligibilityBodies, [
      {
        'workspace_id': '100',
        'user_ids': ['880014', '880015'],
      },
    ]);
    expect(find.text(t.workspace.inviteResultWorkspace), findsOneWidget);
    await tester.tap(find.text('不可选成员'));
    await tester.pump();
    expect(find.text('${t.organization.manage.createGroup}(2)'), findsNothing);
    await tester.tap(find.text('可选成员'));
    await tester.pump();
    expect(
      find.text('${t.organization.manage.createGroup}(2)'),
      findsOneWidget,
    );

    await _pumpCreatePage(tester, container, workspaceId: '101');
    await tester.pumpAndSettle();
    expect(adapter.eligibilityBodies.last['workspace_id'], '101');
    expect(adapter.eligibilityBodies, hasLength(2));
    expect(find.text('${t.organization.manage.createGroup}(2)'), findsNothing);
    expect(find.text(t.workspace.inviteResultWorkspace), findsOneWidget);
  });

  testWidgets('企业群邀请 409 后只保留仍合格的选择', (tester) async {
    // The real join persists its request identity under the authenticated
    // local account; the provider-only fake is not sufficient.
    await StorageService.to.setString(Keys.currentUid, '91001');
    addTearDown(() => StorageService.to.remove(Keys.currentUid));
    // This adapter is an offline HTTP fixture. Pair its synthetic account
    // with the same non-expired synthetic token shape used by role-event tests.
    String encode(List<int> bytes) =>
        base64Url.encode(bytes).replaceAll('=', '');
    final token =
        '${encode(utf8.encode(jsonEncode({'alg': 'HS256'})))}.'
        '${encode(utf8.encode(jsonEncode({'exp': 4102444800})))}.'
        '${encode(utf8.encode('synthetic'))}';
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (call) async =>
              call.method == 'read' && call.arguments['key'] == 'secure_token'
              ? token
              : null,
        );
    final adapter = _EnterpriseInviteAdapter();
    HttpClient.adapterForTest = adapter;
    final api = _Api(organizationId: '84');
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await tester.pumpWidget(
      TranslationProvider(
        child: UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            builder: EasyLoading.init(),
            home: const AddMemberPage(groupId: '200'),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final done = t.common.buttonAccomplish;
    await tester.tap(find.text('可选成员'));
    await tester.tap(find.text('不可选成员'));
    await tester.pump();
    await tester.tap(find.text('$done(2)'));
    await tester.pumpAndSettle();
    // 资格查询仍挂起，计数已依据 409 的逐人拒绝清单更新。
    expect(find.text('$done(1)'), findsOneWidget);
    adapter.allowFirstRefresh.complete();
    await tester.pumpAndSettle();
    expect(adapter.joinBodies.single['member_uids'], ['880014', '880015']);
    expect(adapter.eligibilityBodies.last['group_id'], '200');
    expect(find.text(t.organization.members.offboardMember), findsOneWidget);
    expect(find.text('$done(1)'), findsOneWidget);
    await tester.tap(find.text('$done(1)'));
    await tester.pumpAndSettle();
    expect(adapter.joinBodies.last['member_uids'], ['880014']);
    expect(adapter.joinBodies, hasLength(2));
    expect(adapter.joinBodies.first['request_id'], isA<String>());
    expect(
      adapter.joinBodies.last['request_id'],
      isNot(adapter.joinBodies.first['request_id']),
    );
    expect(api.memberCalls, 0);
  });

  testWidgets('建群页：成员加载失败 ≠ 空成员，提供重试', (tester) async {
    final api = _Api(
      membersException: DioException(
        requestOptions: RequestOptions(path: '/x'),
      ),
    );
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpCreatePage(tester, container);

    expect(find.text(t.common.errorNetwork), findsOneWidget);
    expect(find.text(t.common.buttonRetry), findsOneWidget);
    expect(api.memberCalls, 1);
  });

  testWidgets('建群回退使用服务端群 ID 打开聊天并刷新工作区列表', (tester) async {
    final bodies = <Map<String, dynamic>>[];
    HttpClient.adapterForTest = _CaptureAdapter(bodies);
    final rows = <GroupModel>[];
    final api = _Api(groupRows: rows, memberList: [_member('880014', '张三')]);
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpDirectory(tester, container);
    await tester.tap(find.text(t.organization.manage.createGroup));
    await tester.pumpAndSettle();
    await tester.tap(find.text('张三'));
    await tester.pump();
    rows.add(_group(990300, '已创建的群'));
    await tester.tap(find.text('${t.organization.manage.createGroup}(2)'));
    await tester.pumpAndSettle();
    expect(bodies, hasLength(1));
    expect(find.text('Chat 990300 C2G '), findsOneWidget);
    expect(api.groupCalls, 2);

    GoRouter.of(tester.element(find.text('Chat 990300 C2G '))).pop();
    await tester.pumpAndSettle();
    expect(find.text('Chat 990300 C2G '), findsNothing);
    expect(find.text('已创建的群'), findsOneWidget);
  });

  testWidgets('派发窗口内恢复回执先查原请求并按确认群 ID 打开一次聊天', (tester) async {
    AppManifestService.replaceForTest({
      'group_contracts': {'create_request_id': 1},
    });
    addTearDown(() => AppManifestService.replaceForTest({}));
    final account = UserRepoLocal.to.currentUid;
    const requestId = 'cri_workspace_recover_991';
    await saveCreationIntent(
      account: account,
      operation: 'create_group',
      scopeId: '100',
      intent: CreationIntent(
        requestId: requestId,
        createdAtMs: DateTime.now()
            .subtract(const Duration(hours: 1))
            .millisecondsSinceEpoch,
        payload: {
          'member_uids': ['880015'],
          'title': '断网前的群',
          'workspace_id': '100',
        },
      ),
    );
    addTearDown(
      () => clearCreationIntent(
        account: account,
        operation: 'create_group',
        scopeId: '100',
      ),
    );
    final adapter = _ReceiptAdapter();
    HttpClient.adapterForTest = adapter;
    final rows = <GroupModel>[];
    final api = _Api(groupRows: rows, memberList: [_member('880014', '张三')]);
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpDirectory(tester, container);
    await tester.tap(find.text(t.organization.manage.createGroup));
    await tester.pumpAndSettle();
    await tester.tap(find.text('张三'));
    await tester.pump();
    rows.add(_group(990301, '已恢复的群'));
    await tester.tap(find.text('${t.organization.manage.createGroup}(2)'));
    await tester.pumpAndSettle();
    expect(adapter.bodies, hasLength(1));
    expect(adapter.bodies.single['request_id'], requestId);
    expect(adapter.bodies.single['recover_only'], isTrue);
    expect(adapter.bodies.single['member_uids'], ['880015']);
    expect(adapter.bodies.single['title'], '断网前的群');
    expect(find.text('Chat 990301 C2G 已确认的群'), findsOneWidget);
    expect(api.groupCalls, 2);

    GoRouter.of(tester.element(find.text('Chat 990301 C2G 已确认的群'))).pop();
    await tester.pumpAndSettle();
    expect(find.text('Chat 990301 C2G 已确认的群'), findsNothing);
    expect(find.text('已恢复的群'), findsOneWidget);
  });

  testWidgets('建群结果未知时保留原意图，不导航或回落重建', (tester) async {
    AppManifestService.replaceForTest({
      'group_contracts': {'create_request_id': 1},
    });
    addTearDown(() => AppManifestService.replaceForTest({}));
    final account = UserRepoLocal.to.currentUid;
    addTearDown(
      () => clearCreationIntent(
        account: account,
        operation: 'create_group',
        scopeId: '100',
      ),
    );
    final adapter = _ReceiptAdapter(unknown: true);
    HttpClient.adapterForTest = adapter;
    final api = _Api(memberList: [_member('880014', '张三')]);
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpDirectory(tester, container);
    await tester.tap(find.text(t.organization.manage.createGroup));
    await tester.pumpAndSettle();
    await tester.tap(find.text('张三'));
    await tester.pump();
    await tester.tap(find.text('${t.organization.manage.createGroup}(2)'));
    await tester.pumpAndSettle();

    expect(adapter.bodies, hasLength(1));
    expect(adapter.bodies.single['request_id'], startsWith('cri_'));
    expect(find.byType(WorkspaceGroupCreatePage), findsOneWidget);
    expect(find.textContaining('Chat 990301'), findsNothing);
    expect(api.groupCalls, 1);
    final intent = await loadCreationIntent(
      account: account,
      operation: 'create_group',
      scopeId: '100',
    );
    expect(intent?.requestId, adapter.bodies.single['request_id']);
    expect(intent?.payload['member_uids'], ['880014']);
  });

  testWidgets('能力关闭：建群走键less workspace 回退，载荷不含合同键', (tester) async {
    // 不设 currentUid：保持未登录态（isLoggedIn=false），请求路径才不会
    // 被「已登录但 token 为空 → _handleTokenExpired 登出分支」拦截；
    // 与合同套件同口径。account 传空串即可（能力关闭不建意图）。
    final bodies = <Map<String, dynamic>>[];
    HttpClient.adapterForTest = _CaptureAdapter(bodies);
    final api = _Api(memberList: [_member('880014', '张三')]);
    final container = ProviderContainer(
      overrides: [
        workspaceApiProvider.overrideWithValue(api),
        currentUserProvider.overrideWith((ref) => ref.watch(_account)),
      ],
    );
    addTearDown(container.dispose);
    await _pumpCreatePage(tester, container);

    await tester.tap(find.text('张三'));
    await tester.pump();
    await tester.tap(
      find.textContaining('${t.organization.manage.createGroup}(2)'),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(bodies, hasLength(1));
    expect(bodies.single['member_uids'], ['880014']);
    expect(bodies.single['scope'], 'workspace');
    expect(bodies.single['workspace_id'], '100');
    // 能力关闭：不带任何合同键（键less 回退语义零变化）。
    expect(bodies.single.containsKey('request_id'), isFalse);
    expect(bodies.single.containsKey('recover_only'), isFalse);
  });
}

/// 捕获请求体并以键less 建群成功 envelope 回应。
class _CaptureAdapter implements HttpClientAdapter {
  _CaptureAdapter(this.bodies);

  final List<Map<String, dynamic>> bodies;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    bodies.add(Map<String, dynamic>.from(options.data as Map));
    return ResponseBody.fromString(
      jsonEncode({
        'code': 0,
        'msg': 'success',
        'payload': {
          'group': {'id': 990300},
          'member_list': <Map<String, dynamic>>[],
        },
      }),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

class _EnterprisePickerAdapter implements HttpClientAdapter {
  final eligibilityBodies = <Map<String, dynamic>>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final payload = switch (options.uri.path) {
      '/api/v1/organizations/84/directory/members' => {
        'list': [
          {'user_id': 880014, 'display_name': '可选成员'},
          {'user_id': 880015, 'display_name': '不可选成员'},
        ],
        'has_more': false,
      },
      '/api/v1/organizations/84/directory/departments' => {
        'list': <Object>[],
        'has_more': false,
      },
      '/api/v1/organizations/84/directory/me' => {
        'organization_id': 84,
        'list': <Object>[],
      },
      '/api/v1/group_member/eligibility' => _eligibility(options),
      final path => throw StateError('Unexpected request: $path'),
    };
    return ResponseBody.fromString(
      jsonEncode({'code': 0, 'msg': 'success', 'payload': payload}),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  Map<String, dynamic> _eligibility(RequestOptions options) {
    eligibilityBodies.add(Map<String, dynamic>.from(options.data as Map));
    return {
      'items': [
        {
          'user_id': 880014,
          'eligible': true,
          'will_join_workspace': true,
          'already_group_member': false,
          'reason': null,
        },
        {
          'user_id': 880015,
          'eligible': false,
          'will_join_workspace': false,
          'already_group_member': false,
          'reason': 'member_removed_not_revivable',
        },
      ],
    };
  }

  @override
  void close({bool force = false}) {}
}

class _EnterpriseInviteAdapter extends _EnterprisePickerAdapter {
  final joinBodies = <Map<String, dynamic>>[];
  final allowFirstRefresh = Completer<void>();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.uri.path == '/api/v1/group/detail') {
      return _reply(200, {
        'id': 200,
        'scope': 'workspace',
        'workspace_id': 100,
      });
    }
    if (options.uri.path == '/api/v1/group_member/join') {
      joinBodies.add(Map<String, dynamic>.from(options.data as Map));
      return _reply(409, {
        'rejected': [
          if (joinBodies.length == 1)
            {'user_id': 880015, 'reason': 'member_removed_not_revivable'},
        ],
      });
    }
    if (options.uri.path == '/api/v1/group_member/eligibility' &&
        joinBodies.length == 1) {
      await allowFirstRefresh.future;
    }
    return super.fetch(options, requestStream, cancelFuture);
  }

  @override
  Map<String, dynamic> _eligibility(RequestOptions options) {
    eligibilityBodies.add(Map<String, dynamic>.from(options.data as Map));
    final users = (eligibilityBodies.last['user_ids'] as List).cast<String>();
    return {
      'items': [
        for (final uid in users)
          {
            'user_id': uid,
            'eligible': uid != '880015' || joinBodies.isEmpty,
            'will_join_workspace': false,
            'already_group_member': false,
            'reason': uid == '880015' && joinBodies.isNotEmpty
                ? 'member_removed_not_revivable'
                : null,
          },
      ],
    };
  }

  ResponseBody _reply(int code, Map<String, dynamic> payload) =>
      ResponseBody.fromString(
        jsonEncode({
          'code': code == 200 ? 0 : code,
          'msg': code == 409 ? '成员资格已变更' : 'success',
          'payload': payload,
        }),
        code,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
}

class _ReceiptAdapter implements HttpClientAdapter {
  _ReceiptAdapter({this.unknown = false});

  final bool unknown;
  final bodies = <Map<String, dynamic>>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    expect(options.uri.path, '/api/v1/group/add');
    final body = Map<String, dynamic>.from(options.data as Map);
    bodies.add(body);
    return ResponseBody.fromString(
      jsonEncode({
        'code': unknown ? 5463 : 0,
        'msg': unknown ? 'not accepted' : 'success',
        if (!unknown)
          'payload': {
            'request_id': body['request_id'],
            'creation_state': 'replayed',
            'group': {'id': 990301, 'title': '已确认的群'},
            'member_list': <Object>[],
          },
      }),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
