/// 企业管理页（GZAPP-05）：把「组织 → 工作区 → 群/频道」的治理动作
/// 收在一处，避免治理能力散落在各业务页里各写一套权限判断。
///
/// 权限口径（与后端一致，客户端只做减法）：
/// - 进页前用 `organization/detail` 的 `member_role` 投影判定：非
///   owner/admin 不给治理动作（直达路由也只看到只读事实 + 无权限提示）；
///   真正的裁决始终是服务端 403。
/// - 组织 owner/admin 看全量；**工作区 Owner 也能进**（计划 §5.2「仅对
///   Organization Owner/Admin 和 Workspace Owner 可见」）——此时只列自己
///   拥有的工作区，且不出现组织级动作（新建工作区 / 设默认）。
/// - 工作区动作权限仍是「该工作区的 Owner」；组织 owner/admin 不等于
///   工作区 owner，所以工作区行的 Owner 专属动作按 `ownerId` 再裁一次。
///   归档/恢复的具体拒绝（如默认工作区未指定替代时后端拒）原样透出，
///   由用户先设替代再归档。
/// - 群/频道动作权限是「群主/创建者 **或** 本企业 owner/admin」
///   （GZAPP-03 双授权源），客户端不做区分，一律可点，失败按服务端文案。
///
/// 数据来源与已知边界（展示即事实，不臆造）：
/// - 工作区列表 = `workspaces/mine` 里 `organization_id` 等于本企业的项。
///   服务端没有「某企业的工作区」App 面端点（`/adm/...` 是管理后台），
///   因此**只能列出我加入的工作区**——本企业里我没加入的工作区不出现，
///   页面上有说明。这不是权限裁剪，是数据源边界。
/// - 群/频道列表 = `workspaces/:id/groups|channels`（scope=workspace）。
///   频道额外拉一次 `status=archived` 得到归档集合，恢复入口才可达。
library;

import 'package:imboy/component/ui/resource_page_layout.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/modules/organization/service/org_group_rename_pending_store.dart';

import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';

import 'package:imboy/modules/organization/domain/organization_models.dart';
import 'package:imboy/modules/organization/infrastructure/organization_api.dart';
import 'package:imboy/modules/organization/presentation/org_tool_deep_links.dart';
import 'package:imboy/modules/organization/presentation/organization_routes.dart'
    show kOrganizationHomePath;
import 'package:imboy/modules/organization/presentation/organization_manage_sections.dart';
import 'package:imboy/modules/organization/presentation/organization_ui.dart';
import 'package:imboy/modules/organization/presentation/org_invite_qr_page.dart';
import 'package:imboy/service/creation_receipt/channel_creation_receipt_service.dart';
import 'package:imboy/service/creation_receipt/creation_receipt_flow.dart';
import 'package:imboy/service/creation_receipt/group_creation_receipt_service.dart';
import 'package:imboy/store/api/channel_api.dart';
import 'package:imboy/store/api/group_api.dart';
import 'package:imboy/store/api/workspace_api.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/channel_model.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/store/model/workspace_model.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/app_colors.dart';

class OrganizationManagePage extends StatefulWidget {
  const OrganizationManagePage({
    super.key,
    required this.orgId,
    this.accountKey,
  });

  final EntityId orgId;

  /// 缓存账号键；测试可注入。缺省取当前登录账号。
  final String? accountKey;

  @override
  State<OrganizationManagePage> createState() => _OrganizationManagePageState();
}

class _OrganizationManagePageState extends State<OrganizationManagePage> {
  final OrganizationApi _orgApi = OrganizationApi();
  final WorkspaceApi _wsApi = WorkspaceApi();
  final GroupApi _groupApi = GroupApi();
  final ChannelApi _channelApi = ChannelApi();
  final GroupCreationReceiptService _groupCreationReceipt =
      GroupCreationReceiptService();

  Organization? _org;
  List<WorkspaceModel> _workspaces = const [];
  DefaultWorkspaceRef? _defaultWs;

  /// 当前选中治理的工作区（群/频道区的作用域）。
  EntityId _activeWsId = '';

  List<GroupModel> _groups = const [];
  List<ChannelModel> _activeChannels = const [];
  List<ChannelModel> _archivedChannels = const [];
  bool _resourcesLoading = false;
  ({
    String gid,
    String title,
    String workspaceId,
    String account,
    int generation,
  })?
  _pendingGroupRename;
  String? _pendingGroupRenameError;
  bool _creatingGroup = false;
  int _groupActionGeneration = 0;
  String? _resourcesError;

