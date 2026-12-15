import 'channel_share_payload.dart';

import 'package:imboy/modules/enterprise_app/presentation/hosted_message_facts.dart';
import 'package:imboy/app_core/routing/channel_link.dart';
import 'package:imboy/component/ui/common_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:imboy/component/chat/composer_field.dart';
import 'package:imboy/component/chat/composer_emoji_panel.dart';
import 'package:imboy/component/helper/func.dart'
    show cachedImageProvider, iPrint;
import 'package:imboy/component/image_gallery/image_gallery.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/ui/avatar_fallback.dart';
import 'package:imboy/component/ui/cupertino_modal_surface.dart';
import 'package:imboy/component/ui/nodata_view.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/channel_di_provider.dart';
import 'package:imboy/page/channel/channel_detail_rules.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/page/channel/widgets/channel_comment_tile.dart';
import 'package:imboy/page/channel/widgets/channel_markdown.dart';
import 'package:imboy/page/moment/moment_utils.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/model/channel_comment_model.dart';
import 'package:imboy/store/model/channel_message_model.dart';
import 'package:imboy/store/model/channel_stats_model.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

/// 频道沉浸式全屏阅读页（订阅号消费模型中心件）
///
/// 把频道内容从「点进只看一条聊天卡」升级为「点击卡片 → 全屏沉浸阅读」：
/// - 顶部一次性展示作者/频道信息（不像 feed 每卡重复）
/// - 完整正文（不折叠）+ 图片/图文九宫格 / 视频
/// - 内联评论列表（复用 [ChannelCommentTile]），不再跳独立评论页
/// - 底部固定操作栏（赞/评论/转发）+ 常驻评论输入
class ChannelArticlePage extends ConsumerStatefulWidget {
  final String channelId;

  /// 经 route extra 传入的消息；缺失时按 messageId 从服务端读取。
  final ChannelMessageModel? message;
  final String? messageId;

  const ChannelArticlePage({
    super.key,
    required this.channelId,
    this.message,
    this.messageId,
  });

  @override
  ConsumerState<ChannelArticlePage> createState() => _ChannelArticlePageState();
}

