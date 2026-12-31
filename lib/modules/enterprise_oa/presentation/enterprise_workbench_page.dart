import 'package:go_router/go_router.dart';
import 'package:imboy/config/local_oa_fixture.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart' show Theme;
import 'package:imboy/component/ui/resource_entry_tile.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/component/web_view.dart';

import '../data/oa_bridge_auth_code.dart';
import '../enterprise_oa_runtime_config.dart';
// ApiOaSsoIssueLauncher（SSO 签发出口）定义于 oa_tab_page.dart。
import 'oa_tab_page.dart' show ApiOaSsoIssueLauncher;

/// 企业工作台页：资源入口 + 应用联调入口。
///
/// 产品裁决（2026-10-17）：不再展示 OA 应用列表（「办公」入口），工作台
/// 只保留「应用」联调入口；已登记 OA 应用仍服务于桥 getAuthCode 按需签发。
class EnterpriseWorkbenchPage extends StatelessWidget {
  const EnterpriseWorkbenchPage({
    super.key,
    required this.entries,
    required this.accountKey,
    required this.organizationId,
    this.resourceEntries = const [],
  });
  final List<EnterpriseOaRuntimeConfig> entries;
  final String accountKey;
  final String organizationId;
  final List<Widget> resourceEntries;

  /// 应用入口联调页，点击后经应用内 WebView 打开；imboy.pub 域名会自动挂
  /// imboyJSBridge 通道（见 component/web_view.dart）。
  static const String appsUrl = 'https://imboy.pub/test_oa.html';

  /// 桥 getAuthCode 注入实现：用实例内已登记 OA 应用按需签发一次性
  /// code（仅 H5 主动调用时发生；打开页面不预取）。定位修订（2026-10-12）：
  /// organization 不参与授权，签发不携带企业字段。
  Future<ImboyBridgeAuthCode> _issueBridgeAuthCode(String? applicationKey) {
    return OaBridgeAuthCodeService(issue: ApiOaSsoIssueLauncher().launch)
        .getAuthCode(entries: entries, applicationKey: applicationKey);
  }

  Future<void> _openApps(BuildContext context) async {
    await Navigator.of(context).push(
      CupertinoPageRoute<dynamic>(
        builder: (_) => WebViewPage(
          LocalOaFixture.entry(appsUrl),
          t.enterpriseOa.apps,
          allowOaDevicePermissions: !LocalOaFixture.requested,
          oaAuthCodeHandler: _issueBridgeAuthCode,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.regular),
          children: [
            _GroupedSection(
              children: [
                ...resourceEntries,
                // G-8（ADR-000-15 属主拍板 2026-12-03）：OA 入站登录入口随
                // Android-only 平台门移除而全平台放开（FL09）；仍按
                // inboundLoginEnabled fail-closed 过滤，未配置部署自然不渲染。
                // Web 上工作台 entries 由壳层发现门控恒空（T02 §A.3 独立面），
                // 本入口在 Web 依旧经 entries 为空而隐藏，/oa/login 路由直达。
                for (final entry in entries.where((e) => e.inboundLoginEnabled))
                  ResourceEntryTile(
                    title: t.enterpriseOa.confirmLink,
                    icon: CupertinoIcons.person_crop_circle,
                    onTap: () => context.push('/oa/login', extra: entry),
                  ),
                ResourceEntryTile(
                  key: const ValueKey('workbench-apps-entry'),
                  title: t.enterpriseOa.apps,
                  icon: CupertinoIcons.square_grid_2x2,
                  onTap: () => _openApps(context),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// P2-01/P2-05/D04 统一分组容器：背景/圆角/边距与
/// `CupertinoListSection.insetGrouped` 同 token 同节奏，但**高度由子项
/// 自然收缩**——insetGrouped 的固定 margin/divider 会把全不可见的子项
///（如 CS 入口 gate 隐藏后的 SizedBox.shrink）仍撑出一个空壳卡；此处
/// Column 在全 shrink 子项下高度为 0，容器无视觉残留。
/// 可见性判定仍留在子 widget 的既有 gate 内，本容器不复制权限规则。
class _GroupedSection extends StatelessWidget {
  const _GroupedSection({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      // insetGrouped 的同款组间距节奏。
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.small),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: AppRadius.borderRadiusMedium,
        ),
        child: Column(children: children),
      ),
    );
  }
}
