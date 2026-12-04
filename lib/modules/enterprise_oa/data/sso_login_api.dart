import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_config.dart';

/// BE10-B 公开交换端点客户端（INT01 冻结合同 GI-32；草案 §C.2 路径已被
/// 冻结实现取代，Q1 审计 E10-1）。
///
/// `POST /sso/login/exchange`（**根命名空间**挂载——passport 家族同机制，
/// 公开匿名不经 auth JWT 门；后端真源 `imboy_router.erl:86`），请求体恰
/// 三字段：`ticket`（43 字符 opaque 单次票据）+ `code_verifier`（43..128）
/// + `did`（设备指纹，会话签发 `token_ds:issue_device_session` 的 did 绑定）。
/// 响应形状与现行 oa login exchange 逐字段一致（§C.2：uid/user_id/…/
/// token/refreshtoken），会话落地复用 [loginAfter] 链（页面层）。
///
/// 诚实失败：后端 BE10 未上线 → 网络层自然失败（404/连接错误经
/// `throwIfFailed` 抛出），无任何本地伪造成功路径。
class SsoLoginApi extends HttpClient {
  SsoLoginApi({String? backend})
    : super(conf: HttpConfig(baseUrl: backend), retryEnabled: false);

  Future<Map<String, dynamic>> exchange({
    required String ticket,
    required String codeVerifier,
    required String did,
  }) async {
    final response = await post(
      '/sso/login/exchange',
      data: <String, dynamic>{
        'ticket': ticket,
        'code_verifier': codeVerifier,
        'did': did,
      },
    );
    response.throwIfFailed();
    final payload = IMBoyHttpResponse.payloadAsMap(response.payload);
    if (payload.isEmpty) throw const FormatException('Invalid SSO response');
    return payload;
  }
}
