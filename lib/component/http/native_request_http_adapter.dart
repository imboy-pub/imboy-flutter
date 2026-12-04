import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;

import 'http_request_policy.dart';

/// Recheck the current owner when Dio is about to hand off the request.
void guardNativeRequestDio(
  Dio dio, {
  void Function(RequestOptions)? requireRequest,
}) {
  if (!kIsWeb && dio.httpClientAdapter is! _NativeGuardedAdapter) {
    dio.httpClientAdapter = _NativeGuardedAdapter(
      dio.httpClientAdapter,
      requireRequest,
    );
  }
}

class _NativeGuardedAdapter implements HttpClientAdapter {
  _NativeGuardedAdapter(this.inner, this.requireRequest);

  final HttpClientAdapter inner;
  final void Function(RequestOptions)? requireRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) {
    try {
      requireRequest?.call(options);
      final ownerGuard = options.extra[httpRequestGuard];
      if (ownerGuard != null) (ownerGuard as void Function())();
    } on Object {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.cancel,
        message: 'Request guard rejected before transport',
      );
    }
    return inner.fetch(options, requestStream, cancelFuture);
  }

  @override
  void close({bool force = false}) => inner.close(force: force);
}

/// 测试缝：guard 包装器保持传输行为不变，但会替换 adapter 类型；
/// 需要断言「真实 IO 传输」的测试经此解包到内层 adapter。
@visibleForTesting
HttpClientAdapter debugNativeInnerAdapter(HttpClientAdapter adapter) =>
    adapter is _NativeGuardedAdapter ? adapter.inner : adapter;
