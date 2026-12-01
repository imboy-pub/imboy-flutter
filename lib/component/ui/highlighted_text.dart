import 'package:highlight_text/highlight_text.dart';
import 'package:imboy/component/ui/legacy_material_bridge.dart';
import 'package:material_ui/material_ui.dart';

/// 带关键词高亮的文本（`highlight_text` 的 App 侧唯一入口）。
///
/// 为什么要这层封装：pub.dev 版 `highlight_text` 仍按 Flutter 3.50 之前的口径
/// 引用 legacy `package:flutter/material.dart`，命中词在 `RichText` 内以
/// `WidgetSpan` 承载 legacy `InkWell`，要求**同类型**的 `Material` 祖先。
/// 直接放进 material_ui 的页面/列表会抛：
/// `No Material widget found. _InkResponseStateWidget widgets require a
/// Material widget ancestor within the closest LookupBoundary.`
///
/// 因此所有调用点都必须经过本组件，而不要再直接 `new TextHighlight(...)`。
class HighlightedText extends StatelessWidget {
  const HighlightedText({
    super.key,
    required this.text,
    required this.words,
    this.textStyle,
    this.textAlign = TextAlign.start,
    this.maxLines,
    this.overflow = TextOverflow.clip,
    this.softWrap = true,
  });

  final String text;
  final Map<String, HighlightedWord> words;
  final TextStyle? textStyle;
  final TextAlign textAlign;
  final int? maxLines;
  final TextOverflow overflow;
  final bool softWrap;

  @override
  Widget build(BuildContext context) {
    // 用轻量壳（Theme + 透明 Material）而不是完整桥：本组件高频出现在列表行里，
    // 逐行挂 `Localizations` 会重复加载本地化代理与 intl 数据。
    return LegacyMaterialShell(
      child: TextHighlight(
        text: text,
        words: words,
        textStyle: textStyle,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        softWrap: softWrap,
      ),
    );
  }
}
