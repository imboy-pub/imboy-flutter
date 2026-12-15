/// T9 (WP5) — Workspace Overview 视图（导航枢纽，§4.2 IA）
///
/// 区块（后端 overview 端点有什么就展示什么）：
/// - 资源摘要：projects / groups / channels 计数（点击跳对应导航）
/// - Channel 置顶内容：overview 契约未提供 → 空态说明（I12：不聚合
///   Group Notice，Group 公告只属于群）
/// - 最近文件：overview 契约未提供 → 空态说明（附件在各频道内查看）
/// - 成员预览：member_preview（头像 + 昵称 + 角色徽标）
library;

import 'package:imboy/app_core/feature_flags/feature_revision_provider.dart';

import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/feature_keys.dart';
import 'package:imboy/component/helper/func.dart' show avatarImageProvider;
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/page/workspace/workspace_data_providers.dart';
import 'package:imboy/page/workspace/workspace_view_widgets.dart';
import 'package:imboy/page/workspace/workspace_projects_page.dart';
import 'package:imboy/page/workspace/workspace_groups_page.dart';
import 'package:imboy/page/workspace/workspace_channels_page.dart';
import 'package:imboy/page/workspace_shell/single_workspace_display.dart';
import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

class WorkspaceOverviewPage extends ConsumerWidget {
  const WorkspaceOverviewPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(featureRevisionProvider);
    final ws = ref.watch(currentWorkspaceProvider);
    final wsId = ws?.id ?? '';
    if (wsId.isEmpty) {
      return WorkspaceEmptyView(
        icon: CupertinoIcons.chart_bar_alt_fill,
        title: t.workspace.overviewTitle,
        subtitle: t.workspace.emptyNoWorkspace,
      );
    }
    final overview = ref.watch(workspaceOverviewProvider(wsId));
    return overview.when(
      loading: () => const WorkspaceLoadingView(),
      error: (e, _) => WorkspaceErrorView(
        message: workspaceErrorMessage(e),
        onRetry: () => ref.invalidate(workspaceOverviewProvider(wsId)),
      ),
      data: (data) => _OverviewBody(wsId: wsId, data: data),
    );
  }
}

class _OverviewBody extends ConsumerWidget {
  final EntityId wsId;
  final WorkspaceOverview data;

  const _OverviewBody({required this.wsId, required this.data});

