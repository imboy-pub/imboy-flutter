import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:material_ui/material_ui.dart';

// ignore: must_be_immutable
class UpgradeCard extends StatefulWidget {
  ///标题
  String title;

  ///更新内容
  String message;

  ///确认按钮
  String positiveBtn;

  ///取消按钮
  String negativeBtn;

  ///确定按钮回调
  GestureTapCallback positiveCallback;

  ///取消按钮回调
  final GestureTapCallback negativeCallback;

  ///条形下载进度条，默认不展示
  bool hasLinearProgress;
  double progress = 0;

  String? speed;
  double? planTime;
  int currentLength = 0;
  int maxLength = 0;

  UpgradeCard({
    super.key,
    required this.positiveCallback,
    required this.negativeCallback,
    this.title = "",
    this.message = "",
    this.positiveBtn = "",
    this.negativeBtn = "",
    this.hasLinearProgress = false,
    this.progress = 0,
  });

  final upgradeCardState = UpgradeCardState();

  @override
  // ignore: no_logic_in_create_state
  UpgradeCardState createState() => upgradeCardState;

  /// 外部更新函数
  void updateProgress({
    required bool hasLinearProgress,
    required double progress,
    String? title,
    String? message,
    String? positiveBtn,
    String? negativeBtn,
    GestureTapCallback? positiveCallback,
    String? speed,
    double? planTime,
    int? maxLength,
    int? currentLength,
  }) => upgradeCardState.updateProgress(
    title: title,
    message: message,
    positiveBtn: positiveBtn,
    negativeBtn: negativeBtn,
    hasLinearProgress: hasLinearProgress,
    progress: progress,
    positiveCallback: positiveCallback,
    speed: speed,
    planTime: planTime,
    maxLength: maxLength,
    currentLength: currentLength,
  );
}

class UpgradeCardState extends State<UpgradeCard> {
  /// 内部更新函数
  void updateProgress({
    required bool hasLinearProgress,
    required double progress,
    String? title,
    String? message,
    String? positiveBtn,
    String? negativeBtn,
    GestureTapCallback? positiveCallback,
    String? speed,
    double? planTime,
    int? maxLength,
    int? currentLength,
  }) {
    if (!mounted) {
      return;
    }
    setState(() {
      if (title != null) {
        widget.title = title;
      }
      if (message != null) {
        widget.message = message;
      }
      if (positiveBtn != null) {
        widget.positiveBtn = positiveBtn;
      }
      if (negativeBtn != null) {
        widget.negativeBtn = negativeBtn;
      }
      if (positiveCallback != null) {
        widget.positiveCallback = positiveCallback;
      }
      if (speed != null) {
        widget.speed = speed;
      }
      if (planTime != null) {
        widget.planTime = planTime;
      }
      if (maxLength != null) {
        widget.maxLength = maxLength;
      }
      if (currentLength != null) {
        widget.currentLength = currentLength;
      }
      widget.hasLinearProgress = hasLinearProgress;
      widget.progress = progress;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final titleColor = isDark
        ? AppColors.darkTextPrimary
        : AppColors.upgradeBackground;

    return CupertinoPageScaffold(
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width - 40,
          padding: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
            borderRadius: AppRadius.borderRadiusMedium,
            boxShadow: [
              BoxShadow(
                color: AppColors.darkBackground.withValues(alpha: 0.15),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Material(
            type: MaterialType.transparency,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                ///标题
                Visibility(
                  visible: widget.title.isNotEmpty,
                  child: Container(
                    padding: const EdgeInsets.only(top: 25),
                    child: Text(
                      widget.title,
                      style: context
                          .textStyle(
                            FontSizeType.large,
                            fontWeight: FontWeight.w600,
                            color: titleColor,
                          )
                          .copyWith(decoration: TextDecoration.none),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),

                ///更新内容
                Flexible(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height - 200,
                    ),
                    child: Container(
                      width: MediaQuery.of(context).size.width - 40,
                      margin: AppSpacing.allSmall,
                      child: Scrollbar(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: SelectableText.rich(
                            TextSpan(
                              text: widget.message.isEmpty
                                  ? t.common.noUpdateDescription
                                  : widget.message,
                            ),
                            textAlign: widget.message.isEmpty
                                ? TextAlign.center
                                : TextAlign.left,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                widget.planTime == null
                    ? const SizedBox.shrink()
                    : Container(
                        width: MediaQuery.of(context).size.width - 40,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    "${t.main.packageSize} ${(widget.maxLength / 1024 / 1024).toStringAsFixed(3)}MB",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                                const Spacer(),
                                Flexible(
                                  child: Text(
                                    "${t.main.stillNeeded} ${(widget.planTime!).toStringAsFixed(3)}${t.common.seconds}",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    "${t.common.downloaded} ${(widget.currentLength / 1024 / 1024).toStringAsFixed(3)}MB",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                                const Spacer(),
                                Flexible(
                                  child: Text(
                                    t.main.speed + widget.speed!,
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                // 进度条
                Container(
                  height: 8,
                  width: MediaQuery.of(context).size.width - 40,
                  margin: const EdgeInsets.only(bottom: 20),
                  child: widget.hasLinearProgress
                      ? ClipRRect(
                          borderRadius: AppRadius.borderRadiusSmall,
                          child: LinearProgressIndicator(
                            value: widget.progress,
                            backgroundColor:
                                Theme.of(context).brightness == Brightness.dark
                                ? AppColors.darkSurfaceContainer
                                : AppColors.lightSurfaceContainer,
                            valueColor: const AlwaysStoppedAnimation(
                              AppColors.iosBlue,
                            ),
                          ),
                        )
                      : const SizedBox.shrink(),
                ),

                ///按钮列表
                Row(
                  children: <Widget>[
                    Visibility(
                      visible: widget.negativeBtn.isNotEmpty,
                      child: Expanded(
                        child: CupertinoButton(
                          minimumSize: const Size(0, 44),
                          padding: EdgeInsets.zero,
                          onPressed: widget.negativeCallback,
                          child: Text(
                            widget.negativeBtn,
                            style: context.textStyle(
                              FontSizeType.medium,
                              fontWeight: FontWeight.w500,
                              color: AppColors.iosGray,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 44,
                      width: 0.5,
                      color: isDark
                          ? AppColors.darkDivider
                          : AppColors.lightDivider,
                    ),
                    Visibility(
                      visible: widget.positiveBtn.isNotEmpty,
                      child: Expanded(
                        child: CupertinoButton(
                          minimumSize: const Size(0, 44),
                          padding: EdgeInsets.zero,
                          onPressed: widget.positiveCallback,
                          child: Text(
                            widget.positiveBtn,
                            style: context.textStyle(
                              FontSizeType.medium,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
