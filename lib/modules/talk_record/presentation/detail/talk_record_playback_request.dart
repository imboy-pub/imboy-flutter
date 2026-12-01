/// Controlled-playback source resolution (V3: direct S3 presigned GET or
/// legacy same-origin ticket during transition).
///
/// 合同 B01 §3：S3 直连请求一律无凭据（不发 JWT/Cookie/visit token/业务
/// Authorization；`credentials: 'omit'`）——presigned URL 自带 SigV4 鉴权。
/// 同源 ticket 形态（过渡期）仍走设备签名 + 当前 JWT。
library;

import 'package:imboy/component/http/http_client.dart' show defaultHeaders;
import 'package:imboy/config/const.dart' show Keys;
import 'package:imboy/config/env.dart';
import 'package:imboy/service/assets.dart' show AssetsService;
import 'package:imboy/store/repository/user_repo_local.dart';

class TalkRecordPlaybackRequest {
  const TalkRecordPlaybackRequest(this.uri, this.headers);
  final Uri uri;
  final Map<String, String> headers;
}

Uri talkRecordPlaybackUri(String input, Uri base, {String? recordId}) {
  final uri = base.resolve(input);
  final match = RegExp(
    r'^/api/v1/talk-records/([1-9][0-9]*)/playback/(?:stream|parts/(?:0|[1-9][0-9]*))$',
  ).firstMatch(uri.path);
  if (!{'http', 'https'}.contains(base.scheme) ||
      base.host.isEmpty ||
      uri.origin != base.origin ||
      uri.userInfo.isNotEmpty ||
      uri.hasFragment ||
      match == null ||
      (recordId != null && match.group(1) != recordId) ||
      uri.queryParametersAll.length != 1 ||
      uri.queryParametersAll['ticket']?.length != 1 ||
      (uri.queryParameters['ticket']?.isEmpty ?? true)) {
    throw StateError('Invalid controlled playback endpoint');
  }
  return uri;
}

/// V3 直连形态校验：S3 presigned GET URL（X-Amz-Signature 查询签名）。
///
/// 仅接受 https（http 限 localhost/127.0.0.1 本地联调）；拒绝 userInfo/
/// fragment/空 host。presigned 自带签名鉴权，消费方**不得**附加任何凭据头。
Uri talkRecordDirectUri(String input) {
  final uri = Uri.tryParse(input);
  if (uri == null ||
      !AssetsService.isPresignedUrl(input) ||
      !{'http', 'https'}.contains(uri.scheme) ||
      uri.host.isEmpty ||
      uri.userInfo.isNotEmpty ||
      uri.hasFragment ||
      (uri.scheme != 'https' &&
          uri.host != 'localhost' &&
          uri.host != '127.0.0.1')) {
    throw StateError('Invalid direct playback endpoint');
  }
  return uri;
}

/// playback/parts 源 URL 统一校验：presigned 直连或同源 ticket 二选一，
/// 其余一律拒绝。
Uri validateTalkRecordSourceUrl(String input, Uri base, {String? recordId}) {
  if (AssetsService.isPresignedUrl(input)) {
    return talkRecordDirectUri(input);
  }
  return talkRecordPlaybackUri(input, base, recordId: recordId);
}

class TalkRecordPlaybackRequestResolver {
  TalkRecordPlaybackRequestResolver({
    required this.baseUri,
    required this.accountId,
    required this.authenticationHeaders,
  });

  factory TalkRecordPlaybackRequestResolver.production() =>
      TalkRecordPlaybackRequestResolver(
        baseUri: () => Uri.parse(Env().apiBaseUrl),
        accountId: () => UserRepoLocal.to.isAuthTransitioning
            ? ''
            : UserRepoLocal.to.currentUid,
        authenticationHeaders: () async {
          final headers = await defaultHeaders();
          final token = await UserRepoLocal.to.accessToken;
          if (token.isEmpty) {
            throw StateError('Playback authentication unavailable');
          }
          return {
            for (final entry in headers.entries)
              entry.key: entry.value.toString(),
            Keys.tokenKey: token,
          };
        },
      );

  final Uri Function() baseUri;
  final String Function() accountId;
  final Future<Map<String, String>> Function() authenticationHeaders;
  String? _boundAccount;

  String get accountKey => '${baseUri().origin}|${accountId()}';

  Future<TalkRecordPlaybackRequest> resolve(String url) async {
    final account = accountKey;
    if (accountId().isEmpty ||
        (_boundAccount != null && _boundAccount != account)) {
      throw StateError('Playback account changed');
    }
    _boundAccount = account;
    // V3 直连：presigned S3 GET 无凭据（空头；credentials omit 合同 §3）。
    if (AssetsService.isPresignedUrl(url)) {
      final uri = talkRecordDirectUri(url);
      return TalkRecordPlaybackRequest(uri, const <String, String>{});
    }
    final uri = talkRecordPlaybackUri(url, baseUri());
    final headers = await authenticationHeaders();
    if (account != accountKey || accountId().isEmpty) {
      throw StateError('Playback account changed');
    }
    if ((headers[Keys.tokenKey]?.isEmpty ?? true)) {
      throw StateError('Playback authentication unavailable');
    }
    return TalkRecordPlaybackRequest(uri, Map.unmodifiable(headers));
  }
}
