/// FL02 — 通用 SSO 入站登录页（BE10 v0.9 骨架）行为测试。
///
/// 覆盖：flag 关 + tap → 诚实失败（无伪造成功路径）、unsolicited 回调
/// 拒绝且零 HTTP、happy path 走 BE10-B `/sso/login/exchange`（恰三字段
/// 请求体）并经 loginAfter 落地会话。
library;

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/enterprise_oa/domain/generic_sso_config.dart';
import 'package:imboy/modules/enterprise_oa/domain/sso_login_attempt.dart';
import 'package:imboy/modules/enterprise_oa/presentation/sso_login_page.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/storage_secure.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.statusCode, this.body);

  final int statusCode;
  final dynamic body;
  final List<(String, String, Object?)> requests =
      <(String, String, Object?)>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add((options.method, options.uri.path, options.data));
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Future<void> _pump(WidgetTester tester, Widget widget) async {
  await tester.runAsync(() => tester.pumpWidget(widget));
  for (var turn = 0; turn < 50; turn++) {
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 1));
    });
    await tester.pump(const Duration(milliseconds: 10));
    if (find.byType(CupertinoActivityIndicator).evaluate().isEmpty) break;
  }
  await tester.pumpAndSettle();
}

Widget _page({
  required Uri callback,
  GenericSsoConfig? config,
  Future<Map<String, dynamic>?> Function()? deviceInfo,
  Future<bool> Function(Uri)? launch,
}) => TranslationProvider(
  child: CupertinoApp(
    home: SsoLoginPage(
      callback: callback,
      config: config,
      deviceInfo: deviceInfo,
      launch: launch,
    ),
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('flag 默认关：tap 起始 → 诚实失败（unconfigured），无 HTTP 无跳转', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    FlutterSecureStorage.setMockInitialValues({});
    final adapter = _RecordingAdapter(200, <String, dynamic>{});
    HttpClient.adapterForTest = adapter;
    addTearDown(() => HttpClient.adapterForTest = null);
    await _pump(tester, _page(callback: Uri.parse('/sso/login')));
    final t = tester.element(find.byType(CupertinoApp)).t;
    // 初始态：非 busy 非 failed → start 按钮在。
    expect(find.byType(CupertinoButton), findsOneWidget);
    await tester.runAsync(() => tester.tap(find.byType(CupertinoButton).first));
    await tester.pump();
    await tester.pumpAndSettle();
    // 诚实失败：错误提示在、start 消失、零网络、无会话伪造。
    expect(find.text(t.enterpriseOa.statusErrorHint), findsOneWidget);
    expect(find.byType(CupertinoButton), findsNothing);
    expect(adapter.requests, isEmpty);
    expect(UserRepoLocal.to.isLoggedIn, isFalse);
    await _pump(tester, const SizedBox.shrink());
  });

  testWidgets('unsolicited 回调（无本地 attempt）拒绝且零 HTTP', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    FlutterSecureStorage.setMockInitialValues({});
    final adapter = _RecordingAdapter(200, <String, dynamic>{});
    HttpClient.adapterForTest = adapter;
    addTearDown(() => HttpClient.adapterForTest = null);
    await _pump(
      tester,
      _page(
        callback: Uri.parse('/sso/login?state=${'x' * 43}&ticket=${'t' * 43}'),
      ),
    );
    final t = tester.element(find.byType(CupertinoApp)).t;
    expect(find.text(t.enterpriseOa.statusErrorHint), findsOneWidget);
    expect(find.byType(CupertinoButton), findsNothing);
    expect(adapter.requests, isEmpty);
    await _pump(tester, const SizedBox.shrink());
  });

  testWidgets('happy path：BE10-B 交换（恰三字段）→ loginAfter 落地 → attempt 清', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    final repo = UserRepoLocal.to;
    final attempt = SsoLoginAttempt.create(
      backend: Env().apiBaseUrl,
      deviceId: 'device',
    );
    FlutterSecureStorage.setMockInitialValues({
      UserRepoLocal.ssoLoginAttemptKey: jsonEncode({
        'backend': attempt.backend,
        'attempt': attempt.toJson(),
      }),
    });
    final adapter = _RecordingAdapter(200, {
      'code': 0,
      'payload': <String, dynamic>{
        'uid': 'synthetic',
        'user_id': 'synthetic',
        'account': 'synthetic',
        'token': 'tk' * 60,
        'refreshtoken': 'rtk' * 60,
        'projection_pending': false,
      },
    });
    HttpClient.adapterForTest = adapter;
    addTearDown(() => HttpClient.adapterForTest = null);
    await _pump(
      tester,
      _page(
        callback: Uri.parse(
          '/sso/login?state=${attempt.state}&ticket=${'t' * 43}',
        ),
        deviceInfo: () async => {'did': 'device'},
      ),
    );
    // BE10-B 合同面：恰一次交换，路径/请求体逐字段。
    expect(adapter.requests.length, 1);
    final (method, path, data) = adapter.requests.single;
    expect(method, 'POST');
    expect(path, '/api/v1/sso/login/exchange');
    final body = data as Map<dynamic, dynamic>;
    expect(body.keys.toSet(), <Object>{'ticket', 'code_verifier', 'did'});
    expect(body['ticket'], 't' * 43);
    expect(body['code_verifier'], attempt.verifier);
    expect(body['did'], 'device');
    // 会话落地（loginAfter）：uid 生效、attempt 清空。
    expect(repo.isLoggedIn, isTrue);
    expect(repo.currentUid, 'synthetic');
    expect(
      await StorageSecureService.to.read(key: UserRepoLocal.ssoLoginAttemptKey),
      isNull,
    );
    await _pump(tester, const SizedBox.shrink());
  });
}