  bool _loading = false;
  bool _permissionDenied = false;
  String? _error;

  String get _accountKey => widget.accountKey ?? UserRepoLocal.to.currentUid;

  /// 当前账号在本企业里拥有的工作区（WS Owner 视角的可见集）。
  List<WorkspaceModel> get _ownedWs =>
      _workspaces.where(_isWsOwner).toList(growable: false);

  /// 是否有任何治理权：组织 owner/admin，或至少拥有一个本企业工作区。
  bool get _canGovernAnything =>
      (_org?.canGovern ?? false) || _ownedWs.isNotEmpty;

  /// 组织级动作（新建工作区 / 设默认）仅组织 owner/admin 可用。
  bool get _canGovernOrg => _org?.canGovern ?? false;

  @override
  void initState() {
    super.initState();
    UserRepoLocal.to.addAuthListener(_onGroupAuthChange);
    _refresh();
  }

  @override
  void didUpdateWidget(covariant OrganizationManagePage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.accountKey != widget.accountKey ||
        oldWidget.orgId != widget.orgId) {
      _clearGroupAction();
    }
  }

  @override
  void dispose() {
    UserRepoLocal.to.removeAuthListener(_onGroupAuthChange);
    super.dispose();
  }

  void _clearGroupAction() {
    _groupActionGeneration++;
    _creatingGroup = false;
    _pendingGroupRename = null;
    _pendingGroupRenameError = null;
  }

  void _onGroupAuthChange() {
    if (mounted) setState(_clearGroupAction);
  }

  // ==================== 数据加载 ====================

  Future<void> _refresh({bool Function()? isCurrent}) async {
    bool current() => mounted && (isCurrent?.call() ?? true);
    if (!current()) return;
    setState(() {
      _loading = true;
      _error = null;
      _permissionDenied = false;
    });
    try {
      final org = await _orgApi.detail(widget.orgId);
      if (!current()) return;
      final page = await _wsApi.mine(size: 100);
      if (!current()) return;
      final mine = page.list
          .where((w) => w.belongsToOrg(widget.orgId))
          .toList();
      DefaultWorkspaceRef? defaultWs;
      try {
        defaultWs = await _orgApi.defaultWorkspace(widget.orgId);
      } on OrganizationApiException {
        // 指针事实缺失 ≠ 企业详情失败，不阻断整页。
        defaultWs = null;
      }
      if (!current()) return;
      setState(() {
        _org = org;
        _workspaces = mine;
        _defaultWs = defaultWs;
        _activeWsId = _pickActiveWs(mine, _activeWsId);
      });
      if (_activeWsId.isNotEmpty) {
        await _loadResources(_activeWsId, isCurrent: isCurrent);
        if (!current()) return;
        await _restorePendingGroupRename();
      }
    } on OrganizationApiException catch (e) {
      if (!current()) return;
      setState(() {
        _permissionDenied = e.isForbidden;
        _error = e.isForbidden ? null : '${e.message} (code=${e.code})';
      });
    } on Object catch (e) {
      if (!current()) return;
      setState(() {
        _error = e.toString();
      });
    } finally {
      if (current()) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  /// 选中工作区：保持原选择 → 默认工作区 → 首个未归档 → 首个。
  EntityId _pickActiveWs(List<WorkspaceModel> list, EntityId current) {
    for (final w in list) {
      if (w.id == current) return current;
    }
    final defaultId = _defaultWs?.defaultWorkspaceId ?? '';
    for (final w in list) {
      if (w.id == defaultId) return w.id;
    }
    for (final w in list) {
      if (!w.isArchived) return w.id;
    }
    return list.isEmpty ? '' : list.first.id;
  }

  Future<void> _loadResources(
    EntityId wsId, {
    bool Function()? isCurrent,
  }) async {
    bool current() => mounted && (isCurrent?.call() ?? true);
    if (!current()) return;
    setState(() {
      _resourcesLoading = true;
      _resourcesError = null;
    });
    try {
      final groups = await _wsApi.groups(wsId);
      if (!current()) return;
      final active = await _wsApi.channels(wsId);
      if (!current()) return;
      final archived = await _wsApi.channels(wsId, status: 'archived');
      if (!current()) return;
      setState(() {
        _groups = groups;
        _activeChannels = active;
        _archivedChannels = archived;
      });
    } on WorkspaceApiException catch (e) {
      if (!current()) return;
      setState(() {
        _resourcesError = '${e.message} (code=${e.code})';
      });
    } on Object catch (e) {
      if (!current()) return;
      setState(() {
        _resourcesError = e.toString();
      });
    } finally {
      if (current()) {
        setState(() {
          _resourcesLoading = false;
        });
      }
    }
  }

  // ==================== 反馈 ====================

  void _toast(String text) {
    if (!mounted) return;
    ScaffoldMessenger.maybeOf(context)
        ?.showSnackBar(SnackBar(content: Text(text)));
  }

  /// 治理动作统一收口：执行 → 服务端文案透出（不叠兜底）→ 回到服务端事实。
  Future<void> _runGovernance(
    Future<String?> Function() action,
    String failurePrefix, {
    bool Function()? isCurrent,
  }) async {
    String? failure;
    try {
      failure = await action();
    } on WorkspaceApiException catch (e) {
      failure = '${e.message} (code=${e.code})';
    } on OrganizationApiException catch (e) {
      failure = '${e.message} (code=${e.code})';
    } on Object catch (e) {
      failure = e.toString();
    }
    if (!mounted || !(isCurrent?.call() ?? true)) return;
    if (failure != null) {
      _toast('$failurePrefix：$failure');
      return;
    }
    await _refresh(isCurrent: isCurrent);
  }

  // ==================== 工作区动作 ====================

  /// GZAPP-J11 出码侧：邀请二维码页（数据/权限由该页自治，403 自渲染）。
  /// pending/rejected 企业先不出码：目标组织待审核时 preview/join 一律
  /// 409，出码只会造出无效码——入口禁用 + toast 提示（服务端仍是唯一
  /// 裁决，这里只做减法）。
  Future<void> _openInviteQr(Organization org) async {
    if (org.status == 'pending' || org.status == 'rejected') {
      _toast(t.organization.inviteQr.inviteDisabledPending);
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OrgInviteQrPage(orgId: org.id, orgName: org.name),
      ),
    );
  }

  Future<void> _createWorkspace() async {
    final name = await orgPromptInput(
      context,
      title: t.organization.manage.createWorkspace,
      hint: t.organization.manage.workspaceNameHint,
    );
    if (name == null) return;
    // request_id 幂等键：同一意图重试不产生第二个工作区（服务端 Template
    // 初始化是重操作）。用「org + 名称 + 秒级时间」拼装，冲突窗口足够小。
    final requestId =
        'gzapp5-${widget.orgId}-${DateTime.now().millisecondsSinceEpoch}';
    await _runGovernance(() async {
      await _wsApi.create(
        name: name,
        requestId: requestId,
        organizationId: widget.orgId,
      );
      return null;
    }, t.organization.manage.createWorkspace);
  }

  Future<void> _archiveWorkspace(WorkspaceModel ws) async {
    final ok = await orgConfirmDangerAction(
      context,
      title: t.organization.manage.archiveWorkspaceTitle(name: ws.name),
      consequence: t.organization.manage.archiveWorkspaceBody,
    );
    if (!ok) return;
    await _runGovernance(() async {
      await _wsApi.archive(ws.id);
      return null;
    }, t.organization.manage.archiveWorkspace);
  }

  Future<void> _restoreWorkspace(WorkspaceModel ws) async {
    await _runGovernance(() async {
      await _wsApi.restore(ws.id);
      return null;
    }, t.organization.manage.restoreWorkspace);
  }

  Future<void> _setDefaultWorkspace(WorkspaceModel ws) async {
    await _runGovernance(() async {
      await _orgApi.setDefaultWorkspace(widget.orgId, ws.id);
      return null;
    }, t.organization.manage.setDefault);
  }

  /// ENT-APP-06：工作区改名（仅 WS Owner；archived 980 由服务端拒）。
  Future<void> _renameWorkspace(WorkspaceModel ws) async {
    final name = await orgPromptInput(
      context,
      title: t.organization.manage.renameWorkspaceTitle(name: ws.name),
      hint: t.organization.manage.workspaceNameHint,
      initial: ws.name,
    );
    if (name == null || name == ws.name) return;
    await _runGovernance(() async {
      await _wsApi.updateProfile(ws.id, name: name);
      return null;
    }, t.organization.manage.renameWorkspace);
  }

  /// ENT-APP-06：工作区成员治理（org 视角显式带 wsId 的成员面）。
  Future<void> _openWsMembers(WorkspaceModel ws) async {
    context.push(
      '$kOrganizationHomePath/${widget.orgId}/ws/${ws.id}/members'
      '?name=${Uri.encodeQueryComponent(ws.name)}',
    );
  }

  bool _isWsOwner(WorkspaceModel ws) => ws.ownerId == _accountKey;

  // ==================== 群 / 频道动作 ====================

  Future<void> _createGroup() async {
    if (_activeWsId.isEmpty || _creatingGroup || _pendingGroupRename != null) {
      return;
    }
    final actionGeneration = _groupActionGeneration;
    final account = _accountKey;
    final generation = UserRepoLocal.to.sessionGeneration;
    final title = await orgPromptInput(
      context,
      title: t.organization.manage.createGroup,
      hint: t.organization.manage.groupNameHint,
    );
    if (title == null ||
        !mounted ||
        _creatingGroup ||
        _pendingGroupRename != null ||
        actionGeneration != _groupActionGeneration ||
        !_isGroupActionCurrent(account, generation)) {
      return;
    }
    final workspaceId = _activeWsId;
    setState(() => _creatingGroup = true);
    try {
      // W04.d.g：受理合同路径（manifest 能力门开启时启用；恢复重放/只查
      // 一律原键原载荷）。capabilityMissing 且无未知意图 → 回落既有键less
      // 路径（行为零变化）；已有未知意图时绝不剥键走旧 POST。
      final receipt = await _groupCreationReceipt.createOrRecoverGroup(
        account: account,
        workspaceId: workspaceId,
        memberUserIds: const [],
        title: title,
      );
      if (!_isGroupActionCurrent(account, generation) ||
          actionGeneration != _groupActionGeneration) {
        return;
      }
      if (receipt.ok) {
        // 初始名已随创建受理同事务落库，无需改名流程。
        if (_isGroupActionCurrent(account, generation)) {
          await _refresh();
        }
        return;
      }
      if (receipt.failure != CreationFlowFailure.capabilityMissing) {
        // conflict/notAccepted/unknown：意图保留，下次点创建继续恢复；
        // expired/unavailable：意图已清，用户可重新发起（新键）。
        if (_isGroupActionCurrent(account, generation)) {
          final reason =
              receipt.errorText ??
              t.organization.manage.creationRecoveryUnavailable;
          _toast('${t.organization.manage.createGroup}：$reason');
        }
        return;
      }
      if (receipt.pendingIntentBlocked) {
        // 能力被服务端下线但本机仍有未知意图：绝不剥键走旧 POST。
        if (_isGroupActionCurrent(account, generation)) {
          _toast(
            '${t.organization.manage.createGroup}：'
            '${t.organization.manage.creationRecoveryUnavailable}',
          );
        }
        return;
      }
      final created = await _groupApi.createWorkspaceGroup(
        workspaceId: workspaceId,
        memberUserIds: const [],
        title: title,
      );
      if (!_isGroupActionCurrent(account, generation) ||
          actionGeneration != _groupActionGeneration) {
        return;
      }
      if (created.error != null) {
        if (_isGroupActionCurrent(account, generation)) {
          _toast('${t.organization.manage.createGroup}：${created.error}');
        }
        return;
      }
      setState(() {
        _pendingGroupRename = (
          gid: created.gid,
          title: title,
          workspaceId: workspaceId,
          account: account,
          generation: generation,
        );
      });
      // 立即落盘：页面销毁或应用重启后仍能“只重试改名、绝不重建群”。
      await saveOrgGroupRenamePending(
        account: account,
        workspaceId: workspaceId,
        gid: created.gid,
        title: title,
      );
      if (_isGroupActionCurrent(account, generation)) {
        await _retryCreatedGroupRename();
      }
    } on Object catch (e) {
      if (_isGroupActionCurrent(account, generation)) {
        _toast('${t.organization.manage.createGroup}：$e');
      }
    } finally {
      if (mounted && actionGeneration == _groupActionGeneration) {
        setState(() => _creatingGroup = false);
      }
    }
  }

  bool _isGroupActionCurrent(String account, int generation) =>
      mounted &&
      _accountKey == account &&
      UserRepoLocal.to.isCurrentSession(generation) &&
      !UserRepoLocal.to.isAuthTransitioning;

  Future<void> _retryCreatedGroupRename() async {
    final pending = _pendingGroupRename;
    if (pending == null ||
        !_isGroupActionCurrent(pending.account, pending.generation)) {
      return;
    }
    final actionGeneration = _groupActionGeneration;
    bool isCurrentPending() =>
        actionGeneration == _groupActionGeneration &&
        _pendingGroupRename == pending &&
        _isGroupActionCurrent(pending.account, pending.generation);
    // The gid is captured before retry; a rename failure must never create again.
    try {
      final error = await _groupApi.editTitle(
        gid: pending.gid,
        title: pending.title,
      );
      if (!isCurrentPending()) return;
      if (error != null) {
        setState(() => _pendingGroupRenameError = error);
        return;
      }
      setState(() {
        _pendingGroupRename = null;
        _pendingGroupRenameError = null;
      });
      // 改名成功才清持久意图；失败保留，重启后仍可恢复。
      await clearOrgGroupRenamePending(
        account: pending.account,
        workspaceId: pending.workspaceId,
      );
      await _refresh();
    } on Object catch (e) {
      if (isCurrentPending()) {
        setState(() => _pendingGroupRenameError = e.toString());
      }
    }
  }

  /// 页面重建/应用重启后，从本机恢复当前账号+工作区的待改名意图；
  /// 绑定到当前账号与会话世代，避免把旧会话的意图当成当前操作。
  Future<void> _restorePendingGroupRename() async {
    if (!mounted || _pendingGroupRename != null) return;
    final account = _accountKey;
    final workspaceId = _activeWsId;
    if (account.isEmpty || workspaceId.isEmpty) return;
    final generation = UserRepoLocal.to.sessionGeneration;
    final saved = await loadOrgGroupRenamePending(
      account: account,
      workspaceId: workspaceId,
    );
    if (!mounted || saved == null) return;
    if (account != _accountKey ||
        workspaceId != _activeWsId ||
        _pendingGroupRename != null ||
        !_isGroupActionCurrent(account, generation)) {
      return;
    }
    setState(() {
      _pendingGroupRename = (
        gid: saved.gid,
        title: saved.title,
        workspaceId: workspaceId,
        account: account,
        generation: generation,
      );
      // 重启后拿不到上次的具体错误文案；用通用“改名失败”说明恢复态。
      _pendingGroupRenameError = t.organization.detail.renameFailed;
    });
  }

  Future<void> _dissolveGroup(GroupModel g) async {
    final ok = await orgConfirmDangerAction(
      context,
      title: t.organization.manage.dissolveGroupTitle(name: g.displayTitle),
      consequence: t.organization.manage.dissolveGroupBody,
    );
    if (!ok) return;
    await _runGovernance(
      () => _groupApi.dissolveWithReason(gid: g.groupId),
      t.organization.manage.dissolveGroup,
    );
  }

  /// ENT-APP-06：群设置（改名）——group/edit title；权限（群主或企业
  /// owner/admin，GZAPP-03 双授权源）由服务端裁决，失败原样透出。
  Future<void> _renameGroup(GroupModel g) async {
    final title = await orgPromptInput(
      context,
      title: t.organization.manage.renameGroupTitle(name: g.displayTitle),
      hint: t.organization.manage.groupNameHint,
      initial: g.displayTitle,
    );
    if (title == null || title == g.displayTitle) return;
    await _runGovernance(
      () => _groupApi.editTitle(gid: g.groupId, title: title),
      t.organization.manage.renameGroup,
    );
  }

  /// ENT-APP-06：群成员与角色治理深链——既有群详情页是这些动作的
  /// 收口面，这里只负责把人送过去（不复制成员治理业务）。
  void _openGroupDetail(GroupModel g) {
    context.push(orgGroupDetailPath(g.groupId));
  }

  Future<void> _createChannel() async {
    final workspaceId = _activeWsId;
    final orgId = widget.orgId;
    final account = _accountKey;
    final user = UserRepoLocal.to;
    final uid = user.currentUid;
    final generation = user.sessionGeneration;
    final actionGeneration = _groupActionGeneration;
    final endpoint = Env().apiBaseUrl;
    bool isCurrent() =>
        mounted &&
        uid.isNotEmpty &&
        user.currentUid == uid &&
        _accountKey == account &&
        account == uid &&
        actionGeneration == _groupActionGeneration &&
        user.isCurrentSession(generation) &&
        !user.isAuthTransitioning &&
        Env().apiBaseUrl == endpoint &&
        widget.orgId == orgId &&
        _activeWsId == workspaceId;
    void guard() {
      if (!isCurrent()) throw StateError('channel creation session changed');
    }

    if (workspaceId.isEmpty || !isCurrent()) return;
    final name = await orgPromptInput(
      context,
      title: t.organization.manage.createChannel,
      hint: t.organization.manage.channelNameHint,
    );
    if (name == null || !isCurrent()) return;
    if (!RegExp(r'^[0-9]+$').hasMatch(workspaceId) ||
        channelDecimalId(workspaceId) == null) {
      _toast(
        t.common.featureDisabledName(name: t.organization.manage.createChannel),
      );
      return;
    }
    await _runGovernance(
      () async {
        // 未声明受理合同无法证明旧服务端会保留工作区归属，因此禁止无键回退。
        // 已有未知意图仍由受理编排保留，绝不剥键发送旧 POST。
        final receipt = await ChannelCreationReceiptService()
            .createOrRecoverChannel(
              account: account,
              guard: guard,
              name: name,
              visibility: 1,
              accessType: 0,
              joinPolicy: 1,
              workspace: true,
              workspaceId: workspaceId,
            );
        if (receipt.ok) return null;
        if (receipt.failure == CreationFlowFailure.capabilityMissing) {
          return receipt.pendingIntentBlocked
              ? t.organization.manage.creationRecoveryUnavailable
              : t.common.featureDisabledName(
                  name: t.organization.manage.createChannel,
                );
        }
        // conflict/notAccepted/unknown：意图保留，重试继续恢复；
        // expired/unavailable：意图已清，可重新发起（新键）。
        return receipt.errorText ??
            t.organization.manage.creationRecoveryUnavailable;
      },
      t.organization.manage.createChannel,
      isCurrent: isCurrent,
    );
  }

  Future<void> _archiveChannel(ChannelModel c) async {
    final ok = await orgConfirmDangerAction(
      context,
      title: t.organization.manage.archiveChannelTitle(name: c.name),
      consequence: t.organization.manage.archiveChannelBody,
    );
    if (!ok) return;
    await _runGovernance(
      () => _channelApi.archiveChannel(c.id),
      t.organization.manage.archiveChannel,
    );
  }

  Future<void> _restoreChannel(ChannelModel c) async {
    await _runGovernance(
      () => _channelApi.restoreChannel(c.id),
      t.organization.manage.restoreChannel,
    );
  }

  // ---- ENT-APP-06：频道设置/管理员/订阅者 = 深链既有 channel 子路由 ----
  // 三个落点页（ChannelEditPage / ChannelAdminPage / ChannelSubscriberPage）
  // 自治数据与权限（服务端 403 唯一裁决），本页不复制其业务。

  void _openChannelEdit(ChannelModel c) {
    context.push(orgChannelEditPath(c.id));
  }

  void _openChannelAdmins(ChannelModel c) {
    context.push(orgChannelAdminsPath(c.id));
  }

  void _openChannelSubscribers(ChannelModel c) {
    context.push(orgChannelSubscribersPath(c.id));
  }

  // ==================== 渲染 ====================

  @override
  Widget build(BuildContext context) {
    final org = _org;
    final canGovern = _canGovernAnything;
    final canGovernOrg = _canGovernOrg;
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? AppColors.darkSurfaceGrouped
          : AppColors.lightSurfaceGrouped,
      appBar: AppBar(
        title: Text(
          t.organization.manage.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: ResourcePageLayout(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: OrgStateView(
            loading: _loading && org == null,
            error: _error,
            permissionDenied: _permissionDenied,
            empty:
                !_loading &&
                _error == null &&
                !_permissionDenied &&
                org == null,
            emptyText: t.organization.manage.orgNotFound,
            onRetry: _refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: AppSpacing.allRegular,
              children: [
                if (org != null)
                  Card(
                    child: ListTile(
                      leading: const Icon(CupertinoIcons.building_2_fill),
                      title: Text(
                        org.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        canGovernOrg
                            ? t.organization.manage.roleLine(
                                role: orgRoleLabel(
                                  org.memberRole.isEmpty
                                      ? 'member'
                                      : org.memberRole,
                                ),
                              )
                            : canGovern
                            ? t.organization.manage.workspaceOwnerHint
                            : t.organization.manage.readOnlyHint,
                      ),
                    ),
                  ),
                if (org != null && !canGovern) const _ManageForbiddenCard(),
                if (org != null && canGovernOrg) ...[
                  AppSpacing.verticalRegular,
                  // GZAPP-J11 出码侧入口：邀请二维码 + 明码口令（owner/admin）。
                  Card(
                    child: ListTile(
                      key: const ValueKey('org-manage-invite-entry'),
                      leading: const Icon(CupertinoIcons.qrcode_viewfinder),
                      title: Text(t.organization.inviteQr.title),
                      subtitle: Text(t.organization.inviteQr.entryHint),
                      onTap: () => _openInviteQr(org),
                    ),
                  ),
                ],
                if (org != null && canGovern) ...[
                  AppSpacing.verticalRegular,
                  Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _buildWorkspaceSection(),
                    ),
                  ),
                  AppSpacing.verticalRegular,
                  Card(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: _buildResourceSection(),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildWorkspaceSection() {
    final defaultId = _defaultWs?.defaultWorkspaceId ?? '';
    // WS Owner 视角只列自己拥有的工作区；组织管理者列全部。
    final rows = _canGovernOrg ? _workspaces : _ownedWs;
    return [
      _SectionHeader(
        icon: CupertinoIcons.square_stack_3d_up,
        title: t.organization.manage.workspaceSection,
        action: _canGovernOrg
            ? TextButton(
                key: const ValueKey('org-manage-create-workspace'),
                onPressed: _createWorkspace,
                child: Text(t.organization.manage.createWorkspace),
              )
            : null,
      ),
      if (rows.isEmpty)
        ListTile(
          title: Text(t.organization.manage.workspaceEmpty),
          subtitle: Text(t.organization.manage.workspaceEmptyHint),
        )
      else
        for (final ws in rows)
          ListTile(
            key: ValueKey('org-manage-ws-${ws.id}'),
            leading: Icon(
              ws.isArchived
                  ? CupertinoIcons.archivebox
                  : CupertinoIcons.square_stack_3d_up,
              color: ws.isArchived ? Theme.of(context).disabledColor : null,
            ),
            title: Text(ws.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(
              [
                ws.id == defaultId
                    ? t.organization.manage.defaultBadge
                    : t.organization.manage.notDefaultBadge,
                if (ws.isArchived) t.organization.manage.archivedBadge,
                if (_isWsOwner(ws))
                  t.organization.manage.ownerBadge
                else
                  t.organization.manage.memberBadge,
              ].join(' · '),
            ),
            trailing: _wsTrailing(ws, defaultId),
          ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.regular),
        child: Text(
          t.organization.manage.workspaceScopeNote,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    ];
  }

  Widget _wsTrailing(WorkspaceModel ws, EntityId defaultId) {
    final items = _wsMenuItems(ws, defaultId);
    if (items.isEmpty) return const SizedBox.shrink();
    return PopupMenuButton<String>(
      key: ValueKey('org-manage-ws-menu-${ws.id}'),
      tooltip: t.organization.common.moreActions,
      onSelected: (value) {
        switch (value) {
          case 'members':
            _openWsMembers(ws);
          case 'rename':
            _renameWorkspace(ws);
          case 'default':
            _setDefaultWorkspace(ws);
          case 'archive':
            _archiveWorkspace(ws);
          case 'restore':
            _restoreWorkspace(ws);
        }
      },
      itemBuilder: (_) => items,
    );
  }

  /// 工作区行菜单项：WS Owner 全量；归档态只留成员治理 + 恢复。
  List<PopupMenuEntry<String>> _wsMenuItems(
    WorkspaceModel ws,
    EntityId defaultId,
  ) {
    final owner = _isWsOwner(ws);
    final active = !ws.isArchived;
    return [
      if (owner)
        PopupMenuItem<String>(
          value: 'members',
          child: Text(t.organization.manage.wsMembersEntry),
        ),
      if (owner && active)
        PopupMenuItem<String>(
          value: 'rename',
          child: Text(t.organization.manage.renameWorkspace),
        ),
      if (owner && active && ws.id != defaultId)
        PopupMenuItem<String>(
          value: 'default',
          child: Text(t.organization.manage.setDefault),
        ),
      if (owner && active)
        PopupMenuItem<String>(
          value: 'archive',
          child: Text(t.organization.manage.archiveWorkspace),
        ),
      if (owner && !active)
        PopupMenuItem<String>(
          value: 'restore',
          child: Text(t.organization.manage.restoreWorkspace),
        ),
    ];
  }

  List<Widget> _buildResourceSection() => [
    _SectionHeader(
      icon: CupertinoIcons.chat_bubble_2,
      title: t.organization.manage.resourceSection,
    ),
    if ((_canGovernOrg ? _workspaces : _ownedWs).isEmpty)
      ListTile(title: Text(t.organization.manage.resourceNeedsWorkspace))
    else ...[
      _wsSelector(),
      if (_pendingGroupRename != null &&
          _pendingGroupRenameError != null &&
          _isGroupActionCurrent(
            _pendingGroupRename!.account,
            _pendingGroupRename!.generation,
          ))
        ListTile(
          key: const ValueKey('org-manage-group-rename-pending'),
          title: Text(
            t.organization.manage.groupCreatedRenamePending(
              gid: _pendingGroupRename!.gid,
            ),
          ),
          subtitle: Text(_pendingGroupRenameError!),
          trailing: TextButton(
            onPressed: _creatingGroup
                ? null
                : () async {
                    final actionGeneration = _groupActionGeneration;
                    setState(() => _creatingGroup = true);
                    try {
                      await _retryCreatedGroupRename();
                    } finally {
                      if (mounted &&
                          actionGeneration == _groupActionGeneration) {
                        setState(() => _creatingGroup = false);
                      }
                    }
                  },
            child: Text(t.organization.manage.retry),
          ),
        ),
      if (_resourcesError != null)
        ListTile(
          leading: const Icon(CupertinoIcons.exclamationmark_triangle),
          title: Text(
            t.organization.manage.resourceLoadFailed(err: _resourcesError!),
          ),
          trailing: TextButton(
            onPressed: () => _loadResources(_activeWsId),
            child: Text(t.organization.manage.retry),
          ),
        ),
      if (_resourcesLoading)
        const Padding(
          padding: EdgeInsets.all(AppSpacing.regular),
          child: Center(child: CircularProgressIndicator()),
        )
      else ...[
        OrgManageGroupBlock(
          groups: _groups,
          onCreate: _createGroup,
          onRename: _renameGroup,
          onOpenDetail: _openGroupDetail,
          onDissolve: _dissolveGroup,
        ),
        OrgManageChannelBlock(
          activeChannels: _activeChannels,
          archivedChannels: _archivedChannels,
          onCreate: _createChannel,
          onRename: _openChannelEdit,
          onOpenAdmins: _openChannelAdmins,
          onOpenSubscribers: _openChannelSubscribers,
          onArchive: _archiveChannel,
          onRestore: _restoreChannel,
        ),
      ],
    ],
  ];

  Widget _wsSelector() => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.regular),
    child: Wrap(
      spacing: AppSpacing.small,
      children: [
        for (final ws in (_canGovernOrg ? _workspaces : _ownedWs))
          ChoiceChip(
            key: ValueKey('org-manage-ws-chip-${ws.id}'),
            label: Text(ws.name),
            selected: ws.id == _activeWsId,
            onSelected: (_) {
              setState(() {
                _activeWsId = ws.id;
              });
              _loadResources(ws.id);
            },
          ),
      ],
    ),
  );
}

/// 非 owner/admin 直达本页时的明确态（不是错误，也没有可重试的动作）。
class _ManageForbiddenCard extends StatelessWidget {
  const _ManageForbiddenCard();

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: const ValueKey('org-manage-forbidden'),
      leading: const Icon(CupertinoIcons.lock),
      title: Text(t.organization.manage.forbiddenTitle),
      subtitle: Text(t.organization.manage.forbiddenBody),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.icon, required this.title, this.action});

  final IconData icon;
  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.regular,
        vertical: AppSpacing.small,
      ),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: AppSpacing.small),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}
