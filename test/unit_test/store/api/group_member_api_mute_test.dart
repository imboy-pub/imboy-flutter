/// 钉住 `GroupMemberApi.mute` 的前端入参契约。
///
/// 背景：后端 `group_member_handler.erl` 在 `Duration =< 0` 时直接返回
/// `"禁言时长必须大于0"` 错误 —— 因此「duration=0 表示取消禁言」的旧注释是错的。
/// 取消禁言需要单独的后端 action（待后续切片），本切片只做前端防呆。
///
/// 契约：
///   1. duration <= 0 → 抛 `ArgumentError`，不发任何网络请求
///   2. duration > 0 → POST `API.groupMemberMute`，body 为 {gid, user_id, duration}
///   3. 服务端返回 ok=true → 方法返回 true
///   4. 服务端返回 ok=false → 方法返回 false
library;

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_transformer.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:imboy/store/api/group_member_api.dart';

class _FakeGroupMemberApi extends GroupMemberApi {
  String? lastMethod;
  String? lastUri;
  dynamic lastData;
  int requestCount = 0;
  IMBoyHttpResponse nextResponse = IMBoyHttpResponse.success(
    <String, dynamic>{},
  );

  @override
  Future<IMBoyHttpResponse> post(
    String uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    HttpTransformer? httpTransformer,
  }) async {
    requestCount++;
    lastMethod = 'POST';
    lastUri = uri;
    lastData = data;
    return nextResponse;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, '1001');
  });

  group('GroupMemberApi.mute 入参校验', () {
    test('duration = 0 → 抛 ArgumentError，不发请求', () async {
      final api = _FakeGroupMemberApi();

      expect(
        () => api.mute(gid: 'g1', userId: 'u1', duration: 0),
        throwsA(isA<ArgumentError>()),
      );

      expect(api.requestCount, 0);
    });

    test('duration < 0 → 抛 ArgumentError，不发请求', () async {
      final api = _FakeGroupMemberApi();

      expect(
        () => api.mute(gid: 'g1', userId: 'u1', duration: -60),
        throwsA(isA<ArgumentError>()),
      );

      expect(api.requestCount, 0);
    });

    test('duration > 0 → POST 到 API.groupMemberMute 且 body 正确', () async {
      final api = _FakeGroupMemberApi();
      api.nextResponse = IMBoyHttpResponse.success(<String, dynamic>{});

      final ok = await api.mute(gid: 'g-42', userId: 'u-7', duration: 600);

      expect(ok, isTrue);
      expect(api.lastMethod, 'POST');
      expect(api.lastUri, API.groupMemberMute);
      expect(api.lastData, containsPair('gid', 'g-42'));
      expect(api.lastData, containsPair('user_id', 'u-7'));
      expect(api.lastData, containsPair('duration', 600));
      expect(api.lastData['request_id'], matches(r'^[0-9a-f]{32}$'));
      expect(api.lastData['issued_at_ms'], isA<int>());
    });

    test('后端返回失败 → 方法返回 false（不抛异常）', () async {
      final api = _FakeGroupMemberApi();
      api.nextResponse = IMBoyHttpResponse.failure(
        errCode: 500,
        errMsg: 'server error',
      );

      final ok = await api.mute(gid: 'g1', userId: 'u1', duration: 60);

      expect(ok, isFalse);
      expect(api.requestCount, 1);
    });
  });

  group('GroupMemberApi.join stable invitation identity', () {
    test(
      'uncertain retry reuses ID; confirmed new invitation gets new ID',
      () async {
        final api = _FakeGroupMemberApi()
          ..nextResponse = IMBoyHttpResponse.failure(errCode: 503);
        await expectLater(
          api.join(gid: '7', memberUserIds: ['9', '8']),
          throwsA(isA<GroupMemberApiException>()),
        );
        final first = api.lastData['request_id'];
        expect(first, isA<String>());
        expect((first as String).length, inInclusiveRange(16, 128));
        expect(api.lastData['member_uids'], ['8', '9']);
        api.nextResponse = IMBoyHttpResponse.success(<String, dynamic>{});
        await api.join(gid: '7', memberUserIds: ['8', '9']);
        expect(api.lastData['request_id'], first);
        await api.join(gid: '7', memberUserIds: ['9', '8']);
        expect(api.lastData['request_id'], isNot(first));
      },
    );
    test(
      'definitive rejection retires request ID; different set is independent',
      () async {
        final api = _FakeGroupMemberApi()
          ..nextResponse = IMBoyHttpResponse.failure(errCode: 409);
        await expectLater(
          api.join(gid: '7', memberUserIds: ['8']),
          throwsA(isA<GroupMemberApiException>()),
        );
        final rejected = api.lastData['request_id'];
        api.nextResponse = IMBoyHttpResponse.failure(errCode: 503);
        await expectLater(
          api.join(gid: '7', memberUserIds: ['8']),
          throwsA(isA<GroupMemberApiException>()),
        );
        final pending = api.lastData['request_id'];
        expect(pending, isNot(rejected));
        api.nextResponse = IMBoyHttpResponse.success(<String, dynamic>{});
        await api.join(gid: '7', memberUserIds: ['9']);
        expect(api.lastData['request_id'], isNot(pending));
        await api.join(gid: '7', memberUserIds: ['8']);
        expect(api.lastData['request_id'], pending);
      },
    );
  });

  group('GroupMemberApi.join 整批拒绝', () {
    test('保留请求内的精确 UID 和原因', () async {
      final api = _FakeGroupMemberApi()
        ..nextResponse = IMBoyHttpResponse.failure(
          errCode: 409,
          errMsg: 'batch_member_rejected',
          payload: {
            'rejected': [
              {'user_id': 9007199254740993, 'reason': 'member_guest_denied'},
            ],
          },
        );
      await expectLater(
        api.join(gid: '7', memberUserIds: ['9007199254740993', '9']),
        throwsA(
          isA<GroupMemberApiException>().having(
            (error) => error.rejectedMembers,
            'rejected members',
            {'9007199254740993': 'member_guest_denied'},
          ),
        ),
      );
      expect(api.requestCount, 1);
    });

    test('出现未知 UID 时不使用失败名单', () async {
      final api = _FakeGroupMemberApi()
        ..nextResponse = IMBoyHttpResponse.failure(
          errCode: 409,
          payload: {
            'rejected': [
              {'user_id': '9', 'reason': 'member_guest_denied'},
              {'user_id': '10', 'reason': 'member_removed_not_revivable'},
            ],
          },
        );
      await expectLater(
        api.join(gid: '7', memberUserIds: ['9']),
        throwsA(
          isA<GroupMemberApiException>().having(
            (error) => error.rejectedMembers,
            'rejected members',
            isEmpty,
          ),
        ),
      );
    });
  });
}
