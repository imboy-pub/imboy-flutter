/// FL02 — 通用 SSO 运行时配置（dart-define 汇聚，默认关）测试。
///
/// 覆盖：fromMap 解析、fail-closed 入口可见性（enabled/startUri 硬校验）、
/// resolve 编译期默认值 = 关（测试环境无 dart-define 注入 → flag 默认关
/// 的构建事实）、缓存与复位。
library;

import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/modules/enterprise_oa/domain/generic_sso_config.dart';

void main() {
  setUp(resetGenericSsoConfigForTest);
  tearDown(resetGenericSsoConfigForTest);

  group('fromMap — 解析', () {
    test('空 Map → fallback 形态（flag 默认关）', () {
      final config = GenericSsoConfig.fromMap(<String, dynamic>{});
      expect(config.enabled, isFalse);
      expect(config.startUri, isEmpty);
      expect(config.entryEnabled, isFalse);
    });

    test('enabled + 合法 https startUri → 入口可见', () {
      final config = GenericSsoConfig.fromMap(<String, dynamic>{
        'IMBOY_WL_SSO_ENABLED': 'true',
        'IMBOY_WL_SSO_START_URI': 'https://sso.corp.example.com/start',
      });
      expect(config.enabled, isTrue);
      expect(config.entryEnabled, isTrue);
    });

    test('enabled 解析严格（仅字面 "true"，TRUE/1 不放行）', () {
      for (final value in ['TRUE', 'True', '1', 'yes', '']) {
        final config = GenericSsoConfig.fromMap(<String, dynamic>{
          'IMBOY_WL_SSO_ENABLED': value,
          'IMBOY_WL_SSO_START_URI': 'https://sso.corp.example.com/start',
        });
        expect(config.enabled, isFalse, reason: 'value=$value');
        expect(config.entryEnabled, isFalse, reason: 'value=$value');
      }
    });
  });

  group('entryEnabled — fail-closed 入口可见性', () {
    test('enabled 未开 + 合法 URI → 隐藏（默认关红线）', () {
      final config = const GenericSsoConfig(
        enabled: false,
        startUri: 'https://sso.corp.example.com/start',
      );
      expect(config.entryEnabled, isFalse);
    });

    test('enabled 开 + startUri 缺省 → 隐藏', () {
      expect(const GenericSsoConfig(enabled: true).entryEnabled, isFalse);
    });

    test('http（非 https）→ 隐藏', () {
      expect(
        const GenericSsoConfig(
          enabled: true,
          startUri: 'http://sso.corp.example.com/start',
        ).entryEnabled,
        isFalse,
      );
    });

    test('带 userinfo → 隐藏', () {
      expect(
        const GenericSsoConfig(
          enabled: true,
          startUri: 'https://user:pass@sso.corp.example.com/start',
        ).entryEnabled,
        isFalse,
      );
    });

    test('带 fragment → 隐藏', () {
      expect(
        const GenericSsoConfig(
          enabled: true,
          startUri: 'https://sso.corp.example.com/start#frag',
        ).entryEnabled,
        isFalse,
      );
    });

    test('超长（>2048）→ 隐藏', () {
      expect(
        GenericSsoConfig(
          enabled: true,
          startUri: 'https://sso.corp.example.com/start?${'a' * 2049}',
        ).entryEnabled,
        isFalse,
      );
    });

    test('isValidStartUri 合法形态基线', () {
      expect(
        GenericSsoConfig.isValidStartUri('https://sso.corp.example.com/start'),
        isTrue,
      );
      expect(GenericSsoConfig.isValidStartUri(''), isFalse);
      expect(GenericSsoConfig.isValidStartUri('not a uri \\#'), isFalse);
    });
  });

  group('resolve — 编译期默认值与缓存', () {
    test('测试环境（无 dart-define 注入）→ flag 默认关、入口隐藏', () {
      final config = resolveGenericSsoConfig();
      expect(config.enabled, isFalse);
      expect(config.entryEnabled, isFalse);
    });

    test('结果缓存（同一实例）且 reset 后重建', () {
      final first = resolveGenericSsoConfig();
      expect(identical(first, resolveGenericSsoConfig()), isTrue);
      resetGenericSsoConfigForTest();
      expect(identical(first, resolveGenericSsoConfig()), isFalse);
    });
  });
}
