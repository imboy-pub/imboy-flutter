import 'package:imboy/component/helper/datetime.dart';
import 'package:jose/jose.dart';

bool tokenExpired(String? token) {
  final deadline = tokenRefreshDeadline(token);
  return deadline == null || DateTimeHelper.second() >= deadline;
}

/// Only schedules a normal refresh. The server authenticates every handshake.
int? tokenRefreshDeadline(String? token) {
  if (token == null || token.isEmpty) return null;
  try {
    final exp = _parseExp(JsonWebToken.unverified(token).claims['exp']);
    return exp == null || exp <= 0 ? null : exp - 3;
  } catch (_) {
    return null;
  }
}

// 支持多种exp类型处理
int? _parseExp(dynamic value) {
  try {
    if (value == null) return null;
    if (value is int) return value;
    if (value is double) return value.toInt();
    return int.parse(value.toString());
  } catch (_) {
    return null;
  }
}
