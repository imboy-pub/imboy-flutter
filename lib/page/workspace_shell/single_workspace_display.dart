/// T28 (G4) — 单工作区展示（Single Workspace Display）
///
/// 服务端确认「该组织当前恰有一个 active 工作区且默认关系指向它」时，
/// 隐藏「工作区」概念：顶栏只显示企业名、隐藏工作区切换/创建入口；
/// 工作台资源入口继续使用默认工作区**真实 ID**（不伪造上下文）。
///
/// 合同（服务端 T02）：`GET /api/v1/organizations/:orgId/default-workspace`
/// 响应可选布尔 `single_active_workspace`。**除 `true` 外的一切**
/// （false/缺失/null/非布尔/请求失败/加载中/账号或组织已变化）都是
/// 「未确认」——未确认时不得隐藏任何入口，也不得重定向深链。
///
/// 世代语义（迟到请求）：Notifier 以「账号 + 组织」为状态归属，
/// `build()` 因账号或组织变化重跑即换世代；旧响应按世代与归属双重
/// 校验丢弃，绝不落到错误组织/账号（与 workspace_shell_provider 的
/// `_selectionGeneration` 同构）。
library;

import 'dart:async' show unawaited;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/modules/organization/domain/organization_models.dart';
import 'package:imboy/modules/organization/presentation/organization_entry_provider.dart'
    show organizationApiProvider;
import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';

/// 单工作区展示状态。`confirmed` 仅在「当前账号 + 当前组织」的响应
/// 明确为 `single_active_workspace == true` 时为真；其余一律 false。
class SingleWorkspaceDisplayState {
  final String accountId;
  final String organizationId;
  final bool confirmed;

  const SingleWorkspaceDisplayState({
    this.accountId = '',
    this.organizationId = '',
    this.confirmed = false,
  });

  bool get isActive =>
      confirmed && accountId.isNotEmpty && organizationId.isNotEmpty;

  /// 供非壳级页面按**自身 orgId** 询问（防壳组织 ≠ 页面组织时误隐藏）。
  bool confirmedFor(String orgId) => isActive && organizationId == orgId;

  @override
  bool operator ==(Object other) =>
      other is SingleWorkspaceDisplayState &&
      other.accountId == accountId &&
      other.organizationId == organizationId &&
      other.confirmed == confirmed;

  @override
  int get hashCode => Object.hash(accountId, organizationId, confirmed);

  @override
  String toString() =>
      'SingleWorkspaceDisplayState($accountId, $organizationId, $confirmed)';
}

/// 壳级常驻 Notifier（非 autoDispose，镜像 workspaceShellProvider）。
///
/// 重验策略（T28 确认态会过期：企业可能随后新增第二个工作区）：
/// - 账号/组织变化（含切个人/登出）：build() 重跑，状态重建；
/// - **工作区集合签名变化**（创建/加入/退出/归档后的刷新）：签名 select
///   变化 → build() 重跑重取；
/// - **App 回到前台（resumed）**：由 [SingleWorkspaceLifecycleObserver]
///   调 [revalidate] 重取。
/// 一切重取沿用世代计数与 (uid, orgId) 归属校验，迟到/过期响应一律丢弃。
class SingleWorkspaceDisplayNotifier
    extends Notifier<SingleWorkspaceDisplayState> {
  int _generation = 0;

  @override
  SingleWorkspaceDisplayState build() {
    final uid = ref.watch(currentUserProvider.select((u) => u?.uid ?? ''));
    final orgId = ref.watch(
      workspaceShellProvider.select((s) => s.organizationId),
    );
    // 工作区集合签名（id+归档状态）：列表内容变化即重验；仅 loading 翻转
    // 或 branding 回填（同 id 同状态）不触发。
    ref.watch(workspaceShellProvider.select(_workspaceSetSignature));
    if (uid.isEmpty || orgId.isEmpty) {
      // chat 产品形态 / 冷启动早期 / 登出 / 切个人：未确认，入口全保留。
      _generation++;
      return const SingleWorkspaceDisplayState();
    }
    final generation = ++_generation;
    unawaited(_fetch(generation, uid, orgId));
    return SingleWorkspaceDisplayState(accountId: uid, organizationId: orgId);
  }

  /// 同一 (uid, orgId) 下的显式重验（前台恢复等）；空上下文为 no-op。
  Future<void> revalidate() async {
    final uid = state.accountId;
    final orgId = state.organizationId;
    if (uid.isEmpty || orgId.isEmpty) return;
    final generation = ++_generation;
    await _fetch(generation, uid, orgId);
  }

  /// 仅当世代与归属都未变时才允许置 confirmed（迟到请求按世代丢弃）。
  Future<void> _fetch(int generation, String uid, String orgId) async {
    DefaultWorkspaceRef pointer;
    try {
      pointer = await ref.read(organizationApiProvider).defaultWorkspace(orgId);
    } on Object catch (e) {
      // 请求失败 → 未确认（保守退路，不隐藏入口）；等待下次重验。
      iPrint('[SingleWorkspaceDisplay] default workspace read failed: $e');
      return;
    }
    if (!ref.mounted || generation != _generation) return;
    if (state.accountId != uid || state.organizationId != orgId) return;
    state = SingleWorkspaceDisplayState(
      accountId: uid,
      organizationId: orgId,
      confirmed: pointer.singleActiveWorkspace == true,
    );
  }

  /// 工作区集合签名：按当前组织过滤后的 (id, 归档状态) 序列。任何内容
  /// 变化（创建/加入/退出/归档/刷新出多工作区）都改变该串；同内容刷新
  /// （fresh 实例、同 id 同状态）保持不变，不产生多余请求。
  static String _workspaceSetSignature(WorkspaceShellState s) =>
      '${s.organizationId}:${s.workspaces.length}:'
      '${s.workspaces.map((w) => '${w.id}:${w.isArchived ? 0 : 1}').join(',')}';
}

