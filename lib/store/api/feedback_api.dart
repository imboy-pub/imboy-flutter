import 'package:dio/dio.dart';
import 'package:imboy/component/http/channel_id_response_decoder.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';

class FeedbackApi extends HttpClient {
  Future<Map<String, dynamic>?> page({int page = 1, int size = 10}) async {
    IMBoyHttpResponse resp = await get(
      API.feedbackPage,
      queryParameters: {'page': page, 'size': size},
      // 反馈 ID 是 64 位 TSID，Web 端须在 JSON 解析前保真为字符串。
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.feedbackPage,
        ),
      ),
    );
    // 链路：feedback_page(_error)
    resp.throwIfFailed();

    return resp.payload is Map<String, dynamic>
        ? resp.payload as Map<String, dynamic>
        : null;
  }

  /// 添加用户反馈
  Future<bool> add(Map<String, dynamic> data) async {
    data['sys_version'] = getSystemVersion();
    IMBoyHttpResponse resp = await post(API.feedbackAdd, data: data);
    return resp.ok ? true : false;
  }

  /// 移除用户反馈
  Future<bool> remove({required String feedbackId}) async {
    IMBoyHttpResponse resp = await post(
      API.feedbackRemove,
      // Web 端大整数按字符串上送，避免 JS number 舍入成错误 ID。
      data: {"feedback_id": decimalIdForWire(feedbackId)},
    );
    return resp.ok ? true : false;
  }

  /// 修改用户反馈
  Future<bool> change(Map<String, dynamic> data) async {
    IMBoyHttpResponse resp = await post(API.feedbackChange, data: data);
    return resp.ok ? true : false;
  }

  Future<Map<String, dynamic>?> pageReply(
    String feedbackId, {
    int page = 1,
    int size = 10,
  }) async {
    IMBoyHttpResponse resp = await get(
      API.feedbackPageReply,
      // feedbackId 已是十进制字符串，作为查询参数原样上送不失真。
      queryParameters: {'feedback_id': feedbackId, 'page': page, 'size': size},
      options: Options(
        responseDecoder: channelIdResponseDecoder(
          ChannelResponseShape.feedbackReply,
        ),
      ),
    );
    // 链路：feedback_detail_page(_error)
    resp.throwIfFailed();

    return resp.payload is Map<String, dynamic>
        ? resp.payload as Map<String, dynamic>
        : null;
  }
}
