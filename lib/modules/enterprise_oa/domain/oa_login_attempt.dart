import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// The verifier stays on this device; external callbacks supply only ticket/state.
class OaLoginAttempt {
  OaLoginAttempt({
    required this.state,
    required this.verifier,
    required this.intent,
    required this.createdAt,
    this.backend = "",
    this.deviceId = "",
    this.applicationKey = "",
    this.pendingToken,
    this.expiresAt,
  });
  final String backend;
  final String deviceId;
  final String applicationKey;
  final String state;
  final String verifier;
  final String intent;
  final DateTime createdAt;
  String? pendingToken;
  DateTime? expiresAt;
  factory OaLoginAttempt.create(
    String intent, {
    String backend = "",
    String deviceId = "",
    String applicationKey = "",
  }) {
    if (!['login', 'link'].contains(intent)) throw ArgumentError('intent');
    final random = Random.secure();
    String nonce() =>
        base64UrlEncode(List.generate(32, (_) => random.nextInt(256)))
            .replaceAll('=', '');
    return OaLoginAttempt(
      backend: backend,
      deviceId: deviceId,
      applicationKey: applicationKey,
      state: nonce(),
      verifier: nonce(),
      intent: intent,
      createdAt: DateTime.now(),
    );
  }
  void requireContext(String currentBackend, String currentDevice) {
    if (backend.isEmpty ||
        deviceId.isEmpty ||
        backend != currentBackend ||
        deviceId != currentDevice) {
      throw const FormatException('OA context changed');
    }
  }

  String get challenge =>
      base64UrlEncode(sha256.convert(ascii.encode(verifier)).bytes)
          .replaceAll('=', '');
  bool validAt(DateTime now) =>
      !now.isBefore(createdAt) &&
      (expiresAt == null || now.isBefore(expiresAt!)) &&
      now.difference(createdAt) < const Duration(minutes: 10);

  /// 回跳校验（FL01 冻结合同 + ADR-000-17 Web 分支扩展）。
  ///
  /// 既有七项 fail-closed 不变式逐字保留：
  /// ①attempt 10 分钟有效窗（[validAt]）；②路径恒 `/oa/login`；③禁 fragment；
  /// ④scheme 白名单；⑤host/origin 白名单；⑥state 单值精确匹配；
  /// ⑦ticket 单值 43 字符 base64url 且无 `code_verifier`。
  ///
  /// [webOrigin] 仅 Web 平台传入（当前 `Uri.base`）；为 null（原生平台）时
  /// 校验表达式与 FL01 版本字节一致：仅接受 `imboy://imboy.pub/oa/login`。
  /// Web 分支为**增量扩展**：在既有 imboy 形态之外，新增接受「scheme+host+port
  /// 与当前 Web origin 完全相等」的 http(s) 回跳（生产部署 Web origin 为
  /// https ⇒ 实际接受 `https://<web-origin>/oa/login`；QA 同源代理场景为
  /// http 同源）。跨源/伪造/重放/过期回调一律拒绝，语义仍 fail-closed。
  String callbackTicket(Uri uri, DateTime now, {Uri? webOrigin}) {
    final query = uri.queryParametersAll;
    final ticket = query['ticket'];
    final sameOrigin = _matchesWebOrigin(uri, webOrigin);
    if (!validAt(now) ||
        uri.path != '/oa/login' ||
        uri.hasFragment ||
        (uri.hasScheme && uri.scheme != 'imboy' && !sameOrigin) ||
        (uri.hasAuthority && uri.host != 'imboy.pub' && !sameOrigin) ||
        query['state']?.length != 1 ||
        query['state']!.single != state ||
        ticket?.length != 1 ||
        !RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(ticket!.single) ||
        query.containsKey('code_verifier')) {
      throw const FormatException('Invalid OA callback');
    }
    return ticket.single;
  }

  /// exact-origin 判定（ADR-000-17 Web 分支）：scheme+host+port 与当前
  /// Web origin 完全相等（host 经 [Uri] 规范化后精确比较，无子域/后缀宽松；
  /// [Uri.port] 对已知 scheme 归一化默认端口——显式 `:443` 与缺省等价）。
  /// origin 本身必须为合法 web origin（http/https + 非空 host），
  /// 否则一律 false（fail-closed）。
  static bool _matchesWebOrigin(Uri uri, Uri? webOrigin) {
    if (webOrigin == null) return false;
    final scheme = webOrigin.scheme;
    if (scheme != 'https' && scheme != 'http') return false;
    if (webOrigin.host.isEmpty) return false;
    return uri.scheme == scheme &&
        uri.host == webOrigin.host &&
        uri.port == webOrigin.port;
  }

  /// ADR-000-17：Web 平台回跳目标派生（与部署 Web shell 精确同源）。
  ///
  /// [webBase] 为 Web 运行时基址（生产代码传 [Uri.base]，由运行时 origin
  /// 派生、零新增 dart-define）；取 scheme/host/port 三元组，路径恒
  /// `/oa/login`，无 query/fragment。基址非合法 web origin 时抛错
  /// （fail-closed——Web 派生失败宁可不发跳转，不回退 imboy:// 形态）。
  static Uri webRedirectUri(Uri webBase) {
    final scheme = webBase.scheme;
    if ((scheme != 'https' && scheme != 'http') || webBase.host.isEmpty) {
      throw ArgumentError.value(webBase, 'webBase', 'not a web origin');
    }
    return Uri(
      scheme: scheme,
      host: webBase.host,
      port: webBase.hasPort ? webBase.port : null,
      path: '/oa/login',
    );
  }

  /// PKCE 跳转构造。[redirectUri] 缺省（原生平台）= FL01 冻结值
  /// `imboy://imboy.pub/oa/login`，字节不动；Web 平台由调用方传入
  /// [webRedirectUri] 派生值（ADR-000-17）。
  Uri launchUri(Uri start, {Uri? redirectUri}) => start.replace(
    queryParameters: {
      ...start.queryParameters,
      'state': state,
      'code_challenge': challenge,
      'code_challenge_method': 'S256',
      'intent': intent,
      'redirect_uri': redirectUri?.toString() ?? 'imboy://imboy.pub/oa/login',
    },
  );
  Map<String, dynamic> toJson() => {
    'backend': backend,
    'did': deviceId,
    'application_key': applicationKey,
    'state': state,
    'verifier': verifier,
    'intent': intent,
    'created_at': createdAt.toUtc().toIso8601String(),
    'pending_token': pendingToken,
    'expires_at': expiresAt?.toUtc().toIso8601String(),
  };
  factory OaLoginAttempt.fromJson(Map<String, dynamic> json) => OaLoginAttempt(
    backend: json['backend'] as String,
    deviceId: json['did'] as String,
    applicationKey: json['application_key'] as String,
    state: json['state'] as String,
    verifier: json['verifier'] as String,
    intent: json['intent'] as String,
    createdAt: DateTime.parse(json['created_at'] as String),
    pendingToken: json['pending_token'] as String?,
    expiresAt: json['expires_at'] == null
        ? null
        : DateTime.parse(json['expires_at'] as String),
  );
}
