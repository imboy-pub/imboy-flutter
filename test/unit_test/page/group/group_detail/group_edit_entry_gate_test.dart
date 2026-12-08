// G-06：群编辑入口角色门（行为矩阵补用例，Flutter 半边）。
//
// 缺陷：群详情信息卡（GroupInfoCard 整卡 onTap → /group/change-info）未按
// 角色判定，非管理群成员也挂着可点击的编辑入口（chevron 编辑箭头可见 +
// 外层 CellPressable.onTap 非空）；配合后端 group/edit 恒 success
// （BE-P2-2，docs/retro/group-collab/backend-fix-plan.md §9）形成"假成功"。
//
// 权限口径对齐后端 `imboy/src/logic/group_logic.erl` edit/2 的
// `?IS_OWNER_OR_VICE_OWNER(Role)`：
//   owner(4)/vice(5) → 编辑入口可用；admin(3)/member(1)/guest(2)/未加载(0) → 置灰。
//
// 测试策略（先例：group_detail_behavior_matrix_test）：
//   - FixedStateMatrixNotifier 注入固定 role（setter 全 no-op，防 initData
//     异步回写污染注入的角色）；
//   - sqflite 平台通道 mock（库不可达 → 查询静默空结果，detail/role 等
//     initData 链路无真实 IO）；NetworkMonitor 离线 → HTTP 短路；
//   - 断言口径 = 入口"可点击性"本体：编辑入口外层 CellPressable.onTap
//     是否为 null（点击守卫出口）+ 编辑箭头 chevron 是否隐藏（视觉出口）。
//     修复后 member/guest/admin/role0 的 onTap 必须为 null 且箭头隐藏，
//     owner/vice 保持可点。可点性的行为半边（canEdit=false → 点击不外抛
//     onTap）由本文件 GREEN 阶段的 widget 级契约用例钉死。
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/ui/cell_pressable.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart' show serviceContainer;
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/group/group_detail/group_detail_page.dart';
import 'package:imboy/page/group/group_detail/group_detail_provider.dart';
import 'package:imboy/page/group/group_detail/widgets/group_info_card.dart';
import 'package:imboy/service/network_monitor.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/group_model.dart';

