/// 通用 SSO（BE10 合同 v0.9）客户端运行时配置（dart-define 汇聚，默认关）。
///
/// PREP-12 `be10-sso-contract-draft.md` §E 客户端合同面：Flutter 仅
/// （i）生成 PKCE verifier+challenge 并把 challenge 交给第三方 start 流程，
/// （ii）接收 ticket 回调，（iii）调 BE10-B `POST /sso/login/exchange`
/// 换短期会话（INT01 冻结 GI-32：根命名空间，passport 家族公开匿名挂载）。
/// Secret / 断言签名 / ticket 签发全部留在第三方系统后端
/// （PRD §6.1 红线：不进客户端包体，ACC-8.6.3 静态扫描）。
///
/// **G-4 范围一致性（INT01 冻结）**：v0.9 仅 login——两键只门控入站
/// 登录交换面；link/register（OA ⑤类）与账号选择流（G-6）均不在本
/// flag 语义内，后续扩面须另立卡走冻结合同变更。
///
/// **诚实失败**：BE10-B 端点后端未上线期间，开启 flag 的构建在交换时
/// 自然收到网络/404 失败（页面如实报错）；flag 默认关 → 入口不渲染，
/// 标准构建零暴露。
///
/// dart-define 键（对齐 `IMBOY_WL_*` 白标惯例，与
/// `enterprise_oa_runtime_config.dart` 同构汇聚）：
///
/// ```text
/// IMBOY_WL_SSO_ENABLED    "true"/"false"（默认 false）
/// IMBOY_WL_SSO_START_URI  第三方登录起始页（https；客户端追加
///                         state/code_challenge/code_challenge_method/
///                         redirect_uri query）
/// ```
///
/// `String.fromEnvironment` 是编译期常量：环境源只读一次并缓存
/// （[resolveGenericSsoConfig]，[resetGenericSsoConfigForTest] 供测试复位）。
library;

/// 通用 SSO 运行时配置（部署标识；非 secret）。
class GenericSsoConfig {
  const GenericSsoConfig({this.enabled = false, this.startUri = ''});

  /// 显式开启开关（dart-define `IMBOY_WL_SSO_ENABLED == 'true'`）。
  final bool enabled;

  /// 第三方登录起始页（空 = 未配置）。
  final String startUri;

  /// 未配置形态（标准构建默认值：入口恒隐藏）。
  static const GenericSsoConfig fallback = GenericSsoConfig();

  /// fail-closed 入口可见性：显式开启 **且** start URI 为合法 https 形态。
  /// 配置残缺的部署静默隐藏入口，而不是放出一个必然失败的登录入口
  /// （对齐 `EnterpriseOaRuntimeConfig.inboundLoginEnabled` 同款规则）。
  bool get entryEnabled => enabled && isValidStartUri(startUri);

  /// start URI 合法形态：https、无 userinfo、无 fragment、≤2048 字节
  /// （镜像 `inboundLoginEnabled` 的 URI 硬校验集）。
  static bool isValidStartUri(String value) {
    if (value.isEmpty || value.length > 2048) return false;
    final uri = Uri.tryParse(value);
    return uri != null &&
        uri.scheme == 'https' &&
        uri.userInfo.isEmpty &&
        !uri.hasFragment;
  }

  factory GenericSsoConfig.fromMap(Map<String, dynamic> map) =>
      GenericSsoConfig(
        enabled: map['IMBOY_WL_SSO_ENABLED'] == 'true',
        startUri: (map['IMBOY_WL_SSO_START_URI'] ?? '') as String,
      );
}

/// 构建环境（dart-define）原始值（编译期常量；空字符串 = 未注入）。
const Map<String, String> _buildDefines = <String, String>{
  'IMBOY_WL_SSO_ENABLED': String.fromEnvironment('IMBOY_WL_SSO_ENABLED'),
  'IMBOY_WL_SSO_START_URI': String.fromEnvironment('IMBOY_WL_SSO_START_URI'),
};

GenericSsoConfig? _cachedBuild;

/// 解析当前构建的通用 SSO 运行时配置（dart-define 源；结果缓存）。
GenericSsoConfig resolveGenericSsoConfig() =>
    _cachedBuild ??= GenericSsoConfig.fromMap(_buildDefines);

/// 测试复位缓存（生产代码不得调用）。
void resetGenericSsoConfigForTest() {
  _cachedBuild = null;
}
