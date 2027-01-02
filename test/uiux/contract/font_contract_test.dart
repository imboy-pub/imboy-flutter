/// T05.a 合同自测 — imboy-enterprise-uiux-v1
///
/// 必需清单（manifest，全部不得 skip）：
///  1. golden_font_has_required_cjk_glyphs
///  2. golden_rejects_ahem_or_missing_font
///  3. golden_environment_hash_changes_on_font_sdk_change
///  4. fixture_emojis_have_explicit_policy
///  5. golden_missing_font_is_visual_blocked_only
library;

import 'dart:async' show Completer;
import 'dart:convert' show jsonDecode, jsonEncode;
import 'dart:io' show Directory, File, IOOverrides;
import 'dart:typed_data' show ByteData, Uint8List;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/golden_font_loader.dart';

/// 合成字体字节：非 TrueType 魔数，仅用于"缺字体/hash 不匹配"分支。
final Uint8List fakeFontBytes = Uint8List.fromList(<int>[0, 1, 2, 3]);

class _MissingIconFontFile implements File {
  @override
  bool existsSync() => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test(
    'golden registration reuses only identical successful family identity',
    () async {
      final cache = GoldenFontRegistrationCache();
      final loads = <String>[];
      Future<void> register(String family, String identity) => cache.register(
        family: family,
        identity: identity,
        load: () async => loads.add('$family:$identity'),
      );
      await register('family-a', 'source:sha-a');
      await register('family-a', 'source:sha-a');
      await register('family-b', 'source:sha-a');
      await register('family-a', 'source:sha-b');
      await register('family-a', 'source:sha-b');
      await register('family-a', 'source:sha-a');
      expect(loads, [
        'family-a:source:sha-a',
        'family-b:source:sha-a',
        'family-a:source:sha-b',
        'family-a:source:sha-a',
      ]);
    },
  );

  test('golden registration serializes in-flight family variations', () async {
    final cache = GoldenFontRegistrationCache();
    final block = Completer<void>();
    final loads = <String>[];
    final first = cache.register(
      family: 'family',
      identity: 'sha-a',
      load: () async {
        loads.add('a-start');
        await block.future;
        loads.add('a-done');
      },
    );
    final repeated = cache.register(
      family: 'family',
      identity: 'sha-a',
      load: () async => loads.add('duplicate-a'),
    );
    final replacement = cache.register(
      family: 'family',
      identity: 'sha-b',
      load: () async => loads.add('b'),
    );
    expect(loads, ['a-start']);
    block.complete();
    await Future.wait([first, repeated, replacement]);
    expect(loads, ['a-start', 'a-done', 'b']);
  });

  test('failed golden registration is not cached and can be retried', () async {
    final cache = GoldenFontRegistrationCache();
    var loads = 0;
    Future<void> register(String identity, {bool fail = false}) =>
        cache.register(
          family: 'family',
          identity: identity,
          load: () async {
            loads++;
            if (fail) throw StateError('synthetic load failure');
          },
        );
    await register('sha-a');
    await expectLater(register('sha-b', fail: true), throwsStateError);
    await register('sha-b');
    await register('sha-b');
    expect(loads, 3);
    // The successful original identity is not still current after replacement.
    await register('sha-a');
    expect(loads, 4);
  });

