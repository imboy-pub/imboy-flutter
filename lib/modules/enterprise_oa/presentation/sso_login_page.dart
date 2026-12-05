import 'dart:convert';

import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:imboy/component/extension/device_ext.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/theme/default/app_spacing.dart';

import '../data/sso_login_api.dart';
import '../domain/generic_sso_config.dart';
import '../domain/sso_login_attempt.dart';

/// 通用 SSO 入站登录页（BE10 合同 v0.9，FL02 骨架；feature flag 默认关）。
///
/// 骨架复用 `oa_login_page`（PREP-12 §E 复用映射表）：
/// - 会话代际守卫 `_requireSession`：全程断言 generation/uid 未变、无进行中
///   认证迁移（oa_login_page.dart:70-79 同款语义）；
/// - attempt 持久化：secure storage `sso_inbound_login_attempt` 键
///   （`UserRepoLocal.writeSsoLoginAttemptForSession` 会话门序列化写）；
/// - ticket 回调校验：unsolicited/伪造/重放面拒绝（[SsoLoginAttempt.callbackTicket]）；
/// - PKCE proof：verifier S256 + did 设备指纹（BE10-B 请求体恰
///   ticket+code_verifier+did 三字段，§C.2）；
/// - 落地 `loginAfter` + 清 attempt + 跳工作台（oa_login_page.dart:222-232 同款）。
///
/// v0.9 差异（逐条对齐 BE10 开放问题裁定建议）：
/// - 无 application_key 语义（G-5：客户端可见面最小化）；
/// - 无 pending_token/账号选择流（G-6 排除：唯一映射 fail-closed；若响应
///   意外携带 pending_token 一律诚实失败，不猜测）；
/// - 入口门控维持 Android-only + flag fail-closed（G-8 维持现状）；
/// - 后端 BE10 未上线 → 交换自然网络失败（诚实失败，无本地伪造路径）。
class SsoLoginPage extends StatefulWidget {
  const SsoLoginPage({
    super.key,
    required this.callback,
    this.config,
    this.deviceInfo,
    this.launch,
  });
  final Uri callback;

  /// 测试/调用方注入；缺省 [resolveGenericSsoConfig]（dart-define 源）。
  final GenericSsoConfig? config;
  final Future<Map<String, dynamic>?> Function()? deviceInfo;
  final Future<bool> Function(Uri)? launch;
  @override
  State<SsoLoginPage> createState() => _SsoLoginPageState();
}

class _SsoLoginPageState extends State<SsoLoginPage> {
  SsoLoginAttempt? _attempt;
  bool _busy = true;
  bool _failed = false;
  bool _restoring = false;
  SsoLoginApi get _api => SsoLoginApi(backend: _attempt!.backend);
  Future<Map<String, dynamic>?> _deviceInfo() =>
      widget.deviceInfo?.call() ?? DeviceExt.to.detail;
  @override
  void initState() {
    super.initState();
    _restore();
  }

