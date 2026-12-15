import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/group/group_member/group_member_page.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/theme/default/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

/// G-09：成员列表页订阅 GroupMemberRoleEvent，角色变更后徽章实时刷新。
///
/// 复用 `group_member_search_scope_test.dart` 的 harness 风格：
/// mock 数据库 + mock HTTP 分页 + ProviderScope/TranslationProvider 泵页面。
class _RoleEventDb implements Database {
  final inserts = <Map<String, Object?>>[];

  @override
  bool get isOpen => true;

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    return const [];
  }

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    inserts.add(Map.of(values));
    return 1;
  }

  @override
  Future<T> transaction<T>(
    Future<T> Function(Transaction) action, {
    bool? exclusive,
  }) => action(_RoleEventTxn(this));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _RoleEventTxn implements Transaction {
  _RoleEventTxn(this.owner);
  final _RoleEventDb owner;

  @override
  Future<List<Map<String, Object?>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    return const [];
  }

  @override
  Future<int> insert(
    String table,
    Map<String, Object?> values, {
    String? nullColumnHack,
    ConflictAlgorithm? conflictAlgorithm,
  }) async => owner.insert(
    table,
    values,
    nullColumnHack: nullColumnHack,
    conflictAlgorithm: conflictAlgorithm,
  );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// 单页返回两名成员：'200' 普通成员（无徽章）、'201' 管理员（管理员徽章）。
class _RoleEventPages implements HttpClientAdapter {
  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? stream,
    Future<void>? cancelFuture,
  ) async {
    final groupId = options.queryParameters['gid'].toString();
    return ResponseBody.fromString(
      jsonEncode({
        'code': 0,
        'msg': 'success',
        'payload': {
          'total': 2,
          'list': [
            {
              'id': '200',
              'group_id': groupId,
              'user_id': '200',
              'nickname': 'promote me',
              'role': 1,
              'avatar': '',
              'sign': '',
              'account': '',
              'alias': '',
              'created_at': 1,
            },
            {
              'id': '201',
              'group_id': groupId,
              'user_id': '201',
              'nickname': 'already admin',
              'role': 3,
              'avatar': '',
              'sign': '',
              'account': '',
              'alias': '',
              'created_at': 2,
            },
          ],
        },
      }),
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }
}

void _pinSyntheticToken() {
  const secure = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  String encode(List<int> bytes) => base64Url.encode(bytes).replaceAll('=', '');
  final token =
      '${encode(utf8.encode(jsonEncode({'alg': 'HS256'})))}.'
      '${encode(utf8.encode(jsonEncode({'exp': 4102444800})))}.'
      '${encode(utf8.encode('synthetic'))}';
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(
        secure,
        (call) async =>
            call.method == 'read' && call.arguments['key'] == 'secure_token'
            ? token
            : null,
      );
  addTearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(secure, null);
  });
}

Future<void> _showMembers(WidgetTester tester, _RoleEventPages api) async {
  SharedPreferences.setMockInitialValues({Keys.currentUid: '1001'});
  await StorageService.init();
  SqliteService.setDbForTest(_RoleEventDb());
  HttpClient.adapterForTest = api;
  _pinSyntheticToken();
  addTearDown(() {
    SqliteService.setDbForTest(null);
    HttpClient.adapterForTest = null;
  });
  await tester.pumpWidget(
    ProviderScope(
      child: TranslationProvider(
        child: MaterialApp(
          theme: AppTheme.getLightTheme(),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context),
            child: AppLoading.init()(context, child),
          ),
          home: const GroupMemberPage(groupId: '300'),
        ),
      ),
    ),
  );
  await _pumpUntil(tester, () => find.text('promote me').evaluate().isNotEmpty);
  await tester.pumpAndSettle();
}

Future<void> _closeMembers(WidgetTester tester) async {
  unawaited(AppLoading.dismiss());
  await tester.pumpAndSettle();
  await tester.pumpWidget(const SizedBox.shrink());
}

Future<void> _pumpUntil(WidgetTester tester, bool Function() ready) async {
  for (var i = 0; i < 100 && !ready(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 10)),
    );
    await tester.pump(const Duration(milliseconds: 10));
  }
  expect(ready(), isTrue);
}

/// 角色徽章匹配器：限定在成员列表 ListView 内，
/// 避免命中角色筛选分段控件里的同名标签（群主/管理员）。
Finder _listBadges(String label) =>
    find.descendant(of: find.byType(ListView), matching: find.text(label));

GroupMemberRoleEvent _roleEvent(String gid, String userId, int role) =>
    GroupMemberRoleEvent(
      gid: gid,
      userId: userId,
      role: role,
      roleText: role >= 3 ? '管理员' : '普通成员',
      nickname: userId == '200' ? 'promote me' : 'already admin',
      adminNickname: 'operator',
      updatedAt: 1,
    );

void main() {
  setUpAll(() => LocaleSettings.setLocaleSync(AppLocale.zhCn));

  testWidgets('role event refreshes member badges live', (tester) async {
    final api = _RoleEventPages();
    await _showMembers(tester, api);

    // 初始：仅 '201'（role=3）显示管理员徽章
    expect(_listBadges(t.group.groupAdmin), findsOneWidget);

    // '200' 被提升为管理员 → 徽章实时出现（G-09 缺陷：修复前 UI 不变）
    AppEventBus.fire(_roleEvent('300', '200', 3));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(_listBadges(t.group.groupAdmin), findsNWidgets(2));

    // '201' 被降级为普通成员 → 徽章实时消失
    AppEventBus.fire(_roleEvent('300', '201', 1));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(_listBadges(t.group.groupAdmin), findsOneWidget);

    expect(find.text('promote me'), findsOneWidget);
    expect(find.text('already admin'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await _closeMembers(tester);
  });

  testWidgets('role event from another group leaves badges untouched', (
    tester,
  ) async {
    final api = _RoleEventPages();
    await _showMembers(tester, api);
    expect(_listBadges(t.group.groupAdmin), findsOneWidget);

    // 其他群（gid 不匹配）的角色变更不影响本页成员徽章
    AppEventBus.fire(_roleEvent('999', '200', 4));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(_listBadges(t.group.groupOwner), findsNothing);
    expect(_listBadges(t.group.groupAdmin), findsOneWidget);

    // 本群但不存在的成员同样无副作用
    AppEventBus.fire(_roleEvent('300', '404', 3));
    await tester.pump();
    await tester.pumpAndSettle();
    expect(_listBadges(t.group.groupAdmin), findsOneWidget);

    expect(tester.takeException(), isNull);
    await _closeMembers(tester);
  });
}
