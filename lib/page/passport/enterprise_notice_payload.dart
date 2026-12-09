import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/store/repository/user_repo_local.dart';

List<Map<String, dynamic>> _pending = const [];

/// SEC-10b：登录成功后统一捕获 `enterprise_notices` 并持久化登录态。
Future<void> loginAfterWithNotices(String account, dynamic rawPayload) async {
  final payload = IMBoyHttpResponse.payloadAsMap(rawPayload);
  final raw = payload['enterprise_notices'];
  final notices = <Map<String, dynamic>>[];
  if (raw is List) {
    for (final item in raw) {
      if (item is Map) {
        notices.add(Map<String, dynamic>.from(item));
      }
    }
  }
  _pending = notices;
  await UserRepoLocal.to.loginAfter(account, payload);
}

/// 取出并清空本次登录的通知；未登录时返回空列表。
List<Map<String, dynamic>> takeEnterpriseNotices() {
  final notices = _pending;
  _pending = const [];
  return notices;
}