/// 前台恢复重验观察者：挂载在企业壳（workspace 体验的常驻壳），resumed
/// 时触发单工作区确认重取（多工作区退路的失效重验，T28）。展示层观察者，
/// 不触碰空间切换的原子流程与缓存播种。
class SingleWorkspaceLifecycleObserver extends ConsumerStatefulWidget {
  const SingleWorkspaceLifecycleObserver({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<SingleWorkspaceLifecycleObserver> createState() =>
      _SingleWorkspaceLifecycleObserverState();
}

class _SingleWorkspaceLifecycleObserverState
    extends ConsumerState<SingleWorkspaceLifecycleObserver>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(ref.read(singleWorkspaceDisplayProvider.notifier).revalidate());
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// 壳级单工作区展示 Provider（常驻）。
final singleWorkspaceDisplayProvider =
    NotifierProvider<
      SingleWorkspaceDisplayNotifier,
      SingleWorkspaceDisplayState
    >(SingleWorkspaceDisplayNotifier.new);

/// 深链落点 Gate（T28 决策：**回到工作台**）。
///
/// 单工作区确认时，`/workspace`（选择页）与 `/workspace/create`（创建页）
/// 一律 `go('/bottom_navigation')` 回到企业壳挂载点（按当前组织渲染）。
/// 理由：模式本身隐藏工作区概念，保留宣传多工作区的页面与之矛盾；
/// 用 `go` 而非 `pop`，深链直达（栈底）时也有确定落点。未确认时子页原样
/// 保留（用户可继续操作，与「未确认不隐藏」同一保守语义）。
class SingleWorkspaceRedirectGate extends ConsumerStatefulWidget {
  const SingleWorkspaceRedirectGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<SingleWorkspaceRedirectGate> createState() =>
      _SingleWorkspaceRedirectGateState();
}

class _SingleWorkspaceRedirectGateState
    extends ConsumerState<SingleWorkspaceRedirectGate> {
  bool _redirected = false;

  void _maybeRedirect() {
    if (_redirected) return;
    if (!ref.read(singleWorkspaceDisplayProvider).isActive) return;
    _redirected = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // 与 workspace_create_page 创建成功后的落点一致（壳挂载点）。
      context.go('/bottom_navigation');
    });
  }

  @override
  void initState() {
    super.initState();
    // 深链晚于确认（flag 已 confirmed 时才进入本页）：首帧即落点。
    _maybeRedirect();
  }

  @override
  Widget build(BuildContext context) {
    // 页面停留期间确认到达（请求晚于路由进入）：确认即落点。
    ref.listen(singleWorkspaceDisplayProvider, (_, next) {
      if (next.isActive) _maybeRedirect();
    });
    return widget.child;
  }
}