class _ChannelArticlePageState extends ConsumerState<ChannelArticlePage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _inputFocusNode = FocusNode();
  final ValueNotifier<bool> _emojiOpen = ValueNotifier(false);

  ChannelMessageModel? _message;
  bool _loadingArticle = false;

  static const int _pageSize = 20;

  List<ChannelCommentModel> _comments = [];
  bool _isLoadingComments = false;
  bool _isLoadingMore = false;
  bool _hasMore = false;
  bool _isSending = false;
  bool _hasText = false;
  String? _loadError;
  String _replyToCommentId = '0';
  String _replyToName = '';

  // 点赞本地状态：与 ChannelMessageItem 同一 _likeDelta 模式，
  // 让底栏计数即时反映操作（消息本身不随点赞实时刷新）。
  bool _liked = false;
  int _likeDelta = 0;
  bool _likeActionBusy = false;

  @override
  void initState() {
    super.initState();
    _message = widget.message;
    _liked = _message?.myReactions.contains(ChannelReactionType.like) ?? false;
    _scrollController.addListener(_onScroll);
    _inputController.addListener(_onInputChanged);
    if (_message != null) {
      _loadComments();
    } else if (widget.messageId != null) {
      _loadArticle();
    }
  }

  Future<void> _loadArticle() async {
    setState(() => _loadingArticle = true);
    try {
      final message = await ref
          .read(channelServiceProvider)
          .getMessage(widget.channelId, widget.messageId!);
      if (!mounted) return;
      setState(() {
        _message = message;
        _liked =
            message?.myReactions.contains(ChannelReactionType.like) ?? false;
      });
      if (message != null) await _loadComments();
    } on Exception {
      // 保留明确的不可用状态，允许用户主动重试。
    } finally {
      if (mounted) setState(() => _loadingArticle = false);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _inputController.removeListener(_onInputChanged);
    _scrollController.dispose();
    _inputController.dispose();
    _inputFocusNode.dispose();
    _emojiOpen.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    if (_emojiOpen.value) _emojiOpen.value = false;
    final pos = _scrollController.position;
    if (pos.maxScrollExtent - pos.pixels <= 200) {
      _loadMoreComments();
    }
  }

  void _onInputChanged() {
    final hasText = _inputController.text.trim().isNotEmpty;
    if (hasText != _hasText && mounted) setState(() => _hasText = hasText);
  }

  void _focusCommentInput() {
    _emojiOpen.value = false;
    _inputFocusNode.requestFocus();
  }

  // ---- 评论数据 ----

  Future<void> _loadComments() async {
    setState(() {
      _isLoadingComments = true;
      _loadError = null;
    });
    try {
      final comments = await ref
          .read(channelServiceProvider)
          .getComments(
            channelId: widget.channelId,
            messageId: _message!.id.toString(),
            cursor: 0,
            limit: _pageSize,
          );
      if (mounted) {
        setState(() {
          _comments = comments;
          _hasMore = comments.length >= _pageSize;
          _isLoadingComments = false;
        });
      }
    } on Exception catch (e) {
      iPrint('阅读页评论加载失败: $e');
      if (mounted) {
        setState(() {
          _loadError = t.common.loadError;
          _isLoadingComments = false;
        });
      }
    }
  }

  Future<void> _loadMoreComments() async {
    if (_isLoadingMore || !_hasMore || _isLoadingComments) return;
    _isLoadingMore = true;
    try {
      final more = await ref
          .read(channelServiceProvider)
          .getComments(
            channelId: widget.channelId,
            messageId: _message!.id.toString(),
            cursor: _comments.length,
            limit: _pageSize,
          );
      if (mounted) {
        setState(() {
          _comments = [..._comments, ...more];
          _hasMore = more.length >= _pageSize;
        });
      }
    } on Exception catch (e) {
      iPrint('阅读页评论加载更多失败: $e');
    } finally {
      _isLoadingMore = false;
    }
  }

  Future<void> _sendComment() async {
    final content = _inputController.text.trim();
    if (content.isEmpty || _isSending) return;

    setState(() => _isSending = true);
    try {
      final comment = await ref
          .read(channelServiceProvider)
          .createComment(
            channelId: widget.channelId,
            messageId: _message!.id.toString(),
            content: content,
            parentId: _replyToCommentId,
          );
      if (comment != null && mounted) {
        HapticFeedback.lightImpact();
        setState(() {
          _comments = [..._comments, comment];
          _replyToCommentId = '0';
          _replyToName = '';
        });
        _inputController.clear();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (_scrollController.hasClients) {
            _scrollController.animateTo(
              _scrollController.position.maxScrollExtent,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOut,
            );
          }
        });
      } else if (mounted) {
        AppLoading.showError(context.t.channel.commentFailed);
      }
    } finally {
      if (mounted) setState(() => _isSending = false);
    }
  }

  void _startReply(ChannelCommentModel comment) {
    HapticFeedback.selectionClick();
    setState(() {
      _replyToCommentId = comment.id;
      _replyToName = comment.userName;
    });
    _inputFocusNode.requestFocus();
  }

  void _cancelReply() {
    setState(() {
      _replyToCommentId = '0';
      _replyToName = '';
    });
  }

  Future<void> _toggleCommentLike(ChannelCommentModel comment) async {
    HapticFeedback.lightImpact();
    final bool willLike = !comment.isLiked;
    final commentId = comment.id.toString();
    final service = ref.read(channelServiceProvider);
    final success = willLike
        ? await service.likeComment(
            channelId: widget.channelId,
            commentId: commentId,
          )
        : await service.unlikeComment(
            channelId: widget.channelId,
            commentId: commentId,
          );
    if (success && mounted) {
      setState(() {
        final idx = _comments.indexWhere((c) => c.id == comment.id);
        if (idx >= 0) {
          final int nextCount = willLike
              ? _comments[idx].likeCount + 1
              : (_comments[idx].likeCount - 1).clamp(0, 1 << 31);
          _comments[idx] = _comments[idx].copyWith(
            isLiked: willLike,
            likeCount: nextCount,
          );
        }
      });
    }
  }

  Future<void> _deleteComment(ChannelCommentModel comment) async {
    final currentUid = UserRepoLocal.to.currentUid;
    if (comment.userId != currentUid) {
      AppLoading.showToast(context.t.channel.commentDeleteNoPermission);
      return;
    }
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(context.t.channel.deleteComment),
        content: Text(context.t.channel.deleteCommentConfirm),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(context.t.common.cancel),
          ),
          CupertinoDialogAction(
            onPressed: () => Navigator.pop(ctx, true),
            isDestructiveAction: true,
            child: Text(context.t.common.confirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    final success = await ref
        .read(channelServiceProvider)
        .deleteComment(
          channelId: widget.channelId,
          commentId: comment.id.toString(),
        );
    if (success && mounted) {
      setState(() => _comments.removeWhere((c) => c.id == comment.id));
    }
  }

  // ---- 消息点赞（底部操作栏）----

  Future<void> _toggleMessageLike() async {
    if (_likeActionBusy) return;
    _likeActionBusy = true;
    HapticFeedback.lightImpact();

    final service = ref.read(channelServiceProvider);
    final messageId = _message!.id.toString();
    final willLike = !_liked;

    // 乐观更新
    final previousLiked = _liked;
    final previousDelta = _likeDelta;

    setState(() {
      _liked = willLike;
      _likeDelta += willLike ? 1 : -1;
    });

    try {
      final success = willLike
          ? await service.addReaction(
              channelId: widget.channelId,
              messageId: messageId,
              reactionType: ChannelReactionType.like,
            )
          : await service.removeReaction(
              channelId: widget.channelId,
              messageId: messageId,
              reactionType: ChannelReactionType.like,
            );

      if (success && mounted) {
        // 成功！将状态同步给全局 provider
        final totalLikes =
            _message!.reactionSummary?[ChannelReactionType.like] ?? 0;
        ref
            .read(channelDetailProvider.notifier)
            .updateMessageReaction(messageId, _liked, totalLikes + _likeDelta);
      } else {
        // 失败回滚；后端中文原因已由 ChannelApi.addReaction/removeReaction 透出，
        // 不再叠 operationFailedAgainLater 兜底（EasyLoading 后弹会覆盖先弹）。
        if (mounted) {
          setState(() {
            _liked = previousLiked;
            _likeDelta = previousDelta;
          });
        }
      }
    } catch (e) {
      iPrint('[ChannelArticle] 反应操作失败: $e');
      if (mounted) {
        setState(() {
          _liked = previousLiked;
          _likeDelta = previousDelta;
        });
        AppLoading.showToast(context.t.common.operationFailedAgainLater);
      }
    } finally {
      if (mounted) {
        setState(() => _likeActionBusy = false);
      } else {
        _likeActionBusy = false;
      }
    }
  }

  void _shareMessage() {
    final t = context.t;
    final message = _message!;
    showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => CupertinoModalSurface(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(CupertinoIcons.link),
              title: Text(t.channel.copyLink),
              onTap: () {
                Navigator.pop(ctx);
                _copyArticleLink();
              },
            ),
            ListTile(
              leading: const Icon(CupertinoIcons.paperplane),
              title: Text(t.channel.shareToChat),
              onTap: () {
                Navigator.pop(ctx);
                context.push(
                  '/chat/send_to',
                  extra: channelPostShareExtra(widget.channelId, message),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _copyArticleLink() async {
    try {
      await Clipboard.setData(
        ClipboardData(
          text: channelLink(
            widget.channelId,
            messageId: _message!.id.toString(),
          ),
        ),
      );
      if (mounted) AppLoading.showToast(t.main.copiedToClipboard);
    } on Exception {
      if (mounted) AppLoading.showError(t.common.operationFailedAgainLater);
    }
  }

  // ---- 构建 ----

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    // 叠页归属过滤（J07）：其他目标在途时回退本目标快照，标题不串台。
    final channel = ownChannelDetailState(
      ref.watch(channelDetailProvider),
      ref.read(channelDetailProvider.notifier).requestedChannelId,
      widget.channelId,
      ref.read(channelDetailProvider.notifier).snapshotFor(widget.channelId),
    ).channel;
    final title = channel?.name ?? t.channel.title;

    // 沉浸阅读页是被 push 进来的全屏页（频道内容卡片单击 / 卡片底部「评论」），
    // 必须给用户一条返回上一页的路。这里显式打开 GlassAppBar 的返回键：
    // 它的 automaticallyImplyLeading **默认 false**，且仍在 `Navigator.canPop`
    // 为 false 时（深链直开、栈底）自动隐藏，不会留下点了没反应的死键。
    // 样式与频道模块其它子页（channel_detail/compose/edit…）同源，均为
    // GlassBackButton，避免返回键跨页不一致。
    if (_message == null) {
      return Scaffold(
        appBar: GlassAppBar(title: title, automaticallyImplyLeading: true),
        body: _loadingArticle
            ? const Center(child: CupertinoActivityIndicator())
            : Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(t.common.loadError),
                    if (widget.messageId != null)
                      TextButton(
                        onPressed: _loadArticle,
                        child: Text(t.common.retry),
                      ),
                  ],
                ),
              ),
      );
    }

    return Scaffold(
      appBar: GlassAppBar(title: title, automaticallyImplyLeading: true),
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              controller: _scrollController,
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              slivers: [
                SliverToBoxAdapter(child: _buildAuthorHeader(channel?.name)),
                SliverToBoxAdapter(child: _buildBody()),
                SliverToBoxAdapter(child: _buildCommentHeader()),
                ..._buildCommentSlivers(),
                const SliverToBoxAdapter(
                  child: SizedBox(height: AppSpacing.large),
                ),
              ],
            ),
          ),
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildAuthorHeader(String? channelName) {
    final message = _message!;
    final secondary = AppColors.getTextColor(
      Theme.of(context).brightness,
      isSecondary: true,
    );
    final hasAvatar =
        message.authorAvatar != null && message.authorAvatar!.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.regular,
        AppSpacing.regular,
        AppSpacing.regular,
        AppSpacing.small,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: AppColors.primary.withValues(alpha: 0.1),
            backgroundImage: hasAvatar
                ? cachedImageProvider(message.authorAvatar!, w: 64)
                : null,
            child: !hasAvatar
                ? AvatarFallbackContent(
                    name: message.authorName ?? channelName,
                    color: AppColors.primary,
                    iconSize: 24,
                    textStyle: context.textStyle(FontSizeType.normal),
                  )
                : null,
          ),
          AppSpacing.horizontalSmall,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.systemSenderName ??
                      message.authorName ??
                      channelName ??
                      '',
                  style: context.textStyle(
                    FontSizeType.subheadline,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSpacing.verticalTiny,
                Row(
                  children: [
                    if (message.systemSenderName != null) ...[
                      const HostedSystemSenderChip(),
                      AppSpacing.horizontalTiny,
                    ],
                    Text(
                      channelRelativeTime(context, message.createdAt),
                      style: context.textStyle(
                        FontSizeType.caption2,
                        color: secondary,
                      ),
                    ),
                    if (message.viewCount > 0) ...[
                      AppSpacing.horizontalSmall,
                      Icon(CupertinoIcons.eye, size: 13, color: secondary),
                      const SizedBox(width: 2),
                      Text(
                        '${message.viewCount} ${context.t.channel.views}',
                        style: context.textStyle(
                          FontSizeType.caption2,
                          color: secondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 正文 + 媒体（完整不折叠）。
  Widget _buildBody() {
    final textColor = AppColors.getTextColor(Theme.of(context).brightness);
    final (title, body) = _titleAndBody();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.regular),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title.isNotEmpty) ...[
            Text(
              title,
              style: context.textStyle(
                FontSizeType.title,
                color: textColor,
                fontWeight: FontWeight.w600,
              ),
            ),
            AppSpacing.verticalSmall,
          ],
          if (body.isNotEmpty)
            channelMarkdownBody(context, body, selectable: true),
          _buildMedia(),
        ],
      ),
    );
  }

  /// 顶部标题区 + 正文拆分。
  /// imageText：优先 payload['title']（此时 content 即纯正文）；无则退化「首行=标题、
  /// 其余=正文」旧约定。非 imageText：无标题，content 整体作正文（向后兼容）。
  (String, String) _titleAndBody() {
    final message = _message!;
    final content = _displayBody(message.content);
    final isImageText =
        message.msgType == ChannelMessageType.imageText ||
        message.msgType == 'imageText';
    if (!isImageText) return ('', content);
    final explicit = _payloadString('title');
    if (explicit.isNotEmpty) return (explicit, content);
    final trimmed = content.trim();
    final idx = trimmed.indexOf('\n');
    if (idx < 0) return (trimmed, '');
    return (
      trimmed.substring(0, idx).trim(),
      trimmed.substring(idx + 1).trim(),
    );
  }

  /// 发布端为绕过后端空 content 校验写入的占位符（channel_publish_bar）：`[voice]` 给本地化
  /// 提示；`[media]` 在 imageText 走 displayContent（media_only 帖留空、字面量保留），其余留空。
  String _displayBody(String content) {
    switch (content.trim()) {
      case '[voice]':
        return '[${context.t.chat.voice}]';
      case ChannelMessageType.mediaPlaceholder:
        return _message?.msgType == ChannelMessageType.imageText
            ? _message!.displayContent
            : '';
      default:
        return content;
    }
  }

  String _payloadString(String key) {
    final v = _message!.payload?[key];
    return v == null ? '' : v.toString().trim();
  }

  Widget _buildMedia() {
    final message = _message!;
    switch (message.msgType) {
      case ChannelMessageType.imageText:
      case 'imageText':
        return _buildImageTextMedia();
      case ChannelMessageType.image:
      case 'image':
        return _buildSingleImage();
      case ChannelMessageType.video:
      case 'video':
        return _buildVideo();
      default:
        return const SizedBox.shrink();
    }
  }

  List<Map<String, dynamic>> _imageTextItems() {
    final raw = _message!.payload?['images'];
    if (raw is! List) return const [];
    return raw
        .whereType<Map<dynamic, dynamic>>()
        .map((e) => Map<String, dynamic>.from(e))
        .where((e) => (e['uri']?.toString() ?? '').isNotEmpty)
        .toList(growable: false);
  }

  /// imageText 媒体区：有封面则顶部展示封面大图 + 其余图九宫格（封面不重复入格）；
  /// 无封面则九宫格全量。
  Widget _buildImageTextMedia() {
    final cover = _payloadString('cover');
    final images = _imageTextItems();
    final gridImages = cover.isEmpty
        ? images
        : images
              .where((e) => e['uri'].toString() != cover)
              .toList(growable: false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (cover.isNotEmpty) _buildCover(cover),
        if (gridImages.isNotEmpty) _buildImageGrid(gridImages),
      ],
    );
  }

  /// 阅读页顶部封面大图（16:9）。
  Widget _buildCover(String cover) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.small),
      child: GestureDetector(
        onTap: () => zoomInPhotoView(context, cover),
        child: ClipRRect(
          borderRadius: AppRadius.borderRadiusSmall,
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Image(
              image: cachedImageProvider(cover, w: 800),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageGrid(List<Map<String, dynamic>> images) {
    if (images.isEmpty) return const SizedBox.shrink();
    final uris = [for (final e in images) e['uri'].toString()];
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.small),
      child: LayoutBuilder(
        builder: (context, constraints) {
          const spacing = 4.0;
          final layout = momentGridLayout(
            count: images.length,
            maxWidth: constraints.maxWidth,
            spacing: spacing,
          );
          final cell = layout.cellSize;
          return Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: [
              for (var i = 0; i < uris.length; i++)
                GestureDetector(
                  onTap: () =>
                      zoomInPhotoViewGalleryWithInitialPage(context, uris, i),
                  child: ClipRRect(
                    borderRadius: AppRadius.borderRadiusSmall,
                    child: Image(
                      image: cachedImageProvider(uris[i], w: 400),
                      width: cell,
                      height: cell,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSingleImage() {
    final uri = _message!.payload?['uri'] as String?;
    if (uri == null || uri.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.small),
      child: GestureDetector(
        onTap: () => zoomInPhotoView(context, uri),
        child: ClipRRect(
          borderRadius: AppRadius.borderRadiusSmall,
          child: Image(
            image: cachedImageProvider(uri, w: 600),
            fit: BoxFit.cover,
            width: double.infinity,
          ),
        ),
      ),
    );
  }

  Widget _buildVideo() {
    final payload = _message!.payload;
    String? thumb;
    final dynamic thumbRaw = payload?['thumb'];
    if (thumbRaw is String) {
      thumb = thumbRaw;
    } else if (thumbRaw is Map) {
      thumb = thumbRaw['uri']?.toString();
    }
    final videoUri = payload?['uri'] as String?;
    if (videoUri == null || videoUri.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.small),
      child: GestureDetector(
        onTap: () {
          context.push(
            '/video_viewer?url=${Uri.encodeComponent(videoUri)}&thumb=${Uri.encodeComponent(thumb ?? '')}',
          );
        },
        child: ClipRRect(
          borderRadius: AppRadius.borderRadiusSmall,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (thumb != null && thumb.isNotEmpty)
                Image(
                  image: cachedImageProvider(thumb, w: 600),
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: MediaQuery.of(context).size.width * 0.56,
                )
              else
                Container(
                  width: double.infinity,
                  height: 200,
                  color: AppColors.getIosSeparator(Theme.of(context).brightness)
                      .withValues(alpha: 0.12),
                ),
              Container(
                padding: AppSpacing.allMedium,
                decoration: BoxDecoration(
                  color: AppColors.mediaScrimBlack.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  CupertinoIcons.play_arrow,
                  color: AppColors.mediaScrimWhite,
                  size: 36,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCommentHeader() {
    final secondary = AppColors.getTextColor(
      Theme.of(context).brightness,
      isSecondary: true,
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.regular,
        AppSpacing.regular,
        AppSpacing.regular,
        AppSpacing.small,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(
            color: AppColors.getIosSeparator(Theme.of(context).brightness),
          ),
          AppSpacing.verticalSmall,
          Text(
            '${context.t.channel.comment} (${_comments.length})',
            style: context.textStyle(
              FontSizeType.subheadline,
              fontWeight: FontWeight.w600,
              color: secondary,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildCommentSlivers() {
    if (_isLoadingComments) {
      return const [
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.large),
            child: Center(child: CupertinoActivityIndicator()),
          ),
        ),
      ];
    }
    if (_loadError != null) {
      return [
        SliverToBoxAdapter(
          child: NoDataView(
            icon: CupertinoIcons.cloud,
            text: context.t.common.loadError,
            onTop: _loadComments,
          ),
        ),
      ];
    }
    if (_comments.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.large),
            child: NoDataView(
              icon: CupertinoIcons.chat_bubble,
              text: context.t.channel.noComments,
            ),
          ),
        ),
      ];
    }
    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.regular),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            final comment = _comments[index];
            return ChannelCommentTile(
              comment: comment,
              onReply: () => _startReply(comment),
              onToggleLike: () => _toggleCommentLike(comment),
              onDelete: () => _deleteComment(comment),
            );
          }, childCount: _comments.length),
        ),
      ),
    ];
  }

  Widget _buildBottomBar() {
    final t = context.t;
    final message = _message!;
    final secondary = AppColors.getTextColor(
      Theme.of(context).brightness,
      isSecondary: true,
    );

    int totalReactions = 0;
    if (message.reactionSummary != null) {
      totalReactions = message.reactionSummary!.values.fold(0, (a, b) => a + b);
    }
    totalReactions = (totalReactions + _likeDelta).clamp(0, 1 << 31);

    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    return Container(
      padding: EdgeInsets.only(
        left: AppSpacing.regular,
        right: AppSpacing.regular,
        top: AppSpacing.small,
        bottom:
            (keyboardHeight > 0 ? 0 : MediaQuery.of(context).padding.bottom) +
            AppSpacing.small,
      ),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: AppColors.getIosSeparator(Theme.of(context).brightness),
          ),
        ),
      ),
      child: Column(
        children: [
          // 操作栏：赞 / 评论 / 转发
          Row(
            children: [
              Expanded(
                child: _actionButton(
                  icon: _liked
                      ? CupertinoIcons.hand_thumbsup_fill
                      : CupertinoIcons.hand_thumbsup,
                  label: totalReactions > 0
                      ? '$totalReactions'
                      : t.channel.like,
                  color: _liked ? AppColors.primary : secondary,
                  onTap: _toggleMessageLike,
                  isLoading: _likeActionBusy,
                  semanticsLabel: totalReactions > 0
                      ? '${t.channel.like} $totalReactions'
                      : t.channel.like,
                ),
              ),
              Expanded(
                child: _actionButton(
                  icon: CupertinoIcons.chat_bubble,
                  label: _comments.isNotEmpty
                      ? '${_comments.length}'
                      : t.channel.comment,
                  color: secondary,
                  onTap: _focusCommentInput,
                  semanticsLabel: _comments.isNotEmpty
                      ? '${t.channel.comment} ${_comments.length}'
                      : t.channel.comment,
                ),
              ),
              Expanded(
                child: _actionButton(
                  icon: CupertinoIcons.share,
                  label: t.channel.share,
                  color: secondary,
                  onTap: _shareMessage,
                  semanticsLabel: t.channel.share,
                ),
              ),
            ],
          ),
          // 回复引用条
          if (_replyToCommentId != '0')
            Container(
              padding: AppSpacing.allSmall,
              margin: const EdgeInsets.only(top: AppSpacing.small),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.06),
                borderRadius: AppRadius.borderRadiusSmall,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${t.channel.replyTo}: $_replyToName',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.textStyle(
                        FontSizeType.small,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: _cancelReply,
                    tooltip: t.common.cancel,
                    constraints: const BoxConstraints.tightFor(
                      width: 44,
                      height: 44,
                    ),
                    icon: Icon(
                      CupertinoIcons.xmark_circle_fill,
                      size: 16,
                      color: AppColors.iosGray,
                    ),
                  ),
                ],
              ),
            ),
          // 评论输入
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.small),
            child: Row(
              children: [
                Expanded(
                  child: ComposerField(
                    controller: _inputController,
                    focusNode: _inputFocusNode,
                    hintText: t.channel.writeComment,
                    maxLength: 500,
                    maxLines: 4,
                    emojiOpen: _emojiOpen,
                    textInputAction: TextInputAction.send,
                    onSubmitted: _sendComment,
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.centerLeft,
                  child: (_hasText || _isSending)
                      ? Padding(
                          padding: const EdgeInsets.only(
                            left: AppSpacing.small,
                          ),
                          child: SizedBox(
                            width: 44,
                            height: 44,
                            child: IconButton.filled(
                              onPressed: _isSending ? null : _sendComment,
                              tooltip: t.common.buttonSend,
                              icon: _isSending
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CupertinoActivityIndicator(),
                                    )
                                  : const Icon(
                                      CupertinoIcons.chevron_up,
                                      size: 20,
                                    ),
                            ),
                          ),
                        )
                      : const SizedBox(height: 44),
                ),
              ],
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: _emojiOpen,
            builder: (context, open, _) => open
                ? ComposerEmojiPanel(
                    controller: _inputController,
                    backgroundColor:
                        Theme.of(context).brightness == Brightness.dark
                        ? AppColors.darkSurfaceContainer
                        : AppColors.lightSurfaceGrouped,
                    maxLength: 500,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
    bool isLoading = false,
    String? semanticsLabel,
  }) {
    return Semantics(
      label: semanticsLabel,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          height: 44,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isLoading)
                SizedBox(
                  width: 18,
                  height: 18,
                  child: CupertinoActivityIndicator(color: color),
                )
              else
                Icon(icon, size: 18, color: color),
              const SizedBox(width: 4),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.textStyle(FontSizeType.caption2, color: color),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
