// lib/component/chat/chat_ui_text_decoration.dart
//
// A4（FCH-20261130-V3）文本气泡发丝边框迁移（Vendor b71de59 → hosted 补偿）。
//
// 背景：Vendor fork 曾给 flyer_chat_text_message 内部 Container 的 decoration
// 加「接收方 + 浅色主题 0.5pt iosGray5(#E5E5EA) 发丝边框」以区分白底气泡；
// hosted 2.6.1 不含该修改（decoration 只有背景色）。本文件是 IMBoy 侧的唯一
// 真源：textMessageBuilder 用它做气泡外层装饰，四象限规则与 Vendor 一致：
//   * 接收方 + 浅色 = 0.5pt iosGray5 边框；
//   * 发送方（任意主题）= 无边框；
//   * 暗色（任意方）= 无边框；
//   * 纯 emoji（无气泡）= 无边框。
// 颜色/宽度必须走 AppColors token（Flutter Token 硬规则），不复刻 Vendor 的
// 内联 Color(0xFFE5E5EA) 常量。

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme, Brightness;

import 'package:imboy/theme/default/app_colors.dart';

/// 计算文本气泡的外层发丝边框装饰；不需要时返回 null（不加包裹层）。
///
/// [shape] 传 ChatTheme.shape（与气泡背景同圆角，边框紧贴气泡轮廓）。
Decoration? chatUiReceivedHairlineDecoration(
  BuildContext context, {
  required bool isSentByMe,
  required bool isOnlyEmoji,
  BorderRadiusGeometry? shape,
}) {
  if (isSentByMe || isOnlyEmoji) return null;
  if (Theme.of(context).brightness == Brightness.dark) return null;
  return BoxDecoration(
    borderRadius: shape,
    border: AppColors.getReceivedBubbleDivider(false, Brightness.light),
  );
}

/// 给文本气泡套上 [chatUiReceivedHairlineDecoration]（四象限不满足时原样返回）。
Widget wrapWithReceivedHairline(
  BuildContext context,
  Widget bubble, {
  required bool isSentByMe,
  required bool isOnlyEmoji,
  BorderRadiusGeometry? shape,
}) {
  final decoration = chatUiReceivedHairlineDecoration(
    context,
    isSentByMe: isSentByMe,
    isOnlyEmoji: isOnlyEmoji,
    shape: shape,
  );
  if (decoration == null) return bubble;
  return DecoratedBox(decoration: decoration, child: bubble);
}
