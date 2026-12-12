// 成功回调
import 'dart:io';

import 'http_request_policy.dart';

import 'package:dio/dio.dart';
import 'package:intl/intl.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/config/error_code.dart';

import 'http_exceptions.dart';
import 'http_response.dart';
import 'http_transformer.dart';

import 'package:imboy/i18n/strings.g.dart';

IMBoyHttpResponse handleResponse(
  Response<dynamic>? response, {
  required String uri,
  HttpTransformer? httpTransformer,
}) {
  httpTransformer ??= DefaultHttpTransformer.getInstance();

  // 返回值异常
  if (response == null) {
    return IMBoyHttpResponse.failureFromError();
  }

  // 接口调用成功
  if (_isRequestSuccess(response.statusCode)) {
    return _withResponseMetadata(
      response,
      httpTransformer.parse(response, uri),
    );
  } else {
    iPrint('HTTP failure ${response.statusCode} ${safeHttpUri(uri)}');
    if (response.toString() == '' || response.data == null) {
      // 当响应体为空时，使用状态码生成错误信息
      return _withResponseMetadata(
        response,
        IMBoyHttpResponse.failure(
          errMsg: _getErrorMessageForStatusCode(response.statusCode),
          errCode: response.statusCode,
          payload: null,
        ),
      );
    }
    // 安全访问响应数据
    final data = response.data;
    final status = response.statusCode;
    // Proxy failures and overload are authoritative even with a generic envelope.
    final retryableStatus =
        status == 429 || status == 502 || status == 503 || status == 504;
    final code = retryableStatus
        ? status
        : data is Map
        ? _normalizeErrorCode(data['code'], status)
        : (status ?? 1);
    final msg = retryableStatus
        ? _getErrorMessageForStatusCode(status)
        : data is Map
        ? '${data['msg'] ?? _getErrorMessageForStatusCode(status)}'
        : _getErrorMessageForStatusCode(status);
    final payload = data is Map ? data['payload'] : null;

    // 处理 429 Too Many Requests
    if (int.tryParse('$code') == ErrorCode.TOO_MANY_REQUESTS &&
        response.requestOptions.extra[httpSuppressErrorToast] != true) {
      // 检查 Retry-After header，显示倒计时提示
      final retryAfter = parseRetryAfterMs(
        response.headers.value('retry-after'),
      );
      final retrySeconds = retryAfter == null
          ? null
          : (retryAfter / 1000).ceil();
      if (retrySeconds != null && retrySeconds > 0) {
        AppLoading.showError(
          t.common.throttleRetryAfter(seconds: '$retrySeconds'),
          duration: Duration(seconds: retrySeconds.clamp(2, 10)),
        );
      } else {
        AppLoading.showError(t.common.throttleWarning);
      }
    }
    // 接口调用失败
    return _withResponseMetadata(
      response,
      IMBoyHttpResponse.failure(errMsg: msg, errCode: code, payload: payload),
    );
  }
}

IMBoyHttpResponse handleException(String uri, Exception exception) {
  var parseException = _parseException(exception);
  final result = IMBoyHttpResponse.failureFromError(error: parseException);
  if (exception is DioException && exception.response != null) {
    return _withResponseMetadata(exception.response!, result);
  }
  return result;
}

IMBoyHttpResponse _withResponseMetadata(
  Response<dynamic> response,
  IMBoyHttpResponse result,
) {
  result.httpStatus = response.statusCode;
  final data = response.data;
  if (data is Map) {
    if (data['code'] != null) {
      result.businessCode = _normalizeErrorCode(data['code'], null);
    }
    final meta = data['meta'];
    if (meta is Map) {
      result.metadata = Map<String, dynamic>.unmodifiable({
        for (final entry in meta.entries)
          if (entry.key is String) entry.key as String: entry.value,
      });
    }
  }
  final metadataRetry = result.metadata['retry_after_ms'];
  result.retryAfterMs =
      parseRetryAfterMs(response.headers.value('retry-after')) ??
      (metadataRetry is int && metadataRetry >= 0 ? metadataRetry : null);
  return result;
}

/// Retry-After supports delta seconds and the standard HTTP date form.
int? parseRetryAfterMs(String? value, {DateTime? now}) {
  if (value == null) return null;
  final trimmed = value.trim();
  if (RegExp(r'^\d+$').hasMatch(trimmed)) {
    final seconds = int.tryParse(trimmed);
    // Keep the resulting integer exact on both Dart VM and Web.
    if (seconds == null || seconds > 9007199254740) return null;
    return seconds * 1000;
  }
  try {
    final deadline = DateFormat(
      "EEE, dd MMM yyyy HH:mm:ss 'GMT'",
      'en_US',
    ).parseStrict(trimmed, true);
    final delay = deadline.difference(now ?? DateTime.now()).inMilliseconds;
    return delay < 0 ? 0 : delay;
  } on FormatException {
    return null;
  }
}

