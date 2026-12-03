import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_transformer.dart';
import 'package:imboy/component/http/http_request_policy.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/store/api/group_api.dart';

const _group = '9007199254740995';
const _user = '9007199254740993';

void main() {
  test(
    'checks exact group and user IDs from the release Web JSON wire',
    () async {
      final api = _PermissionApi('''
      {"id":$_group,"send_permission":{"send_allowed":true,"gid":$_group,"self_uid":$_user}}
    ''');
      expect(
        await api.canSendRecoveredAttachment(
          gid: _group,
          uid: _user,
          requireCurrent: () {},
        ),
        isTrue,
      );
    },
  );

  test('rejects denied, missing, stale, wrong-owner and malformed permissions', () async {
    for (final wire in [
      '{"id":$_group}',
      '{"id":$_group,"send_permission":{"send_allowed":false,"gid":$_group,"self_uid":$_user}}',
      '{"id":$_group,"send_permission":{"send_allowed":true,"gid":$_group,"self_uid":9007199254740992}}',
      '{"id":$_group,"send_permission":{"send_allowed":true,"gid":9007199254740996,"self_uid":$_user}}',
      '{"id":9007199254740996,"send_permission":{"send_allowed":true,"gid":$_group,"self_uid":$_user}}',
      '{"id":$_group,"send_permission":{"send_allowed":"true","gid":$_group,"self_uid":$_user}}',
    ]) {
      final api = _PermissionApi(wire);
      expect(
        await api.canSendRecoveredAttachment(
          gid: _group,
          uid: _user,
          requireCurrent: () {},
        ),
        isFalse,
      );
    }
  });

  test('late permission response is discarded when the owning route changes', () async {
    var current = true;
    final api = _PermissionApi(
      '{"id":$_group,"send_permission":{"send_allowed":true,"gid":$_group,"self_uid":$_user}}',
      beforeResponse: () => current = false,
    );
    await expectLater(
      api.canSendRecoveredAttachment(
        gid: _group,
        uid: _user,
        requireCurrent: () {
          if (!current) throw StateError('changed route');
        },
      ),
      throwsStateError,
    );
  });
}

class _PermissionApi extends GroupApi {
  _PermissionApi(this.payload, {this.beforeResponse});

  final String payload;
  final void Function()? beforeResponse;

  @override
  Future<IMBoyHttpResponse> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    HttpTransformer? httpTransformer,
  }) async {
    expect(uri, API.groupDetail);
    expect(queryParameters, {'gid': _group, 'include_send_permission': '1'});
    expect(options!.extra![httpNoAutoRetry], isTrue);
    (options.extra![httpRequestGuard] as void Function())();
    final body = ResponseBody.fromString(
      '{"payload":$payload}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
    final wire = await options.responseDecoder!(
      utf8.encode('{"payload":$payload}'),
      RequestOptions(responseType: ResponseType.json),
      body,
    );
    beforeResponse?.call();
    return IMBoyHttpResponse.success((jsonDecode(wire!) as Map)['payload']);
  }
}
