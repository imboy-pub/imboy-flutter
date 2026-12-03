/// FL02 — 通用 SSO 入站登录 attempt（PKCE 纯函数）测试。
///
/// 覆盖：S256 challenge（RFC 7636 附录 B 向量）、CSPRNG nonce 形态与
/// isWellFormed fail-closed、回调校验矩阵（unsolicited/伪造 state/短
/// ticket/verifier 泄漏/fragment/scheme/host 逐例拒绝）、launchUri 只出
/// challenge 不出 verifier、上下文绑定 requireContext、secure 序列化往返。
library;

import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/modules/enterprise_oa/domain/sso_login_attempt.dart';

SsoLoginAttempt freshAttempt() => SsoLoginAttempt.create(
  backend: 'https://api.example.com',
  deviceId: 'device',
);

void main() {
  group('PKCE challenge（S256）', () {
    test('RFC 7636 附录 B 向量', () {
      final attempt = SsoLoginAttempt(
        state: 'local-state',
        verifier: 'dBjftJeZ4CVP-mB92K27uhbUJU1p1r_wW1gFWFOEjXk',
        createdAt: DateTime.now(),
      );
      expect(attempt.challenge, 'E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM');
    });

    test('CSPRNG：state/verifier 43 字符形态且互不相同、跨 attempt 不重复', () {
      final a = freshAttempt();
      final b = freshAttempt();
      final shape = RegExp(r'^[A-Za-z0-9_-]{43}$');
      expect(a.state, matches(shape));
      expect(a.verifier, matches(shape));
      expect(a.state, isNot(a.verifier));
      expect(a.state, isNot(b.state));
      expect(a.verifier, isNot(b.verifier));
    });
  });

  group('isWellFormed — 恢复期 fail-closed', () {
    test('上下文齐备 + 形态合法 → true', () {
      expect(freshAttempt().isWellFormed, isTrue);
    });

    test('backend 缺失 → false', () {
      final attempt = SsoLoginAttempt.create();
      expect(attempt.isWellFormed, isFalse);
    });

    test('nonce 形态残缺（短 state / 非法字符 verifier）→ false', () {
      final shortState = SsoLoginAttempt(
        backend: 'https://api.example.com',
        state: 'short',
        verifier: 'v' * 43,
        createdAt: DateTime.now(),
      );
      final badVerifier = SsoLoginAttempt(
        backend: 'https://api.example.com',
        state: 's' * 43,
        verifier: 'bad verifier with spaces and = padding==',
        createdAt: DateTime.now(),
      );
      expect(shortState.isWellFormed, isFalse);
      expect(badVerifier.isWellFormed, isFalse);
    });
  });

  group('validAt — 单次生命周期', () {
    test('新鲜 attempt 有效', () {
      expect(freshAttempt().validAt(DateTime.now()), isTrue);
    });

    test('超过 10 分钟窗失效', () {
      final attempt = SsoLoginAttempt(
        backend: 'b',
        state: 's' * 43,
        verifier: 'v' * 43,
        createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
      );
      expect(
        attempt.validAt(DateTime.now().add(const Duration(milliseconds: 500))),
        isFalse,
      );
    });

    test('createdAt 在未来（时钟回拨）无效', () {
      final attempt = SsoLoginAttempt(
        backend: 'b',
        state: 's' * 43,
        verifier: 'v' * 43,
        createdAt: DateTime.now().add(const Duration(minutes: 1)),
      );
      expect(attempt.validAt(DateTime.now()), isFalse);
    });
  });

  group('callbackTicket — 回调校验矩阵', () {
    test('合法回调（imboy scheme + imboy.pub host + state + 43 字符 ticket）', () {
      final attempt = freshAttempt();
      final ticket = 't' * 43;
      final uri = Uri.parse(
        'imboy://imboy.pub/sso/login?state=${attempt.state}&ticket=$ticket',
      );
      expect(attempt.callbackTicket(uri, DateTime.now()), ticket);
    });

    test('unsolicited（state 不匹配）拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'imboy://imboy.pub/sso/login?state=${'x' * 43}&ticket=${'t' * 43}',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('ticket 短于 43 字符拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'imboy://imboy.pub/sso/login?state=${attempt.state}&ticket=${'t' * 42}',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('ticket 非法字符（含 padding）拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'imboy://imboy.pub/sso/login?state=${attempt.state}&ticket=${'t' * 41}==',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('携带 code_verifier（verifier 出本机企图）拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'imboy://imboy.pub/sso/login?state=${attempt.state}'
        '&ticket=${'t' * 43}&code_verifier=${'v' * 43}',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('fragment 拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'imboy://imboy.pub/sso/login?state=${attempt.state}&ticket=${'t' * 43}'
        '#frag',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('路径不是 /sso/login 拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'imboy://imboy.pub/oa/login?state=${attempt.state}&ticket=${'t' * 43}',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('非 imboy scheme 拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'https://imboy.pub/sso/login?state=${attempt.state}&ticket=${'t' * 43}',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('host 不是 imboy.pub 拒绝', () {
      final attempt = freshAttempt();
      final uri = Uri.parse(
        'imboy://evil.example/sso/login?state=${attempt.state}'
        '&ticket=${'t' * 43}',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });

    test('过期 attempt 的合法回调拒绝', () {
      final attempt = SsoLoginAttempt(
        backend: 'https://api.example.com',
        state: 's' * 43,
        verifier: 'v' * 43,
        createdAt: DateTime.now().subtract(const Duration(minutes: 11)),
      );
      final uri = Uri.parse(
        'imboy://imboy.pub/sso/login?state=${attempt.state}&ticket=${'t' * 43}',
      );
      expect(
        () => attempt.callbackTicket(uri, DateTime.now()),
        throwsFormatException,
      );
    });
  });

  group('launchUri / requireContext / 序列化', () {
    test('launchUri 追加 state/challenge/method/redirect_uri，verifier 不出本机', () {
      final attempt = freshAttempt();
      final launch = attempt.launchUri(
        Uri.parse('https://sso.corp.example.com/start?source=im'),
      );
      expect(launch.queryParameters['code_verifier'], isNull);
      expect(launch.queryParameters['state'], attempt.state);
      expect(launch.queryParameters['code_challenge'], attempt.challenge);
      expect(launch.queryParameters['code_challenge_method'], 'S256');
      expect(
        launch.queryParameters['redirect_uri'],
        'imboy://imboy.pub/sso/login',
      );
      expect(launch.queryParameters['source'], 'im');
    });

    test('requireContext：backend/设备漂移拒绝，逐字匹配通过', () {
      final attempt = freshAttempt();
      expect(
        () => attempt.requireContext('https://other.example.com', 'device'),
        throwsFormatException,
      );
      expect(
        () => attempt.requireContext('https://api.example.com', 'other-device'),
        throwsFormatException,
      );
      attempt.requireContext('https://api.example.com', 'device');
    });

    test('toJson/fromJson 往返保 challenge 与 wellFormed', () {
      final attempt = freshAttempt();
      final restored = SsoLoginAttempt.fromJson(
        jsonDecode(jsonEncode(attempt.toJson())) as Map<String, dynamic>,
      );
      expect(restored.challenge, attempt.challenge);
      expect(restored.state, attempt.state);
      expect(restored.isWellFormed, isTrue);
    });
  });
}
