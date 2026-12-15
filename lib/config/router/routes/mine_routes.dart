library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart' show Theme, ThemeMode;
import 'package:feedback/feedback.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/config/routes.dart';
import 'package:imboy/store/model/feedback_model.dart';

import '../barrel/pages_barrel.dart';

List<RouteBase> mineRoutes() => [
  // ==================== 个人中心相关 ====================
  GoRoute(
    path: AppRoutes.mine,
    name: 'mine',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const MinePage()),
  ),
  GoRoute(
    path: '/mine/setting',
    name: 'mine_setting',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const SettingPage()),
  ),
  GoRoute(
    path: '/wallet',
    name: 'wallet',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const WalletPage()),
  ),
  GoRoute(
    path: '/billing/plans',
    name: 'billing_plans',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const PlanListPage()),
  ),
  GoRoute(
    path: '/wallet/withdraw',
    name: 'wallet_withdraw',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const WithdrawPage()),
  ),
  GoRoute(
    path: '/red_packet_send',
    name: 'red_packet_send',
    pageBuilder: (context, state) {
      final extra = state.extra as Map<String, dynamic>?;
      return CupertinoPage(
        key: state.pageKey,
        child: RedPacketSendPage(
          chatType: extra?['type'] as String? ?? 'C2C',
          toUid: extra?['to'] as String? ?? '',
        ),
      );
    },
  ),
  GoRoute(
    path: '/red_packet_detail',
    name: 'red_packet_detail',
    pageBuilder: (context, state) {
      final extra = state.extra as Map<String, dynamic>?;
      return CupertinoPage(
        key: state.pageKey,
        child: RedPacketDetailPage(
          packetId: extra?['packetId'] as String? ?? '',
        ),
      );
    },
  ),
  GoRoute(
    path: '/transfer_send',
    name: 'transfer_send',
    pageBuilder: (context, state) {
      final extra = state.extra as Map<String, dynamic>?;
      return CupertinoPage(
        key: state.pageKey,
        child: TransferSendPage(toUid: extra?['to'] as String? ?? ''),
      );
    },
  ),
  GoRoute(
    path: '/favorites',
    name: 'favorites',
    pageBuilder: (context, state) {
      // 选择模式（从聊天「收藏」附件项进入）需要 isSelect + peer；
      // 无 extra 的普通入口回退到默认（isSelect=false, peer={}）
      final extra = state.extra as Map<String, dynamic>?;
      return CupertinoPage(
        key: state.pageKey,
        child: UserCollectPage(
          isSelect: extra?['isSelect'] as bool? ?? false,
          peer: (extra?['peer'] as Map?)?.cast<String, String>() ?? const {},
        ),
      );
    },
  ),
  GoRoute(
    path: '/denylist',
    name: 'denylist',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: DenylistPage()),
  ),
  GoRoute(
    path: '/mine/appeal',
    name: 'appeal',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const AppealPage()),
  ),
  GoRoute(
    path: '/storage_space',
    name: 'storage_space',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: StorageSpacePage()),
  ),
  GoRoute(
    path: '/devices',
    name: 'devices',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const UserDevicePage()),
  ),
  GoRoute(
    path: '/settings',
    name: 'settings',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: SettingPage()),
  ),
  GoRoute(
    path: '/account_security',
    name: 'account_security',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const AccountSecurityPage()),
  ),
  GoRoute(
    path: '/language',
    name: 'language',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const LanguagePage()),
  ),
  GoRoute(
    path: '/dark_model',
    name: 'dark_model',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const DarkModelPage()),
  ),
  GoRoute(
    path: '/font_size',
    name: 'font_size',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const FontSizePage()),
  ),
  GoRoute(
    path: '/logout_account',
    name: 'logout_account',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const LogoutAccountPage()),
  ),
  GoRoute(
    path: '/e2ee_key_recovery',
    name: 'e2ee_key_recovery',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const E2EEKeyRecoveryPage()),
  ),
  GoRoute(
    path: '/e2ee_backup_export',
    name: 'e2ee_backup_export',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const E2EEBackupExportPage()),
  ),
  GoRoute(
    path: '/e2ee_backup_import',
    name: 'e2ee_backup_import',
    pageBuilder: (context, state) {
      final extra = state.extra as Map<String, dynamic>? ?? {};
      final initialFilePath = extra['initialFilePath'] as String?;
      return CupertinoPage(
        key: state.pageKey,
        child: E2EEBackupImportPage(initialFilePath: initialFilePath),
      );
    },
  ),
  GoRoute(
    path: '/change_password',
    name: 'change_password',
    pageBuilder: (context, state) =>
        CupertinoPage(key: state.pageKey, child: const ChangePasswordPage()),
  ),
  GoRoute(
    path: '/feedback',
    name: 'feedback',
    // 注：第三方 feedback 包的标注工具条里「截图」「涂鸦」显示成竖排单字，
    // 曾误判为大字号导致（QA#53），实测**标准字号下完全一样** ——
    // 是该库侧栏固定宽度（~40pt）放不下中文两字，与字号缩放无关。
    // 试过用 MediaQuery.withNoTextScaling 包裹，无效，已回退。
    // 真要修得改该库的图标/文案，成本远超收益，暂记为已知第三方限制。
    pageBuilder: (context, state) => CupertinoPage(
      key: state.pageKey,
      child: Builder(
        builder: (context) {
          final theme = Theme.of(context);
          // 插件会注入自己的 Theme，页面仍沿用 App 的颜色及字体。
          final page = Theme(data: theme, child: const FeedbackPage());
          return BetterFeedback(
            mode: FeedbackMode.navigate,
            themeMode: theme.brightness == Brightness.dark
                ? ThemeMode.dark
                : ThemeMode.light,
            theme: FeedbackThemeData(
              brightness: theme.brightness,
              colorScheme: theme.colorScheme,
              feedbackSheetColor: theme.colorScheme.surface,
              background: theme.scaffoldBackgroundColor,
              activeFeedbackModeColor: theme.colorScheme.primary,
              bottomSheetDescriptionStyle: theme.textTheme.bodyMedium!,
              bottomSheetTextInputStyle: theme.textTheme.bodyLarge!,
            ),
            child: page,
          );
        },
      ),
    ),
    routes: [
      GoRoute(
        path: '/detail/:feedbackId',
        name: 'feedback_detail',
        pageBuilder: (context, state) {
          // 路由位置本身携带 feedbackId，extra 仅作首帧优化。
          // Web 端 go_router 会把不可 JSON 序列化的 extra 丢弃（或恢复为
          // Map），刷新、浏览器历史导航、弹窗引起路由重建时 extra 可能
          // 为 null；此时由页面按 feedbackId 从列表缓存/接口恢复，不能
          // 直接落到「页面数据不存在或已失效」占位页。
          final feedbackId = state.pathParameters['feedbackId'] ?? '';
          final rawExtra = state.extra;
          FeedbackModel? model;
          if (rawExtra is Map) {
            final raw = rawExtra['model'];
            if (raw is FeedbackModel) {
              model = raw;
            } else if (raw is Map) {
              model = FeedbackModel.fromJson(Map<String, dynamic>.from(raw));
            }
          }
          if (feedbackId.isEmpty && model == null) {
            return CupertinoPage(
              key: state.pageKey,
              child: CupertinoPageScaffold(
                child: Center(child: Text(t.common.dataNotFound)),
              ),
            );
          }
          return CupertinoPage(
            key: state.pageKey,
            child: FeedbackDetailPage(
              feedbackId: feedbackId.isNotEmpty
                  ? feedbackId
                  : model!.feedbackId,
              initialModel: model,
            ),
          );
        },
      ),
    ],
  ),
  GoRoute(
    path: '/select_region',
    name: 'select_region',
    pageBuilder: (context, state) {
      // 从 state.extra 获取参数
      final extra = state.extra as Map<String, dynamic>?;
      final parent = extra?['parent']?.toString() ?? '';
      final children = extra?['children'] as List? ?? [];
      final callback =
          extra?['callback'] as Future<bool> Function(String, String)? ??
          (a, b) async => true;
      final outCallback =
          extra?['outCallback'] as Future<bool> Function(String)? ??
          (a) async => true;

      return CupertinoPage(
        key: state.pageKey,
        child: SelectRegionPage(
          parent: parent,
          children: children,
          callback: callback,
          outCallback: outCallback,
        ),
      );
    },
  ),
];