int _normalizeErrorCode(dynamic rawCode, int? fallbackStatus) {
  if (rawCode is int) return rawCode;
  if (rawCode is num) return rawCode.toInt();
  final parsed = int.tryParse('$rawCode');
  if (parsed != null) return parsed;
  return fallbackStatus ?? 1;
}

/// 请求成功
bool _isRequestSuccess(int? statusCode) {
  return (statusCode != null && statusCode >= 200 && statusCode < 300);
}

/// 根据状态码获取错误消息
String _getErrorMessageForStatusCode(int? statusCode) {
  switch (statusCode) {
    case ErrorCode.BAD_REQUEST:
      return t.common.errorRequestSyntax;
    case ErrorCode.UNAUTHORIZED:
      return t.common.noPermission;
    case ErrorCode.FORBIDDEN:
      return t.common.errorServerRefused;
    case ErrorCode.NOT_FOUND:
      return t.common.errorFailedConnectServer;
    case ErrorCode.METHOD_NOT_ALLOWED:
      return t.common.errorRequestForbidden;
    case ErrorCode.TOO_MANY_REQUESTS:
      return t.common.errorManyRequest;
    case ErrorCode.INTERNAL_SERVER_ERROR:
      return t.common.errorInternalServer;
    case ErrorCode.BAD_GATEWAY:
      return t.common.errorInvalidRequest;
    case 504:
    case ErrorCode.SERVICE_UNAVAILABLE:
      return t.common.errorServerDown;
    default:
      return 'HTTP $statusCode ${t.common.errorUnexpected}';
  }
}

HttpException _parseException(Exception error) {
  // 组件自身异常（NetworkException/BadRequestException 等，message 已是
  // 人话）直接透传。否则断网前置分支抛出的 NetworkException 会在下方
  // else 被 error.toString() 重包成 "Instance of 'NetworkException'"，
  // 经 IMBoyHttpResponse.msg → WorkspaceApiException 一路污染到 UI。
  if (error is HttpException) return error;
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return NetworkException(message: error.message);
      // 连接失败（拒绝/不可达，如 adb reverse 断开）：按无网络透出人话，
      // 而不是落入 default 的 UnknownException。
      case DioExceptionType.connectionError:
        return NetworkException(message: t.common.tipConnectDesc);
      case DioExceptionType.cancel:
        return CancelException(error.message);
      case DioExceptionType.badResponse:
        try {
          int? errCode = error.response?.statusCode;
          switch (errCode) {
            case ErrorCode.BAD_REQUEST:
              // 请求语法错误
              return BadRequestException(
                message: t.common.errorRequestSyntax,
                code: errCode,
              );
            case ErrorCode.UNAUTHORIZED:
              // 没有权限
              return UnauthorisedException(
                message: t.common.noPermission,
                code: errCode,
              );
            case ErrorCode.FORBIDDEN:
              // 服务器拒绝执行
              return BadRequestException(
                message: t.common.errorServerRefused,
                code: errCode,
              );
            case ErrorCode.NOT_FOUND:
              // 无法连接服务器
              return BadRequestException(
                message: t.common.errorFailedConnectServer,
                code: errCode,
              );
            case ErrorCode.METHOD_NOT_ALLOWED:
              // 请求方法被禁止
              return BadRequestException(
                message: t.common.errorRequestForbidden,
                code: errCode,
              );
            case ErrorCode.TOO_MANY_REQUESTS:
              return BadRequestException(
                message: t.common.errorManyRequest,
                code: errCode,
              );

            case ErrorCode.INTERNAL_SERVER_ERROR:
              // 服务器内部错误
              return BadServiceException(
                message: t.common.errorInternalServer,
                code: errCode,
              );
            case ErrorCode.BAD_GATEWAY:
              // 无效的请求
              return BadServiceException(
                message: t.common.errorInvalidRequest,
                code: errCode,
              );
            case 504:
            case ErrorCode.SERVICE_UNAVAILABLE:
              // 服务器挂了
              return BadServiceException(
                message: t.common.errorServerDown,
                code: errCode,
              );
            case 505:
              // 不支持HTTP协议请求
              return UnauthorisedException(
                message: t.common.errorHttpNotSupported,
                code: errCode,
              );
            default:
              return UnknownException(error.message);
          }
        } on Exception catch (_) {
          return UnknownException(error.message);
        }

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return NetworkException(message: error.message);
        } else {
          return UnknownException(error.message);
        }
      default:
        return UnknownException(error.message);
    }
  } else {
    return UnknownException(error.toString());
  }
}
