import 'package:cupertino_ui/cupertino_ui.dart';

import 'package:imboy/component/ui/avatar.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/domain/human_directory_models.dart';
import 'package:imboy/modules/organization/presentation/human_directory_controller.dart';
import 'package:imboy/theme/default/app_spacing.dart';

/// Member selection UI shared by enterprise group creation and invitations.
/// Its host owns the account/organization scope, eligibility and selection.
class WorkspaceEnterpriseMemberPicker extends StatelessWidget {
  const WorkspaceEnterpriseMemberPicker({
    super.key,
    required this.directory,
    required this.selectedIds,
    required this.disabledReasonFor,
    this.eligibleHintFor,
    required this.onToggle,
  });

  final HumanDirectoryController directory;
  final Set<EntityId> selectedIds;
  final String? Function(EntityId userId) disabledReasonFor;
  final String? Function(EntityId userId)? eligibleHintFor;
  final ValueChanged<EntityId> onToggle;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Padding(
        padding: AppSpacing.allRegular,
        child: ListenableBuilder(
          listenable: directory,
          builder: (context, _) {
            final scope = directory.identity;
            return CupertinoSearchTextField(
              key: ValueKey((scope?.accountKey, scope?.organizationId)),
              placeholder: context.t.common.search,
              onChanged: directory.setQuery,
            );
          },
        ),
      ),
      Expanded(
        child: ListenableBuilder(
          listenable: directory,
          builder: (context, _) {
            if (directory.isSearchMode) {
              final search = directory.search;
              return _list(
                context,
                search.items
                    .where((item) => item.isMember)
                    .map((item) => item.member)
                    .whereType<HumanDirectoryMember>()
                    .toList(),
                loading: search.loading,
                failed: search.error != null,
                hasMore: search.cursor != null && !search.endReached,
                emptyLabel: context.t.common.searchNoResults,
                loadMore: directory.loadMoreSearch,
                retry: () =>
                    directory.retrySection(HumanDirectorySectionKind.search),
              );
            }
            final members = directory.members;
            return _list(
              context,
              members.items,
              loading: members.loading,
              failed: members.error != null,
              hasMore: members.cursor != null && !members.endReached,
              emptyLabel: context.t.common.noData,
              loadMore: directory.loadMoreMembers,
              retry: () =>
                  directory.retrySection(HumanDirectorySectionKind.members),
            );
          },
        ),
      ),
    ],
  );

  Widget _list(
    BuildContext context,
    List<HumanDirectoryMember> members, {
    required bool loading,
    required bool failed,
    required bool hasMore,
    required String emptyLabel,
    required VoidCallback loadMore,
    required VoidCallback retry,
  }) {
    final Widget? footer = switch ((
      loading,
      failed,
      hasMore,
      members.isEmpty,
    )) {
      (true, _, _, _) => const Center(child: CupertinoActivityIndicator()),
      (_, true, _, _) => CupertinoButton(
        onPressed: retry,
        child: Text(context.t.common.retry),
      ),
      (_, _, true, _) => CupertinoButton(
        onPressed: loadMore,
        child: Text(context.t.common.loadMore),
      ),
      (_, _, _, true) => Center(child: Text(emptyLabel)),
      _ => null,
    };
    return ListView.builder(
      itemCount: members.length + (footer == null ? 0 : 1),
      itemBuilder: (context, index) {
        if (index == members.length) return footer!;
        final member = members[index];
        final reason = disabledReasonFor(member.userId);
        final subtitle = reason ?? eligibleHintFor?.call(member.userId);
        final selected = selectedIds.contains(member.userId);
        final toggle = reason == null ? () => onToggle(member.userId) : null;
        return Semantics(
          key: ValueKey('enterprise-picker-member-${member.userId}'),
          selected: selected,
          enabled: toggle != null,
          child: CupertinoListTile(
            leading: Avatar(imgUri: member.avatar, width: 44, height: 44),
            title: Text(member.displayName),
            subtitle: subtitle == null ? null : Text(subtitle),
            trailing: CupertinoCheckbox(
              value: selected,
              onChanged: toggle == null ? null : (_) => toggle(),
            ),
            onTap: toggle,
          ),
        );
      },
    );
  }
}
