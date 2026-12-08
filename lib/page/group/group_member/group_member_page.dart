import 'package:imboy/component/ui/search_clear_icon.dart';
import 'package:imboy/component/ui/resource_page_layout.dart';

import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/ui/cell_pressable.dart';
import 'package:flutter/services.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/ui/avatar.dart';
import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/component/ui/nodata_view.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/api/group_member_api.dart';
import 'package:imboy/store/model/group_member_model.dart';
import 'package:imboy/store/repository/group_member_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/app_sizes.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:easy_refresh/easy_refresh.dart';

import 'package:imboy/page/group/group_role_rules.dart';

import 'group_member_mute_util.dart';
import 'mute_remaining_badge.dart';

/// 群成员列表页面
///
/// 体验优化：
/// - 顶部搜索栏（按昵称/群昵称即时过滤）
/// - 角色筛选分段控件（全部 / 群主 / 管理员 / 普通）
/// - 列表项统一 iOS 视觉
class GroupMemberPage extends ConsumerStatefulWidget {
  final String groupId;

  const GroupMemberPage({super.key, required this.groupId});

  @override
  ConsumerState<GroupMemberPage> createState() => _GroupMemberPageState();
}

class _GroupMemberPageState extends ConsumerState<GroupMemberPage> {
  final EasyRefreshController _refreshController = EasyRefreshController();
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  late final String _ownerUid;
  late final int _ownerSession;
  late final String _ownerEndpoint;
  int _loadGeneration = 0;

  List<GroupMemberModel> _memberList = [];
  int _currentPage = 1;
  final int _pageSize = 20;
  bool _hasMore = true;
  bool _isLoading = false;
  int _myRole = 1;

  /// 搜索关键字（即时过滤）
  String _keyword = '';

  /// 角色筛选：0=全部 4=群主 3=管理员 1=普通成员
  int _roleFilter = 0;

  StreamSubscription<dynamic>? _localeSubscription;
  // slice-9c：群成员禁言/解禁 S2C 事件订阅
  StreamSubscription<GroupMemberMuteEvent>? _ssMemberMute;
  StreamSubscription<GroupMemberUnmuteEvent>? _ssMemberUnmute;
  // G-09：群成员角色变更 S2C 事件订阅（角色徽章实时刷新）
  StreamSubscription<GroupMemberRoleEvent>? _ssMemberRole;

  bool get _ownerActive {
    final user = UserRepoLocal.to;
    return mounted &&
        _ownerUid.isNotEmpty &&
        user.currentUid == _ownerUid &&
        user.isCurrentSession(_ownerSession) &&
        !user.isAuthTransitioning &&
        Env().apiBaseUrl == _ownerEndpoint;
  }

  @override
  void initState() {
    super.initState();
    final user = UserRepoLocal.to;
    _ownerUid = user.currentUid;
    _ownerSession = user.sessionGeneration;
    _ownerEndpoint = Env().apiBaseUrl;
    user.addAuthListener(_onAuthChanged);
    _loadData();
    _localeSubscription = LocaleSettings.getLocaleStream().listen((_) {
      if (mounted) setState(() {});
    });
    _setupMuteEventListeners();
    _setupRoleEventListener();
  }

  void _resetMembers() {
    _loadGeneration++;
    _memberList = [];
    _currentPage = 1;
    _hasMore = true;
    _isLoading = false;
    _myRole = 1;
    _keyword = '';
    _roleFilter = 0;
    _searchController.clear();
  }

  void _onAuthChanged() {
    if (!mounted || _ownerActive) return;
    setState(_resetMembers);
  }

