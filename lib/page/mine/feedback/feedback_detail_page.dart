import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/ui/cell_pressable.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/image_gallery/image_gallery.dart';
import 'package:imboy/component/ui/async_state_view.dart';
import 'package:imboy/store/model/feedback_reply_model.dart';
import 'package:imboy/store/model/feedback_model.dart';
import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/page/mine/feedback/feedback_provider.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/font_types.dart';

/// 反馈详情页面。
///
/// [feedbackId] 来自路由路径参数，是唯一的强身份来源；[initialModel] 仅作
/// 列表页跳转时的首帧优化（Web 上 go_router 重建路由可能丢弃 extra 或将其
/// 还原为 JSON Map），缺失时页面会按 [feedbackId] 自行恢复。
class FeedbackDetailPage extends ConsumerStatefulWidget {
  final String feedbackId;
  final FeedbackModel? initialModel;

  const FeedbackDetailPage({
    super.key,
    required this.feedbackId,
    this.initialModel,
  });

  @override
  ConsumerState<FeedbackDetailPage> createState() => _FeedbackDetailPageState();
}

class _FeedbackDetailPageState extends ConsumerState<FeedbackDetailPage> {
  int page = 1;
  final int size = 1000;
  bool _isInitialized = false;
  FeedbackModel? _model;
  bool _resolving = false;
  String? _resolveError;

