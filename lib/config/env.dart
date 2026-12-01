import 'package:flutter/foundation.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/storage_secure.dart';

import 'package:imboy/config/init.dart';

import 'const.dart';
import 'env_factory_native.dart'
    if (dart.library.js_interop) 'env_factory_web.dart'
    as env_factory;
import 'env_field.dart';

/// 环境映射配置
/// 可用环境: pro, dev, local, local_home, local_office
final Map<String, Env> envMap = env_factory.createEnvMap();

abstract interface class Env implements EnvField {
  factory Env() => _to;

  // ┌─────────────────────────────────────────────────────────────┐
  // │ 🤖 AI 测试框架配置                                           │
  // └─────────────────────────────────────────────────────────────┘

  /// OpenAI API 密钥
  @override
  abstract final String openaiApiKey;

  /// Anthropic API 密钥
  @override
  abstract final String anthropicApiKey;

  /// AI 测试是否启用
  @override
  abstract final bool aiTestEnabled;

  // ┌─────────────────────────────────────────────────────────────┐
  // │ 原有字段                                                    │
  // └─────────────────────────────────────────────────────────────┘

  /// 动态获取当前环境配置（每次访问时重新计算）
  /// 确保当 currentEnv 改变时，Env() 会返回正确的配置
  static Env get _to {
    final env = envMap[currentEnv];
    if (env != null) {
      return env;
    }
    return env_factory.fallbackEnv();
  }

  /// 获取签名密钥
  /// 始终返回 solidifiedKey，与服务端保持一致
  /// 注意：不使用 buildSignature，因为 Android 的签名会随构建变化
  static Future<String> signKey() async {
    if (kIsWeb) {
      throw StateError('Web Human requests do not use a signing key.');
    }
    // 始终使用配置的 solidifiedKey，与服务端保持一致
    return _to.solidifiedKey;
  }

  /// 规范化 WebSocket URL
  /// - 剥掉路径尾部斜杠，后端 Cowboy 路由默认严格匹配 `/ws`，
  ///   若客户端拼成 `/ws/` 会导致 500
  static String? _normalizeWsUrl(String? url) {
    if (url == null || url.isEmpty) return url;
    final uri = Uri.tryParse(url);
    if (uri == null) return url;
    final path = uri.path;
    if (path.length > 1 && path.endsWith('/')) {
      final trimmed = path.substring(0, path.length - 1);
      return uri.replace(path: trimmed).toString();
    }
    return url;
  }

  /// WebSocket URL - 优先从环境配置读取，如果没有则从本地存储读取
  /// Environment-specific WebSocket URL, falls back to cached value
  static String? get effectiveWsUrl {
    if (kIsWeb) {
      return AppInitializer.currentWebBootstrap?['ws_url'] as String?;
    }
    // 集成测试可显式注入地址，避免首次安装的真机依赖历史缓存。
    // 仅在调用方传入 WS_URL_OVERRIDE 时生效，不改变正常环境配置优先级。
    const override = String.fromEnvironment(
      'WS_URL_OVERRIDE',
      defaultValue: '',
    );
    if (override.isNotEmpty) {
      return _normalizeWsUrl(override);
    }

    // 优先使用环境配置中的 wsUrl
    final envWsUrl = _to.wsUrl;
    if (envWsUrl != null && envWsUrl.isNotEmpty) {
      return _normalizeWsUrl(envWsUrl);
    }

    // 当 wsUrl 为空时的处理逻辑
    final cachedWsUrl = StorageService.to.getString(Keys.wsUrl);

    // 使用服务端下发的 ws_url（由 initConfig 写入缓存）。
    // initConfig 在每次启动时从生产服务器重新获取并覆盖，不存在"误用开发 URL"的风险。
    if (cachedWsUrl.isNotEmpty) {
      if (kDebugMode) {
        debugPrint('ℹ️ [Env] 使用缓存的 WebSocket URL (env=$currentEnv)');
      }
    }
    return _normalizeWsUrl(cachedWsUrl);
  }

  static String? _apiPublicKeyOverride;
  static String? get apiPublicKey => kIsWeb
      ? (AppInitializer.currentWebBootstrap?['login_rsa_pub_key'] as String?)
      : _apiPublicKeyOverride ?? StorageService.to.getString(Keys.apiPublicKey);

  @visibleForTesting
  static set apiPublicKey(String? value) => _apiPublicKeyOverride = value;

  static String? _uploadUrlOverride;
  static String get uploadUrl =>
      _uploadUrlOverride ?? StorageService.to.getString(Keys.uploadUrl);

  @visibleForTesting
  static set uploadUrl(String? value) => _uploadUrlOverride = value;

  static String? _uploadSceneOverride;
  static String? get uploadScene =>
      _uploadSceneOverride ?? StorageService.to.getString(Keys.uploadScene);

  @visibleForTesting
  static set uploadScene(String? value) => _uploadSceneOverride = value;

  /// 公开资源直读基址默认值（Garage 公开读桶 / CDN，见 resource-access-control.md §9）。
  ///
  /// `s3.imboy.pub` 仅为官方推荐的**示例**域名兜底，并非强制域名：
  /// init payload（`/api/v1/init` 下发的 `public_base_url`）优先于本值；
  /// 产品部署应配置自有域名（后端侧对应 `IMBOY_GARAGE_PUBLIC_BASE_URL`）。
  static const String _publicBaseUrlDefault = 'https://s3.imboy.pub';

  /// 公开资源（scope=public，如头像/表情）直读基址。
  ///
  /// 优先用服务端 `/api/v1/init` 下发值（initConfig 写入 StorageService），未下发时
  /// 回退到内置默认，确保首次启动（init 完成前）头像即可渲染。末尾不带斜杠，
  /// 供 `AssetsService.publicUrl` 直拼 object_key（零 DB 查询、不签名、可 CDN）。
  static String get publicBaseUrl {
    if (kIsWeb) {
      return AppInitializer.currentWebBootstrap?['public_base_url']
              as String? ??
          '';
    }
    final String cached = StorageService.to.getString(Keys.publicBaseUrl);
    final String base = cached.isNotEmpty ? cached : _publicBaseUrlDefault;
    return base.endsWith('/') ? base.substring(0, base.length - 1) : base;
  }

  // H8: uploadKey stored in secure storage only; never in plaintext SharedPreferences.
  // Use getUploadKey() to load from secure storage and update in-memory cache.
  // Use uploadKeySync for synchronous access after initialization.
  static String? _uploadKeyCache;
  static String? get uploadKeySync => _uploadKeyCache;

  /// For testing only — sets the in-memory cache directly without secure storage.
  @visibleForTesting
  static set uploadKey(String? value) => _uploadKeyCache = value;

  static Future<String?> getUploadKey() async {
    final key = await StorageSecureService.to.read(key: Keys.uploadKey);
    _uploadKeyCache = key;
    return key;
  }
}
