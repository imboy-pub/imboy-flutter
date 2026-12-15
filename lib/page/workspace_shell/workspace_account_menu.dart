/// T8 (WP5) — Workspace 壳全局区「账户 Sheet」（顶栏右侧 / 侧栏底部账户入口）
///
/// 形态（2026-08-31 UX 收敛二轮，用户拍板 T1+A1）：
/// 半屏 modal sheet 而非路由页面——上滑即返回，根除「个人资料无返回键」
/// 问题（此前 push 的 MinePage 是 tab 根页设计，无返回键）。
/// 与 personal 模式「我的」页差异化：不搬运钱包/红包等个人社交内容，
/// 身份卡展示「我在当前工作区的角色」，并内置工作区切换列表。
///
/// 结构：
/// - 身份卡：头像 / 昵称 / ID + 当前工作区角色徽标（Owner/Member/Guest，
///   经 workspaceMembersProvider 匹配当前 uid；未命中不显示）
/// - 工作区列表：当前项高亮，点击即切换（Slack You 页同构）
/// - 动作：编辑个人资料(/personal_info) / 我的收藏 / 设置
/// - 企业动作：加入企业（/organization/picker?autoJoin=1，§5.1）
///   （双入口常驻，单工作区用户亦可发起）
/// - 底部：工作模式（二级 ActionSheet） / 退出登录（destructive）
library;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:imboy/service/explicit_web_logout.dart';
import 'package:imboy/config/routes.dart';

import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/component/helper/func.dart' show avatarImageProvider;
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/domain/organization_models.dart';
import 'package:imboy/modules/organization/infrastructure/current_organization_store.dart';
import 'package:imboy/modules/organization/presentation/organization_routes.dart';
import 'package:imboy/page/chat_shell/experience_provider.dart';
import 'package:imboy/page/workspace/workspace_data_providers.dart';
import 'package:imboy/page/workspace/workspace_view_widgets.dart'
    show WorkspaceRoleBadge;
import 'package:imboy/page/workspace_shell/single_workspace_display.dart';
import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';

/// 全局区账户按钮：点击弹出账户 Sheet（顶栏右侧 / 侧栏底部复用）。
class WorkspaceAccountButton extends ConsumerWidget {
  const WorkspaceAccountButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // APP-M02：右上角不再展示当前用户头像，统一换中性账户图标；
    // 普通工作区壳无「我」tab，本按钮仍是设置/退出登录唯一入口，
    // 故保留入口只去头像化（key 不变，测试与语义均不受影响）。
    return CupertinoButton(
      key: const ValueKey('workspace-shell-account-entry'),
      padding: EdgeInsets.zero,
      minimumSize: const Size(44, 44),
      onPressed: () => _openAccountSheet(context, ref),
      child: Semantics(
        label: context.t.account.account,
        child: Icon(
          CupertinoIcons.person_crop_circle,
          size: 24,
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.darkTextPrimary
              : AppColors.lightTextPrimary,
        ),
      ),
    );
  }

  static String _initialOf(String? nickname, String? account) {
    final n = nickname ?? '';
    if (n.isNotEmpty) return n.substring(0, 1);
    final a = account ?? '';
    if (a.isNotEmpty) return a.substring(0, 1);
    return '?';
  }
}

/// 全局区工作区切换 chip：左上角常驻（2026-08-31 三轮收敛：恢复切换入口
/// 可见性——只藏在账户 Sheet 里用户找不到）。Slack / Notion 惯例位：
/// 左上 = 上下文（图标 + 名称 + 下箭头）。
///
/// 本地企业指针（当前登录账号）。无存储环境（widget 测试）返回 null；
/// 调用方各自回落：chip 回落工作区名，账户 Sheet 的企业区整块不渲染。
Organization? currentOrgOrNull() {
  try {
    final uid = UserRepoLocal.to.currentUid;
    if (uid.isEmpty) return null;
    return CurrentOrganizationStore.forAccount(uid).value;
  } on Object {
    return null;
  }
}

/// 计划 §5.1：工作区切换在企业上下文内部——有当前企业时只列该企业的
/// 工作区（不放行个人域、也不混入其他企业）；无当前企业（个人域模式）
/// 保持既有全量行为，通用默认行为不回归。
List<WorkspaceModel> _scopedWorkspaces(
  List<WorkspaceModel> all,
  Organization? org,
) {
  if (org == null || org.id.isEmpty) return all;
  return all.where((ws) => ws.belongsToOrg(org.id)).toList(growable: false);
}

