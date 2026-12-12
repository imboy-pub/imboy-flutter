import 'dart:async';

import 'package:imboy/component/ui/cell_pressable.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/app_radius.dart';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/image_gallery/image_gallery.dart'
    show zoomInPhotoViewGalleryWithInitialPage;
import 'package:imboy/component/ui/shimmer_list.dart';
import 'package:imboy/component/ui/avatar.dart';
import 'package:imboy/component/ui/ios_settings_ui.dart';
import 'package:imboy/config/routes.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/asset_url_resolver.dart';
import 'package:imboy/service/moment_feed_refresh.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:octo_image/octo_image.dart';

import 'moment_confirm_dialog.dart';
import 'moment_interactions.dart';
import 'moment_meta_view.dart';
import 'moment_notify/moment_notify_provider.dart';
import 'moment_utils.dart';
import 'widgets/moment_empty_state_icon.dart';

import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'package:imboy/modules/moment_social/application/moment_facade.dart';

/// 朋友圈页面 - 对标微信朋友圈体验重构
class MomentFeedPage extends StatefulWidget {
  const MomentFeedPage({super.key, this.facade});

  final MomentFacade? facade;

  @override
  State<MomentFeedPage> createState() => _MomentFeedPageState();
}

class _MomentFeedPageState extends State<MomentFeedPage> {
  MomentFacade get _api => widget.facade ?? MomentFacade.instance;
  final ScrollController _scrollController = ScrollController();

  List<Map<String, dynamic>> _items = [];
  String? _cursor;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  // 点赞防抖：正在请求中的动态 id（避免快速双击 like/unlike 乱序）
  final Set<String> _likingMomentIds = {};
  bool _loadMoreError = false;
  bool _hasMore = true;
  bool _isStale = false;