import 'group_detail_behavior_matrix_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final secureStore = <String, String?>{};

  setUp(() async {
    LocaleSettings.setLocaleRaw('zh-CN');
    secureStore.clear();

    // --- StorageService（SharedPreferences mock）+ 最小用户 ---
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, '90001');
    await StorageService.setMap(Keys.currentUser, <String, dynamic>{
      'user_id': '90001',
      'nickname': '门禁测试用户',
    });

    // --- flutter_secure_storage：GroupSessionService.isGroupE2EE 读此处 ---
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (call) async {
            switch (call.method) {
              case 'read':
                final args = call.arguments as Map<Object?, Object?>;
                return secureStore[args['key'] as String];
              case 'write':
                final args = call.arguments as Map<Object?, Object?>;
                secureStore[args['key'] as String] = args['value'] as String?;
                return null;
              case 'delete':
                final args = call.arguments as Map<Object?, Object?>;
                secureStore.remove(args['key'] as String);
                return null;
              default:
                return null;
            }
          },
        );

    // --- connectivity：offline → detail 走本地路径安静返回 ---
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('dev.fluttercommunity.plus/connectivity'),
          (call) async => <String>['none'],
        );

    // NetworkMonitor 离线：HttpClient post/get 短路（从不真实触网）
    final monitor = NetworkMonitorService.to;
    monitor.dispose();
    monitor.init();
    serviceContainer.put<NetworkMonitorService>(monitor);
    await Future<void>.delayed(Duration.zero);

    // --- sqflite：库不可达语义（query 永远空、写零行），同矩阵 harness ---
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.davidmartos96.sqflite_sqlcipher'),
          (call) async {
            switch (call.method) {
              case 'openDatabase':
                return 1;
              case 'query':
                return <String, dynamic>{
                  'columns': <String>[],
                  'rows': <List<Object?>>[],
                };
              case 'databaseExists':
                return true;
              case 'insert':
                return 0;
              case 'update':
              case 'delete':
                return 0;
              case 'execute':
              case 'closeDatabase':
                return null;
              case 'getDatabasePath':
              case 'getDatabasesPath':
                return '/tmp/imboy_gate_test';
              case 'batch':
                return <int>[];
              default:
                return null;
            }
          },
        );
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          null,
        );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('dev.fluttercommunity.plus/connectivity'),
          null,
        );
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.davidmartos96.sqflite_sqlcipher'),
          null,
        );
    await StorageService.to.remove(Keys.currentUid);
  });

  tearDownAll(() {
    serviceContainer.clear();
  });

  GroupModel buildGroup() => GroupModel(
    groupId: 1001,
    type: 2,
    joinLimit: 1,
    contentLimit: 1,
    ownerUid: 90001,
    creatorUid: 90001,
    memberMax: 500,
    memberCount: 3,
    title: '矩阵测试群',
    createdAt: 0,
  );

  /// 注入固定 role 的群详情页。
  Future<void> pumpPage(WidgetTester tester, {required int role}) async {
    tester.view.devicePixelRatio = 1.0;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(() {
      tester.view.resetDevicePixelRatio();
      tester.view.resetPhysicalSize();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          groupDetailProvider.overrideWith(
            () => FixedStateMatrixNotifier(
              GroupDetailState(role: role, memberCount: 3, group: buildGroup()),
            ),
          ),
        ],
        child: TranslationProvider(
          child: MaterialApp(
            builder: AppLoading.init(),
            home: GroupDetailPage(
              groupId: '1001',
              title: '矩阵测试群',
              memberCount: 3,
            ),
          ),
        ),
      ),
    );
    // 首帧（含 initData postFrameCallback 入队）+ 冲刷 initData 微任务链
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  }

  Future<void> unmount(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox.shrink());
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  /// 编辑入口 = 信息卡外层 CellPressable（整卡可点进编辑）。
  /// 简介为空时卡内只有这一个 CellPressable。
  CellPressable entryPressable(WidgetTester tester) =>
      tester.widget<CellPressable>(
        find
            .descendant(
              of: find.byType(GroupInfoCard),
              matching: find.byType(CellPressable),
            )
            .first,
      );

  Finder cardChevron() => find.descendant(
    of: find.byType(GroupInfoCard),
    matching: find.byIcon(CupertinoIcons.chevron_right),
  );

  group('G-06 群编辑入口角色门（对齐后端 IS_OWNER_OR_VICE_OWNER）', () {
    testWidgets('owner(4)：编辑入口可用（onTap 挂着 + 编辑箭头可见）', (tester) async {
      await pumpPage(tester, role: 4);

      expect(entryPressable(tester).onTap, isNotNull, reason: '群主编辑入口可点击');
      expect(cardChevron(), findsOneWidget, reason: '群主可见编辑箭头');
      await unmount(tester);
    });

    testWidgets('vice(5)：编辑入口可用（onTap 挂着 + 编辑箭头可见）', (tester) async {
      await pumpPage(tester, role: 5);

      expect(entryPressable(tester).onTap, isNotNull, reason: '副群主编辑入口可点击');
      expect(cardChevron(), findsOneWidget, reason: '副群主可见编辑箭头');
      await unmount(tester);
    });

    testWidgets('member(1)：编辑入口置灰——onTap 为 null + 编辑箭头隐藏', (tester) async {
      await pumpPage(tester, role: 1);

      expect(
        entryPressable(tester).onTap,
        isNull,
        reason: '普通成员编辑入口必须置灰（后端 BE-P2-2 假成功的客户端防线）',
      );
      expect(cardChevron(), findsNothing, reason: '非管理角色不可见编辑箭头');
      await unmount(tester);
    });

    testWidgets('guest(2)：同 member——入口置灰 + 箭头隐藏', (tester) async {
      await pumpPage(tester, role: 2);

      expect(entryPressable(tester).onTap, isNull, reason: '嘉宾编辑入口必须置灰');
      expect(cardChevron(), findsNothing, reason: '嘉宾不可见编辑箭头');
      await unmount(tester);
    });

    testWidgets('admin(3)：置灰——群资料编辑仅 owner/vice（后端口径）', (tester) async {
      await pumpPage(tester, role: 3);

      expect(
        entryPressable(tester).onTap,
        isNull,
        reason: '管理员(3)不在后端 IS_OWNER_OR_VICE_OWNER 内，编辑入口置灰',
      );
      await unmount(tester);
    });

    testWidgets('role=0（未加载/未知）：安全默认置灰', (tester) async {
      await pumpPage(tester, role: 0);

      expect(
        entryPressable(tester).onTap,
        isNull,
        reason: '角色未加载时安全默认拒绝（与矩阵1 解散/退出安全默认口径一致）',
      );
      await unmount(tester);
    });
  });

  group('G-06 点击守卫契约（GroupInfoCard.canEdit 行为半边）', () {
    Widget wrap(Widget child) => TranslationProvider(
      child: MaterialApp(home: Scaffold(body: child)),
    );

    testWidgets('canEdit=false：点击卡片不外抛 onTap（点击守卫）', (tester) async {
      var editTaps = 0;
      await tester.pumpWidget(
        wrap(
          GroupInfoCard(
            group: buildGroup(),
            onTap: () => editTaps++,
            canEdit: false,
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.text('矩阵测试群'));
      await tester.pump();

      expect(editTaps, 0, reason: '置灰入口点击不得发起编辑（点击守卫，防御 role 刷新竞态）');
      expect(find.byIcon(CupertinoIcons.chevron_right), findsNothing);
    });

    testWidgets('canEdit=true：点击卡片外抛 onTap（owner/vice 出口不回归）', (tester) async {
      var editTaps = 0;
      await tester.pumpWidget(
        wrap(
          GroupInfoCard(
            group: buildGroup(),
            onTap: () => editTaps++,
            canEdit: true,
          ),
        ),
      );
      await tester.pump();

      await tester.tap(find.text('矩阵测试群'));
      await tester.pump();

      expect(
        editTaps,
        1,
        reason: 'owner/vice 编辑入口点击外抛 onTap（进编辑导航由 0017 回归钉死）',
      );
      expect(find.byIcon(CupertinoIcons.chevron_right), findsOneWidget);
    });
  });
}
