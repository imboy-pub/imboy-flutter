part of 'channel_compose_page.dart';

class _ComposePreviewSheet extends StatelessWidget {
  final String title;
  final String content;
  final List<_PickedImage> images;

  /// 生效封面（用户标记或默认第一张）；有封面时预览用大图卡样式。
  final _PickedImage? cover;
  final VoidCallback? onPublish;

  const _ComposePreviewSheet({
    required this.title,
    required this.content,
    required this.images,
    required this.cover,
    this.onPublish,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = AppColors.getTextColor(Theme.of(context).brightness);
    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) => ListView(
        controller: scrollController,
        padding: AppSpacing.allRegular,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 48), // Spacer to balance close button
              Text(
                context.t.channel.preview,
                style: context.textStyle(
                  FontSizeType.subheadline,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                icon: const Icon(CupertinoIcons.xmark_circle_fill, size: 20),
                onPressed: () => Navigator.pop(context),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              ),
            ],
          ),
          AppSpacing.verticalRegular,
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
          // 有封面 → 顶部封面大图（对齐阅读页/大图卡）；否则九宫格。
          if (cover != null) _buildCover(context),
          if (cover != null && content.isNotEmpty) AppSpacing.verticalRegular,
          if (content.isNotEmpty) channelMarkdownBody(context, content),
          if (cover == null && images.isNotEmpty) ...[
            AppSpacing.verticalRegular,
            _buildPreviewGrid(context),
          ],
          AppSpacing.verticalLarge,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Expanded(
                child: CupertinoButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(context.t.channel.continueEditing),
                ),
              ),
              if (onPublish != null) ...[
                AppSpacing.horizontalMedium,
                Expanded(
                  child: CupertinoButton.filled(
                    onPressed: () {
                      Navigator.pop(context);
                      onPublish!();
                    },
                    child: Text(context.t.channel.publish),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCover(BuildContext context) {
    return ClipRRect(
      borderRadius: AppRadius.borderRadiusSmall,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Image(image: cover!.provider, fit: BoxFit.cover),
      ),
    );
  }

  Widget _buildPreviewGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = AppSpacing.small;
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
            for (final image in images)
              ClipRRect(
                borderRadius: AppRadius.borderRadiusSmall,
                child: Image(
                  image: image.provider,
                  width: cell,
                  height: cell,
                  fit: BoxFit.cover,
                ),
              ),
          ],
        );
      },
    );
  }
}

/// 正文「格式工具条」：一排 markdown 语法快捷按钮（加粗/斜体/删除线/标题/
/// 列表/引用/链接）。每个按钮读 controller 的 text+selection，走 [markdown_format]
/// 的纯函数插入语法后写回，并回焦正文（键盘不收起）。只插入文本，不改 payload。
class _MarkdownToolbar extends StatelessWidget {
  const _MarkdownToolbar({required this.controller, required this.focusNode});

  final TextEditingController controller;
  final FocusNode focusNode;

  void _apply(MarkdownEdit Function(String, TextSelection) edit) {
    final v = controller.value;
    final r = edit(v.text, v.selection);
    controller.value = TextEditingValue(text: r.text, selection: r.selection);
    // 回焦：工具条按钮点击后保持正文获焦，避免键盘收起 / 工具条闪隐。
    focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final brightness = Theme.of(context).brightness;
    final iconColor = AppColors.getTextColor(brightness);
    // (图标, 无障碍标签, 动作)。标题直接插 h2（## ），列表/引用同理走行级前缀。
    // ponytail: 标题不做 h1→h2→h3 循环，直接 h2；需要多级再加。
    final buttons = <(IconData, String, VoidCallback)>[
      (
        CupertinoIcons.bold,
        t.channel.formatBold,
        () => _apply((x, s) => applyInlineWrap(x, s, '**')),
      ),
      (
        CupertinoIcons.italic,
        t.channel.formatItalic,
        () => _apply((x, s) => applyInlineWrap(x, s, '*')),
      ),
      (
        CupertinoIcons.strikethrough,
        t.channel.formatStrikethrough,
        () => _apply((x, s) => applyInlineWrap(x, s, '~~')),
      ),
      (
        CupertinoIcons.textformat,
        t.channel.formatHeading,
        () => _apply((x, s) => applyLinePrefix(x, s, '## ')),
      ),
      (
        CupertinoIcons.list_bullet,
        t.channel.formatList,
        () => _apply((x, s) => applyLinePrefix(x, s, '- ')),
      ),
      (
        CupertinoIcons.text_quote,
        t.channel.formatQuote,
        () => _apply((x, s) => applyLinePrefix(x, s, '> ')),
      ),
      (
        CupertinoIcons.link,
        t.channel.formatLink,
        () => _apply(
          (x, s) => applyLink(
            x,
            s,
            linkTextPlaceholder: t.channel.linkTextPlaceholder,
          ),
        ),
      ),
    ];
    return Container(
      decoration: BoxDecoration(
        color: AppColors.getSurfaceColor(brightness),
        border: Border(
          top: BorderSide(color: AppColors.getIosSeparator(brightness)),
        ),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: AppSpacing.symmetricSmall,
        child: Row(
          children: [
            for (final (icon, label, onTap) in buttons)
              IconButton(
                onPressed: onTap,
                icon: Icon(icon, size: 22, color: iconColor),
                tooltip: label,
                // ≥44×44 命中区（DESIGN.md 最小触达）。
                constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              ),
          ],
        ),
      ),
    );
  }
}
