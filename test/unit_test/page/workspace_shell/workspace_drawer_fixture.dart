import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart' show Uint8List;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/domain/organization_models.dart';
import 'package:imboy/modules/organization/infrastructure/current_organization_store.dart';
import 'package:imboy/modules/organization/infrastructure/organization_cache.dart';
import 'package:imboy/page/chat_shell/experience_provider.dart';
import 'package:imboy/page/workspace/workspace_data_providers.dart'
    show workspaceApiProvider;
import 'package:imboy/page/workspace_shell/workspace_drawer_menu.dart';
import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/user_model.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/store/api/workspace_api.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/theme/default/theme.dart';

import '../../../ux_matrix/ux_harness.dart';
import '../../../uiux/support/golden_font_loader.dart';

const drawerAccount = '91001';
const drawerOrgA = '7001';
const drawerOrgB = '7002';

/// 合成未过期 JWT（exp=2100-01-01）：HttpClient 在 currentUid 非空但
/// token 为空时会走「鉴权过期 → 登出」流程，抽屉的 mine 拉取会被中断；
/// 与 enterprise_shell_page_test 同款 fixture。
final String _syntheticJwt = () {
  String b64(String s) => base64Url.encode(utf8.encode(s)).replaceAll('=', '');
  return '${b64('{"alg":"HS256","typ":"JWT"}')}.${b64('{"exp":4102444800}')}.c3ludGhldGlj';
}();

class DrawerExperience extends ProductExperienceNotifier {
  DrawerExperience(this.initial, {this.beforeSelect});

  final ProductExperience initial;
  final Future<void> Function()? beforeSelect;
  final selections = <ProductExperience>[];

  @override
  ProductExperience build() => initial;

  @override
  Future<void> select(ProductExperience experience) async {
    await beforeSelect?.call();
    selections.add(experience);
    state = experience;
  }
}

Map<String, dynamic> _ok(dynamic payload) => {
  'code': 0,
  'msg': 'success',
  'payload': payload,
};

Map<String, dynamic> drawerMineOf(
  List<String> ids, {
  String role = 'member',
  Map<String, String> names = const {},
}) => _ok({
  'list': [
    for (final id in ids)
      {'id': int.parse(id), 'name': names[id] ?? '组织$id', 'member_role': role},
  ],
  'page': 1,
  'size': 100,
  'total': ids.length,
  'total_page': 1,
});

/// WS API Fake：mine 可控（两阶段切换预载/落位），不触网。
class _WsFakeApi extends WorkspaceApi {
  _WsFakeApi(this.workspaces);

  final List<WorkspaceModel> workspaces;

  @override
  Future<WorkspaceBranding> readBranding(EntityId workspaceId) async =>
      const WorkspaceBranding();

  @override
  Future<WorkspacePageResult<WorkspaceModel>> mine({
    int page = 1,
    int size = 20,
  }) async => WorkspacePageResult<WorkspaceModel>(
    list: workspaces,
    total: workspaces.length,
    totalPage: 1,
  );
}

/// 按 URI path 分发的 adapter 已由 DrawerDetailAdapter/DrawerFailAdapter 承担。