  @override
  void didUpdateWidget(covariant GroupMemberPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.groupId != widget.groupId) {
      _resetMembers();
      unawaited(_loadData());
    }
  }

  /// 订阅群成员禁言/解禁事件，实时刷新列表中对应成员的禁言徽章。
  void _setupMuteEventListeners() {
    _ssMemberMute = AppEventBus.on<GroupMemberMuteEvent>().listen(
      (event) {
        if (!mounted || !_ownerActive) return;
        if (event.gid.toString() != widget.groupId) return;
        if (event.userId.isEmpty) return;
        final idx = _memberList.indexWhere(
          (m) => m.userId.toString() == event.userId,
        );
        if (idx == -1) return;
        // BUG-11：不可变更新，替换匹配成员为新实例，避免原地修改 Model
        setState(() {
          _memberList = applyMemberMuteUpdate(
            _memberList,
            event.userId,
            event.muteUntilMs,
          );
        });
      },
      onError: (Object error) {
        debugPrint('[GroupMemberPage] mute event error: $error');
      },
    );

    _ssMemberUnmute = AppEventBus.on<GroupMemberUnmuteEvent>().listen(
      (event) {
        if (!mounted || !_ownerActive) return;
        if (event.gid.toString() != widget.groupId) return;
        if (event.userId.isEmpty) return;
        final idx = _memberList.indexWhere(
          (m) => m.userId.toString() == event.userId,
        );
        if (idx == -1) return;
        setState(() {
          _memberList = applyMemberMuteUpdate(_memberList, event.userId, null);
        });
      },
      onError: (Object error) {
        debugPrint('[GroupMemberPage] unmute event error: $error');
      },
    );
  }

  /// G-09：订阅群成员角色变更事件，实时刷新列表中对应成员的角色徽章
  /// （此前需重进页面才刷新）。复用禁言事件同款过滤：仅响应本群且成员在列。
  void _setupRoleEventListener() {
    _ssMemberRole = AppEventBus.on<GroupMemberRoleEvent>().listen(
      (event) {
        if (!mounted || !_ownerActive) return;
        if (event.gid.toString() != widget.groupId) return;
        if (event.userId.isEmpty) return;
        final idx = _memberList.indexWhere(
          (m) => m.userId.toString() == event.userId,
        );
        if (idx == -1) return;
        if (_memberList[idx].role == event.role) return;
        // 不可变更新：替换匹配成员为 copyWith(role:) 新实例（同 BUG-11 约定）
        setState(() {
          _memberList = [
            for (final m in _memberList)
              if (m.userId.toString() == event.userId)
                m.copyWith(role: event.role)
              else
                m,
          ];
        });
      },
      onError: (Object error) {
        debugPrint('[GroupMemberPage] role event error: $error');
      },
    );
  }

  @override
  void dispose() {
    _loadGeneration++;
    UserRepoLocal.to.removeAuthListener(_onAuthChanged);
    _searchController.dispose();
    _refreshController.dispose();
    _scrollController.dispose();
    _localeSubscription?.cancel();
    _ssMemberMute?.cancel();
    _ssMemberUnmute?.cancel();
    _ssMemberRole?.cancel();
    super.dispose();
  }

  Future<void> _loadData({bool refresh = false}) async {
    if (_isLoading || !_ownerActive) return;
    final generation = ++_loadGeneration;
    final groupId = widget.groupId;
    bool isCurrent() =>
        mounted &&
        _ownerActive &&
        generation == _loadGeneration &&
        widget.groupId == groupId;
    void checkCurrent() {
      if (!isCurrent()) throw StateError('Member load scope changed');
    }

    if (refresh) {
      _currentPage = 1;
      _hasMore = true;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // 获取当前用户角色
      if (refresh || _myRole == 1) {
        String currentUid = UserRepoLocal.to.currentUid;
        GroupMemberModel? myMember = await GroupMemberRepo().findByUserId(
          groupId,
          currentUid,
        );
        checkCurrent();
        if (myMember != null) {
          _myRole = myMember.role;
        }
      }

      // 先从本地数据库加载
      GroupMemberRepo repo = GroupMemberRepo();
      final database = await SqliteService.to.db;
      checkCurrent();
      if (database == null) throw StateError('Member database unavailable');
      if (refresh) {
        final cached = await repo.page(
          limit: _pageSize,
          where: "${GroupMemberRepo.groupId} = ?",
          whereArgs: [groupId],
          orderBy:
              "${GroupMemberRepo.role} DESC, ${GroupMemberRepo.createdAt} ASC",
        );
        checkCurrent();
        _memberList = cached;
      }

      // 从服务器同步数据
      Map<String, dynamic>? payload = await GroupMemberApi().page(
        gid: groupId,
        page: _currentPage,
        size: _pageSize,
      );
      checkCurrent();

      if (payload != null && payload['list'] != null) {
        final list = IMBoyHttpResponse.payloadList(payload);
        final newMembers = await database.transaction<List<GroupMemberModel>>((
          txn,
        ) async {
          final members = <GroupMemberModel>[];
          for (final item in list) {
            checkCurrent();
            members.add(await repo.save(item, txn: txn));
            checkCurrent();
          }
          return members;
        });
        checkCurrent();
        SqliteService.to.clearQueryCache(GroupMemberRepo.tableName);

        if (refresh || _currentPage == 1) {
          _memberList = newMembers;
        } else {
          _memberList = [..._memberList, ...newMembers];
        }

        // 检查是否还有更多数据
        int total = IMBoyHttpResponse.payloadInt(payload, 'total') ?? 0;
        _hasMore = _memberList.length < total;

        // 成员信息整页刷新（含头像变更）→ 群头像拼图缓存按 gid 失效，
        // 下次 load 拿到新头像列表
        AppEventBus.fire(
          GroupMemberUpdateEvent(
            groupId: groupId,
            userId: _ownerUid,
            changeType: 'refresh',
          ),
        );
      } else if (_currentPage > 1) {
        // 业务失败（HTTP 200 但 ok=false，如服务端返回 error）：与下方
        // catch 网络异常同一防线——回滚页码，否则下次 _loadMore 直接跳到
        // 再下一页，被跳过的成员在本次会话内永久漏页
        iPrint('[GroupMember] 分页业务失败: page=$_currentPage');
        _currentPage--;
        AppLoading.showError(t.common.loadError);
      }

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      if (!isCurrent()) return;
      iPrint('[GroupMember] 加载成员失败: ${e.runtimeType}');
      AppLoading.showError(t.common.loadError);
      // 分页失败回滚页码，否则被跳过的那一页成员永久丢失（下次 _loadMore
      // 直接跳到再下一页），直到手动下拉刷新才自愈。
      if (_currentPage > 1) _currentPage--;
    } finally {
      if (mounted && !_ownerActive) {
        _onAuthChanged();
      } else if (isCurrent()) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _loadMore() async {
    if (!_ownerActive || !_hasMore || _isLoading) {
      return;
    }

    _currentPage++;
    await _loadData();
  }

  /// 本地过滤（搜索关键字 + 角色筛选）
  List<GroupMemberModel> get _filteredList {
    var list = _memberList;
    // 角色筛选
    if (_roleFilter != 0) {
      if (_roleFilter == 1) {
        // 普通成员：role <= 2（成员+嘉宾）
        list = list.where((m) => m.role <= 2).toList();
      } else {
        list = list.where((m) => m.role == _roleFilter).toList();
      }
    }
    // 关键字搜索
    final kw = _keyword.trim().toLowerCase();
    if (kw.isNotEmpty) {
      list = list.where((m) {
        return m.nickname.toLowerCase().contains(kw) ||
            m.alias.toLowerCase().contains(kw);
      }).toList();
    }
    return list;
  }

  /// 构建角色标签
  Widget _buildRoleBadge(int role) {
    String label;
    Color color;

    switch (role) {
      case 4:
        label = t.group.groupOwner;
        color = AppColors.iosOrange;
        break;
      case 3:
        label = t.group.groupAdmin;
        color = AppColors.getIosBlue(Theme.of(context).brightness);
        break;
      default:
        return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: AppRadius.borderRadiusTiny,
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: context.textStyle(
          FontSizeType.tiny,
          color: color,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildListItem(BuildContext context, GroupMemberModel member) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final groupId = widget.groupId;

    return CellPressable(
      onTap: () async {
        if (!_ownerActive || widget.groupId != groupId) return;
        HapticFeedback.selectionClick();
        final result = await context.push<bool>(
          '/group/member_detail',
          extra: {'groupId': groupId, 'userId': member.userId},
        );

        // 如果成员被移除或群主已转让，刷新列表
        if (result == true &&
            mounted &&
            _ownerActive &&
            widget.groupId == groupId) {
          _loadData(refresh: true);
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.regular,
          vertical: AppSpacing.medium,
        ),
        child: Row(
          children: [
            // 头像
            Avatar(imgUri: member.avatar, width: 48, height: 48),
            const SizedBox(width: AppSpacing.medium),
            // 昵称和签名
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          member.alias.isEmpty ? member.nickname : member.alias,
                          style: ThemeManager.instance.getTextStyle(
                            FontSizeType.body,
                            fontWeight: FontWeight.w500,
                            color: colorScheme.onSurface,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isGroupAdmin(member.role))
                        _buildRoleBadge(member.role),
                      // 禁言剩余时间徽章
                      MuteRemainingBadge(
                        muteUntilMs: member.muteUntilMs,
                        nowMs: DateTime.now().millisecondsSinceEpoch,
                      ),
                    ],
                  ),
                  if (member.sign.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.tiny),
                    Text(
                      member.sign,
                      style: ThemeManager.instance.getTextStyle(
                        FontSizeType.small,
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ],
              ),
            ),
            // 箭头
            Icon(
              CupertinoIcons.chevron_right,
              size: 14,
              color: colorScheme.onSurface.withValues(alpha: 0.3),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final filtered = _filteredList;
    final groupId = widget.groupId;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: GlassAppBar(
        automaticallyImplyLeading: true,
        title:
            '${t.group.groupMembers} (${_ownerActive ? _memberList.length : 0})',
      ),
      body: ResourcePageLayout(
        child: Column(
          children: [
            // 搜索栏
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.regular,
                AppSpacing.medium,
                AppSpacing.regular,
                AppSpacing.small,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CupertinoSearchTextField(
                    controller: _searchController,
                    enabled: _ownerActive,
                    placeholder: t.common.search,
                    suffixIcon: SearchClearIcon(semanticLabel: t.common.clear),
                    suffixInsets: EdgeInsets.zero,
                    onChanged: (v) {
                      if (!_ownerActive || widget.groupId != groupId) return;
                      setState(() => _keyword = v);
                    },
                  ),
                  AppSpacing.verticalTiny,
                  Text(
                    t.group.searchLoadedMembers,
                    style: context.textStyle(
                      FontSizeType.caption2,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            // 角色筛选分段控件
            if (_ownerActive)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.regular,
                ).copyWith(bottom: AppSpacing.small),
                child: SizedBox(
                  width: double.infinity,
                  child: CupertinoSlidingSegmentedControl<int>(
                    groupValue: _roleFilter,
                    thumbColor: colorScheme.surface,
                    padding: const EdgeInsets.all(3),
                    children: {
                      0: _segmentLabel(t.groupList.attrAll, _roleFilter == 0),
                      4: _segmentLabel(t.group.groupOwner, _roleFilter == 4),
                      3: _segmentLabel(t.group.groupAdmin, _roleFilter == 3),
                      // TODO(i18n): t.group.memberOrdinary
                      1: _segmentLabel(
                        t.group.groupMemberRoleLabel,
                        _roleFilter == 1,
                      ),
                    },
                    onValueChanged: (v) {
                      if (!_ownerActive || widget.groupId != groupId) return;
                      if (v != null) setState(() => _roleFilter = v);
                    },
                  ),
                ),
              ),
            // 列表
            Expanded(
              child: !_ownerActive
                  ? const SizedBox.shrink()
                  : _isLoading && _memberList.isEmpty
                  ? const Center(child: CupertinoActivityIndicator())
                  : _memberList.isEmpty
                  ? NoDataView(text: t.common.noData)
                  : filtered.isEmpty
                  ? _isLoading
                        ? const Center(child: CupertinoActivityIndicator())
                        : _buildFilteredEmpty()
                  : EasyRefresh(
                      controller: _refreshController,
                      header: const CupertinoHeader(),
                      footer: const CupertinoFooter(),
                      onRefresh: () async {
                        await _loadData(refresh: true);
                      },
                      onLoad: _hasMore ? _loadMore : null,
                      child: ListView.builder(
                        controller: _scrollController,
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final member = filtered[index];
                          return Column(
                            children: [
                              _buildListItem(context, member),
                              if (index < filtered.length - 1)
                                Divider(
                                  height: 1,
                                  indent: 76,
                                  endIndent: 16,
                                  color: colorScheme.outline.withValues(
                                    alpha: 0.1,
                                  ),
                                ),
                            ],
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  /// 分段控件标签
  Widget _segmentLabel(String text, bool selected) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppSizes.touchTarget),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(
            text,
            style: context.textStyle(
              FontSizeType.caption2,
              fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              color: selected
                  ? AppColors.getIosBlue(Theme.of(context).brightness)
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  /// 筛选后无结果时的空状态（区分搜索无结果 vs 该角色无成员）
  Widget _buildFilteredEmpty() {
    // 有搜索关键字 → 搜索无结果；有角色筛选 → 该角色暂无成员
    if (_keyword.trim().isNotEmpty) {
      return NoDataView(
        text: t.common.searchNoResults,
        icon: CupertinoIcons.search,
        onTop: _hasMore ? _loadMore : null,
        retryLabel: t.common.loadMore,
      );
    }
    // 纯角色筛选无结果
    final roleName = switch (_roleFilter) {
      4 => t.group.groupOwner,
      3 => t.group.groupAdmin,
      _ => t.common.noData,
    };
    return NoDataView(
      // TODO(i18n): 补充 t.group.noMemberInRole(key: roleName)
      text: t.group.noMemberWithRole(roleName: roleName),
      icon: CupertinoIcons.person_2,
      onTop: _hasMore ? _loadMore : null,
      retryLabel: t.common.loadMore,
    );
  }
}
