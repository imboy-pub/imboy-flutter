import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_request_policy.dart';

const _url =
    'https://userinfo_secret:password_secret@synthetic.invalid/resource'
    '?token=query_secret#fragment_secret';
const _authSecret = 'authorization_secret';
const _sourceSecret = 'source_secret';
const _messageSecret = 'message_secret';
const _stackSecret = 'stack_secret';
const _secrets = [
  'userinfo_secret',
  'password_secret',
  'query_secret',
  'fragment_secret',
  _authSecret,
  _sourceSecret,
  _messageSecret,
  _stackSecret,
];

class _MemoryAdapter implements HttpClientAdapter {
  _MemoryAdapter({this.body = '{}', this.errorType});

  final String body;
  final DioExceptionType? errorType;
  DioException? emittedError;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (errorType != null) {
      final error = DioException(
        requestOptions: options,
        type: errorType!,
        error: const FormatException('synthetic', _sourceSecret),
        message: _messageSecret,
        stackTrace: StackTrace.fromString(_stackSecret),
      );
      emittedError = error;
      throw error;
    }
    return ResponseBody.fromString(
      body,
      200,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void _expectNoSecrets(List<String> logs) {
  for (final secret in _secrets) {
    expect(logs.join('\n'), isNot(contains(secret)));
  }
}

void main() {
  final root = Uri.parse('https://synthetic.invalid:8443');
  Uri map(String method, String value) =>
      webHumanRequestUri(method, Uri.parse(value), root);

  test('enterprise notice routes preserve private method-specific aliases', () {
    const list = '/api/v1/user/enterprise_notices';
    const confirm = '$list/confirm';
    for (final (method, path, wrongMethod) in [
      ('GET', list, 'POST'),
      ('POST', confirm, 'GET'),
    ]) {
      final alias = path.replaceFirst('/api/v1/', '/api/v1/web/');
      expect(map(method, path).path, alias);
      expect(webHumanPublicPaths, isNot(contains(alias)));
      expect(() => map(wrongMethod, path), throwsFormatException);
    }
  });

  test(
    'Web current-device revocation is a private POST-only control alias',
    () {
      expect(
        map('POST', '/api/v1/user_device/delete').path,
        '/api/v1/web/user_device/delete',
      );
      expect(
        webHumanPublicPaths,
        isNot(contains('/api/v1/web/user_device/delete')),
      );
      expect(
        () => map('GET', '/api/v1/user_device/delete'),
        throwsFormatException,
      );
      expect(
        () => map('DELETE', '/api/v1/user_device/delete'),
        throwsFormatException,
      );
    },
  );

  test('Web device management list/rename/kick use private method aliases', () {
    for (final (method, path, wrongMethod) in [
      ('GET', '/api/v1/user_device/page', 'POST'),
      ('POST', '/api/v1/user_device/change_name', 'GET'),
      ('POST', '/api/v1/user_device/kick', 'GET'),
    ]) {
      final alias = path.replaceFirst('/api/v1/', '/api/v1/web/');
      expect(map(method, path).path, alias);
      expect(webHumanPublicPaths, isNot(contains(alias)));
      expect(() => map(wrongMethod, path), throwsFormatException);
    }
  });

  test(
    'Web feedback and appeal routes use private method-specific aliases',
    () {
      for (final (method, path, wrongMethod) in [
        ('GET', '/api/v1/feedback/page', 'POST'),
        ('POST', '/api/v1/feedback/add', 'GET'),
        ('POST', '/api/v1/feedback/remove', 'GET'),
        ('GET', '/api/v1/feedback/page_reply', 'POST'),
        ('GET', '/api/v1/appeal/actions', 'POST'),
        ('GET', '/api/v1/appeal/my', 'POST'),
        ('POST', '/api/v1/appeal/create', 'GET'),
      ]) {
        final alias = path.replaceFirst('/api/v1/', '/api/v1/web/');
        expect(map(method, path).path, alias);
        expect(webHumanPublicPaths, isNot(contains(alias)));
        expect(() => map(wrongMethod, path), throwsFormatException);
      }
    },
  );

  test('Web moment family uses private method-specific aliases', () {
    for (final (method, path) in [
      ('GET', '/api/v1/moments/feed?limit=20'),
      ('POST', '/api/v1/moment/create'),
      ('GET', '/api/v1/moments/user/9007199254740993?limit=20'),
      ('GET', '/api/v1/moment/9007199254740993'),
      ('POST', '/api/v1/moment/9007199254740993/delete'),
      ('POST', '/api/v1/moment/9007199254740993/like'),
      ('POST', '/api/v1/moment/9007199254740993/unlike'),
      ('POST', '/api/v1/moment/9007199254740993/comment'),
      ('GET', '/api/v1/moment/9007199254740993/comments?limit=20'),
      ('POST', '/api/v1/moment/9007199254740993/comment/2/delete'),
      ('POST', '/api/v1/moment/9007199254740993/report'),
    ]) {
      final alias = Uri.parse(path).path
          .replaceFirst('/api/v1/', '/api/v1/web/');
      for (final value in [path, '/api/v1/web${path.substring(7)}']) {
        final mapped = map(method, value);
        expect(mapped.path, alias, reason: value);
        expect(mapped.origin, root.origin);
        expect(webHumanPublicPaths, isNot(contains(alias)), reason: alias);
      }
      final wrong = method == 'GET' ? 'POST' : 'GET';
      expect(
        () => map(wrong, path),
        throwsFormatException,
        reason: '$wrong $path',
      );
    }
    for (final path in [
      '/api/v1/moment/0',
      '/api/v1/moment/abc',
      '/api/v1/moment/1/unknown',
      '/api/v1/moment/1/comment/2',
      '/api/v1/moment/1/comment/0/delete',
      '/api/v1/moment/create/extra',
      '/api/v1/moments/feed/1',
      '/api/v1/moments/user/0',
      '/api/v1/moment/1/report/extra',
      '/api/v1/moment',
    ]) {
      expect(
        () => map(
          path.contains('create') || path.contains('delete') ? 'POST' : 'GET',
          path,
        ),
        throwsFormatException,
        reason: path,
      );
    }
  });

  test('self region selection is a private loopback-only exact Web POST', () {
    final local = Uri.parse('http://127.0.0.1:9814');
    final route = Uri.parse(webSelfRegionSelectionPath);
    expect(webHumanRequestUri('POST', route, local), local.resolveUri(route));
    expect(webHumanPublicPaths, isNot(contains(webSelfRegionSelectionPath)));
    expect(
      () => webHumanRequestUri('POST', route, root),
      throwsFormatException,
    );
    for (final path in [
      '/api/v1/user/region-selection',
      '/api/v1/user/update',
      '/api/v1/web/user/update',
      '$webSelfRegionSelectionPath?uid=2',
    ]) {
      expect(
        () => webHumanRequestUri('POST', Uri.parse(path), local),
        throwsFormatException,
      );
    }
    for (final path in ['/api/v1/user/update', '/api/v1/web/user/update']) {
      expect(
        () => webHumanRequestUri('PUT', Uri.parse(path), local),
        throwsFormatException,
      );
    }
    for (final verb in ['GET', 'PUT', 'PATCH', 'DELETE']) {
      expect(
        () => webHumanRequestUri(verb, route, local),
        throwsFormatException,
      );
    }
  });

  test('FL08 OA login consume triple forwards verbatim as anonymous POST', () {
    for (final path in const [
      '/api/v1/oa/login/exchange',
      '/api/v1/oa/login/link',
      '/api/v1/oa/login/register',
    ]) {
      // 原样直发：无 /api/v1/web/* 别名重写（backend 无该别名面；
      // FIND-FL08-2 复现路径转绿锚）。鉴权由后端门逐路径裁：
      // exchange/register=open() 匿名，link=902+JWT 门
      // （Q1 DISCREPANCY-D；客户端白名单≠后端旁路）。
      final direct = map('POST', path);
      expect(direct.path, path);
      expect(direct.origin, root.origin);
      final absolute = map('POST', '${root.origin}$path');
      expect(absolute, direct);
      expect(webHumanPublicPaths, isNot(contains(path)));
      // web 别名命名空间无此面：前缀变体必须仍被拒
      expect(
        () => map('POST', path.replaceFirst('/api/v1/', '/api/v1/web/')),
        throwsFormatException,
      );
      // 动词逐路径钉死 POST
      for (final verb in ['GET', 'PUT', 'PATCH', 'DELETE', 'HEAD']) {
        expect(() => map(verb, path), throwsFormatException);
      }
      // 消费负载只走请求体：query 一律拒绝（含 token 形态）
      expect(() => map('POST', '$path?ticket=x'), throwsFormatException);
      expect(
        () => map('POST', '$path?token=synthetic-secret'),
        throwsFormatException,
      );
      // 跨源直发仍被拒
      expect(
        () => map('POST', 'https://other.invalid$path'),
        throwsFormatException,
      );
      // 消费面之外的 OA 路径不入直发表
      expect(() => map('GET', '/api/v1/oa/sso/code'), throwsFormatException);
      expect(
        () => map('POST', '/api/v1/oa/workbench/entries'),
        throwsFormatException,
      );
    }
  });

  test('organizations mine is one private exact GET-only Web Human alias', () {
    for (final value in [
      '/api/v1/organizations/mine?page=1&size=10',
      '${root.origin}/api/v1/organizations/mine?page=1&size=10',
      '/api/v1/web/organizations/mine?page=1&size=10',
    ]) {
      final result = map('GET', value);
      expect(result.path, '/api/v1/web/organizations/mine');
      expect(result.queryParameters, {'page': '1', 'size': '10'});
      expect(result.origin, root.origin);
      expect(webHumanRequestUri('GET', result, root), result);
    }
    expect(
      webHumanPublicPaths,
      isNot(contains('/api/v1/web/organizations/mine')),
    );
    for (final method in [
      'POST',
      'PUT',
      'PATCH',
      'DELETE',
      'HEAD',
      'OPTIONS',
    ]) {
      expect(
        () => map(method, '/api/v1/organizations/mine'),
        throwsFormatException,
      );
      expect(
        () => map(method, '/api/v1/web/organizations/mine'),
        throwsFormatException,
      );
    }
    for (final path in [
      '/api/v1/organizations',
      '/api/v1/organizations/mine/',
      '/api/v1/organizations/1',
      '/api/v1/organizations/mine/members',
      '/api/v1/organizations/invitations/mine',
      '/api/v1/web/organizations',
      '/api/v1/web/organizations/mine/',
      '/api/v1/web/organizations/1',
      '/api/v1/organizations/mine?token=synthetic-secret',
      'https://other.invalid/api/v1/organizations/mine',
    ]) {
      expect(() => map('GET', path), throwsFormatException);
    }
  });

  test('personal history uses only private Web Human alias methods', () {
    const aliases = {
      'status': {'GET'},
      'opt-in': {'POST'},
      'upload': {'POST'},
      'changes': {'GET'},
      'ack-cursor': {'POST'},
      'page': {'GET'},
      'key-package': {'GET', 'POST'},
      'disable': {'POST'},
      'delete-status': {'GET'},
    };
    for (final entry in aliases.entries) {
      final suffix = 'personal-history/${entry.key}';
      final webPath = '/api/v1/web/$suffix';
      expect(webHumanPublicPaths, isNot(contains(webPath)));
      for (final path in ['/api/v1/$suffix', webPath]) {
        for (final method in ['GET', 'POST', 'PUT', 'DELETE']) {
          if (entry.value.contains(method)) {
            expect(map(method, path).path, webPath);
          } else {
            expect(() => map(method, path), throwsFormatException);
          }
        }
      }
    }
    expect(
      () => map('GET', '/api/v1/web/personal-history/changes/'),
      throwsFormatException,
    );
  });

  test('Web Human relative, absolute and alias preserve query exactly', () {
    for (final value in [
      '/api/v1/passport/qr_login/status?session_token=synthetic%2Bcap&x=1&x=2',
      '${root.origin}/api/v1/passport/qr_login/status?session_token=synthetic%2Bcap&x=1&x=2',
      '/api/v1/web/passport/qr_login/status?session_token=synthetic%2Bcap&x=1&x=2',
    ]) {
      final mapped = map('GET', value);
      expect(mapped.origin, root.origin);
      expect(mapped.path, '/api/v1/web/passport/qr_login/status');
      expect(mapped.queryParametersAll, {
        'session_token': ['synthetic+cap'],
        'x': ['1', '2'],
      });
      expect(webHumanRequestUri('GET', mapped, root), mapped);
    }
    expect(map('GET', '/api/v1/init').path, '/api/v1/web/bootstrap');
    expect(map('GET', '/api/v1/app/manifest').path, '/api/v1/app/manifest');
    expect(
      map('POST', '/api/v1/refreshtoken').path,
      '/api/v1/web/refreshtoken',
    );
    expect(map('GET', '/api/v1/msg?action=history_backfill').queryParameters, {
      'action': 'history_backfill',
    });
  });

  test('Web policy allows only exact same-origin GET', () {
    for (final value in [
      '/api/v1/app/policy',
      '${root.origin}/api/v1/app/policy?revision=1',
    ]) {
      final uri = Uri.parse(value);
      expect(map('GET', value), root.resolveUri(uri));
    }
    expect(webHumanPublicPaths, contains('/api/v1/app/policy'));
    for (final method in [
      'POST',
      'PUT',
      'PATCH',
      'DELETE',
      'HEAD',
      'OPTIONS',
    ]) {
      expect(() => map(method, '/api/v1/app/policy'), throwsFormatException);
    }
    for (final value in [
      'https://other.invalid/api/v1/app/policy',
      'http://synthetic.invalid:8443/api/v1/app/policy',
      'https://synthetic.invalid/api/v1/app/policy',
      '/api/v1/app/policy/',
      '/api/v1/app/policy/extra',
      '/api/v1/web/app/policy',
      '/api/v1/app/policy?token=synthetic-secret',
      '/api/v1/app/policy#fragment',
    ]) {
      expect(() => map('GET', value), throwsFormatException, reason: value);
    }
  });

  test(
    'Web Human finite aliases enforce methods and dynamic read-only paths',
    () {
      const paths = {
        'GET': [
          'msg/offline',
          'msg/history',
          'msg',
          'msg/result',
          'conversation/mine',
          'conversation/pinned',
          'conversation/manual_pending/list',
          'friend/list',
          'user/show',
          'group/page',
          'group/detail',
          'group_member/page',
          'group_notice/page',
          'group/face2face',
          'attachment/direct/status',
          'attachment/view_url',
          'workspaces/mine',
          'workspaces/9007199254740993',
          'workspaces/1/branding',
          'workspaces/1/channels',
          'workspaces/1/groups',
          'channels/subscribed',
          'channels/unread/summary',
          'channel/1',
          'channel/9007199254740993/messages',
          'passport/qr_login/status',
          'passport/qr_login/subscribe',
        ],
        'POST': [
          'passport/login',
          'passport/qr_login/create',
          'passport/qr_login/cancel',
          'msg/offline_ack',
          'conversation/pin',
          'conversation/unpin',
          'conversation/delete',
          'conversation/restore',
          'conversation/manual_pending',
          'friend/add',
          'friend/confirm',
          'user/setting',
          'group/add',
          'group/face2face_save',
          'group_member/join',
          'attachment/direct/register',
          'attachment/direct/declare',
          'attachment/direct/grant',
          'attachment/direct/renew',
          'attachment/direct/finalize',
        ],
      };
      for (final entry in paths.entries) {
        for (final suffix in entry.value) {
          expect(map(entry.key, '/api/v1/$suffix').path, '/api/v1/web/$suffix');
          expect(
            () => map(entry.key == 'GET' ? 'POST' : 'GET', '/api/v1/$suffix'),
            throwsFormatException,
          );
        }
      }
    },
  );

  test(
    'group creation/join family maps to private Web Human aliases (JNY-06)',
    () {
      // UI 建群/受理合同建群与面对面建群的四条写读路径必须出网到 web 别名。
      final aliases = <String, String>{
        'group/add': 'POST',
        'group/face2face': 'GET',
        'group/face2face_save': 'POST',
        'group_member/join': 'POST',
      };
      aliases.forEach((suffix, verb) {
        for (final value in [
          '/api/v1/$suffix',
          '${root.origin}/api/v1/$suffix',
          '/api/v1/web/$suffix',
        ]) {
          final result = map(verb, value);
          expect(result.path, '/api/v1/web/$suffix', reason: value);
          expect(result.origin, root.origin);
          expect(webHumanRequestUri(verb, result, root), result);
        }
        // 逐方法门：错误方法本地即拒（与 backend jwt_methods 一致）
        final wrong = verb == 'POST' ? 'GET' : 'POST';
        expect(
          () => map(wrong, '/api/v1/$suffix'),
          throwsFormatException,
          reason: '$wrong /api/v1/$suffix',
        );
        expect(webHumanPublicPaths, isNot(contains('/api/v1/web/$suffix')));
      });
      // 建群族之外的 group 面（QR/编辑/解散/成员管理写操作）保持拒绝
      for (final value in [
        '/api/v1/group/qrcode',
        '/api/v1/group/edit',
        '/api/v1/group/dissolve',
        '/api/v1/group/set_e2ee_mode',
        '/api/v1/group/add/members',
        '/api/v1/group/add/',
        '/api/v1/group_member/leave',
        '/api/v1/group_member/mute',
        '/api/v1/web/group/qrcode',
      ]) {
        expect(() => map('POST', value), throwsFormatException, reason: value);
        expect(() => map('GET', value), throwsFormatException, reason: value);
      }
    },
  );

  test(
    'Web Human rejects unknown, resource, credential and noncanonical requests',
    () {
      for (final value in [
        'https://other.invalid/api/v1/friend/list',
        'http://synthetic.invalid:8443/api/v1/friend/list',
        'https://user:secret@synthetic.invalid:8443/api/v1/friend/list',
        '//synthetic.invalid:8443/api/v1/friend/list',
        '/api/v1/friend/list#secret',
        '/api/v1/friend/list?tk=secret',
        '/api/v1/friend/list?TOKEN=secret',
        '/api/v1/friend/list?rtk=secret',
        '/api/v1/friend/list?imboy-refreshtoken=secret',
        '/api/v1/friend/list?authorization=secret',
        '/api/v1/msg?action=delete',
        '/api/v1/msg?action=history_backfill&action=delete',
        '/api/v1/friend/delete',
        '/api/v1/attachment/content?token=secret',
        '/resource/file',
        '/api/v1/attachment/presign',
        '/api/v1/web/ws',
        '/api/v1/workspaces/1/members',
        '/api/v1/workspaces/0',
        '/api/v1/channel/1/publish',
        '/api/v1/channel/1/messages/extra',
        '/api/v1/bootstrap',
        '/api/v1/web/init',
        '/api/v1/web/web/friend/list',
        '/api/v1//friend/list',
      ]) {
        expect(() => map('GET', value), throwsFormatException, reason: value);
      }
      expect(() => map('HEAD', '/api/v1/app/manifest'), throwsFormatException);
      expect(
        () => webHumanRequestUri(
          'GET',
          Uri.parse('/api/v1/init'),
          Uri.parse('${root.origin}/prefix'),
        ),
        throwsFormatException,
      );
      try {
        map('GET', '/api/v1/friend/list?token=synthetic-secret');
        fail('Expected rejection');
      } on FormatException catch (error) {
        expect(error.source, isNull);
        expect(error.toString(), isNot(contains('synthetic-secret')));
      }
    },
  );

  test('safeHttpUri strips user info, query values and fragment', () {
    final safe = Uri.parse(safeHttpUri(_url));
    expect(safe.scheme, 'https');
    expect(safe.host, 'synthetic.invalid');
    expect(safe.path, '/resource');
    expect(safe.userInfo, isEmpty);
    expect(safe.queryParameters, {'token': '[REDACTED]'});
    expect(safe.fragment, isEmpty);
    _expectNoSecrets([safe.toString()]);
  });

  test(
    'request and response retain safe logging and normal response',
    () async {
      final logs = <String>[];
      final dio = Dio()
        ..httpClientAdapter = _MemoryAdapter(body: '{"ok":true}')
        ..interceptors.add(SafeHttpLogInterceptor(log: logs.add));
      addTearDown(() => dio.close(force: true));

      final response = await dio.get<dynamic>(
        _url,
        options: Options(headers: {'Authorization': 'Bearer $_authSecret'}),
      );
      final safeUri = safeHttpUri(response.requestOptions.uri);
      expect(response.data, {'ok': true});
      expect(logs, ['HTTP GET $safeUri', 'HTTP 200 $safeUri']);
      _expectNoSecrets(logs);
    },
  );

  test(
    'malformed JSON stays unknown and passes through without source logging',
    () async {
      const body = '{"value":"$_sourceSecret","invalid":}';
      final logs = <String>[];
      DioException? beforeLogger;
      final dio = Dio()
        ..httpClientAdapter = _MemoryAdapter(body: body)
        ..interceptors.add(
          InterceptorsWrapper(
            onError: (error, handler) {
              beforeLogger = error;
              handler.next(error);
            },
          ),
        )
        ..interceptors.add(SafeHttpLogInterceptor(log: logs.add));
      addTearDown(() => dio.close(force: true));

      DioException? caught;
      try {
        await dio.get<dynamic>(
          _url,
          options: Options(
            headers: {'Authorization': 'Bearer $_authSecret'},
            // Keep Dio's JSON parser but make its FormatException source a String.
            responseDecoder: (bytes, _, _) => utf8.decode(bytes),
          ),
        );
        fail('Expected malformed JSON to fail');
      } on DioException catch (error) {
        caught = error;
      }

      expect(caught, same(beforeLogger));
      expect(caught.type, DioExceptionType.unknown);
      expect(caught.error, isA<FormatException>());
      final formatError = caught.error! as FormatException;
      expect(formatError.source, body);
      expect(formatError.toString(), contains(_sourceSecret));
      final safeUri = safeHttpUri(caught.requestOptions.uri);
      expect(logs, ['HTTP GET $safeUri', 'HTTP unknown $safeUri']);
      _expectNoSecrets(logs);
    },
  );

  for (final type in [
    DioExceptionType.unknown,
    DioExceptionType.connectionError,
  ]) {
    test(
      '$type keeps the original exception without logging its details',
      () async {
        final logs = <String>[];
        final adapter = _MemoryAdapter(errorType: type);
        final dio = Dio()
          ..httpClientAdapter = adapter
          ..interceptors.add(SafeHttpLogInterceptor(log: logs.add));
        addTearDown(() => dio.close(force: true));

        DioException? caught;
        try {
          await dio.get<dynamic>(
            _url,
            options: Options(headers: {'Authorization': 'Bearer $_authSecret'}),
          );
          fail('Expected adapter error');
        } on DioException catch (error) {
          caught = error;
        }

        expect(caught, same(adapter.emittedError));
        expect(caught.type, type);
        expect(caught.message, _messageSecret);
        expect((caught.error! as FormatException).source, _sourceSecret);
        expect(caught.stackTrace.toString(), _stackSecret);
        final safeUri = safeHttpUri(caught.requestOptions.uri);
        expect(logs, ['HTTP GET $safeUri', 'HTTP ${type.name} $safeUri']);
        _expectNoSecrets(logs);
      },
    );
  }
}