  @override
  void initState() {
    super.initState();
    _model = widget.initialModel;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_model != null) {
        _initData();
      } else {
        _resolveModel();
      }
    });
  }

  /// 无 extra 时按 ID 恢复详情：先查列表缓存，未命中再请求一次列表接口。
  Future<void> _resolveModel() async {
    if (_resolving) return;
    setState(() {
      _resolving = true;
      _resolveError = null;
    });
    try {
      final found = await ref
          .read(feedbackPageProvider.notifier)
          .findById(widget.feedbackId);
      if (!mounted) return;
      if (found == null) {
        setState(() {
          _resolving = false;
          _resolveError = t.common.dataNotFound;
        });
        return;
      }
      setState(() {
        _resolving = false;
        _model = found;
      });
      await _initData();
    } on Exception catch (e) {
      debugPrint('[Feedback] 恢复反馈详情失败: $e');
      if (!mounted) return;
      setState(() {
        _resolving = false;
        _resolveError = t.common.loadError;
      });
    }
  }

  Future<void> _initData() async {
    if (_isInitialized) return;
    _isInitialized = true;
    await _loadReplies();
  }

  /// 加载回复列表（走 provider.loadReplyData，统一维护 isLoading/error）
  Future<void> _loadReplies() async {
    page = 1;
    await ref
        .read(feedbackPageProvider.notifier)
        .loadReplyData(
          _model?.feedbackId ?? widget.feedbackId,
          page: page,
          size: size,
        );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final state = ref.watch(feedbackPageProvider);

    return Scaffold(
      appBar: GlassAppBar(
        automaticallyImplyLeading: true,
        title: t.common.feedbackDetails,
      ),
      backgroundColor: AppColors.getSurfaceGrouped(
        Theme.of(context).brightness,
      ),
      body: Builder(
        builder: (context) {
          final model = _model;
          return AsyncStateView(
            isLoading: _resolving,
            error: _resolveError,
            isEmpty: model == null,
            onRetry: _resolveModel,
            emptyText: t.common.dataNotFound,
            child: model == null
                ? const SizedBox.shrink()
                : SingleChildScrollView(
                    padding: AppSpacing.allRegular,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppSpacing.verticalSmall,

                        // 反馈基本信息卡片
                        Container(
                          width: double.infinity,
                          padding: AppSpacing.allLarge,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // 标题行
                              Row(
                                children: [
                                  Container(
                                    padding: AppSpacing.allMedium,
                                    decoration: BoxDecoration(
                                      color: colorScheme.primary.withAlpha(51),
                                      borderRadius:
                                          AppRadius.borderRadiusMedium,
                                    ),
                                    child: Icon(
                                      CupertinoIcons.exclamationmark_bubble,
                                      color: colorScheme.primary,
                                      size: 24,
                                    ),
                                  ),
                                  AppSpacing.horizontalRegular,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          _feedbackTypeLabel(model.type),
                                          style: context.textStyle(
                                            FontSizeType.large,
                                            fontWeight: FontWeight.w600,
                                            color: colorScheme.onSurface,
                                          ),
                                        ),
                                        AppSpacing.verticalTiny,
                                        Text(
                                          '${t.common.submittedAt} ${DateTimeHelper.lastTimeFmt(model.createdAt)}',
                                          style: context.textStyle(
                                            FontSizeType.normal,
                                            color: colorScheme.onSurface
                                                .withAlpha(179),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _getFeedbackStatusColor(
                                        context,
                                        model.status,
                                      ).withAlpha(51),
                                      borderRadius: AppRadius.borderRadiusSmall,
                                    ),
                                    child: Text(
                                      model.statusDesc,
                                      style: context.textStyle(
                                        FontSizeType.normal,
                                        fontWeight: FontWeight.w500,
                                        color: _getFeedbackStatusColor(
                                          context,
                                          model.status,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              if (model.attach.isNotEmpty) ...[
                                AppSpacing.verticalLarge,

                                // 操作按钮行
                                Row(
                                  children: [
                                    Expanded(
                                      child: Material(
                                        color: Colors.transparent,
                                        child: CellPressable(
                                          onTap: () {
                                            zoomInPhotoViewGallery(
                                              context,
                                              model.attach,
                                            );
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 16,
                                              vertical: 12,
                                            ),
                                            decoration: BoxDecoration(
                                              color: colorScheme
                                                  .secondaryContainer
                                                  .withAlpha(128),
                                              borderRadius:
                                                  AppRadius.borderRadiusSmall,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Icon(
                                                  CupertinoIcons
                                                      .photo_on_rectangle,
                                                  color: colorScheme.secondary,
                                                  size: 20,
                                                ),
                                                AppSpacing.horizontalSmall,
                                                Flexible(
                                                  child: Text(
                                                    t.chat.viewAttachments,
                                                    style: context.textStyle(
                                                      FontSizeType.normal,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color:
                                                          colorScheme.secondary,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),

                        AppSpacing.verticalRegular,

                        // 评分信息卡片（如果有评分）
                        if (model.rating.isNotEmpty)
                          Container(
                            width: double.infinity,
                            padding: AppSpacing.allLarge,
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      CupertinoIcons.star_fill,
                                      color: AppColors.iosYellow,
                                      size: 20,
                                    ),
                                    AppSpacing.horizontalSmall,
                                    Flexible(
                                      child: Text(
                                        t.chat.rating,
                                        style: context.textStyle(
                                          FontSizeType.medium,
                                          fontWeight: FontWeight.w600,
                                          color: colorScheme.onSurface,
                                        ),
                                      ),
                                    ),
                                    AppSpacing.horizontalMedium,
                                    Flexible(
                                      child: Text(
                                        '${model.rating} ${model.ratingDesc}',
                                        style: context.textStyle(
                                          FontSizeType.normal,
                                          color: colorScheme.onSurface
                                              .withAlpha(179),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                AppSpacing.verticalMedium,
                                Center(
                                  child: RatingBar.builder(
                                    initialRating: double.parse(model.rating),
                                    minRating: 1,
                                    direction: Axis.horizontal,
                                    allowHalfRating: true,
                                    itemCount: 5,
                                    itemSize: 32,
                                    itemSpacing: 8.0,
                                    itemBuilder: (context, _) => const Icon(
                                      CupertinoIcons.star_fill,
                                      color: AppColors.iosYellow,
                                    ),
                                    // 只读展示条：省略 onRatingUpdate 即为 read-only（5.0 语义，
                                    // 替代旧 ignoreGestures）。
                                  ),
                                ),
                              ],
                            ),
                          ),

                        if (model.rating.isNotEmpty) AppSpacing.verticalRegular,

                        // 反馈内容卡片
                        Container(
                          width: double.infinity,
                          padding: AppSpacing.allLarge,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.doc_text,
                                    color: colorScheme.primary,
                                    size: 20,
                                  ),
                                  AppSpacing.horizontalSmall,
                                  Expanded(
                                    child: Text(
                                      t.common.feedbackContent,
                                      style: context.textStyle(
                                        FontSizeType.medium,
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              AppSpacing.verticalRegular,
                              Container(
                                width: double.infinity,
                                padding: AppSpacing.allRegular,
                                decoration: BoxDecoration(
                                  color: colorScheme.surfaceContainerHighest
                                      .withAlpha(128),
                                  borderRadius: AppRadius.borderRadiusMedium,
                                ),
                                child: Text(
                                  model.body,
                                  style: context
                                      .textStyle(
                                        FontSizeType.medium,
                                        color: colorScheme.onSurface,
                                      )
                                      .copyWith(height: 1.5),
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.verticalRegular,

                        // 回复列表卡片
                        Container(
                          width: double.infinity,
                          padding: AppSpacing.allLarge,
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    CupertinoIcons.arrowshape_turn_up_left,
                                    color: colorScheme.secondary,
                                    size: 20,
                                  ),
                                  AppSpacing.horizontalSmall,
                                  Expanded(
                                    child: Text(
                                      t.common.officialReply,
                                      style: context.textStyle(
                                        FontSizeType.medium,
                                        fontWeight: FontWeight.w600,
                                        color: colorScheme.onSurface,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              AppSpacing.verticalRegular,

                              // 回复列表：加载 / 错误(可重试) / 空 / 数据 四态收敛为三态组件
                              Container(
                                constraints: BoxConstraints(
                                  minHeight: 120,
                                  maxHeight:
                                      (MediaQuery.of(context).size.height * 0.4)
                                          .clamp(120.0, double.infinity)
                                          .toDouble(),
                                ),
                                child: AsyncStateView(
                                  isLoading: state.isLoading,
                                  error: state.error,
                                  isEmpty: state.pageReplyList.isEmpty,
                                  onRetry: _loadReplies,
                                  emptyText: t.common.noReply,
                                  child: ListView.separated(
                                    shrinkWrap: true,
                                    itemCount: state.pageReplyList.length,
                                    separatorBuilder: (context, index) =>
                                        AppSpacing.verticalMedium,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                          FeedbackReplyModel replyModel =
                                              state.pageReplyList[index];
                                          return _buildReplyItem(
                                            context,
                                            replyModel,
                                          );
                                        },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        AppSpacing.verticalRegular,
                      ],
                    ),
                  ),
          );
        },
      ),
    );
  }

  /// 后端 `type` 同时存在 camelCase（表默认 bugReport/featureRequest）
  /// 与历史 snake_case 值，统一映射到本地化文案。
  String _feedbackTypeLabel(String type) {
    switch (type) {
      case 'bug_report':
      case 'bugReport':
        return t.main.bugReport;
      case 'feature_request':
      case 'featureRequest':
        return t.chat.featureRequest;
      default:
        return type;
    }
  }

  /// 构建回复项组件
  Widget _buildReplyItem(BuildContext context, FeedbackReplyModel replyModel) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: AppSpacing.allRegular,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: AppRadius.borderRadiusMedium,
        border: Border.all(color: colorScheme.outline.withAlpha(51)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 回复时间和状态
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer.withAlpha(128),
                  borderRadius: AppRadius.borderRadiusSmall,
                ),
                child: Icon(
                  CupertinoIcons.person,
                  color: colorScheme.secondary,
                  size: 16,
                ),
              ),
              AppSpacing.horizontalSmall,
              Expanded(
                child: Text(
                  '${t.chat.repliedAt} ${DateTimeHelper.lastTimeFmt(replyModel.createdAt)}',
                  style: context.textStyle(
                    FontSizeType.normal,
                    fontWeight: FontWeight.w500,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              AppSpacing.horizontalSmall,
              Flexible(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getReplyStatusColor(
                      context,
                      replyModel.status,
                    ).withAlpha(51),
                    borderRadius: AppRadius.borderRadiusSmall,
                  ),
                  child: Text(
                    replyModel.statusDesc,
                    style: context.textStyle(
                      FontSizeType.small,
                      fontWeight: FontWeight.w500,
                      color: _getReplyStatusColor(context, replyModel.status),
                    ),
                  ),
                ),
              ),
            ],
          ),

          AppSpacing.verticalMedium,

          // 回复内容
          Container(
            width: double.infinity,
            padding: AppSpacing.allMedium,
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer.withAlpha(51),
              borderRadius: AppRadius.borderRadiusSmall,
            ),
            child: Text(
              replyModel.body,
              style: context
                  .textStyle(
                    FontSizeType.subheadline,
                    color: colorScheme.onSurface,
                  )
                  .copyWith(height: 1.4),
            ),
          ),
        ],
      ),
    );
  }

  /// 按 [FeedbackModel] 状态码取色，勿与本地化后的 statusDesc 文案比较
  /// （多语言下文案会变化，字符串比较必然落 default 失效）。
  /// 状态码语义见 [FeedbackModel.statusDesc]：1 待回复 2 已回复 3 已完结
  Color _getFeedbackStatusColor(BuildContext context, int status) {
    final brightness = Theme.of(context).brightness;
    switch (status) {
      case 3:
        return AppColors.getIosGreen(brightness);
      case 1:
        return AppColors.getIosOrange(brightness);
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  /// 按 [FeedbackReplyModel] 状态码取色。
  /// 状态码语义见 [FeedbackReplyModel.statusDesc]：-1 删除 0 禁用 1 启用
  Color _getReplyStatusColor(BuildContext context, int status) {
    final brightness = Theme.of(context).brightness;
    switch (status) {
      case -1:
        return AppColors.getIosRed(brightness);
      case 0:
        return AppColors.getIosOrange(brightness);
      default:
        return Theme.of(context).colorScheme.primary;
    }
  }
}