/// GZAPP-04 G9（§5.1「切换企业」）：chip 语义升级为企业 chip——点击打开
/// 企业选择器（/organization/picker，数据源 Organization membership）；
/// 展示名当前企业优先（本地指针），无指针回落当前工作区名。
class WorkspaceSwitcherChip extends ConsumerWidget {
  const WorkspaceSwitcherChip({super.key, this.personal = false});

  final bool personal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final theme = Theme.of(context);
    final current = personal
        ? null
        : ref.watch(workspaceShellProvider.select((s) => s.current));
    final org = personal ? null : currentOrgOrNull();
    final label = personal
        ? t.workspace.experienceModePersonal
        : (org != null && org.name.isNotEmpty)
        ? org.name
        : (current?.name ?? t.workspace.pickerTitle);
    return CupertinoButton(
      key: const ValueKey('workspace-shell-switcher'),
      padding: EdgeInsets.zero,
      minimumSize: const Size(44, 44),
      onPressed: () => context.push(kOrganizationPickerPath),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 150),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              personal
                  ? CupertinoIcons.person_crop_circle
                  : CupertinoIcons.building_2_fill,
              size: 17,
              color: theme.colorScheme.onSurface,
            ),
            AppSpacing.horizontalTiny,
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            AppSpacing.horizontalTiny,
            Icon(
              CupertinoIcons.chevron_down,
              size: 12,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _openAccountSheet(BuildContext context, WidgetRef ref) {
  final logoutAction = ExplicitWebLogoutAction();
  return showModalBottomSheet<void>(
    context: context,
    useSafeArea: true,
    // 多工作区时列表可能超屏：受控高度 + 内部滚动
    isScrollControlled: true,
    showDragHandle: false,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (sheetContext) =>
        _WorkspaceAccountSheet(logoutAction: logoutAction),
  );
}

/// 账户 Sheet 本体（消费壳状态与成员数据，非路由——滑掉即返回）。
class _WorkspaceAccountSheet extends ConsumerWidget {
  const _WorkspaceAccountSheet({required this.logoutAction});

  final ExplicitWebLogoutAction logoutAction;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final shell = ref.watch(workspaceShellProvider);
    final user = ref.watch(currentUserProvider);
    final current = shell.current;
    final myRole = _myRole(ref, current?.id ?? '', user?.uid ?? '');
    // T28：单工作区确认时隐藏工作区切换列表与创建入口（未确认/加载/
    // 失败一律保留，保守退路；见 single_workspace_display.dart）。
    final singleWorkspace = ref.watch(singleWorkspaceDisplayProvider).isActive;

    return SafeArea(
      top: false,
      // 内容（工作区列表 + 动作行）可能超一屏：包一层滚动，不足一屏时
      // 收缩贴合、超屏时滚动，而不是 Column 底部溢出。
      child: SingleChildScrollView(
        padding: AppSpacing.allRegular,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _IdentityCard(
              nickname: user?.nickname ?? '',
              account: user?.account ?? '',
              avatar: user?.avatar ?? '',
              role: myRole,
            ),
            // 工作区列表：当前项高亮，点击即切换（按当前企业收敛，见
            // _scopedWorkspaces）；单工作区确认时整块隐藏（T28）。
            if (!singleWorkspace) ...[
              AppSpacing.verticalSmall,
              _WorkspaceList(
                workspaces: _scopedWorkspaces(
                  shell.workspaces,
                  currentOrgOrNull(),
                ),
                currentId: shell.currentWorkspaceId,
                onSelect: (wsId) {
                  Navigator.pop(context);
                  ref
                      .read(workspaceShellProvider.notifier)
                      .selectWorkspace(wsId);
                },
              ),
            ],
            AppSpacing.verticalSmall,
            _OrganizationEntries(
              org: currentOrgOrNull(),
              workspaceRole: myRole,
            ),
            _SheetActionTile(
              icon: CupertinoIcons.person_crop_circle,
              label: t.account.profile,
              onTap: () => _popAndPush(context, '/personal_info'),
            ),
            _SheetActionTile(
              icon: CupertinoIcons.star_fill,
              label: t.main.myFavorites,
              onTap: () => _popAndPush(context, '/favorites'),
            ),
            _SheetActionTile(
              icon: CupertinoIcons.gear,
              label: t.main.setting,
              onTap: () => _popAndPush(context, '/mine/setting'),
            ),
            const Divider(height: AppSpacing.xLarge),
            // 创建/加入工作区双入口（T1.1：断头入口收编进账户 Sheet，
            // 单工作区用户也能从这里发起创建或加入）；T28 单工作区确认
            // 时创建入口隐藏（加入企业入口保留，属企业级动作）。
            if (!singleWorkspace)
              _SheetActionTile(
                key: const ValueKey('workspace-account-sheet-create-entry'),
                icon: CupertinoIcons.rectangle_stack_badge_plus,
                label: t.workspace.createEntry,
                onTap: () => _popAndPush(context, '/workspace/create'),
              ),
            // 计划 §5.1：「加入工作区」改为真正的「加入企业」——文案与行为
            // 同时换（禁止只替换文案后仍走工作区码）；落到企业邀请码加入动作。
            _SheetActionTile(
              key: const ValueKey('workspace-account-sheet-join-entry'),
              icon: CupertinoIcons.person_crop_circle_badge_plus,
              label: t.organization.picker.joinEnterprise,
              onTap: () =>
                  _popAndPush(context, '$kOrganizationPickerPath?autoJoin=1'),
            ),
            // 工作模式直达切换（镜像 MinePage 同名入口：只有两种模式，
            // 点「切换到个人」直接切，免二次弹层）
            _SheetActionTile(
              icon: CupertinoIcons.person_circle,
              label: t.workspace.switchToPersonal,
              onTap: () => unawaited(
                _switchExperience(ProductExperience.personal, context, ref),
              ),
            ),
            _SheetActionTile(
              icon: CupertinoIcons.square_arrow_right,
              label: t.account.logOut,
              isDestructive: true,
              onTap: () => unawaited(_logout(context, logoutAction)),
            ),
          ],
        ),
      ),
    );
  }

  /// 当前用户在当前工作区的角色；列表未命中（加载中/越页）→ null 不显示。
  WorkspaceMemberRole? _myRole(WidgetRef ref, String wsId, String uid) {
    if (wsId.isEmpty || uid.isEmpty) return null;
    return ref
        .watch(workspaceMembersProvider(wsId))
        .whenOrNull(
          data: (page) {
            for (final m in page.list) {
              if (m.userId == uid) return m.role;
            }
            return null;
          },
        );
  }

  static void _popAndPush(BuildContext context, String location) {
    Navigator.pop(context);
    context.push(location);
  }

  /// 退出登录：镜像设置页 `_handleLogout`（确认弹窗 → quitLogin → /welcome）。
  ///
  /// 此前误接 `/logout_account`（注销账号页）——`t.account.logOut`（退出登录）
  /// 与 `logoutAccount`（注销账号）是两个语义，本入口绝不能走注销流程。
  /// router/navigator 在 quitLogin **之前**捕获：quitLogin 清全局状态后
  /// sheet widget 可能已随监听器重建，再经 context 取会撞 unmounted。
  static Future<void> _logout(
    BuildContext context,
    ExplicitWebLogoutAction action,
  ) async {
    if (!kIsWeb) return _logoutNative(context);
    final router = GoRouter.of(context);
    final navigator = Navigator.of(context);
    final originalRoute = ModalRoute.of(context);
    if (await action.run(
      isMounted: () => context.mounted,
      confirm: () => confirmExplicitWebLogout(context),
      onFailure: () => AppLoading.showToast(context.t.common.logoutFailed),
    )) {
      if (originalRoute is PopupRoute && originalRoute.isActive) {
        navigator.removeRoute(originalRoute);
      }
      router.go(AppRoutes.signIn);
    }
  }

  static Future<void> _logoutNative(BuildContext context) async {
    final t = context.t;
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (dialogContext) => CupertinoAlertDialog(
        title: Text(t.account.logOut),
        content: Text(t.account.areYouSureLogOut),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(t.common.buttonCancel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(t.common.buttonConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final router = GoRouter.of(context);
    final navigator = Navigator.of(context);
    await UserRepoLocal.to.quitLogin();
    // go 不会收掉非路由的 modal sheet，先关 sheet 再跳
    navigator.pop();
    router.go('/welcome');
  }

  /// 工作模式一键切换（本机首页偏好，可逆无损）。
  ///
  /// select 成功后 watch provider 的 ChatShellBootstrap 自动切壳，再收掉
  /// 账户 sheet（全程用 sheet 自己的 context，不提前 pop——context 关闭
  /// 即 unmount，先关会导致 select 被 mounted 守卫拦截，见设置页镜像实现）。
  static Future<void> _switchExperience(
    ProductExperience target,
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      await ref.read(productExperienceProvider.notifier).select(target);
      if (context.mounted) Navigator.pop(context);
    } catch (_) {
      if (context.mounted) {
        AppLoading.showError(context.t.common.settingFailedPleaseTryAgain);
      }
    }
  }
}

/// 身份卡：头像 + 昵称/ID + 工作区角色徽标。
class _IdentityCard extends StatelessWidget {
  final String nickname;
  final String account;
  final String avatar;
  final WorkspaceMemberRole? role;

  const _IdentityCard({
    required this.nickname,
    required this.account,
    required this.avatar,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundImage: avatar.isNotEmpty
              ? avatarImageProvider(avatar)
              : null,
          child: avatar.isEmpty
              ? Text(
                  WorkspaceAccountButton._initialOf(nickname, account),
                  style: theme.textTheme.titleMedium,
                )
              : null,
        ),
        AppSpacing.horizontalRegular,
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      nickname.isEmpty ? account : nickname,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (role != null) ...[
                    AppSpacing.horizontalTiny,
                    WorkspaceRoleBadge(role: role!),
                  ],
                ],
              ),
              if (account.isNotEmpty)
                Text(
                  'ID: $account',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// 工作区列表：当前项高亮 + check，点击即切换（Slack You 页同构）。
class _WorkspaceList extends StatelessWidget {
  final List<WorkspaceModel> workspaces;
  final String currentId;
  final ValueChanged<String> onSelect;

  const _WorkspaceList({
    required this.workspaces,
    required this.currentId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AppSpacing.medium,
            bottom: AppSpacing.tiny,
          ),
          child: Text(
            t.workspace.switchWorkspace,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        for (final ws in workspaces)
          ListTile(
            key: ValueKey('workspace-account-sheet-ws-${ws.id}'),
            dense: true,
            title: Text(
              ws.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
            trailing: ws.id == currentId
                ? Icon(
                    CupertinoIcons.check_mark,
                    color: theme.colorScheme.primary,
                  )
                : null,
            onTap: ws.id == currentId ? null : () => onSelect(ws.id),
          ),
      ],
    );
  }
}

/// Sheet 动作行（列表项）。
/// 企业区（账户 Sheet 内的企业上下文入口）。
///
/// 无当前企业（未加入任何企业 / 本地无指针）时整块不渲染——不造假入口。
class _OrganizationEntries extends StatelessWidget {
  const _OrganizationEntries({required this.org, required this.workspaceRole});

  final Organization? org;
  final WorkspaceMemberRole? workspaceRole;

  @override
  Widget build(BuildContext context) {
    final o = org;
    if (o == null || o.id.isEmpty) return const SizedBox.shrink();
    final canManage = o.canGovern || workspaceRole == WorkspaceMemberRole.owner;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(height: AppSpacing.xLarge),
        _SheetActionTile(
          key: const ValueKey('workspace-account-sheet-org-entry'),
          icon: CupertinoIcons.building_2_fill,
          label: t.organization.home.tabOrg,
          onTap: () {
            Navigator.pop(context);
            context.push(kOrganizationHomePath);
          },
        ),
        if (canManage)
          _SheetActionTile(
            key: const ValueKey('workspace-account-sheet-manage-entry'),
            icon: CupertinoIcons.slider_horizontal_3,
            label: t.organization.manage.entry,
            onTap: () {
              Navigator.pop(context);
              context.push('$kOrganizationHomePath/${o.id}/manage');
            },
          ),
      ],
    );
  }
}

class _SheetActionTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isDestructive;

  const _SheetActionTile({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.isDestructive = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = isDestructive
        ? theme.colorScheme.error
        : theme.colorScheme.onSurface;
    return ListTile(
      dense: true,
      leading: Icon(icon, size: 20, color: color),
      title: Text(
        label,
        style: theme.textTheme.bodyMedium?.copyWith(color: color),
      ),
      trailing: const Icon(CupertinoIcons.chevron_right, size: 14),
      onTap: onTap,
    );
  }
}
