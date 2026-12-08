/// G-07：群日程创建页请求级 in-flight 防重。
///
/// 缺陷面：group_schedule_page._createSchedule 的创建提交路径无
/// in-flight 锁，创建请求在途（弱网）时 appbar「+」仍可再次触发第二
/// 轮创建（弹窗 → 确认 → 重复 POST /api/v1/group_schedule/create），
/// 产生重复日程。
///
/// 契约：第一次创建请求在途（stub adapter 挂起不回包）时，再次触发
/// 创建入口必须被忽略——不再弹创建表单、不再发第二个创建请求（创建
/// 请求计数恒为 1）。
///
/// 注入手法：HttpClient.adapterForTest（同 organization_picker_page_widget_test
/// 既有先例）——GroupScheduleService.to 是 static final 单例、_api 私有
/// 不可注入，请求计数只能在 Dio adapter 层做；列表/创建共用出口，按
/// URI path 过滤计数。
///
/// 后端依赖注记：客户端锁只防同一 UI 会话内的双击/快速重试；跨端
/// 根治需服务端 requestId 幂等受理合同（本用例不覆盖）。
///
/// 运行：flutter test test/unit_test/page/group/group_schedule_create_inflight_guard_test.dart
library;

import 'dart:async';

import 'package:dio/dio.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/group/schedule/group_schedule_page.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 所有请求一律挂起不回包的计数 adapter：把创建请求钉在在途窗口，
/// 模拟弱网（同 _DeferredPickerAdapter 挂起手法）。
class _InflightAdapter implements HttpClientAdapter {
  _InflightAdapter(this.createPath);

  final String createPath;
  final pending = <Completer<ResponseBody>>[];
  int createCalls = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    final completer = Completer<ResponseBody>();
    pending.add(completer);
    if (options.uri.path == createPath) createCalls++;
    return completer.future;
  }

  @override
  void close({bool force = false}) {}
}

/// 有界 pump 循环（dio 异步链 + 路由动画多轮 microtask 才收敛）。
Future<void> pumpUntilFound(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 30; i++) {
    await tester.pump(const Duration(milliseconds: 100));
    if (finder.evaluate().isNotEmpty) {
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pump(const Duration(milliseconds: 100));
      return;
    }
  }
}

Future<void> _pushPage(WidgetTester tester) async {
  tester.view.physicalSize = const Size(430, 900);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    TranslationProvider(
      child: MaterialApp(
        builder: AppLoading.init(),
        home: GroupSchedulePage(groupId: '7001'),
      ),
    ),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 200));
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (call) async => null,
        );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          null,
        );
    HttpClient.adapterForTest = null;
  });

  Future<void> fillAndConfirm(WidgetTester tester) async {
    await tester.enterText(
      find.widgetWithText(CupertinoTextField, t.groupSchedule.scheduleTitle),
      '周会',
    );
    await tester.pump();
    await tester.tap(find.text(t.common.confirm));
    // 弹窗退场动画走完再继续（页面列表加载 spinner 常转，禁用 pumpAndSettle）
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('创建请求在途时再次触发「+」：不弹第二表单、不重发创建请求 (G-07)', (tester) async {
    final adapter = _InflightAdapter(API.groupScheduleCreate);
    HttpClient.adapterForTest = adapter;

    await _pushPage(tester);

    // 第一次创建：+ → 填表 → 确认（开始时间默认 now+1h，填标题即可确认）；
    // 创建请求进入在途（stub 挂起不回包）
    await tester.tap(find.byIcon(CupertinoIcons.add));
    await pumpUntilFound(tester, find.byType(CupertinoAlertDialog));
    await fillAndConfirm(tester);

    expect(adapter.createCalls, 1, reason: '第一次确认应发出且仅发出一次创建请求');

    // 弱网重试窗口：创建请求在途时再点「+」
    await tester.tap(find.byIcon(CupertinoIcons.add));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));

    final secondDialogOpened = find
        .byType(CupertinoAlertDialog)
        .evaluate()
        .isNotEmpty;
    if (secondDialogOpened) {
      // 缺陷态（RED 基线）：无 in-flight 锁时会弹出第二个创建表单，
      // 补完第二次提交以暴露重复请求。
      await fillAndConfirm(tester);
    }

    expect(
      adapter.createCalls,
      1,
      reason:
          '创建请求在途时第二次提交必须被忽略，'
          '不得重发 POST ${API.groupScheduleCreate}（重复日程）',
    );
    expect(
      find.byType(CupertinoAlertDialog),
      findsNothing,
      reason: '在途时创建入口应无效果，不得弹出第二个创建表单',
    );
  });
}