  @override
  void didUpdateWidget(SsoLoginPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.callback != oldWidget.callback) _restore();
  }

  Future<void> _persist(int generation, String expectedUid) async {
    _requireSession(generation, expectedUid);
    await UserRepoLocal.to.writeSsoLoginAttemptForSession(
      generation,
      expectedUid,
      jsonEncode({'backend': _attempt!.backend, 'attempt': _attempt!.toJson()}),
    );
    _requireSession(generation, expectedUid);
  }

  /// 会话代际守卫（oa_login_page `_requireSession` 同款）：generation/uid
  /// 漂移或存在进行中认证迁移 → 抛错中止，attempt 状态不可跨会话迁移。
  void _requireSession(int generation, String expectedUid) {
    final repo = UserRepoLocal.to;
    if (!mounted ||
        !repo.isCurrentSession(generation) ||
        repo.isAuthTransitioning ||
        repo.currentUid != expectedUid) {
      throw const FormatException('session changed');
    }
  }

  Future<void> _restore() async {
    if (_restoring) return;
    _restoring = true;
    _busy = true;
    final repo = UserRepoLocal.to;
    final generation = repo.sessionGeneration;
    final expectedUid = repo.currentUid;
    try {
      _requireSession(generation, expectedUid);
      final raw = await repo.readSsoLoginAttempt();
      _requireSession(generation, expectedUid);
      _attempt = null;
      if (raw != null) {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        if (data['backend'] != Env().apiBaseUrl) {
          throw const FormatException('backend changed');
        }
        final attempt = SsoLoginAttempt.fromJson(
          data['attempt'] as Map<String, dynamic>,
        );
        if (!attempt.validAt(DateTime.now())) {
          await _clearAttempt();
          return;
        }
        if (!attempt.isWellFormed) {
          throw const FormatException('invalid attempt');
        }
        _attempt = attempt;
      }
      if (widget.callback.queryParameters.containsKey('ticket')) {
        if (_attempt == null) {
          throw const FormatException('unsolicited callback');
        }
        final ticket = _attempt!.callbackTicket(
          widget.callback,
          DateTime.now(),
        );
        _requireSession(generation, expectedUid);
        final proof = await _proof(generation, expectedUid);
        _requireSession(generation, expectedUid);
        final payload = await _api.exchange(
          ticket: ticket,
          codeVerifier: proof['code_verifier'] as String,
          did: proof['did'] as String,
        );
        _requireSession(generation, expectedUid);
        await _apply(payload, generation, expectedUid);
      }
    } on Object {
      _failed = true;
    } finally {
      _restoring = false;
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<Map<String, dynamic>> _proof(
    int generation,
    String expectedUid,
  ) async {
    _requireSession(generation, expectedUid);
    final info = await _deviceInfo();
    _requireSession(generation, expectedUid);
    if (info == null || info['did'] is! String) {
      throw const FormatException('device unavailable');
    }
    _attempt!.requireContext(Env().apiBaseUrl, info['did'] as String);
    final raw = await UserRepoLocal.to.readSsoLoginAttempt();
    _requireSession(generation, expectedUid);
    if (raw == null ||
        (jsonDecode(raw) as Map<String, dynamic>)['attempt']['state'] !=
            _attempt!.state) {
      throw const FormatException('SSO proof revoked');
    }
    return <String, dynamic>{
      'code_verifier': _attempt!.verifier,
      'did': info['did'],
    };
  }

  Future<void> _start() => _run(() async {
    final config = widget.config ?? resolveGenericSsoConfig();
    if (kIsWeb ||
        defaultTargetPlatform != TargetPlatform.android ||
        !config.entryEnabled) {
      // flag 默认关 / 非 Android / 配置残缺：入口诚实失败，不放行。
      throw const FormatException('unconfigured');
    }
    final repo = UserRepoLocal.to;
    final generation = repo.sessionGeneration;
    final expectedUid = repo.currentUid;
    _requireSession(generation, expectedUid);
    final backend = Env().apiBaseUrl;
    final info = await _deviceInfo();
    _requireSession(generation, expectedUid);
    if (info == null || info['did'] is! String || backend != Env().apiBaseUrl) {
      throw const FormatException('device unavailable');
    }
    _attempt = SsoLoginAttempt.create(
      backend: backend,
      deviceId: info['did'] as String,
    );
    await _persist(generation, expectedUid);
    await _proof(generation, expectedUid);
    _requireSession(generation, expectedUid);
    final launchUri = _attempt!.launchUri(Uri.parse(config.startUri));
    final launched = widget.launch == null
        ? await launchUrl(launchUri, mode: LaunchMode.externalApplication)
        : await widget.launch!(launchUri);
    if (!launched) {
      throw const FormatException('launch failed');
    }
  });

  Future<void> _apply(
    Map<String, dynamic> payload,
    int generation,
    String expectedUid,
  ) async {
    await _proof(generation, expectedUid);
    _requireSession(generation, expectedUid);
    // v0.9 无账号选择流（G-6）：唯一映射 fail-closed，响应不应携带
    // pending_token；出现即合同漂移，诚实失败不猜测。
    if (payload['pending_token'] != null) {
      throw const FormatException('account choice unsupported');
    }
    final repo = UserRepoLocal.to;
    final uid = (payload['user_id'] ?? payload['uid']).toString();
    if (repo.isLoggedIn && repo.currentUid != uid) {
      throw const FormatException('account changed');
    }
    _requireSession(generation, expectedUid);
    await repo.loginAfter((payload['account'] ?? uid).toString(), payload);
    _requireSession(generation + 1, uid);
    await repo.writeSsoLoginAttemptForSession(generation + 1, uid, null);
    _attempt = null;
    if (mounted) context.go('/bottom_navigation');
  }

  Future<void> _clearAttempt() async {
    final repo = UserRepoLocal.to;
    await repo.writeSsoLoginAttemptForSession(
      repo.sessionGeneration,
      repo.currentUid,
      null,
    );
    _attempt = null;
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      await action();
    } on Object {
      _failed = true;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(t.enterpriseOa.ssoInboundTitle),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: AppSpacing.allRegular,
          child: Column(
            children: [
              if (_busy) const CupertinoActivityIndicator(),
              if (_failed) Text(t.enterpriseOa.statusErrorHint),
              if (!_busy && !_failed)
                CupertinoButton(
                  onPressed: _start,
                  child: Text(t.enterpriseOa.ssoStartInbound),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
