part of 'http_client.dart';

extension _NativeLogoutPushRequest on HttpClient {
  bool _isLogoutPushRequest(RequestOptions options) => identical(
    options.extra[HttpClient._logoutPushPermitKey],
    HttpClient._logoutPushPermit,
  );

  void _requireNativeTransport(RequestOptions options) {
    if (_nativeEnvironmentRequestBlocked && !_isLogoutPushRequest(options)) {
      throw _SessionChanged();
    }
  }

  void _bindNativeRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) {
    if (!_isLogoutPushRequest(options) &&
        !options.extra.containsKey(httpRequestGuard)) {
      final session = _captureSession();
      options.extra[httpRequestGuard] = () =>
          _requireSession(session, options.path);
    }
    handler.next(options);
  }

  /// The only authenticated request allowed for an account being switched out.
  /// The caller supplies the token reader scoped to the outgoing account.
  Future<bool> _postAccountSwitchPushUnregister(
    String deviceId,
    Future<String> Function() readOldAccessToken,
  ) async {
    if (kIsWeb || !_isNetworkAvailable) return false;
    final session = _captureSession();
    bool current() =>
        session.transitioning &&
        session.uid.isNotEmpty &&
        (!session.loggedIn || UserRepoLocal.to.isSwitchingEnvironment) &&
        session.endpoint == session.environmentEndpoint &&
        _sessionMatches(session);
    if (!current()) return false;
    final headers = await defaultHeaders();
    final token = await readOldAccessToken();
    if (!current() || token.isEmpty) return false;
    final response = await _dio.post<dynamic>(
      API.pushUnregister,
      data: {'device_id': deviceId},
      options: Options(
        followRedirects: false,
        headers: {...headers, Keys.tokenKey: token},
        extra: {
          httpNoAutoRetry: true,
          HttpClient._logoutPushPermitKey: HttpClient._logoutPushPermit,
          httpRequestGuard: () {
            if (!current()) throw _SessionChanged();
          },
        },
      ),
    );
    return current() && handleResponse(response, uri: API.pushUnregister).ok;
  }
}
