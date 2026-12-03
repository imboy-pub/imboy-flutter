import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// 通用 SSO（BE10 v0.9）入站登录 attempt：单次登录意图的 PKCE 事实。
///
/// verifier 只留本机（secure storage）；外部回调只携带 ticket/state。
/// 骨架复用 `OaLoginAttempt`（PREP-12 §E 复用映射表）：
/// - 会话代际守卫由页面层负责（oa_login_page 同款，本类不管会话）；
/// - v0.9 无 application_key 语义（G-5：ticket 行已绑定签发系统，客户端
///   可见面最小化）、无 pending_token/账号选择流（G-6 排除）、intent 恒
///   login（G-4：link/register 留 OA ⑤类）。
class SsoLoginAttempt {
  SsoLoginAttempt({
    required this.state,
    required this.verifier,
    required this.createdAt,
    this.backend = '',
    this.deviceId = '',
  });

  final String backend;
  final String deviceId;
  final String state;
  final String verifier;
  final DateTime createdAt;

  factory SsoLoginAttempt.create({String backend = '', String deviceId = ''}) {
    final random = Random.secure();
    String nonce() =>
        base64UrlEncode(List.generate(32, (_) => random.nextInt(256)))
            .replaceAll('=', '');
    return SsoLoginAttempt(
      backend: backend,
      deviceId: deviceId,
      state: nonce(),
      verifier: nonce(),
      createdAt: DateTime.now(),
    );
  }

  /// 恢复期 fail-closed 形态校验：上下文齐备 + nonce 形态合法。
  /// （OA 侧 restore 校验 application_key 合法性；通用 SSO 无 application
  /// 语义，以 nonce 形态与 backend 非空替代。）
  bool get isWellFormed =>
      backend.isNotEmpty && _isNonceShape(state) && _isNonceShape(verifier);

  /// 复活上下文绑定（backend/设备漂移即失效——proof 归属不可迁移）。
  void requireContext(String currentBackend, String currentDevice) {
    if (backend.isEmpty ||
        deviceId.isEmpty ||
        backend != currentBackend ||
        deviceId != currentDevice) {
      throw const FormatException('SSO context changed');
    }
  }

  /// S256 code_challenge（base64url 无 padding；RFC 7636 §4.2）。
  String get challenge =>
      base64UrlEncode(sha256.convert(ascii.encode(verifier)).bytes)
          .replaceAll('=', '');

  /// 单次 attempt 生命周期：10 分钟窗（对齐 OA 骨架；无 pending 流，
  /// 故无 OA 侧 pendingToken/expiresAt 字段——v0.9 排除账号选择，G-6）。
  bool validAt(DateTime now) =>
      !now.isBefore(createdAt) &&
      now.difference(createdAt) < const Duration(minutes: 10);

  /// 回调校验（unsolicited/伪造/重放面拒绝，OA `callbackTicket` 同强度）：
  /// - 路径必须 `/sso/login`；scheme（若带）必须 imboy；host（若带 authority）
  ///   必须 imboy.pub；不得带 fragment；
  /// - state 必须单值且逐字等于本 attempt 的 state（跨 attempt 混淆拒绝）；
  /// - ticket 必须单值 43 字符 `[A-Za-z0-9_-]`（BE10-B §C.2 合同形态）；
  /// - 拒绝携带 `code_verifier`（verifier 永不出本机）。
  String callbackTicket(Uri uri, DateTime now) {
    final query = uri.queryParametersAll;
    final ticket = query['ticket'];
    if (!validAt(now) ||
        uri.path != '/sso/login' ||
        uri.hasFragment ||
        (uri.hasScheme && uri.scheme != 'imboy') ||
        (uri.hasAuthority && uri.host != 'imboy.pub') ||
        query['state']?.length != 1 ||
        query['state']!.single != state ||
        ticket?.length != 1 ||
        !RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(ticket!.single) ||
        query.containsKey('code_verifier')) {
      throw const FormatException('Invalid SSO callback');
    }
    return ticket.single;
  }

  /// 第三方 start 流程跳转：只追加 state + challenge（verifier 不出本机）。
  Uri launchUri(Uri start) => start.replace(
    queryParameters: {
      ...start.queryParameters,
      'state': state,
      'code_challenge': challenge,
      'code_challenge_method': 'S256',
      'redirect_uri': 'imboy://imboy.pub/sso/login',
    },
  );

  Map<String, dynamic> toJson() => {
    'backend': backend,
    'did': deviceId,
    'state': state,
    'verifier': verifier,
    'created_at': createdAt.toUtc().toIso8601String(),
  };

  factory SsoLoginAttempt.fromJson(Map<String, dynamic> json) =>
      SsoLoginAttempt(
        backend: json['backend'] as String,
        deviceId: json['did'] as String,
        state: json['state'] as String,
        verifier: json['verifier'] as String,
        createdAt: DateTime.parse(json['created_at'] as String),
      );

  static bool _isNonceShape(String value) =>
      RegExp(r'^[A-Za-z0-9_-]{43}$').hasMatch(value);
}
