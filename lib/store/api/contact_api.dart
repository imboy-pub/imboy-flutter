import 'package:dio/dio.dart';
import 'package:imboy/component/http/http_request_policy.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';

import 'package:imboy/config/const.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';

import 'package:imboy/store/model/contact_model.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';

class ContactApi extends HttpClient {
  Future<List<dynamic>> listFriend({void Function()? requireCurrent}) async {
    IMBoyHttpResponse resp = await get(
      API.friendList,
      options: Options(
        extra: {httpRequestGuard: ?requireCurrent},
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.contact),
      ),
    );
    // Keep transport failures distinct from an empty list.
    resp.throwIfFailed();
    requireCurrent?.call();
    final payload = resp.payload;
    final friendRaw = (payload is Map) ? payload['friend'] : null;
    if (friendRaw is! List) {
      return [];
    }
    return friendRaw;
  }

  /// 同步非好友联系人信息
  Future<ContactModel?> syncByUid(String uid) async {
    IMBoyHttpResponse resp = await get(
      API.userShow,
      options: Options(
        responseDecoder: channelIdResponseDecoder(ChannelResponseShape.contact),
      ),
      queryParameters: {"id": uid},
    );
    ContactModel? ct;
    if (resp.ok && resp.payload.isNotEmpty == true) {
      try {
        final payload = IMBoyHttpResponse.payloadAsMap(resp.payload);
        await (ContactRepo()).save(payload);
        ct = ContactModel.fromMap(payload);
      } on Exception {
        // Contact enrichment is optional; callers can keep their existing card.
      }
    }
    return ct;
  }

  /// 删除联系人
  Future<bool> changeRemark(String uid, String remark) async {
    IMBoyHttpResponse resp = await post(
      API.friendChangeRemark,
      data: {'uid': uid, 'remark': remark},
    );
    return resp.ok;
  }

  /// 删除联系人
  Future<bool> deleteContact(String uid) async {
    IMBoyHttpResponse resp = await post(API.deleteFriend, data: {'uid': uid});
    return resp.ok;
  }
}
