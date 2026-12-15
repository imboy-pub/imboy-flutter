import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:highlight_text/highlight_text.dart';
import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/ui/legacy_material_bridge.dart';
import 'package:shared_preferences/shared_preferences.dart';

// 2026-12-01：12 个第三方包改回 pub.dev hosted 后，它们仍按 legacy
// `package:flutter/material.dart` 口径构建控件，因此 root 必须提供
// `LegacyMaterialBridge`（legacy Theme/Material/Localizations 作用域），
// 否则控件会因缺少同类型祖先直接抛 "No Material widget found"。
// 断言也因此需要按 legacy 类型定位这些包的内部控件。
Widget _newUiRoot(Widget child, ThemeData theme) {
  return ProviderScope(
    child: MaterialApp(
      theme: theme,
      locale: const Locale('zh', 'CN'),
      supportedLocales: const [Locale('zh', 'CN')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      builder: (context, child) =>
          LegacyMaterialBridge(child: child ?? const SizedBox.shrink()),
      home: Scaffold(
        body: Center(child: SizedBox(width: 360, child: child)),
      ),
    ),
  );
}

ThemeData _theme(Brightness brightness) {
  final theme = ThemeData(
    brightness: brightness,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: brightness,
    ),
  );
  return theme.copyWith(
    disabledColor: brightness == Brightness.dark
        ? Colors.cyanAccent
        : Colors.deepOrange,
    textTheme: theme.textTheme.copyWith(
      labelLarge: theme.textTheme.labelLarge!.copyWith(fontSize: 23),
    ),
  );
}

List<CategoryEmoji> _emojiFixture(Locale locale) => const [
  CategoryEmoji(Category.SMILEYS, [Emoji('😀', 'smile')]),
  CategoryEmoji(Category.ANIMALS, [Emoji('🐱', 'cat')]),
];

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues(<String, Object>{});
  });

  for (final brightness in Brightness.values) {
    testWidgets(
      'emoji default tabs and search use new UI resources: $brightness',
      (tester) async {
        final selected = <String>[];
        final theme = _theme(brightness);
        await tester.pumpWidget(
          _newUiRoot(
            EmojiPicker(
              onEmojiSelected: (_, emoji) => selected.add(emoji.emoji),
              config: const Config(
                height: 280,
                checkPlatformCompatibility: false,
                emojiSet: _emojiFixture,
                locale: Locale('zh', 'CN'),
                categoryViewConfig: CategoryViewConfig(
                  initCategory: Category.SMILEYS,
                  recentTabBehavior: RecentTabBehavior.NONE,
                ),
                emojiViewConfig: EmojiViewConfig(columns: 4),
                skinToneConfig: SkinToneConfig(enabled: false),
              ),
            ),
            theme,
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        // emoji_picker_flutter 5.0 起面板内部从 legacy material 迁到
        // material_ui 独立包，页签/搜索框按 material_ui 类型定位。
        expect(find.byType(TabBar), findsOneWidget);
        final tabContext = tester.element(find.byType(TabBar));
        expect(Theme.of(tabContext).brightness, brightness);
        expect(MaterialLocalizations.of(tabContext).closeButtonTooltip, '关闭');

        await tester.tap(find.byType(Tab).last);
        await tester.pumpAndSettle();
        await tester.tap(find.text('🐱'));
        await tester.pumpAndSettle();
        expect(selected, ['🐱']);

        await tester.tap(find.byType(SearchButton));
        await tester.pumpAndSettle();
        expect(find.byType(DefaultSearchView), findsOneWidget);
        expect(find.byType(TextField), findsOneWidget);
        await tester.enterText(find.byType(TextField), 'smile');
        await tester.pumpAndSettle();
        expect(find.text('😀'), findsOneWidget);
        expect(find.text('🐱'), findsNothing);
        await tester.tap(find.text('😀'));
        await tester.pumpAndSettle();
        expect(selected, ['🐱', '😀']);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'highlighted words remain tappable under new Material: $brightness',
      (tester) async {
        var taps = 0;
        await tester.pumpWidget(
          _newUiRoot(
            TextHighlight(
              text: 'find needle in this message',
              words: {'needle': HighlightedWord(onTap: () => taps++)},
            ),
            _theme(brightness),
          ),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.text('needle'), findsOneWidget);
        await tester.tap(find.text('needle'));
        await tester.pumpAndSettle();
        expect(taps, 1);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'slidable actions inherit the new button theme and respond: $brightness',
      (tester) async {
        var taps = 0;
        final theme = _theme(brightness);
        await tester.pumpWidget(
          _newUiRoot(
            Slidable(
              key: const ValueKey('conversation-row'),
              endActionPane: ActionPane(
                motion: const DrawerMotion(),
                extentRatio: 0.5,
                children: [
                  SlidableAction(
                    label: '归档',
                    icon: Icons.archive,
                    onPressed: (_) => taps++,
                  ),
                ],
              ),
              child: const SizedBox(
                height: 80,
                child: Center(child: Text('Conversation')),
              ),
            ),
            theme,
          ),
        );
        await tester.pumpAndSettle();
        await tester.drag(
          find.byKey(const ValueKey('conversation-row')),
          const Offset(-240, 0),
        );
        await tester.pumpAndSettle();

        final label = find.text('归档');
        expect(label, findsOneWidget);
        expect(
          DefaultTextStyle.of(tester.element(label)).style.fontSize,
          theme.textTheme.labelLarge!.fontSize,
        );
        await tester.tap(label);
        await tester.pumpAndSettle();
        expect(taps, 1);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('rating bar renders and selection still changes: $brightness', (
      tester,
    ) async {
      double? selected;
      final theme = _theme(brightness);
      await tester.pumpWidget(
        _newUiRoot(
          RatingBar.builder(
            initialRating: 1,
            itemCount: 3,
            itemSize: 40,
            glowStyle: RatingGlow.none,
            itemBuilder: (_, index) => Icon(
              Icons.star,
              key: ValueKey('rating-item-$index'),
              color: Colors.amber,
            ),
            onRatingUpdate: (value) => selected = value,
          ),
          theme,
        ),
      );
      await tester.pumpAndSettle();

      // flutter_rating_bar 5.0 重写：未评级部分改为 glyph 着色
      //（RatingUnratedStyle.mask），不再有 ColorFiltered 遮罩包裹，
      // 且默认色不再取 legacy theme.disabledColor。本用例改按行为口径：
      // 渲染完整、点选生效、无异常。5.0 点选在抬手时生效。
      expect(find.byKey(const ValueKey('rating-item-0')), findsOneWidget);
      expect(find.byKey(const ValueKey('rating-item-2')), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('rating-item-2')));
      await tester.pumpAndSettle();
      expect(selected, 3);
      expect(tester.takeException(), isNull);
    });
  }
}