  testWidgets('golden_component_styles_render_cjk_without_style_drift', (
    tester,
  ) async {
    final font = resolveGoldenFont();
    expect(font.status, GoldenFontStatus.ok, reason: font.reason);
    await tester.runAsync(() => loadGoldenTextFonts(font));
    for (final brightness in Brightness.values) {
      final color = brightness == Brightness.dark ? Colors.white : Colors.black;
      final original = ThemeData(
        brightness: brightness,
        appBarTheme: AppBarTheme(
          titleTextStyle: TextStyle(fontSize: 19, color: color),
          toolbarTextStyle: TextStyle(fontSize: 15, color: color),
        ),
        listTileTheme: ListTileThemeData(
          titleTextStyle: TextStyle(fontSize: 17, color: color),
          subtitleTextStyle: TextStyle(fontSize: 13, color: color),
        ),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: TextStyle(fontSize: 16, color: color),
          labelStyle: TextStyle(fontSize: 14, color: color),
        ),
      );
      final theme = applyGoldenFont(original);
      expect(theme.brightness, brightness);
      for (final (actual, expected) in [
        (
          theme.appBarTheme.titleTextStyle!,
          original.appBarTheme.titleTextStyle!,
        ),
        (
          theme.appBarTheme.toolbarTextStyle!,
          original.appBarTheme.toolbarTextStyle!,
        ),
        (
          theme.listTileTheme.titleTextStyle!,
          original.listTileTheme.titleTextStyle!,
        ),
        (
          theme.listTileTheme.subtitleTextStyle!,
          original.listTileTheme.subtitleTextStyle!,
        ),
        (
          theme.inputDecorationTheme.hintStyle!,
          original.inputDecorationTheme.hintStyle!,
        ),
        (
          theme.inputDecorationTheme.labelStyle!,
          original.inputDecorationTheme.labelStyle!,
        ),
      ]) {
        expect(actual, expected.copyWith(fontFamily: kGoldenFontFamily));
      }
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: Scaffold(
            appBar: AppBar(title: const Text('组织7001')),
            body: const ListTile(title: Text('组织标题'), subtitle: Text('成员副标题')),
          ),
        ),
      );
      for (final text in ['组织7001', '组织标题', '成员副标题']) {
        expectGoldenTextGlyphs(
          tester,
          font,
          sample: find.descendant(
            of: find.text(text),
            matching: find.byType(RichText),
          ),
        );
      }
    }
    final inherited = applyGoldenFont(ThemeData());
    expect(inherited.appBarTheme.titleTextStyle, isNull);
    expect(inherited.appBarTheme.toolbarTextStyle, isNull);
    expect(inherited.listTileTheme.titleTextStyle, isNull);
    expect(inherited.listTileTheme.subtitleTextStyle, isNull);
    expect(inherited.inputDecorationTheme.hintStyle, isNull);
    expect(inherited.inputDecorationTheme.labelStyle, isNull);
  });

  test('golden_icon_fonts_load_from_current_sdk_and_locked_package', () async {
    final config = File('.dart_tool/package_config.json').absolute;
    final data = jsonDecode(config.readAsStringSync()) as Map<String, dynamic>;
    final packages = data['packages'] as List<dynamic>;
    Uri packageRoot(String name) {
      final package = packages.cast<Map<String, dynamic>>().singleWhere(
        (entry) => entry['name'] == name,
      );
      return Directory.fromUri(config.uri.resolve(package['rootUri'] as String))
          .uri;
    }

    final flutterRoot = Directory.fromUri(packageRoot('flutter')).parent.parent;
    final material = File.fromUri(
      flutterRoot.uri.resolve(
        'bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
      ),
    ).path;
    final cupertino = File.fromUri(
      packageRoot('cupertino_icons').resolve('assets/CupertinoIcons.ttf'),
    ).path;
    expect(resolveGoldenLayoutIconAssets(), <(String, String)>[
      (material, 'MaterialIcons'),
      (cupertino, 'packages/cupertino_icons/CupertinoIcons'),
      (cupertino, 'CupertinoIcons'),
    ]);
    await loadGoldenLayoutFonts(resolveGoldenFont());
    final registeredFiles = <String, File>{
      kGoldenIconFontAssets[0].$1: File(material),
      kGoldenIconFontAssets[1].$1: File(cupertino),
    };
    final resolution = resolveGoldenFont();
    await IOOverrides.runZoned(
      () => loadGoldenFont(resolution),
      createFile: (path) => registeredFiles[path]!,
    );
    for (final missingPath in <String>[
      '$material.missing-for-contract-test',
      '$cupertino.missing-for-contract-test',
    ]) {
      expect(File(missingPath).existsSync(), isFalse);
      final assets = missingPath.startsWith(material)
          ? <(String, String)>[
              (missingPath, 'MaterialIcons'),
              (cupertino, 'CupertinoIcons'),
            ]
          : <(String, String)>[
              (material, 'MaterialIcons'),
              (missingPath, 'CupertinoIcons'),
            ];
      await expectLater(
        () => loadGoldenIconFonts(assets),
        throwsA(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            'ENV_MISSING: GOLDEN_ICON_FONT_MISSING:$missingPath',
          ),
        ),
      );
    }
  });

  test('non-pixel icon paths follow a relocated SDK and package config', () {
    final root = Directory.systemTemp.createTempSync('golden-layout-config-');
    addTearDown(() => root.deleteSync(recursive: true));
    final config = File.fromUri(
      root.uri.resolve('.dart_tool/package_config.json'),
    );
    config.parent.createSync(recursive: true);
    final sdkRoot = root.uri.resolve('relocated-sdk/');
    final cupertinoRoot = root.uri.resolve('locked-cache/cupertino_icons/');
    config.writeAsStringSync(
      jsonEncode({
        'packages': [
          {'name': 'flutter', 'rootUri': '../relocated-sdk/packages/flutter/'},
          {'name': 'cupertino_icons', 'rootUri': cupertinoRoot.toString()},
        ],
      }),
    );
    final material = sdkRoot
        .resolve('bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf')
        .toFilePath();
    final cupertino = cupertinoRoot
        .resolve('assets/CupertinoIcons.ttf')
        .toFilePath();
    expect(resolveGoldenLayoutIconAssets(packageConfig: config), [
      (material, 'MaterialIcons'),
      (cupertino, 'packages/cupertino_icons/CupertinoIcons'),
      (cupertino, 'CupertinoIcons'),
    ]);
  });

  test('golden_missing_icon_font_fails_before_any_engine_registration', () async {
    final bytes = ByteData(1);
    expect(bytes.lengthInBytes, greaterThan(0));
    final resolution = GoldenFontResolution(
      status: GoldenFontStatus.ok,
      fontBytes: bytes,
      reason: 'synthetic icon preflight fixture',
    );
    await IOOverrides.runZoned(
      () async => expectLater(
        () => loadGoldenFont(resolution),
        throwsA(
          isA<StateError>().having(
            (error) => error.message,
            'message',
            'ENV_MISSING: GOLDEN_ICON_FONT_MISSING:${kGoldenIconFontAssets.first.$1}',
          ),
        ),
      ),
      createFile: (_) => _MissingIconFontFile(),
    );
  });

  test('golden_font_has_required_cjk_glyphs：登记字体覆盖全部必需 CJK 码点', () async {
    final GoldenFontResolution r = resolveGoldenFont();
    // 本机探测登记了 Arial Unicode；换机器缺字体时此用例按 VISUAL_BLOCKED
    // 语义允许失败前置——但 CI/本开发机必须有字体证据，故直接断言 ok。
    expect(
      r.status,
      GoldenFontStatus.ok,
      reason: '开发机必须具备登记字体；缺字体环境见 GOLDEN_ENV.md 第 4 节',
    );
    expect(r.asset, isNotNull);
    final String? missing = missingRequiredGlyphs(
      File(r.asset!.path).readAsBytesSync(),
    );
    expect(missing, isNull, reason: '必需 CJK 码点必须全部有非 0 glyph id');
    final bytes = File(r.asset!.path).readAsBytesSync();
    expect(missingRequiredGlyphs(bytes, codepoints: '合成企业名称'.runes), isNull);
    expect(
      missingRequiredGlyphs(bytes, codepoints: [0x10FFFF]),
      contains('U+10FFFF'),
    );
    // 真实可渲染性：与完整金图复用文本注册核心（实际字节由引擎解析）。
    // 图标路径与像素环境仍由 loadGoldenFont 的完整预检负责。
    await loadGoldenTextFonts(r);
  });

  test('golden_rejects_ahem_or_missing_font：hash 不匹配或缺失一律拒绝', () {
    // Ahem/被替换字体场景：路径真实但 hash 不是登记值 → 拒绝。
    final GoldenFontAsset wrongHash = GoldenFontAsset(
      path: kGoldenFontAssets.first.path,
      sha256Hex: '0' * 64,
      licenseNote: 'synthetic negative case (simulated tamper/Ahem)',
    );
    final GoldenFontResolution tampered = resolveGoldenFontFromAssets(
      <GoldenFontAsset>[wrongHash],
    );
    expect(tampered.status, GoldenFontStatus.visualBlocked);
    expect(tampered.reason, contains('hash mismatch'));
    expect(goldenVisualAllowed(tampered), isFalse);

    // 字体缺失场景：路径不存在 → 拒绝（非异常）。
    final GoldenFontAsset absent = GoldenFontAsset(
      path: '/nonexistent/UiuxFake.ttf',
      sha256Hex: 'a' * 64,
      licenseNote: 'synthetic negative case (missing file)',
    );
    final GoldenFontResolution missing = resolveGoldenFontFromAssets(
      <GoldenFontAsset>[absent],
    );
    expect(missing.status, GoldenFontStatus.visualBlocked);
    expect(goldenVisualAllowed(missing), isFalse);
  });

  test(
    'golden_environment_hash_changes_on_font_sdk_change：字体或 SDK 变化改变环境 hash',
    () {
      final GoldenFontResolution ok = resolveGoldenFont();
      final GoldenFontResolution other = GoldenFontResolution(
        status: GoldenFontStatus.ok,
        asset: GoldenFontAsset(
          path: '/synthetic/other.ttf',
          sha256Hex: 'b' * 64,
          licenseNote: 'synthetic positive case (different registered font)',
        ),
        fontBytes: null,
        reason: 'ok',
      );
      final String base = goldenEnvironmentHash(resolution: ok);
      // 换字体
      expect(goldenEnvironmentHash(resolution: other), isNot(base));
      // 换 SDK 版本钉
      expect(
        goldenEnvironmentHash(resolution: ok, flutterVersion: '9.9.9'),
        isNot(base),
      );
      // 换 DPR / locale 同样改变（栅格环境一致性）
      expect(
        goldenEnvironmentHash(resolution: ok, devicePixelRatio: 2.0),
        isNot(base),
      );
      expect(
        goldenEnvironmentHash(resolution: ok, locale: 'en-US'),
        isNot(base),
      );
    },
  );

  test('fixture_emojis_have_explicit_policy：emoji 策略显式登记', () {
    expect(kEmojiPolicy, isNotEmpty);
    expect(kEmojiPolicy, startsWith('forbidden-in-golden-fixtures'));
    // 策略针对的样例码点必须非空且都被策略明示覆盖
    expect(kKnownEmojiSampleCodepoints, isNotEmpty);
    for (final int cp in kKnownEmojiSampleCodepoints) {
      // 超出登记字体承诺的 BMP CJK 覆盖（>0xFFFF 或符号区），正是
      // 依赖系统 fallback 的不可复现字形 —— 与策略理由一致。
      final bool outsideBmpCjkPromise =
          cp > 0xFFFF || (cp >= 0x2600 && cp <= 0x27BF);
      expect(
        outsideBmpCjkPromise,
        isTrue,
        reason: '样例 U+${cp.toRadixString(16)} 应属于系统 fallback 字形',
      );
    }
  });

  test('golden_missing_font_is_visual_blocked_only：缺字体只阻塞视觉、不影响结构', () {
    final GoldenFontResolution blocked = resolveGoldenFontFromAssets(
      <GoldenFontAsset>[
        GoldenFontAsset(
          path: '/nonexistent/UiuxFake.ttf',
          sha256Hex: 'c' * 64,
          licenseNote: 'synthetic blocked case',
        ),
      ],
    );
    expect(blocked.status, GoldenFontStatus.visualBlocked);
    // 不抛异常、不产生字体字节，视觉被拒
    expect(goldenVisualAllowed(blocked), isFalse);
    expect(blocked.fontBytes, isNull);
    // 环境 hash 在缺字体时仍可计算（登记 none），供状态记录用
    expect(goldenEnvironmentHash(resolution: blocked), isNotEmpty);
    // 结构测试入口不触碰本文件：这里只验证契约——缺字体 resolution
    // 不携带任何可让非视觉测试误用的东西
    expect(
      () => loadGoldenFont(blocked),
      throwsStateError,
      reason: '非 ok resolution 不得进入 FontLoader（契约错误即抛）',
    );
    expect(
      () => loadGoldenTextFonts(blocked),
      throwsStateError,
      reason: '文本字体合同也必须拒绝非 ok resolution',
    );
  });
}
