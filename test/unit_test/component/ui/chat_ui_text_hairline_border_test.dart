// test/unit_test/component/ui/chat_ui_text_hairline_border_test.dart
//
// A4（FCH-20261130-V3）文本气泡发丝边框四象限回归（计划 §7）：
// Vendor b71de59 的「接收方浅色 0.5pt iosGray5 边框」迁到 IMBoy 外层装饰
// （chat_ui_text_decoration.dart）。四象限：
//   接收+浅色 = 0.5pt iosGray5；接收+暗色 = 无；
//   发送+浅色 = 无；        发送+暗色 = 无。
// 纯 emoji（无气泡）恒无边框；圆角必须等于气泡主题 shape。

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/chat/chat_ui_text_decoration.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:material_ui/material_ui.dart';

Widget _host(Brightness brightness, Widget child) {
  return MaterialApp(
    theme: brightness == Brightness.dark ? ThemeData.dark() : ThemeData.light(),
    home: Scaffold(body: Center(child: child)),
  );
}

Future<BoxDecoration?> _decor(
  WidgetTester tester,
  Brightness brightness, {
  required bool isSentByMe,
  required bool isOnlyEmoji,
}) async {
  late BoxDecoration? result;
  final shape = ChatTheme.light().shape;
  // flutter_test 同构树直切主题时 Theme 继承不刷新（element 复用路径），
  // 先完全卸载再挂载才能让新亮度生效。
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pumpWidget(
    _host(
      brightness,
      Builder(
        builder: (context) {
          final decoration = chatUiReceivedHairlineDecoration(
            context,
            isSentByMe: isSentByMe,
            isOnlyEmoji: isOnlyEmoji,
            shape: shape,
          );
          result = decoration is BoxDecoration ? decoration : null;
          return SizedBox(
            key: ValueKey('probe'),
            child: const SizedBox.shrink(),
          );
        },
      ),
    ),
  );
  return result;
}

void main() {
  testWidgets('四象限：只有 接收方×浅色 有 0.5pt iosGray5 边框', (tester) async {
    final receivedLight = await _decor(
      tester,
      Brightness.light,
      isSentByMe: false,
      isOnlyEmoji: false,
    );
    expect(receivedLight, isNotNull, reason: '接收方×浅色 = 有边框');
    expect(receivedLight!.border, isNotNull);
    expect(
      receivedLight.border,
      AppColors.getReceivedBubbleDivider(false, Brightness.light),
      reason: '边框必须是 AppColors token（iosGray5 0.5pt），不复刻内联常量',
    );
    final sides = receivedLight.border! as dynamic;
    expect(sides.top.width, 0.5);
    expect(sides.top.color, AppColors.iosGray5);

    expect(
      await _decor(
        tester,
        Brightness.dark,
        isSentByMe: false,
        isOnlyEmoji: false,
      ),
      isNull,
      reason: '接收方×暗色 = 无边框',
    );
    expect(
      await _decor(
        tester,
        Brightness.light,
        isSentByMe: true,
        isOnlyEmoji: false,
      ),
      isNull,
      reason: '发送方×浅色 = 无边框',
    );
    expect(
      await _decor(
        tester,
        Brightness.dark,
        isSentByMe: true,
        isOnlyEmoji: false,
      ),
      isNull,
      reason: '发送方×暗色 = 无边框',
    );
  });

  testWidgets('纯 emoji 恒无边框（无气泡路径）', (tester) async {
    expect(
      await _decor(
        tester,
        Brightness.light,
        isSentByMe: false,
        isOnlyEmoji: true,
      ),
      isNull,
    );
    expect(
      await _decor(
        tester,
        Brightness.dark,
        isSentByMe: false,
        isOnlyEmoji: true,
      ),
      isNull,
    );
  });

  testWidgets('外层装饰圆角对齐气泡 shape，包裹后子树不变', (tester) async {
    final shape = ChatTheme.light().shape;
    const probe = Key('bubble');

    late Widget wrapped;
    await tester.pumpWidget(
      _host(
        Brightness.light,
        Builder(
          builder: (context) {
            wrapped = wrapWithReceivedHairline(
              context,
              const SizedBox(key: probe),
              isSentByMe: false,
              isOnlyEmoji: false,
              shape: shape,
            );
            return wrapped;
          },
        ),
      ),
    );

    final box = tester.widget<DecoratedBox>(
      find.ancestor(of: find.byKey(probe), matching: find.byType(DecoratedBox)),
    );
    expect(box.decoration, isA<BoxDecoration>());
    expect(
      (box.decoration as BoxDecoration).borderRadius,
      shape,
      reason: '边框圆角必须等于气泡主题 shape（紧贴气泡轮廓）',
    );
    expect(find.byKey(probe), findsOneWidget, reason: '包裹只加装饰层，子树不变');
  });

  testWidgets('非四象限命中时 wrapWithReceivedHairline 原样返回（零包裹层）', (tester) async {
    const probe = Key('sent-bubble');
    late Widget wrapped;
    await tester.pumpWidget(
      _host(
        Brightness.dark,
        Builder(
          builder: (context) {
            wrapped = wrapWithReceivedHairline(
              context,
              const SizedBox(key: probe),
              isSentByMe: true,
              isOnlyEmoji: false,
            );
            return wrapped;
          },
        ),
      ),
    );
    expect(
      identical(wrapped, find.byKey(probe).evaluate().single.widget),
      isTrue,
      reason: '发送方/暗色不得引入额外装饰层',
    );
  });
}