Future<(ProviderContainer, GoRouter, DrawerExperience)> pumpDrawer(
  WidgetTester tester, {
  String scenario = 'organization',
  UxCombo combo = const UxCombo(Size(360, 800)),
  ProductExperience initialExperience = ProductExperience.workspace,
  List<WorkspaceModel> workspaces = const [],
  HttpClientAdapter? httpAdapter,
  bool compact = false,
  bool golden = false,
  double compactMaxHeight = 600,
  TextScaler? textScaler,
  CupertinoThemeData? cupertinoTheme,
  bool boldText = false,
  double? letterSpacingOverride,
  double? wordSpacingOverride,
  VoidCallback? onClose,
  DrawerExperience? experienceOverride,
}) async {
  final neutral = scenario == 'neutral';
  final organization = scenario == 'long' ? '合成企业名称' * 12 : '合成企业';
  if (!neutral) {
    await CurrentOrganizationStore.forAccount(drawerAccount)
        .set(Organization(id: drawerOrgA, name: organization));
  }
  final experience = experienceOverride ?? DrawerExperience(initialExperience);
  HttpClient.adapterForTest =
      httpAdapter ??
      RouteStubAdapter([
        (
          'organizations/mine',
          [
            (
              200,
              drawerMineOf(
                neutral ? [] : [drawerOrgA, drawerOrgB],
                names: scenario == 'long'
                    ? {drawerOrgA: organization}
                    : const {},
              ),
            ),
          ],
        ),
      ]);
  final container = ProviderContainer(
    overrides: [
      currentUserProvider.overrideWithValue(
        UserModel(uid: drawerAccount, account: 'synthetic', nickname: '合成用户'),
      ),
      currentWorkspaceProvider.overrideWithValue(
        scenario == 'workspace-null' || neutral
            ? null
            : WorkspaceModel(
                id: '9001',
                name: '合成工作区',
                ownerId: drawerAccount,
                organizationId: drawerOrgA,
              ),
      ),
      workspaceApiProvider.overrideWith((ref) => _WsFakeApi(workspaces)),
      productExperienceProvider.overrideWith(() => experience),
    ],
  );
  addTearDown(container.dispose);
  final scaffold = GlobalKey<ScaffoldState>();
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          key: scaffold,
          drawer: compact
              ? null
              : WorkspaceDrawerMenu(organizationId: neutral ? '' : drawerOrgA),
          body: const SizedBox.shrink(),
        ),
      ),
      for (final path in [
        '/personal_info/profile',
        '/qrcode/user',
        '/organization/$drawerOrgA',
        '/organization/$drawerOrgA/tools',
        '/organization/picker',
        '/mine/setting',
      ])
        GoRoute(
          path: path,
          builder: (context, state) => Scaffold(body: Text(state.uri.path)),
        ),
    ],
  );
  addTearDown(router.dispose);
  tester.view.physicalSize = combo.viewport;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        routerConfig: router,
        theme: golden
            ? applyGoldenFont(
                combo.brightness == Brightness.light
                    ? AppTheme.getLightThemeFromOption(FontSizeOption.normal)
                    : AppTheme.getDarkThemeFromOption(FontSizeOption.normal),
              )
            : ThemeData(brightness: combo.brightness),
        builder: AppLoading.init(
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(
                  textScaler: textScaler ?? TextScaler.linear(combo.textScale),
                  boldText: boldText,
                )
                .applyTextStyleOverrides(
                  lineHeightScaleFactorOverride: null,
                  letterSpacingOverride: letterSpacingOverride,
                  wordSpacingOverride: wordSpacingOverride,
                  paragraphSpacingOverride: null,
                ),
            child: cupertinoTheme == null
                ? TranslationProvider(child: child!)
                : DefaultTextStyle.merge(
                    style: const TextStyle(letterSpacing: -5),
                    child: CupertinoTheme(
                      data: cupertinoTheme,
                      child: TranslationProvider(child: child!),
                    ),
                  ),
          ),
        ),
      ),
    ),
  );
  if (compact) {
    unawaited(
      showDialog<void>(
        context: scaffold.currentContext!,
        builder: (menuContext) => Dialog(
          insetPadding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 320,
              maxHeight: compactMaxHeight,
            ),
            child: WorkspaceDrawerMenu(
              organizationId: neutral ? '' : drawerOrgA,
              compact: true,
              onClose: () {
                onClose?.call();
                Navigator.of(menuContext).pop();
              },
            ),
          ),
        ),
      ),
    );
  } else {
    scaffold.currentState!.openDrawer();
  }
  await tester.pumpAndSettle();
  addTearDown(() async {
    await AppLoading.dismiss(animation: false);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
  return (container, router, experience);
}

void setupDrawerTests() {
  setUpAll(() async {
    await AppLocale.enUs.build();
    await LocaleSettings.setLocale(AppLocale.zhCn);
  });
  setUp(() async {
    await initUxHarness();
    FlutterSecureStorage.setMockInitialValues({'secure_token': _syntheticJwt});
    CurrentOrganizationStore.disposeAccount(drawerAccount);
    OrganizationCache.disposeAccount(drawerAccount);
    await StorageService.to.setString(Keys.currentUid, drawerAccount);
  });
  tearDown(() {
    CurrentOrganizationStore.disposeAccount(drawerAccount);
    OrganizationCache.disposeAccount(drawerAccount);
    HttpClient.adapterForTest = null;
    teardownUxHarness();
  });
}

/// organizations/* 全链路 stub：mine 列表 + detail + default-workspace。
class DrawerDetailAdapter implements HttpClientAdapter {
  DrawerDetailAdapter({this.failDetail = false});

  final bool failDetail;
  int detailCalls = 0;

  ResponseBody _response(dynamic body) => ResponseBody.fromString(
    jsonEncode(body),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    if (path.contains('organizations/mine')) {
      return _response(drawerMineOf([drawerOrgA, drawerOrgB]));
    }
    if (path.endsWith('/organizations/$drawerOrgB')) {
      detailCalls++;
      if (failDetail) {
        return _response({
          'code': 500,
          'msg': 'synthetic detail failure',
          'payload': null,
        });
      }
      return _response(
        _ok({
          'id': int.parse(drawerOrgB),
          'name': '组织$drawerOrgB',
          'member_role': 'member',
        }),
      );
    }
    if (path.endsWith('/organizations/$drawerOrgB/default-workspace')) {
      return _response(
        _ok({
          'organization_id': int.parse(drawerOrgB),
          'default_workspace_id': 9002,
        }),
      );
    }
    return _response(_ok(null));
  }

  @override
  void close({bool force = false}) {}
}

/// mine 返回业务错误（HTTP 200 + code≠0）：不触发重试拦截器的退避 Timer，
/// 用例结束时无挂起定时器。
class DrawerFailAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    jsonEncode({'code': 500, 'msg': 'synthetic mine failure', 'payload': null}),
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}
