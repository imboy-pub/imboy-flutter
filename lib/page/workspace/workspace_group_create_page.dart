/// W05（channel-group-ux-v2.2 F10/实际工作区成员选择器）：工作区建群页。
///
/// - 企业工作区使用企业目录与批量资格查询；其他工作区沿用成员 API。
/// - 创建走受理合同（manifest 能力门，W04.b/W04.d.g）：先存后发、
///   24h 派发、重放原键原载荷；capabilityMissing 且无未知意图时回落
///   键less workspace 建群（成员集语义不变，无初始名）；已有未知意图
///   绝不剥键走旧 POST。
/// - 资格查询只做提示，最终是否补齐工作区资格由服务端事务裁决。
library;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/ui/avatar.dart';
import 'package:imboy/component/ui/button.dart';
import 'package:imboy/component/ui/ios_settings_ui.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/infrastructure/organization_api.dart';
import 'package:imboy/modules/organization/presentation/human_directory_controller.dart';
import 'package:imboy/page/workspace/workspace_enterprise_member_picker.dart';
import 'package:imboy/service/creation_receipt/creation_receipt_flow.dart';
import 'package:imboy/service/creation_receipt/group_creation_receipt_service.dart';
import 'package:imboy/page/workspace/workspace_data_providers.dart';
import 'package:imboy/store/api/group_api.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

class WorkspaceGroupCreatePage extends ConsumerStatefulWidget {
  const WorkspaceGroupCreatePage({
    super.key,
    required this.workspaceId,
    this.inviteGroupId,
    this.inviteMembers,
  });

  final EntityId? inviteGroupId;
  final Future<bool> Function(List<EntityId>)? inviteMembers;

  final EntityId workspaceId;

  @override
  ConsumerState<WorkspaceGroupCreatePage> createState() =>
      _WorkspaceGroupCreatePageState();
}

