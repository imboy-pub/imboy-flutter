import 'dart:async';

import 'package:imboy/component/ui/resource_page_layout.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/component/ui/nodata_view.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/channel_events.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/theme/default/app_colors.dart';

import 'channel_di_provider.dart';

import 'package:imboy/component/ui/app_loading.dart';

/// 频道邀请中心页（私有频道）
///
/// 提供两类列表：
/// 1. 我收到的邀请：支持接受/拒绝
/// 2. 我发出的邀请：仅查看状态
class ChannelInvitationPage extends ConsumerStatefulWidget {
  const ChannelInvitationPage({super.key});

  @override
  ConsumerState<ChannelInvitationPage> createState() =>
      _ChannelInvitationPageState();
}

class _ChannelInvitationPageState extends ConsumerState<ChannelInvitationPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final AccountPreferences _owner;
  late final StreamSubscription<ChannelStateChangedEvent> _invitationChanges;
  final Set<String> _processingIds = <String>{};
  int _loadGeneration = 0;

  bool _isLoading = true;
  String? _error;
  List<Map<String, dynamic>> _myInvitations = const [];
  List<Map<String, dynamic>> _sentInvitations = const [];

  @override
  void initState() {
    super.initState();
    _owner = AccountPreferences.capture();
    _tabController = TabController(length: 2, vsync: this);
    _invitationChanges = AppEventBus.on<ChannelStateChangedEvent>().listen((
      event,
    ) {
      if (event.action == 'channel_invitation_created' && _owner.isCurrent) {
        unawaited(_loadInvitations(showLoading: false));
      }
    });
    _loadInvitations();
  }

  @override
  void dispose() {
    unawaited(_invitationChanges.cancel());
    _tabController.dispose();
    super.dispose();
  }

  void _showPendingInvitations() {
    final pending = ref
        .read(channelServiceProvider)
        .pendingWalInvitations(_owner);
    if (pending.isEmpty) return;
    setState(() {
      _myInvitations = _mergePendingInvitations(_myInvitations, pending);
      _isLoading = false;
      _error = null;
    });
  }

  List<Map<String, dynamic>> _mergePendingInvitations(
    List<Map<String, dynamic>> received,
    List<Map<String, dynamic>> pending,
  ) {
    final visibleIds = {
      for (final row in received)
        parseModelString(row['id'] ?? row['invitation_id']),
    };
    return [
      ...received,
      ...pending.where((row) => !visibleIds.contains(row['id'])),
    ];
  }

  Future<void> _loadInvitations({bool showLoading = true}) async {
    if (!mounted || !_owner.isCurrent) return;
    final generation = ++_loadGeneration;
    bool canApply() =>
        mounted && _owner.isCurrent && generation == _loadGeneration;
    if (showLoading && mounted) {
      setState(() {
        _isLoading = true;
        _error = null;
      });
    }
    _showPendingInvitations();

    List<Map<String, dynamic>>? received;
    try {
      final channelService = ref.read(channelServiceProvider);
      received = await channelService.getMyInvitations();
      if (!canApply()) return;
      final visible = _mergePendingInvitations(
        received,
        channelService.pendingWalInvitations(_owner),
      );
      setState(() {
        _myInvitations = visible;
        _isLoading = false;
        _error = null;
      });
      final sent = await channelService.getSentInvitations();
      if (!canApply()) return;
      setState(() {
        _sentInvitations = sent;
      });
    } catch (e) {
      iPrint('加载频道邀请失败: $e');
      if (!canApply()) return;
      final pending = ref
          .read(channelServiceProvider)
          .pendingWalInvitations(_owner);
      setState(() {
        if (received != null || pending.isNotEmpty) {
          _myInvitations = _mergePendingInvitations(
            received ?? _myInvitations,
            pending,
          );
        }
        _isLoading = false;
        // 用全局 t（非 context.t）：initState 首帧同步抛错时
        // 依赖 InheritedWidget 的 context.t 会触发框架断言
        _error = received == null && pending.isEmpty
            ? t.common.loadError
            : null;
      });
    }
  }

  Future<void> _handleInvitationAction({
    required Map<String, dynamic> invitation,
    required bool accept,
  }) async {
    final invitationId = parseModelString(
      invitation['id'] ?? invitation['invitation_id'],
    );
    if (invitationId.isEmpty) return;
    if (_processingIds.contains(invitationId)) return;

    setState(() {
      _processingIds.add(invitationId);
    });

    bool success = false;
    try {
      final channelService = ref.read(channelServiceProvider);
      success = accept
          ? await channelService.acceptInvitation(invitationId)
          : await channelService.rejectInvitation(invitationId);
    } catch (_) {
      success = false;
    } finally {
      // 无论成功、失败还是抛异常，都必须解锁按钮。旧实现无 try-finally，
      // ChannelService 方法若外层抛异常，invitationId 会永久滞留在
      // _processingIds 中，用户整个会话都无法再点该邀请。
      if (mounted) {
        setState(() {
          _processingIds.remove(invitationId);
        });
      }
    }

    if (!mounted) return;

    if (!success) {
      AppLoading.showToast(
        accept
            ? t.common.acceptInvitationFailed
            : t.common.rejectInvitationFailed,
      );
      return;
    }

    AppLoading.showToast(
      accept ? t.common.invitationAccepted : t.common.invitationRejected,
    );
    await _loadInvitations(showLoading: false);
  }

  String _statusText(int status) {
    switch (status) {
      case 0:
        return t.common.invitationStatusPending;
      case 1:
        return t.common.invitationStatusAccepted;
      case 2:
        return t.common.invitationStatusRejected;
      case 3:
        return t.common.invitationStatusExpired;
      case 4:
        return t.common.invitationStatusCancelled;
      default:
        return t.common.invitationStatusUnknown;
    }
  }

  Color _statusColor(int status) {
    switch (status) {
      case 0:
        return AppColors.iosOrange;
      case 1:
        return AppColors.iosGreen;
      case 2:
      case 3:
      case 4:
        return AppColors.iosGray;
      default:
        return AppColors.iosGray;
    }
  }

  Widget _buildInvitationList({
    required List<Map<String, dynamic>> invitations,
    required bool isMyInvitations,
  }) {
    if (invitations.isEmpty) {
      return NoDataView(
        icon: CupertinoIcons.mail,
        text: isMyInvitations
            ? t.common.noReceivedInvitations
            : t.common.noSentInvitations,
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadInvitations(showLoading: false),
      child: ListView.separated(
        itemCount: invitations.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final invitation = invitations[index];
          final channelId = parseModelString(invitation['channel_id']);
          final channelName = parseModelString(
            invitation['channel_name'],
            defaultValue: 'Private Channel',
          );
          final status = parseModelInt(invitation['status']);
          final statusText = _statusText(status);
          final statusColor = _statusColor(status);
          final createdAt = parseModelDateTime(invitation['created_at']);
          final expiresAt = invitation['expires_at'] == null
              ? null
              : parseModelDateTime(invitation['expires_at']);
          final peerUid = isMyInvitations
              ? parseModelString(invitation['inviter_uid'])
              : parseModelString(invitation['invitee_uid']);

          return ListTile(
            leading: CircleAvatar(
              child: Icon(
                isMyInvitations
                    ? CupertinoIcons.mail
                    : CupertinoIcons.tray_arrow_up,
              ),
            ),
            title: Text(
              channelName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isMyInvitations
                      ? t.main.inviterLabel(
                          uid: peerUid.isEmpty ? "-" : peerUid,
                        )
                      : t.main.inviteeLabel(
                          uid: peerUid.isEmpty ? "-" : peerUid,
                        ),
                ),
                Text(
                  t.chat.createdAtLabel(
                    time: DateTimeHelper.dateTimeFmt(
                      createdAt,
                      pattern: "yyyy-MM-dd HH:mm",
                      relative: false,
                    ),
                  ),
                ),
                if (expiresAt != null)
                  Text(
                    t.chat.expiredAtLabel(
                      time: DateTimeHelper.dateTimeFmt(
                        expiresAt,
                        pattern: "yyyy-MM-dd HH:mm",
                        relative: false,
                      ),
                    ),
                  ),
                // Internal IDs removed from UI display
              ],
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  statusText,
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (channelId.isNotEmpty)
                  IconButton(
                    onPressed: () => context.push('/channel/$channelId'),
                    icon: const Icon(CupertinoIcons.arrow_up_right, size: 18),
                    tooltip: t.discovery.openChannel,
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(minWidth: 22),
                  ),
              ],
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),
            isThreeLine: true,
            onTap: channelId.isEmpty
                ? null
                : () => context.push('/channel/$channelId'),
            titleAlignment: ListTileTitleAlignment.top,
            dense: false,
            subtitleTextStyle: Theme.of(context).textTheme.bodySmall
                ?.copyWith(height: 1.35),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    if (_isLoading) {
      return Scaffold(
        // 加载态与失败态都要给返回键（主态已有）：本页由频道详情
        // '/channel/invitations' push 进来，失败态只剩「重试」时用户会被困住。
        appBar: GlassAppBar(
          title: t.common.channelInvitations,
          automaticallyImplyLeading: true,
        ),
        body: ResourcePageLayout(
          child: const Center(child: CupertinoActivityIndicator()),
        ),
      );
    }

    if (_error != null) {
      return Scaffold(
        // 加载态与失败态都要给返回键（主态已有）：本页由频道详情
        // '/channel/invitations' push 进来，失败态只剩「重试」时用户会被困住。
        appBar: GlassAppBar(
          title: t.common.channelInvitations,
          automaticallyImplyLeading: true,
        ),
        body: ResourcePageLayout(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(_error ?? ''),
                AppSpacing.verticalMedium,
                CupertinoButton.filled(
                  onPressed: _loadInvitations,
                  child: Text(t.common.buttonRetry),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: GlassAppBar(
        automaticallyImplyLeading: true,
        title: t.common.channelInvitations,
        rightDMActions: [
          IconButton(
            onPressed: () => _loadInvitations(showLoading: false),
            icon: const Icon(CupertinoIcons.refresh, size: 22),
            tooltip: t.groupList.refresh,
          ),
        ],
      ),
      body: ResourcePageLayout(
        child: Column(
          children: [
            Material(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: TabBar(
                controller: _tabController,
                tabs: [
                  Tab(text: t.chat.myReceivedTab),
                  Tab(text: t.main.mySentTab),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildMyInvitationsView(),
                  _buildInvitationList(
                    invitations: _sentInvitations,
                    isMyInvitations: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMyInvitationsView() {
    if (_myInvitations.isEmpty) {
      return _buildInvitationList(
        invitations: _myInvitations,
        isMyInvitations: true,
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadInvitations(showLoading: false),
      child: ListView.separated(
        itemCount: _myInvitations.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final invitation = _myInvitations[index];
          final invitationId = parseModelString(
            invitation['id'] ?? invitation['invitation_id'],
          );
          final channelId = parseModelString(invitation['channel_id']);
          final channelName = parseModelString(
            invitation['channel_name'],
            defaultValue: 'Private Channel',
          );
          final status = parseModelInt(invitation['status']);
          final statusText = _statusText(status);
          final statusColor = _statusColor(status);
          final createdAt = parseModelDateTime(invitation['created_at']);
          final inviterUid = parseModelString(invitation['inviter_uid']);
          final isPending = status == 0 && invitation['wal_pending'] != true;
          final isProcessing =
              invitationId.isNotEmpty && _processingIds.contains(invitationId);

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: Padding(
              padding: AppSpacing.allMedium,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(CupertinoIcons.mail, size: 20),
                      AppSpacing.horizontalSmall,
                      Expanded(
                        child: Text(
                          channelName,
                          style: context.textStyle(
                            FontSizeType.subheadline,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Text(
                        statusText,
                        style: TextStyle(
                          color: statusColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.verticalSmall,
                  Text(
                    t.main.inviterLabel(
                      uid: inviterUid.isEmpty ? "-" : inviterUid,
                    ),
                  ),
                  Text(
                    t.chat.createdAtLabel(
                      time: DateTimeHelper.dateTimeFmt(
                        createdAt,
                        pattern: "yyyy-MM-dd HH:mm",
                        relative: false,
                      ),
                    ),
                  ),
                  if (isPending) ...[
                    AppSpacing.verticalMedium,
                    Row(
                      children: [
                        Expanded(
                          child: CupertinoButton(
                            onPressed: isProcessing
                                ? null
                                : () => _handleInvitationAction(
                                    invitation: invitation,
                                    accept: false,
                                  ),
                            child: Text(
                              isProcessing
                                  ? t.common.processingDots
                                  : t.main.reject,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton(
                            onPressed: isProcessing
                                ? null
                                : () => _handleInvitationAction(
                                    invitation: invitation,
                                    accept: true,
                                  ),
                            child: Text(
                              isProcessing
                                  ? t.common.processingDots
                                  : t.common.accept,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (channelId.isNotEmpty) ...[
                    AppSpacing.verticalSmall,
                    CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => context.push('/channel/$channelId'),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(CupertinoIcons.arrow_up_right, size: 18),
                          const SizedBox(width: 4),
                          Text(t.discovery.openChannel),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
