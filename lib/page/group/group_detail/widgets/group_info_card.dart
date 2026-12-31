import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/ui/cell_pressable.dart';

import 'package:imboy/component/ui/avatar.dart' show SmartGroupAvatar;
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/store/model/group_model.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/app_sizes.dart';
import 'package:imboy/theme/default/font_types.dart';

/// 群详情页顶部信息卡片。
///
/// 对标微信群设置：群头像 + 群名 + 简介 + 成员数，整卡可点进入编辑。
/// 取代原先「群名」单独占一行的扁平设置项，把群的核心身份信息聚合为
/// 一个有视觉权重的卡片，建立信息层级。
///
/// 简介超长时可点击展开/收起（3 行），避免信息被截断又不过度占空间。
///
/// G-06：编辑入口按角色门控（对齐后端 group_logic edit/2 的
/// IS_OWNER_OR_VICE_OWNER，仅 owner/vice 可编辑群资料）。[canEdit] 为
/// false 时双保险：编辑箭头隐藏（视觉置灰，同页 isGroupOwner 分支的
/// 隐藏惯例）+ 整卡 onTap 置 null（点击守卫，键盘激活一并失效）。
/// 群身份信息（头像/群名/成员数/简介）对所有角色照常可读，简介的
/// 展开/收起不受影响。
class GroupInfoCard extends StatefulWidget {
  const GroupInfoCard({
    super.key,
    required this.group,
    this.memberCount,
    required this.onTap,
    this.canEdit = true,
    this.avatarLoader,
  });

  final GroupModel group;
  final int? memberCount;
  final VoidCallback onTap;

  /// 编辑入口角色门：仅 owner/vice 可进群资料编辑（G-06）。默认 true
  /// 保持既有构造兼容，页面按 `canEditGroupInfo(state.role)` 传入。
  final bool canEdit;

  /// 群头像合成图加载器（由调用方注入，避免本组件耦合 service）。
  final Future<List<String>> Function(String groupId)? avatarLoader;

  @override
  State<GroupInfoCard> createState() => _GroupInfoCardState();
}

class _GroupInfoCardState extends State<GroupInfoCard> {
  bool _introExpanded = false;

  @override
  Widget build(BuildContext context) {
    final group = widget.group;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    // displayTitle 是群名唯一权威收口（trim + 未命名兜底，见其文档注释）；
    // 此前的自写 isEmpty 判断对空白名群会渲染出空白标题。
    final titleText = group.displayTitle;
    final hasIntro = group.introduction.isNotEmpty;

    return CellPressable(
      // G-06 点击守卫：非 owner/vice 置 null（CellPressable 双 null 即
      // 整行不响应触摸/键盘），简介展开是独立内层 CellPressable，不受影响。
      onTap: widget.canEdit ? widget.onTap : null,
      child: Container(
        margin: const EdgeInsets.fromLTRB(
          AppSpacing.regular,
          AppSpacing.regular,
          AppSpacing.regular,
          AppSpacing.small,
        ),
        padding: const EdgeInsets.all(AppSpacing.regular),
        decoration: BoxDecoration(
          color: isDark
              ? AppColors.darkSurfaceGroupedTertiary
              : AppColors.lightSurface,
          borderRadius: BorderRadius.circular(AppSpacing.medium),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SmartGroupAvatar(
              avatar: group.avatar,
              groupId: group.groupId.toString(),
              // 048 = 群列表行同款头像尺寸（spec D4 紧凑化：与列表统一）
              size: 48,
              avatarLoader: widget.avatarLoader,
            ),
            const SizedBox(width: AppSpacing.regular),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titleText,
                    style: context.textStyle(
                      FontSizeType.large,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.darkTextPrimary
                          : AppColors.lightTextPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.tiny),
                  Text(
                    '${widget.memberCount ?? group.memberCount} ${t.group.groupMembers}',
                    style: context.textStyle(
                      FontSizeType.footnote,
                      color: AppColors.iosGray,
                    ),
                  ),
                  if (hasIntro) ...[
                    const SizedBox(height: AppSpacing.tiny),
                    CellPressable(
                      // 简介点击展开/收起，不触达外层 onTap（进入编辑）
                      onTap: () =>
                          setState(() => _introExpanded = !_introExpanded),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(
                          minHeight: AppSizes.touchTarget,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                group.introduction,
                                style: context.textStyle(
                                  FontSizeType.footnote,
                                  color: AppColors.iosGray,
                                ),
                                maxLines: _introExpanded ? 5 : 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (group.introduction.length > 20)
                              Padding(
                                padding: const EdgeInsets.only(left: 4),
                                child: Icon(
                                  _introExpanded
                                      ? CupertinoIcons.chevron_up
                                      : CupertinoIcons.chevron_down,
                                  size: 12,
                                  color: AppColors.iosGray3,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.small),
            // G-06 视觉出口：非 owner/vice 隐藏编辑箭头（纯动作类 affordance
            // 的隐藏惯例，同 GroupDangerZone 的 isGroupOwner 分支）
            if (widget.canEdit)
              const Padding(
                padding: EdgeInsets.only(top: 6),
                child: Icon(
                  CupertinoIcons.chevron_right,
                  size: 14,
                  color: AppColors.iosGray3,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