class _WorkspaceGroupCreatePageState
    extends ConsumerState<WorkspaceGroupCreatePage> {
  final TextEditingController _title = TextEditingController();
  final TextEditingController _search = TextEditingController();

  List<WorkspaceMemberModel> _members = const [];
  final Set<EntityId> _selected = <EntityId>{};
  bool _loading = true;
  bool _loadError = false;
  bool _creating = false;
  late final OrganizationApi _organizationApi;
  late final HumanDirectoryController _directory;
  final _eligibility = <EntityId, GroupMemberEligibility>{};
  EntityId _organizationId = '';
  int _loadGeneration = 0;
  int? _session;
  bool _checkingEligibility = false;
  bool _eligibilityError = false;

  bool _isCurrent(int generation) =>
      mounted &&
      generation == _loadGeneration &&
      _session == UserRepoLocal.to.sessionGeneration &&
      !UserRepoLocal.to.isClearingSession;

  @override
  void initState() {
    super.initState();
    _organizationApi = OrganizationApi();
    _directory = HumanDirectoryController(dataSource: _organizationApi)
      ..addListener(_checkEligibility);
    ref.listenManual(
      currentUserProvider.select((user) => user?.uid),
      (_, _) => _loadMembers(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => _loadMembers());
  }

  @override
  void didUpdateWidget(covariant WorkspaceGroupCreatePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.workspaceId != widget.workspaceId ||
        oldWidget.inviteGroupId != widget.inviteGroupId) {
      _loadMembers();
    }
  }

  @override
  void dispose() {
    _directory.removeListener(_checkEligibility);
    _directory.dispose();
    _title.dispose();
    _search.dispose();
    super.dispose();
  }

  Future<void> _loadMembers() async {
    if (!mounted) return;
    final generation = ++_loadGeneration;
    _session = UserRepoLocal.to.sessionGeneration;
    setState(() {
      _organizationId = '';
      _creating = false;
      _members = const [];
      _selected.clear();
      _eligibility.clear();
      _eligibilityError = false;
      _checkingEligibility = false;
      _loading = true;
      _loadError = false;
    });
    try {
      final api = ref.read(workspaceApiProvider);
      final workspace = await api.detail(widget.workspaceId);
      if (!_isCurrent(generation)) return;
      if (workspace.id != widget.workspaceId) {
        throw StateError('Workspace scope could not be verified');
      }
      _organizationId = workspace.organizationId;
      if (_organizationId.isNotEmpty) {
        _directory.configure(
          accountKey: ref.read(currentUserProvider)?.uid ?? '',
          organizationId: _organizationId,
        );
        await _checkEligibility();
        return;
      }
      final page = await api.members(widget.workspaceId, size: 50);
      if (!_isCurrent(generation)) return;
      setState(() => _members = page.list);
    } catch (e) {
      iPrint('[WorkspaceGroupCreatePage] load members failed: $e');
      if (_isCurrent(generation)) setState(() => _loadError = true);
    } finally {
      if (_isCurrent(generation)) setState(() => _loading = false);
    }
  }

  Iterable<EntityId> get _directoryUserIds => _directory.isSearchMode
      ? _directory.search.items
            .where((item) => item.isMember)
            .map((item) => item.member?.userId ?? '')
      : _directory.members.items.map((member) => member.userId);

  Future<void> _checkEligibility() async {
    final generation = _loadGeneration;
    if (!_isCurrent(generation) ||
        _organizationId.isEmpty ||
        _checkingEligibility ||
        _eligibilityError) {
      return;
    }
    final pending = _directoryUserIds
        .where((id) => id.isNotEmpty && !_eligibility.containsKey(id))
        .toSet()
        .take(200)
        .toList();
    if (pending.isEmpty) return;
    _checkingEligibility = true;
    try {
      final next = await _organizationApi.groupMemberEligibility(
        workspaceId: widget.workspaceId,
        groupId: widget.inviteGroupId,
        userIds: pending,
      );
      if (_isCurrent(generation)) {
        setState(() => _eligibility.addAll(next));
      }
    } catch (_) {
      if (_isCurrent(generation)) {
        setState(() => _eligibilityError = true);
      }
    } finally {
      if (_isCurrent(generation)) {
        _checkingEligibility = false;
        if (!_eligibilityError) await _checkEligibility();
      }
    }
  }

  String? _enterpriseDisabledReason(EntityId id) {
    final eligibility = _eligibility[id];
    if (_creating || !_isCurrent(_loadGeneration)) return t.common.loading;
    if (eligibility == null) {
      return _eligibilityError ? t.common.errorNetwork : t.common.loading;
    }
    if (eligibility.alreadyGroupMember) return t.chat.alreadyMember;
    if (eligibility.reason == 'member_removed_not_revivable') {
      return t.organization.members.offboardMember;
    }
    return eligibility.eligible ? null : t.common.tipFailed;
  }

  Widget _enterprisePicker() => Column(
    children: [
      if (_eligibilityError)
        CupertinoButton(
          onPressed: _creating
              ? null
              : () async {
                  setState(() => _eligibilityError = false);
                  final generation = _loadGeneration;
                  if (widget.inviteGroupId != null &&
                      _selected.any((id) => !_eligibility.containsKey(id))) {
                    await _refreshSelected(_selected.toList(), generation);
                  }
                  if (_isCurrent(generation)) await _checkEligibility();
                },
          child: Text(t.common.buttonRetry),
        ),
      Expanded(
        child: WorkspaceEnterpriseMemberPicker(
          directory: _directory,
          selectedIds: _selected,
          disabledReasonFor: _enterpriseDisabledReason,
          eligibleHintFor: (id) => _eligibility[id]?.willJoinWorkspace == true
              ? t.workspace.inviteResultWorkspace
              : null,
          onToggle: (id) {
            if (_enterpriseDisabledReason(id) != null) return;
            setState(() {
              if (!_selected.add(id)) _selected.remove(id);
            });
          },
        ),
      ),
    ],
  );

  List<WorkspaceMemberModel> get _visible {
    final q = _search.text.trim().toLowerCase();
    if (q.isEmpty) return _members;
    return _members
        .where(
          (m) =>
              m.nickname.toLowerCase().contains(q) ||
              m.account.toLowerCase().contains(q),
        )
        .toList();
  }

  void _toggle(WorkspaceMemberModel m) {
    if (!_isCurrent(_loadGeneration)) return;
    setState(() {
      if (!_selected.add(m.userId)) {
        _selected.remove(m.userId);
      }
    });
  }

  Future<void> _invite() async {
    if (_creating || _selected.isEmpty || !_isCurrent(_loadGeneration)) return;
    final submit = widget.inviteMembers;
    if (submit == null) return;
    final generation = _loadGeneration;
    final route = ModalRoute.of(context);
    final selected = _selected.toList();
    setState(() => _creating = true);
    try {
      final success = await submit(selected);
      if (!mounted || !_isCurrent(generation) || route?.isCurrent != true) {
        return;
      }
      if (success) {
        Navigator.of(context).pop();
      } else {
        AppLoading.showError(t.common.tipFailed);
        if (_organizationId.isNotEmpty) {
          await _refreshSelected(selected, generation);
        }
      }
    } on GroupMemberApiException catch (failure) {
      if (!_isCurrent(generation) || route?.isCurrent != true) return;
      final message = failure.rejectedMembers.isNotEmpty
          ? t.enterpriseApp.error409Hint
          : failure.message;
      AppLoading.showError(message.isEmpty ? t.common.tipFailed : message);
      setState(() {
        _selected.removeAll(failure.rejectedMembers.keys);
        _eligibility.removeWhere(
          (id, _) => failure.rejectedMembers.containsKey(id),
        );
      });
      if (_organizationId.isNotEmpty) {
        await _refreshSelected(selected, generation);
      }
    } catch (_) {
      if (_isCurrent(generation)) AppLoading.showError(t.common.tipFailed);
    } finally {
      if (_isCurrent(generation)) setState(() => _creating = false);
    }
  }

  Future<void> _refreshSelected(List<EntityId> selected, int generation) async {
    try {
      final refreshed = <EntityId, GroupMemberEligibility>{};
      for (var offset = 0; offset < selected.length; offset += 200) {
        final batch = await _organizationApi.groupMemberEligibility(
          workspaceId: widget.workspaceId,
          groupId: widget.inviteGroupId,
          userIds: selected.skip(offset).take(200),
        );
        if (!_isCurrent(generation)) return;
        refreshed.addAll(batch);
      }
      setState(() {
        _eligibility.addAll(refreshed);
        _selected.removeWhere((id) => refreshed[id]?.eligible != true);
      });
    } catch (_) {
      if (!_isCurrent(generation)) return;
      setState(() {
        for (final id in selected) {
          _eligibility.remove(id);
        }
        _eligibilityError = true;
      });
    }
  }

  Future<void> _create() async {
    if (_creating || _selected.isEmpty || !_isCurrent(_loadGeneration)) return;
    final generation = _loadGeneration;
    final workspaceId = widget.workspaceId;
    final route = ModalRoute.of(context);
    setState(() => _creating = true);
    AppLoading.show(status: t.common.loading);
    try {
      final title = _title.text.trim();
      final memberUserIds = _selected.map((id) => id).toList();
      final receipt = await GroupCreationReceiptService().createOrRecoverGroup(
        account: UserRepoLocal.to.currentUid,
        workspaceId: workspaceId,
        memberUserIds: memberUserIds,
        title: title.isEmpty ? null : title,
      );
      if (!_isCurrent(generation) || route?.isCurrent != true) {
        AppLoading.dismiss();
        return;
      }
      if (receipt.ok) {
        AppLoading.dismiss();
        if (mounted && _isCurrent(generation) && route?.isCurrent == true) {
          AppLoading.showToast(t.group.groupCreated);
          final group = receipt.payload['group'];
          final confirmedTitle = group is Map ? group['title'] : null;
          Navigator.of(context).pop((
            id: receipt.createdId,
            title: confirmedTitle is String ? confirmedTitle : '',
          ));
        }
        return;
      }
      if (receipt.failure == CreationFlowFailure.capabilityMissing &&
          !receipt.pendingIntentBlocked) {
        // 能力未启用且无未知意图：键less workspace 建群回退（成员集语义
        // 不变）。
        final r = await GroupApi().createWorkspaceGroup(
          workspaceId: workspaceId,
          memberUserIds: memberUserIds,
          title: title.isEmpty ? null : title,
        );
        AppLoading.dismiss();
        if (mounted && _isCurrent(generation) && route?.isCurrent == true) {
          if (r.error != null) {
            AppLoading.showError(r.error ?? t.common.tipFailed);
          } else {
            AppLoading.showToast(t.group.groupCreated);
            Navigator.of(context).pop((id: r.gid, title: title));
          }
        }
        return;
      }
      // conflict/notAccepted/unknown：意图保留；expired/unavailable：已清。
      // capabilityMissing+未知意图：不剥键。统一展示可重试的失败文案。
      AppLoading.dismiss();
      if (_isCurrent(generation)) {
        AppLoading.showError(
          receipt.errorText ??
              t.organization.manage.creationRecoveryUnavailable,
        );
      }
    } catch (e) {
      iPrint('[WorkspaceGroupCreatePage] create failed: $e');
      AppLoading.dismiss();
      if (_isCurrent(generation)) AppLoading.showError(t.common.tipFailed);
    } finally {
      if (_isCurrent(generation)) setState(() => _creating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final visible = _visible;
    final searching = _search.text.trim().isNotEmpty;
    final inviting = widget.inviteGroupId != null;
    final action = inviting
        ? t.common.buttonAccomplish
        : t.organization.manage.createGroup;
    final selectionCount = _selected.length + (inviting ? 0 : 1);
    final canSubmit =
        _selected.isNotEmpty &&
        !_creating &&
        (_organizationId.isEmpty ||
            _selected.every((id) => _eligibility[id]?.eligible == true));
    return IosPageTemplate(
      title: inviting
          ? t.common.selectContacts
          : t.organization.manage.createGroup,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!inviting)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.regular,
                  AppSpacing.regular,
                  AppSpacing.regular,
                  0,
                ),
                child: CupertinoTextField(
                  controller: _title,
                  placeholder: t.organization.manage.groupNameHint,
                  maxLength: 200,
                  enabled: !_creating,
                ),
              ),
            if (_organizationId.isEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.regular,
                  AppSpacing.small,
                  AppSpacing.regular,
                  0,
                ),
                child: CupertinoSearchTextField(
                  controller: _search,
                  placeholder:
                      '${t.common.selectContacts} · ${t.common.search}',
                  onChanged: (_) => setState(() {}),
                ),
              ),
            Expanded(
              child: _loading
                  ? const Center(child: CupertinoActivityIndicator())
                  : _loadError
                  ? _errorView()
                  : _organizationId.isNotEmpty
                  ? _enterprisePicker()
                  : visible.isEmpty
                  ? Center(
                      child: Text(
                        searching ? t.common.searchNoResults : t.common.noData,
                        style: context.textStyle(
                          FontSizeType.subheadline,
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.symmetric(
                        vertical: AppSpacing.regular,
                      ),
                      itemCount: visible.length,
                      separatorBuilder: (_, _) => AppSpacing.verticalTiny,
                      itemBuilder: (context, index) =>
                          _memberRow(context, visible[index]),
                    ),
            ),
            Padding(
              padding: AppSpacing.allRegular,
              child: RoundedCupertinoButton(
                text: _selected.isEmpty ? action : '$action($selectionCount)',
                highlighted: canSubmit,
                onPressed: canSubmit ? (inviting ? _invite : _create) : null,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorView() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            CupertinoIcons.exclamationmark_triangle,
            size: 44,
            color: AppColors.iosRed,
          ),
          AppSpacing.verticalRegular,
          Text(
            t.common.errorNetwork,
            style: context.textStyle(
              FontSizeType.subheadline,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          AppSpacing.verticalMedium,
          CupertinoButton(
            onPressed: _loadMembers,
            child: Text(
              t.common.buttonRetry,
              style: context.textStyle(
                FontSizeType.body,
                color: AppColors.getIosBlue(Theme.of(context).brightness),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _memberRow(BuildContext context, WorkspaceMemberModel m) {
    final isSelected = _selected.contains(m.userId);
    final colorScheme = Theme.of(context).colorScheme;
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: _creating ? null : () => _toggle(m),
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.only(
                left: AppSpacing.regular,
                right: AppSpacing.medium,
              ),
              child: Icon(
                isSelected
                    ? CupertinoIcons.check_mark_circled_solid
                    : CupertinoIcons.circle,
                color: isSelected
                    ? AppColors.getIosBlue(Theme.of(context).brightness)
                    : colorScheme.outline.withValues(alpha: 0.3),
                size: 26,
              ),
            ),
            Avatar(imgUri: m.avatar, width: 40, height: 40),
            AppSpacing.horizontalMedium,
            Expanded(
              child: Text(
                m.nickname.isEmpty ? m.account : m.nickname,
                style: context.textStyle(
                  FontSizeType.body,
                  color: colorScheme.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
