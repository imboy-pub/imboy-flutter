import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    as legacy_l10n;
// Flutter 3.50 起 `package:flutter/material.dart` 已废弃，Material 拆分为独立的
// material_ui 包；但生态中仍有第三方包按旧口径引用 legacy 库。本仓当前的 legacy
// 包（全部来自 pub.dev）是：intl_phone_number_input / emoji_picker_flutter /
// extended_image / flutter_markdown_plus / flutter_easyloading / highlight_text /
// flutter_rating_bar。
//
// 注意 `flutter_slidable` 5.2.0 与 4 个 gitee fork（feedback / wechat_*_picker）
// **不在**此列——它们已迁 material_ui，按新类型断言即可，不需要本桥。
//
// 两套库同名不同类型，legacy 控件在 material_ui 树里会因找不到同类型的
// `Material` / `MaterialLocalizations` 祖先而抛错。
//
// 本组件在 App 根（`MaterialApp.router` 的 builder 内）建立一次 legacy 作用域：
// legacy Theme + legacy Localizations + 透明 Material。位置必须在 builder 内、
// 即 material_ui 的 LookupBoundary 之下，否则祖先查找会被挡住。
//
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;

/// 为 legacy（Flutter 3.50 之前口径）第三方控件提供同类型祖先的作用域。
///
/// 用法：放在 `MaterialApp.builder` 返回的树最外层，覆盖所有路由与 Overlay：
///
/// ```dart
/// builder: (context, child) => LegacyMaterialBridge(child: child!),
/// ```
///
/// 组件测试若直接 pump 第三方控件，也需要用它包裹（与 App 行为保持一致）。
class LegacyMaterialBridge extends StatelessWidget {
  const LegacyMaterialBridge({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final uiTheme = Theme.of(context);
    final locale = Localizations.maybeLocaleOf(context) ?? const Locale('zh');
    return legacy.Localizations(
      locale: locale,
      delegates: const <LocalizationsDelegate<dynamic>>[
        // `Localizations` 会遮蔽整棵子树的本地化查找（`Localizations.of` 只认最近的
        // 一层），因此这里必须同时挂两套：只挂 legacy 会让 material_ui 控件反过来
        // 拿不到自己的 `MaterialLocalizations`（实测报 "No MaterialLocalizations found"）。
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        // legacy 侧只能由 flutter_localizations 提供——它实现的是旧口径类型，
        // 正是 legacy 控件查找的类型；material_ui 的同名代理是另一套类型，替代不了。
        // ignore: deprecated_member_use
        legacy_l10n.GlobalMaterialLocalizations.delegate,
        // WidgetsLocalizations 属 flutter/widgets 共享类型，一套即可。
        legacy_l10n.GlobalWidgetsLocalizations.delegate,
      ],
      child: legacy.Theme(
        data: _legacyTheme(uiTheme),
        child: legacy.Material(
          type: legacy.MaterialType.transparency,
          child: child,
        ),
      ),
    );
  }

  /// 把应用（material_ui）主题投影成 legacy 主题。
  ///
  /// `TextStyle` / `Color` / `IconThemeData` 属 flutter/painting 共享类型，可直接
  /// 透传；`ThemeData` / `ColorScheme` / `TextTheme` 是各库自有类型，必须重建。
  ///
  /// 结果按源 `ThemeData` 实例缓存：`ColorScheme.fromSeed` 每次重算整套配色，
  /// 逐行调用的代价不可接受（列表滚动会反复触发）。
  static final Expando<legacy.ThemeData> _legacyThemeCache =
      Expando<legacy.ThemeData>('legacyTheme');

  static legacy.ThemeData _legacyTheme(ThemeData ui) =>
      _legacyThemeCache[ui] ??= _buildLegacyTheme(ui);

  static legacy.ThemeData _buildLegacyTheme(ThemeData ui) {
    final legacy.Brightness brightness = ui.brightness == Brightness.dark
        ? legacy.Brightness.dark
        : legacy.Brightness.light;
    final TextTheme t = ui.textTheme;
    return legacy.ThemeData(
      brightness: brightness,
      colorScheme:
          legacy.ColorScheme.fromSeed(
            seedColor: ui.colorScheme.primary,
            brightness: brightness,
          ).copyWith(
            // fromSeed 会用种子色重算整套配色，导致 primary/secondary 与 App 实际
            // 取色存在 1/256 级差异（第三方控件按 legacy 主题取色会因此偏色）。
            // 这里把关键色按 App 原值覆盖，保证配色一致。
            primary: ui.colorScheme.primary,
            onPrimary: ui.colorScheme.onPrimary,
            secondary: ui.colorScheme.secondary,
            onSecondary: ui.colorScheme.onSecondary,
            tertiary: ui.colorScheme.tertiary,
            error: ui.colorScheme.error,
            surface: ui.colorScheme.surface,
            onSurface: ui.colorScheme.onSurface,
          ),
      primaryColor: ui.primaryColor,
      scaffoldBackgroundColor: ui.scaffoldBackgroundColor,
      canvasColor: ui.canvasColor,
      cardColor: ui.cardColor,
      dividerColor: ui.dividerColor,
      hintColor: ui.colorScheme.onSurfaceVariant,
      disabledColor: ui.disabledColor,
      splashColor: ui.splashColor,
      highlightColor: ui.highlightColor,
      iconTheme: legacy.IconThemeData(
        color: ui.iconTheme.color,
        size: ui.iconTheme.size,
      ),
      textTheme: legacy.TextTheme(
        displayLarge: t.displayLarge,
        displayMedium: t.displayMedium,
        displaySmall: t.displaySmall,
        headlineLarge: t.headlineLarge,
        headlineMedium: t.headlineMedium,
        headlineSmall: t.headlineSmall,
        titleLarge: t.titleLarge,
        titleMedium: t.titleMedium,
        titleSmall: t.titleSmall,
        bodyLarge: t.bodyLarge,
        bodyMedium: t.bodyMedium,
        bodySmall: t.bodySmall,
        labelLarge: t.labelLarge,
        labelMedium: t.labelMedium,
        labelSmall: t.labelSmall,
      ),
    );
  }
}

/// 轻量版 legacy 作用域：只建 legacy Theme + 透明 legacy Material，**不挂**
/// `Localizations`。
///
/// 用于「只需要 legacy `Material` 祖先」的内联控件（典型是 highlight_text 的
/// 可点击高亮词：内部只有 `InkWell`，不需要 `MaterialLocalizations`）。
/// 与 [LegacyMaterialBridge] 的区别是成本：`Localizations` 会在每个实例上重新
/// 加载本地化代理（含 intl 日期符号），放进列表里逐行挂载代价明显，因此列表行
/// 一律用本组件，只有整棵 App 树/表单级控件才用完整桥。
class LegacyMaterialShell extends StatelessWidget {
  const LegacyMaterialShell({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return legacy.Theme(
      data: LegacyMaterialBridge._legacyTheme(Theme.of(context)),
      child: legacy.Material(
        type: legacy.MaterialType.transparency,
        child: child,
      ),
    );
  }
}
