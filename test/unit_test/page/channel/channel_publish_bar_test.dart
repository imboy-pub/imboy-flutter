import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/chat/composer_field.dart';
import 'package:imboy/component/voice_record/voice_widget.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/page/channel/widgets/channel_publish_bar.dart';
import 'package:imboy/store/model/channel_model.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/providers/theme_provider.dart';
import 'package:imboy/theme/theme_manager.dart';

class _FakeChannelDetailNotifier extends ChannelDetailNotifier {
  final ChannelModel channel;

  _FakeChannelDetailNotifier(this.channel);

  @override
  ChannelDetailState build() {
    super.build();
    return ChannelDetailState(
      channel: channel,
      messages: const [],
      isLoading: false,
      hasMore: false,
    );
  }

  @override
  Future<void> loadChannel(String channelId) async {}
}

ChannelModel _channel() => ChannelModel(
  id: 1001,
  name: '测试频道',
  description: '频道简介',
  userRole: ChannelUserRole.creator,
  isSubscribed: true,
  creatorId: 1,
  createdAt: DateTime(2024, 1, 1),
  updatedAt: DateTime(2024, 1, 1),
);

Widget _app(
  ChannelModel channel,
  FocusNode focusNode, {
  required double bottomPadding,
  required double viewInsetsBottom,
}) => TranslationProvider(
  child: ProviderScope(
    overrides: [
      channelDetailProvider.overrideWith(
        () => _FakeChannelDetailNotifier(channel),
      ),
    ],
    child: MaterialApp(
      home: Scaffold(
        bottomNavigationBar: MediaQuery(
          data: MediaQueryData(
            padding: EdgeInsets.only(bottom: bottomPadding),
            viewInsets: EdgeInsets.only(bottom: viewInsetsBottom),
          ),
          child: ChannelPublishBar(channelId: '1001', focusNode: focusNode),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets(
    'ChannelPublishBar bottom padding behavior with and without keyboard',
    (tester) async {
      final focusNode = FocusNode();
      addTearDown(focusNode.dispose);

      // 1. 无键盘状态，模拟 iOS 底部 Safe Area 34
      await tester.pumpWidget(
        _app(_channel(), focusNode, bottomPadding: 34, viewInsetsBottom: 0),
      );
      await tester.pumpAndSettle();

      final barFinder = find.byType(ChannelPublishBar);
      expect(barFinder, findsOneWidget);

      // 获取 Row 的底部位置和屏幕底部位置
      final rowFinder = find
          .descendant(of: barFinder, matching: find.byType(Row))
          .first;

      final rowBottom = tester.getBottomLeft(rowFinder).dy;
      final screenHeight = tester.getBottomLeft(find.byType(MaterialApp)).dy;

      // 此时 Row 的底部到屏幕底部的距离应为 Safe Area (34) + AppSpacing.small (12)
      expect(screenHeight - rowBottom, 34 + AppSpacing.small);

      // 2. 键盘弹出状态，模拟 keyboardHeight = 300
      await tester.pumpWidget(
        _app(_channel(), focusNode, bottomPadding: 0, viewInsetsBottom: 300),
      );
      await tester.pumpAndSettle();

      final newRowBottom = tester.getBottomLeft(rowFinder).dy;
      final newScreenHeight = tester.getBottomLeft(find.byType(MaterialApp)).dy;

      // 此时 Row 的底部到屏幕底部的距离应只有 AppSpacing.small (12)
      expect(newScreenHeight - newRowBottom, AppSpacing.small);
    },
  );

  testWidgets('空文本时发送按钮不占宽，输入后才让位 / send button reclaims width when empty', (
    tester,
  ) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      _app(_channel(), focusNode, bottomPadding: 0, viewInsetsBottom: 0),
    );
    await tester.pumpAndSettle();

    final fieldFinder = find.byType(ComposerField);
    final emptyWidth = tester.getSize(fieldFinder).width;

    await tester.enterText(find.byKey(const Key('composer_text_field')), '你好');
    await tester.pumpAndSettle();

    final filledWidth = tester.getSize(fieldFinder).width;
    // 发送按钮 44pt + 左间距 8pt 从零展开，输入框必须相应变窄
    expect(filledWidth, lessThan(emptyWidth));
    expect(emptyWidth - filledWidth, 44 + AppSpacing.small);
  });

  testWidgets('语音态可一键切回文本输入并自动聚焦', (tester) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    // VoiceWidget.build 读取 ThemeManager 主题色，测试需先注入 ProviderContainer。
    final themeContainer = ProviderContainer();
    themeContainer.listen(themeProvider, (_, _) {});
    ThemeManager.instance.setProviderContainer(themeContainer);
    addTearDown(() {
      ThemeManager.instance.dispose();
      themeContainer.dispose();
    });

    await tester.pumpWidget(
      _app(_channel(), focusNode, bottomPadding: 0, viewInsetsBottom: 0),
    );
    await tester.pumpAndSettle();

    // 聚焦输入框 → 附件栏展开 → 点「语音」进入语音态。
    await tester.tap(find.byKey(const Key('composer_text_field')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.chat.voice));
    await tester.pumpAndSettle();
    expect(find.byType(VoiceWidget), findsOneWidget);

    // 语音态左侧必须有切回键盘按钮，否则会困在语音模式里。
    final backButton = find.byKey(
      const Key('channel_voice_to_keyboard_button'),
    );
    expect(backButton, findsOneWidget);

    await tester.tap(backButton);
    await tester.pumpAndSettle();

    expect(find.byType(VoiceWidget), findsNothing);
    expect(find.byType(ComposerField), findsOneWidget);
    expect(focusNode.hasFocus, isTrue);
    expect(
      find.byKey(const Key('channel_voice_to_keyboard_button')),
      findsNothing,
    );
  });
}