  void _openResource(BuildContext context, String title, Widget page) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(title)),
          body: page,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(featureRevisionProvider);
    final theme = Theme.of(context);
    final ws = ref.watch(currentWorkspaceProvider);
    return ListView(
      padding: AppSpacing.allRegular,
      children: [
        // 当前工作区卡片（T1：切换器退出顶栏后的概览页兜底入口）。
        // T28：单工作区确认时隐藏（未确认/失败一律保留，保守退路）。
        if (ws != null && !ref.watch(singleWorkspaceDisplayProvider).isActive)
          _WorkspaceSwitchCard(ws: ws),
        AppSpacing.verticalSmall,
        WorkspaceSectionCard(
          title: t.workspace.overviewResources,
          child: Row(
            children: [
              // 计划 §5.3：project 关闭时资源摘要不显示「项目」卡片
              // （与壳导航同一个 feature 键；直达 route 由 RouteFeatureGuard 拦截）
              if (AppFeatureRegistry.isEnabled(FeatureKeys.project))
                Expanded(
                  child: _CountTile(
                    key: const ValueKey('workspace-overview-projects'),
                    icon: CupertinoIcons.folder,
                    count: data.projectCount,
                    label: t.workspace.navProjects,
                    onTap: () => _openResource(
                      context,
                      t.workspace.navProjects,
                      const WorkspaceProjectsPage(),
                    ),
                  ),
                ),
              Expanded(
                child: _CountTile(
                  key: const ValueKey('workspace-overview-groups'),
                  icon: CupertinoIcons.person_2,
                  count: data.groupCount,
                  label: t.workspace.navGroups,
                  onTap: () => _openResource(
                    context,
                    t.workspace.navGroups,
                    const WorkspaceGroupsPage(),
                  ),
                ),
              ),
              Expanded(
                child: _CountTile(
                  key: const ValueKey('workspace-overview-channels'),
                  icon: CupertinoIcons.antenna_radiowaves_left_right,
                  count: data.channelCount,
                  label: t.workspace.navChannels,
                  onTap: () => _openResource(
                    context,
                    t.workspace.navChannels,
                    const WorkspaceChannelsPage(),
                  ),
                ),
              ),
            ],
          ),
        ),
        AppSpacing.verticalRegular,
        WorkspaceSectionCard(
          title: t.workspace.overviewPinnedContent,
          child: _pinnedEmptyHint(theme: theme),
        ),
        AppSpacing.verticalRegular,
        WorkspaceSectionCard(
          title: t.workspace.overviewRecentFiles,
          child: Text(
            t.workspace.overviewRecentFilesEmpty,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        AppSpacing.verticalRegular,
        WorkspaceSectionCard(
          title: t.workspace.membersTitle,
          // Members 退出五项导航后的唯一入口（治理低频 → 收进 Overview）
          trailing: TextButton(
            key: const ValueKey('workspace-overview-members-all'),
            onPressed: () => context.push('/workspace/members'),
            child: Text(t.workspace.membersViewAll),
          ),
          child: _MemberPreview(members: data.memberPreview),
        ),
      ],
    );
  }

  Widget _pinnedEmptyHint({required ThemeData theme}) {
    // I12：Channel 置顶区块只承载频道置顶帖；Group Notice 不聚合进来。
    return Text(
      t.workspace.overviewPinnedEmpty,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }
}

/// 当前工作区卡片：点击进入「我的工作区」切换页（T1 收敛后的概览页兜底入口）。
class _WorkspaceSwitchCard extends StatelessWidget {
  final WorkspaceModel ws;

  const _WorkspaceSwitchCard({required this.ws});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      key: const ValueKey('workspace-overview-switcher'),
      borderRadius: BorderRadius.circular(AppSpacing.regular),
      onTap: () => context.push('/workspace'),
      child: Container(
        padding: AppSpacing.allMedium,
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.regular),
        ),
        child: Row(
          children: [
            Icon(
              CupertinoIcons.square_grid_2x2,
              size: 20,
              color: theme.colorScheme.primary,
            ),
            AppSpacing.horizontalSmall,
            Expanded(
              child: Text(
                ws.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(
              CupertinoIcons.chevron_right,
              size: 14,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}

/// 资源计数瓦片（点击切换到对应导航目的地）。
class _CountTile extends StatelessWidget {
  final IconData icon;
  final int count;
  final String label;
  final VoidCallback onTap;

  const _CountTile({
    super.key,
    required this.icon,
    required this.count,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.small),
      child: Padding(
        padding: AppSpacing.allMedium,
        child: Column(
          children: [
            Icon(icon, size: 24, color: theme.colorScheme.primary),
            AppSpacing.verticalSmall,
            Text(
              count.toString(),
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            AppSpacing.verticalTiny,
            Text(
              label,
              // 计数副标签：脚注档 footnote（13px）
              style: TextStyle(
                fontSize: FontSizeType.footnote.size,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MemberPreview extends StatelessWidget {
  final List<WorkspaceMemberModel> members;

  const _MemberPreview({required this.members});

  @override
  Widget build(BuildContext context) {
    if (members.isEmpty) {
      return Text(
        t.workspace.membersEmpty,
        style: Theme.of(context).textTheme.bodySmall
            ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
      );
    }
    return Wrap(
      spacing: AppSpacing.regular,
      runSpacing: AppSpacing.small,
      children: [
        for (final m in members.take(8))
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: AppColors.primaryLight,
                backgroundImage: m.avatar.isNotEmpty
                    ? avatarImageProvider(m.avatar)
                    : null,
                child: m.avatar.isEmpty
                    ? Text(
                        m.nickname.isEmpty ? '?' : m.nickname.substring(0, 1),
                        // 头像占位字：超小档 tiny（10px）
                        style: TextStyle(
                          fontSize: FontSizeType.tiny.size,
                          color: AppColors.onPrimaryContainer,
                        ),
                      )
                    : null,
              ),
              AppSpacing.horizontalSmall,
              Flexible(
                child: Text(
                  m.nickname.isEmpty ? m.account : m.nickname,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              AppSpacing.horizontalTiny,
              WorkspaceRoleBadge(role: m.role),
            ],
          ),
      ],
    );
  }
}