  StreamSubscription<MomentTimelineChangedEvent>? _momentSub;
  final _owner = MomentFeedRefresh.captureOwner();
  final _deletedIds = <String>{};
  Timer? _refreshRetry;
  int _feedRevision = 0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _deletedIds.addAll(MomentFeedRefresh.deletedIds(_owner));
    _momentSub = AppEventBus.on<MomentTimelineChangedEvent>().listen((event) {
      if (!mounted || _owner?.isCurrent == false) return;
      if (event.action == momentActionDeleted &&
          MomentFeedRefresh.deletedIds(_owner).contains(event.momentId)) {
        _deletedIds.add(event.momentId);
        setState(() => _items = removeMomentById(_items, event.momentId));
      }
      if (shouldRefreshFeedOnEvent(event.action)) {
        // 发布新帖后刷新并滚到顶部（让用户立刻看到自己刚发的帖）
        final isNewPost = event.action == 'moment_new';
        _fetchFirstPage().then((ok) {
          if (ok == true && isNewPost && mounted) _scrollToTop();
        });
      }
    });
    _loadInitial();
  }

  @override
  void dispose() {
    _refreshRetry?.cancel();
    _momentSub?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (!shouldTriggerFeedLoadMore(
      pixels: position.pixels,
      maxExtent: position.maxScrollExtent,
      isLoadingMore: _isLoadingMore,
      hasMore: _hasMore,
    )) {
      return;
    }
    _loadMore();
  }

  Future<void> _loadInitial() async {
    setState(() => _isLoading = true);
    await _fetchFirstPage();
  }

  Future<void> _refresh() async {
    final ok = await _fetchFirstPage();
    // 下拉刷新失败时：若已有数据（非首屏），toast 提示而非突兀 banner
    if (ok == false && mounted && _items.isNotEmpty) {
      AppLoading.showError(t.common.loadError);
    }
  }

  /// 滚动到列表顶部，等下一帧确保新数据已布局。
  void _scrollToTop() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  bool _visible(Map<String, dynamic> item) =>
      !_deletedIds.contains(parseModelString(item['id']));

  /// 被新请求取代时返回 null，不弹出网络失败提示。
  Future<bool?> _fetchFirstPage() async {
    _refreshRetry?.cancel();
    final revision = ++_feedRevision;
    final owner = _owner;
    final pending = owner == null ? null : MomentFeedRefresh.pending(owner);
    List<Map<String, dynamic>>? remoteEnriched;
    String? nextCursor;
    bool? hasMore;
    try {
      final page = await _api.getFeedPage(limit: 20);
      remoteEnriched = await enrichItemsWithAuthor(page.list);
      nextCursor = page.nextCursor;
      hasMore = page.hasMore;
    } on Exception {
      remoteEnriched = null;
    }
    if (!mounted || revision != _feedRevision || owner?.isCurrent == false) {
      return null;
    }
    final snapshot = pickFeedSnapshot(remote: remoteEnriched, cached: _items);
    setState(() {
      _items = snapshot.items.where(_visible).toList();
      _isStale = snapshot.isStale;
      if (!snapshot.isStale) {
        _cursor = nextCursor;
        _hasMore = hasMore ?? _hasMore;
      }
      _isLoading = false;
    });
    if (owner != null && pending != null) {
      if (!snapshot.isStale && snapshot.items.every(_visible)) {
        try {
          await MomentFeedRefresh.complete(owner, pending);
        } on Object catch (error) {
          debugPrint('Moment refresh persistence failed: ${error.runtimeType}');
        }
      }
      if (mounted &&
          revision == _feedRevision &&
          MomentFeedRefresh.pending(owner) != null) {
        _refreshRetry = Timer(const Duration(seconds: 15), () {
          if (mounted && owner.isCurrent) unawaited(_fetchFirstPage());
        });
      }
    }
    return !snapshot.isStale;
  }

  Future<void> _loadMore() async {
    if (_cursor == null || _cursor!.isEmpty || _isLoadingMore) return;
    final revision = _feedRevision;
    setState(() {
      _isLoadingMore = true;
      _loadMoreError = false;
    });
    try {
      final page = await _api.getFeedPage(cursor: _cursor, limit: 20);
      if (!mounted) return;
      final enriched = await enrichItemsWithAuthor(page.list);
      if (!mounted) return;
      if (revision != _feedRevision || _owner?.isCurrent == false) {
        setState(() => _isLoadingMore = false);
        return;
      }
      setState(() {
        _items = [..._items, ...enriched.where(_visible)];
        _cursor = page.nextCursor;
        _hasMore = page.hasMore;
        _isLoadingMore = false;
      });
    } on Exception catch (_) {
      // 失败时标记错误，列表末尾渲染"加载失败，点击重试"
      if (mounted) {
        setState(() {
          _isLoadingMore = false;
          _loadMoreError =
              revision == _feedRevision && _owner?.isCurrent != false;
        });
      }
    }
  }

  Future<void> _toggleLike(Map<String, dynamic> moment) async {
    final momentId = parseModelString(moment['id']);
    if (momentId.isEmpty) return;
    // 防抖：同一条动态点赞请求 in-flight 期间忽略重复点击，避免快速双击
    // 发出 like/unlike 两个乱序请求导致本地与服务端最终状态不一致。
    if (_likingMomentIds.contains(momentId)) return;
    final liked = parseModelBool(moment['liked']);
    // 点赞/取消点赞轻触感反馈
    HapticFeedback.lightImpact();
    final oldItems = _items;
    _likingMomentIds.add(momentId);
    setState(() {
      _items = _items
          .map(
            (item) => parseModelString(item['id']) == momentId
                ? applyOptimisticLikeToggle(item)
                : item,
          )
          .toList();
    });
    try {
      final ok = liked
          ? await _api.unlikePost(momentId)
          : await _api.likePost(momentId);
      if (!ok && mounted) {
        setState(() => _items = oldItems.where(_visible).toList());
      }
    } on Exception catch (_) {
      if (mounted) setState(() => _items = oldItems.where(_visible).toList());
    } finally {
      _likingMomentIds.remove(momentId);
    }
  }

  Future<void> _deleteMoment(Map<String, dynamic> moment) async {
    final momentId = parseModelString(moment['id']);
    if (momentId.isEmpty) return;
    final confirmed = await showMomentConfirmDialog(
      context,
      title: t.common.delete,
      message: t.common.momentsDeleteConfirm,
      isDestructive: true,
    );
    if (!confirmed || !mounted) return;
    final oldItems = _items;
    setState(() {
      _items = removeMomentById(_items, momentId);
    });
    try {
      if (await _api.deletePost(momentId)) {
        AppEventBus.fire(
          MomentTimelineChangedEvent(
            action: 'moment_deleted',
            momentId: momentId,
            payload: const {},
          ),
        );
      } else if (mounted) {
        setState(() => _items = oldItems.where(_visible).toList());
        AppLoading.showError(t.common.momentsDeleteFailed);
      }
    } on Exception catch (_) {
      if (mounted) setState(() => _items = oldItems.where(_visible).toList());
    }
  }

  /// 系统分享面板分享动态文字内容（对齐 profile_page._shareProfile 的用法）。
  Future<void> _shareMoment(Map<String, dynamic> item) async {
    final displayName = resolveMomentDisplayName(
      remark: parseModelString(item['author_remark']),
      nickname: parseModelString(item['author_nickname']),
      uid: parseModelString(item['author_uid']),
    );
    final content = parseModelString(item['content']);
    final text = content.isEmpty ? displayName : '$displayName: $content';
    try {
      await SharePlus.instance.share(ShareParams(text: text));
    } on Exception catch (e) {
      iPrint('[MomentFeed] 分享失败: $e');
      if (mounted) AppLoading.showError(t.common.shareFailed);
    }
  }

  /// 弹出卡片操作菜单（赞 / 评论 / 删除）。
  void _showActionSheet(
    BuildContext context,
    Map<String, dynamic> item,
    bool canDelete,
  ) {
    HapticFeedback.selectionClick();
    final liked = parseModelBool(item['liked']);
    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.of(ctx).pop();
              _toggleLike(item);
            },
            child: Text(
              liked
                  ? t.discovery.momentActionCancelLike
                  : t.discovery.momentActionLike,
            ),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.of(ctx).pop();
              context.push(
                '${AppRoutes.momentRoot}/${parseModelString(item['id'])}',
              );
            },
            child: Text(t.discovery.momentActionComment),
          ),
          // 分享（系统分享面板）。应用内"转发到聊天"需要一个真实的
          // flutter_chat_core Message 实例（见 send_to_page.dart 路由层
          // `extra?['msg'] as Message`），动态是纯 REST Map，与聊天消息领域
          // 模型无关，凭空构造会有崩溃风险，故此处只接系统分享，不臆造入口。
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.of(ctx).pop();
              _shareMoment(item);
            },
            child: Text(t.common.share),
          ),
          if (canDelete)
            CupertinoActionSheetAction(
              isDestructiveAction: true,
              onPressed: () {
                Navigator.of(ctx).pop();
                _deleteMoment(item);
              },
              child: Text(t.discovery.momentActionDelete),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text(t.discovery.momentActionCancel),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return IosPageTemplate(
      title: t.discovery.moments,
      controller: _scrollController,
      actions: [
        const _MomentNotifyEntry(),
        // 纯图标按钮，CupertinoButton 无 tooltip 参数，须显式 Semantics
        // 才有读屏标签（与同文件 _MomentNotifyEntry 写法一致）。
        Semantics(
          label: t.main.publish,
          child: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.push(AppRoutes.momentCreate),
            child: const Icon(CupertinoIcons.camera, size: 22),
          ),
        ),
      ],
      slivers: [
        CupertinoSliverRefreshControl(onRefresh: _refresh),
        if (_isStale)
          SliverToBoxAdapter(
            child: MomentStaleBanner(isStale: _isStale, onRetry: _refresh),
          ),
        if (_isLoading)
          const SliverFillRemaining(child: ShimmerList(itemHeight: 140))
        else if (_items.isEmpty)
          SliverFillRemaining(child: _buildEmptyState())
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                if (index >= _items.length) {
                  // 触底加载区：失败时显示重试，否则转圈
                  if (_loadMoreError) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: CupertinoButton(
                          onPressed: _loadMore,
                          child: Text(
                            t.common.loadError,
                            style: context.textStyle(
                              FontSizeType.footnote,
                              color: AppColors.iosGray,
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(child: CupertinoActivityIndicator()),
                  );
                }
                final item = _items[index];
                final currentUid = currentUidOrEmpty();
                final canDelete = canDeleteMoment(item, currentUid);
                return Column(
                  children: [
                    _MomentCard(
                      item: item,
                      canDelete: canDelete,
                      onTap: () => context.push(
                        '${AppRoutes.momentRoot}/${parseModelString(item['id'])}',
                      ),
                      onActionTap: () =>
                          _showActionSheet(context, item, canDelete),
                    ),
                    Divider(
                      height: 0.5,
                      indent: 16,
                      endIndent: 16,
                      color: AppColors.getIosSeparator(theme.brightness)
                          .withValues(alpha: 0.3),
                    ),
                  ],
                );
              },
              childCount:
                  _items.length + ((_isLoadingMore || _loadMoreError) ? 1 : 0),
            ),
          ),
      ],
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 缓慢呼吸缩放，让空状态不那么"死"
          const MomentEmptyStateIcon(
            icon: CupertinoIcons.photo_on_rectangle,
            size: 60,
          ),
          AppSpacing.verticalRegular,
          Text(
            t.common.momentsNoData,
            style: context.textStyle(
              FontSizeType.subheadline,
              color: AppColors.iosGray,
            ),
          ),
        ],
      ),
    );
  }
}

