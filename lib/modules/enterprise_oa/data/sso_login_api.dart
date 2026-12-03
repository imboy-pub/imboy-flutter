import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_config.dart';

/// BE10-B 公开交换端点客户端（PREP-12 `be10-sso-contract-draft.md` §C.2）。
///
/// `POST /api/v1/sso/login/exchange`，请求体恰三字段：
/// `ticket`（43 字符 opaque 单次票据）+ `code_verifier`（43..128）+ `did`
/// （设备指纹，会话签发 `token_ds:issue_device_session` 的 did 绑定）。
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
      '/api/v1/sso/login/exchange',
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