class MomentStaleBanner extends StatelessWidget {
  final bool isStale;
  final VoidCallback onRetry;
  const MomentStaleBanner({
    super.key,
    required this.isStale,
    required this.onRetry,
  });
  @override
  Widget build(BuildContext context) {
    if (!isStale) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      color: AppColors.iosOrange.withValues(alpha: 0.1),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(
            CupertinoIcons.exclamationmark_circle,
            size: 18,
            color: AppColors.iosOrange,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              t.discovery.momentsFeedStale,
              style: context.textStyle(
                FontSizeType.footnote,
                color: AppColors.iosOrange,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: onRetry,
            child: Text(
              t.common.buttonRetry,
              style: context.textStyle(
                FontSizeType.footnote,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 朋友圈动态卡片（微信式重构）。
class _MomentCard extends StatelessWidget {
  final Map<String, dynamic> item;
  final bool canDelete;
  final VoidCallback onTap;
  final VoidCallback onActionTap;

  const _MomentCard({
    required this.item,
    required this.canDelete,
    required this.onTap,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final displayName = resolveMomentDisplayName(
      remark: parseModelString(item['author_remark']),
      nickname: parseModelString(item['author_nickname']),
      uid: parseModelString(item['author_uid']),
    );
    final authorAvatar = parseModelString(item['author_avatar']);
    final stats = item['stats'] is Map
        ? Map<String, dynamic>.from(item['stats'] as Map)
        : const <String, dynamic>{};
    final media = normalizeMedia(item['media']);
    final theme = Theme.of(context);
    final likeCount = parseModelInt(stats['like_count']);
    final commentCount = parseModelInt(stats['comment_count']);
    final likers = parseRecentLikers(item);
    final commentsPreview = parseCommentsPreview(item);

    // DESIGN.md §13.2：卡片点击态用 CellPressable，禁用 Material Ripple
    return CellPressable(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Avatar(
              imgUri: authorAvatar,
              width: 42,
              height: 42,
              // Hero 共享元素：feed→详情头像平滑过渡
              heroTag: 'moment_avatar_${parseModelString(item['id'])}',
              // 点作者头像跳资料页（对齐微信）
              onTap: () => context.push(
                '/contact/people/${parseModelString(item['author_uid'])}'
                '?scene=contact_page',
              ),
            ),
            AppSpacing.horizontalMedium,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 作者名 + 右上角操作入口
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        // 点作者名跳资料页（对齐微信，与头像一致）
                        child: CellPressable(
                          onTap: () => context.push(
                            '/contact/people/${parseModelString(item['author_uid'])}'
                            '?scene=contact_page',
                          ),
                          child: Text(
                            displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: context.textStyle(
                              FontSizeType.medium,
                              fontWeight: FontWeight.w600,
                              color: AppColors.getWechatBlue(theme.brightness),
                            ),
                          ),
                        ),
                      ),
                      // 右上角•••操作入口，命中区 44×44
                      CellPressable(
                        onTap: onActionTap,
                        child: Semantics(
                          // 该按钮弹出「赞/评论/删除」整套 Action Sheet，
                          // 标签应为"更多操作"，此前误标成"评论"误导读屏用户。
                          label: t.discovery.momentActionMore,
                          child: const SizedBox(
                            width: 44,
                            height: 44,
                            child: Center(
                              child: Icon(
                                CupertinoIcons.ellipsis,
                                size: 18,
                                color: AppColors.iosGray,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (parseModelString(item['content']).isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: _MomentContent(
                        content: parseModelString(item['content']),
                        onViewFull: onTap,
                      ),
                    ),
                  if (media.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: _MomentMediaPreview(media: media),
                    ),
                  // 位置地标 + @提醒摘要（有才显示，均为轻量纯展示 token 化）
                  if (normalizeMomentLocation(item['location']) != null ||
                      momentAtNames(item).isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 4,
                        children: [
                          MomentLocationLabel(rawLocation: item['location']),
                          MomentAtSummary(item: item),
                        ],
                      ),
                    ),
                  // 点赞人行（微信核心社交反馈）— AnimatedSize 让出现/消失高度平滑过渡
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                    alignment: Alignment.topCenter,
                    child:
                        (likeCount > 0 ||
                            likers.isNotEmpty ||
                            commentCount > 0 ||
                            commentsPreview.isNotEmpty)
                        ? Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: _MomentLikersRow(
                              likers: likers,
                              totalCount: likeCount,
                              commentCount: commentCount,
                              comments: commentsPreview,
                              onTap: onTap,
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                  // 底部时间行（相对时间，定时刷新避免"刚刚"假死）
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: _RelativeTimeText(
                      createdAt: parseModelString(item['created_at']),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Feed 卡片正文：超长文本默认折叠（6 行），「全文」展开/「收起」折叠。
///
/// 替代原先无限制 Text——长文会把卡片撑成几屏高，破坏列表浏览。
/// 短文（<140 字）不显示展开按钮。
class _MomentContent extends StatefulWidget {
  final String content;
  final VoidCallback? onViewFull;

  const _MomentContent({required this.content, this.onViewFull});

  @override
  State<_MomentContent> createState() => _MomentContentState();
}

class _MomentContentState extends State<_MomentContent> {
  bool _expanded = false;

  /// 约 6 行的字符阈值，超过则显示「全文」。
  bool get _isLong => widget.content.length > 140;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 展开后用 SelectableText（可复制），折叠态用 Text（避免手势冲突）
        if (_expanded)
          SelectableText(
            widget.content,
            style: context
                .textStyle(FontSizeType.subheadline)
                .copyWith(height: 1.45),
          )
        else
          Text(
            widget.content,
            maxLines: 6,
            overflow: TextOverflow.ellipsis,
            style: context
                .textStyle(FontSizeType.subheadline)
                .copyWith(height: 1.45),
          ),
        if (_isLong)
          CellPressable(
            onTap: () => setState(() => _expanded = !_expanded),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 44),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  _expanded
                      ? t.discovery.momentCollapse
                      : t.discovery.momentShowFull,
                  style: context.textStyle(
                    FontSizeType.footnote,
                    color: AppColors.wechatBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// 时间戳定时刷新：解决停留时"刚刚"假死问题。
///
/// 最近 1 小时内每 60 秒重建一次（"刚刚"→"N分钟前"过渡自然）；
/// 超过 1 小时变化慢，不启用 Timer，避免无效开销。
/// 列表滚动回收时 dispose 自动取消 Timer。
class _RelativeTimeText extends StatefulWidget {
  final String createdAt;

  const _RelativeTimeText({required this.createdAt});

  @override
  State<_RelativeTimeText> createState() => _RelativeTimeTextState();
}

class _RelativeTimeTextState extends State<_RelativeTimeText> {
  Timer? _timer;
  int _tick = 0;

  @override
  void initState() {
    super.initState();
    _maybeStartTimer();
  }

  void _maybeStartTimer() {
    final dt = DateTime.tryParse(widget.createdAt.trim());
    if (dt == null) return;
    final diffMin = DateTime.now().difference(dt.toLocal()).inMinutes;
    // 只在最近 1 小时内启用定时刷新
    if (diffMin < 60) {
      _timer = Timer.periodic(const Duration(seconds: 60), (_) {
        if (mounted) setState(() => _tick++);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // _tick 引用确保 Timer 触发时重建
    assert(_tick >= 0);
    return Text(
      momentRelativeTime(widget.createdAt),
      style: context.textStyle(FontSizeType.small, color: AppColors.iosGray),
    );
  }
}

/// 点赞心形：点赞数增加时做一次弹跳动画（1.0→1.3→1.0）。
class _AnimatedHeart extends StatefulWidget {
  final int count;
  const _AnimatedHeart({required this.count});

  @override
  State<_AnimatedHeart> createState() => _AnimatedHeartState();
}

class _AnimatedHeartState extends State<_AnimatedHeart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  int _prevCount = 0;

  @override
  void initState() {
    super.initState();
    _prevCount = widget.count;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(
          begin: 1.0,
          end: 1.3,
        ).chain(CurveTween(curve: Curves.easeOut)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.3,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.elasticOut)),
        weight: 50,
      ),
    ]).animate(_controller);
  }

  @override
  void didUpdateWidget(_AnimatedHeart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count > _prevCount) {
      _controller.forward(from: 0);
    }
    _prevCount = widget.count;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: Icon(
        CupertinoIcons.heart_fill,
        size: 14,
        color: AppColors.getWechatBlue(Theme.of(context).brightness),
      ),
    );
  }
}

/// 点赞人行：左侧心形图标 + 「张三、李四 等 N 人赞了」；
/// 同一灰底气泡内内联评论预览（微信式 `昵称: 内容` / `甲 回复 @乙：内容`，
/// 最多 3 条）；预览未覆盖全部评论时外显评论数行充当「查看全部」入口。
/// 点击任意区域进详情。
class _MomentLikersRow extends StatelessWidget {
  final List<Map<String, dynamic>> likers;
  final int totalCount;
  final int commentCount;
  final List<Map<String, dynamic>> comments;
  final VoidCallback onTap;

  const _MomentLikersRow({
    required this.likers,
    required this.totalCount,
    this.commentCount = 0,
    this.comments = const [],
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    final linkColor = AppColors.getWechatBlue(brightness);
    final label = buildLikersLabel(likers, totalCount, translations: context.t);
    final hasLikes = label.isNotEmpty;
    final hasPreview = comments.isNotEmpty;
    // 预览已覆盖全部评论时，计数行是冗余信息，隐藏；未覆盖时保留作
    // 「查看全部 N 条」入口（点击整卡进详情）。
    final showCountRow = commentCount > comments.length;
    if (!hasLikes && !hasPreview && !showCountRow) {
      return const SizedBox.shrink();
    }
    // DESIGN.md §13.2：点赞行用 CellPressable，禁用 Material Ripple
    return CellPressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: brightness == Brightness.dark
              ? AppColors.darkSurfaceGroupedTertiary
              : AppColors.lightSurfaceGrouped,
          borderRadius: AppRadius.borderRadiusMedium,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (hasLikes)
              Row(
                children: [
                  _AnimatedHeart(count: totalCount),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyle(
                        FontSizeType.footnote,
                        color: linkColor,
                      ),
                    ),
                  ),
                ],
              ),
            if (hasLikes && (hasPreview || showCountRow))
              AppSpacing.verticalTiny,
            if (hasPreview)
              ...comments.map((c) => _buildCommentLine(context, c, linkColor)),
            if (hasPreview && showCountRow) AppSpacing.verticalTiny,
            if (showCountRow)
              Row(
                children: [
                  Icon(CupertinoIcons.chat_bubble, size: 14, color: linkColor),
                  const SizedBox(width: 6),
                  Text(
                    '$commentCount',
                    style: context.textStyle(
                      FontSizeType.footnote,
                      color: linkColor,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  /// 单条评论预览行：蓝色名字段 + 分隔符 + 正文色内容，最多 2 行省略。
  Widget _buildCommentLine(
    BuildContext context,
    Map<String, dynamic> comment,
    Color linkColor,
  ) {
    final displayName = resolveMomentDisplayName(
      remark: parseModelString(comment['user_remark']),
      nickname: parseModelString(comment['user_nickname']),
      uid: parseModelString(comment['user_id']),
    );
    final replyToUid = extractCommentReplyTarget(comment);
    final replyToName = replyToUid.isEmpty
        ? ''
        : resolveMomentDisplayName(
            remark: parseModelString(comment['reply_to_remark']),
            nickname: parseModelString(comment['reply_to_nickname']),
            uid: replyToUid,
          );
    final nameSegment = buildCommentPreviewNameSegment(
      displayName: displayName,
      replyToName: replyToName,
      prefix: t.chat.momentsReplyPrefix,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text.rich(
        TextSpan(
          style: context
              .textStyle(FontSizeType.footnote)
              .copyWith(height: 1.35),
          children: [
            TextSpan(
              text: '$nameSegment${t.chat.momentsReplySeparator}',
              style: context.textStyle(
                FontSizeType.footnote,
                color: linkColor,
                fontWeight: FontWeight.w500,
              ),
            ),
            TextSpan(text: parseModelString(comment['content'])),
          ],
        ),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }
}

class _MomentMediaPreview extends StatelessWidget {
  final List<Map<String, dynamic>> media;
  const _MomentMediaPreview({required this.media});
  @override
  Widget build(BuildContext context) {
    final imageUrls = media
        .where((m) => parseModelString(m['type']) != 'video')
        .map(pickMediaPreviewUrl)
        .where((u) => u.isNotEmpty)
        .toList();
    if (media.length == 1) {
      final isVideo = parseModelString(media.first['type']) == 'video';
      // 单图按真实宽高比展示
      if (!isVideo) {
        return _SingleImagePreview(
          item: media.first,
          imageUrls: imageUrls,
          imageIndex: 0,
        );
      }
      // 单视频按宽高比 letterbox（无元数据退化 16:9），不再裁成正方形
      return LayoutBuilder(
        builder: (context, constraints) {
          final videoSize = momentVideoDisplaySize(
            maxWidth: constraints.maxWidth,
            aspectRatio: mediaAspectRatio(media.first),
          );
          return _MomentMediaCell(
            item: media.first,
            size: videoSize.width,
            height: videoSize.height,
            imageUrls: const [],
            imageIndex: 0,
          );
        },
      );
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        final layout = momentGridLayout(
          count: media.length,
          maxWidth: constraints.maxWidth,
          spacing: AppSpacing.small,
        );
        // 限定行宽以实现 4 图 2×2（微信标准）；其余仍三列自然流式
        final rowWidth =
            layout.cellSize * layout.columns +
            AppSpacing.small * (layout.columns - 1);
        int imgIdx = 0;
        return SizedBox(
          width: rowWidth,
          child: Wrap(
            spacing: AppSpacing.small,
            runSpacing: AppSpacing.small,
            children: media.map((item) {
              final isVideo = parseModelString(item['type']) == 'video';
              final idx = isVideo ? 0 : imgIdx++;
              return _MomentMediaCell(
                item: item,
                size: layout.cellSize,
                imageUrls: isVideo ? const [] : imageUrls,
                imageIndex: idx,
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

/// 单图按真实宽高比展示（对齐微信/小红书）。
class _SingleImagePreview extends StatefulWidget {
  final Map<String, dynamic> item;
  final List<String> imageUrls;
  final int imageIndex;

  const _SingleImagePreview({
    required this.item,
    required this.imageUrls,
    required this.imageIndex,
  });

  @override
  State<_SingleImagePreview> createState() => _SingleImagePreviewState();
}

class _SingleImagePreviewState extends State<_SingleImagePreview> {
  double? _aspectRatio;
  ImageStream? _imageStream;
  late ImageStreamListener _listener;

  @override
  void initState() {
    super.initState();
    _listener = ImageStreamListener((info, _) {
      if (!mounted) return;
      final img = info.image;
      final w = img.width.toDouble();
      final h = img.height.toDouble();
      if (h > 0 && mounted) {
        setState(() => _aspectRatio = w / h);
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 图片流解析依赖 MediaQuery(devicePixelRatio/size)，必须在 didChangeDependencies
    // 而非 initState —— 否则 createLocalImageConfiguration 会在 initState 完成前访问
    // InheritedWidget，触发 dependOnInheritedWidgetOfExactType 断言（朋友圈图片渲染成红框）。
    final url = pickMediaPreviewUrl(widget.item);
    if (url.isEmpty) return;
    final provider = cachedImageProvider(url);
    final newStream = provider.resolve(createLocalImageConfiguration(context));
    // 仅当流 key 变化时重挂监听，避免重复监听/泄漏。
    if (newStream.key != _imageStream?.key) {
      _imageStream?.removeListener(_listener);
      _imageStream = newStream;
      _imageStream!.addListener(_listener);
    }
  }

  @override
  void dispose() {
    _imageStream?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final url = pickMediaPreviewUrl(widget.item);
    final cardWidth = MediaQuery.sizeOf(context).width - 16 * 2 - 42 - 12;
    // 时间线单图高度上限：收紧至屏宽 0.5，避免竖图占屏过高影响滚动效率
    // （详情页 moment_detail_page 用 0.7 保留大图，不受此约束）
    final maxHeight = MediaQuery.sizeOf(context).width * 0.5;
    final aspect = _aspectRatio ?? 4 / 3;
    var displayWidth = cardWidth;
    var displayHeight = displayWidth / aspect;
    if (displayHeight > maxHeight) {
      displayHeight = maxHeight;
      displayWidth = displayHeight * aspect;
    }

    return GestureDetector(
      onTap: widget.imageUrls.isNotEmpty
          ? () => zoomInPhotoViewGalleryWithInitialPage(
              context,
              widget.imageUrls,
              widget.imageIndex,
            )
          : null,
      child: ClipRRect(
        borderRadius: AppRadius.borderRadiusMedium,
        child: Container(
          width: displayWidth,
          height: displayHeight,
          color: AppColors.iosGray.withValues(alpha: 0.1),
          child: OctoImage(
            image: cachedImageProvider(url),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Icon(CupertinoIcons.photo),
          ),
        ),
      ),
    );
  }
}

/// 视频角标：半透明黑底圆角小徽章。
class _VideoBadge extends StatelessWidget {
  final String? text;
  final IconData? icon;
  final double iconSize;

  const _VideoBadge({this.text, this.icon, this.iconSize = 12});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.darkBackground.withValues(alpha: 0.5),
        borderRadius: AppRadius.borderRadiusTiny,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null)
            Icon(icon, size: iconSize, color: AppColors.onPrimary),
          if (icon != null && text != null) const SizedBox(width: 3),
          if (text != null)
            Text(
              text!,
              style: context
                  .textStyle(
                    FontSizeType.tiny,
                    color: AppColors.onPrimary,
                    fontWeight: FontWeight.w500,
                  )
                  .copyWith(height: 1.2),
            ),
        ],
      ),
    );
  }
}

class _MomentMediaCell extends StatefulWidget {
  final Map<String, dynamic> item;
  final double size;

  /// 单视频 letterbox 场景传入高度；为 null 时为正方形（网格 cell）。
  final double? height;
  final List<String> imageUrls;
  final int imageIndex;
  const _MomentMediaCell({
    required this.item,
    required this.size,
    this.height,
    this.imageUrls = const [],
    this.imageIndex = 0,
  });
  @override
  State<_MomentMediaCell> createState() => _MomentMediaCellState();
}

class _MomentMediaCellState extends State<_MomentMediaCell> {
  VideoPlayerController? _videoController;
  bool _isPlaying = false;
  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  Future<void> _initVideoController(String url) async {
    if (_videoController != null) return;
    final String resolved = await AssetUrlResolver.instance.resolveForDisplay(
      url,
    );
    if (!mounted || _videoController != null) return;
    final controller = VideoPlayerController.networkUrl(Uri.parse(resolved));
    _videoController = controller;
    controller
      ..initialize().then((_) {
        if (mounted && _videoController == controller) {
          setState(() {});
          controller.play();
        }
      })
      ..setLooping(true)
      ..setVolume(0);
  }

  /// 点击视频：未播放时手动播放（移动网络兜底）。
  Future<void> _onVideoTap() async {
    if (_isPlaying) return;
    setState(() => _isPlaying = true);
    await _initVideoController(parseModelString(widget.item['url']));
    if (mounted) {
      _videoController?.play();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final type = parseModelString(widget.item['type']);
    final previewUrl = pickMediaPreviewUrl(widget.item);
    if (type != 'video') {
      return GestureDetector(
        onTap: widget.imageUrls.isNotEmpty
            ? () => zoomInPhotoViewGalleryWithInitialPage(
                context,
                widget.imageUrls,
                widget.imageIndex,
              )
            : null,
        child: Container(
          width: widget.size,
          height: widget.height ?? widget.size,
          decoration: BoxDecoration(
            borderRadius: AppRadius.borderRadiusMedium,
            color: AppColors.iosGray.withValues(alpha: 0.1),
          ),
          clipBehavior: Clip.antiAlias,
          child: OctoImage(
            image: cachedImageProvider(previewUrl),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const Icon(CupertinoIcons.photo),
          ),
        ),
      );
    }
    return VisibilityDetector(
      key: Key('video_${widget.item['url']}'),
      onVisibilityChanged: (info) async {
        if (info.visibleFraction > 0.8) {
          // 移动网络下不自动播放（省流量），WiFi 才自动播放
          final unmetered = await isUnmeteredNetwork();
          if (!mounted) return;
          if (unmetered) {
            _initVideoController(parseModelString(widget.item['url']));
            _videoController?.play();
            setState(() => _isPlaying = true);
          }
        } else if (info.visibleFraction < 0.2) {
          _videoController?.pause();
          _videoController?.dispose();
          _videoController = null;
          setState(() => _isPlaying = false);
        }
      },
      child: GestureDetector(
        // 点击兜底播放（移动网络未自动播放时，用户主动点击可播放）
        onTap: _onVideoTap,
        child: Container(
          width: widget.size,
          height: widget.height ?? widget.size,
          decoration: BoxDecoration(
            borderRadius: AppRadius.borderRadiusMedium,
            // 视频播放衬底，保留纯黑以贴合播放器视觉
            color: AppColors.darkBackground,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (_videoController?.value.isInitialized ?? false)
                AspectRatio(
                  aspectRatio: _videoController!.value.aspectRatio,
                  child: VideoPlayer(_videoController!),
                )
              else
                OctoImage(
                  image: cachedImageProvider(previewUrl),
                  fit: BoxFit.cover,
                ),
              if (!_isPlaying)
                const Icon(
                  CupertinoIcons.play_circle_fill,
                  color: AppColors.onPrimary,
                  size: 30,
                ),
              // 左上角静音指示
              Positioned(
                left: 6,
                top: 6,
                child: const _VideoBadge(
                  icon: CupertinoIcons.speaker_slash_fill,
                  iconSize: 11,
                ),
              ),
              // 右下角时长徽章
              if (mediaDurationMs(widget.item) > 0)
                Positioned(
                  right: 6,
                  bottom: 6,
                  child: _VideoBadge(
                    text: formatVideoDuration(mediaDurationMs(widget.item)),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MomentNotifyEntry extends ConsumerWidget {
  const _MomentNotifyEntry();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = ref.watch(momentNotifyProvider.select((s) => s.unreadCount));
    return Semantics(
      label: t.momentNotify.title,
      hint: unread > 0 ? '$unread' : null,
      child: CupertinoButton(
        padding: EdgeInsets.zero,
        onPressed: () => context.push('/moment_notify'),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(CupertinoIcons.bell, size: 22),
            if (unread > 0)
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(color: AppColors.iosRed),
                  child: Text(
                    unread > 99 ? '99+' : '$unread',
                    style: context.textStyle(
                      FontSizeType.tiny,
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
