import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/assets.dart';

/// object_key → presigned GET URL 的网络获取函数（测试可注入替身）。
typedef ViewUrlFetcher = Future<String> Function(String objectKey);

/// 带 `expires_at`（unix 秒，可空=未知）的签发结果获取函数（测试可注入）。
typedef S3DirectGrantFetcher = Future<S3DirectGrant> Function(String subject);

/// 秒级时间源（测试可注入以控制 TTL 过期）。
typedef NowSecondsFn = int Function();

/// 一次 S3 直连签发结果：presigned GET URL + 服务端 `expires_at`（unix 秒）。
///
/// `expiresAtSec == null` 表示后端未随载荷给出过期时间（旧形态），客户端
/// 仅按 scope 缓存上限兜底（V3 冻结合同 B01 §1：`expires_at` 先到先失效）。
class S3DirectGrant {
  const S3DirectGrant(this.url, {this.expiresAtSec});

  final String url;

  /// 服务端签发过期时间（unix 秒）；null = 未提供。
  final int? expiresAtSec;
}

/// 授权域（scope）→ 客户端 TTL 分化（V3-TTL-POLICY-ADR §2 冻结矩阵的客户端面）。
///
/// - [ordinary]：普通/群/频道/朋友圈 restricted 资源（URL 上限 120s，缓存 ≤90s）。
/// - [eb]：EB/Seat/Visitor/Widget/CS 资产（URL 上限 60s，缓存 ≤45s）。
/// - [workspace]：workspace 附件（URL 上限 120s，缓存 ≤90s）。
/// - [public]：头像等公开资源——public URL 直读，零签发、不过期。
enum S3UrlScope { ordinary, eb, workspace, public }

/// scope 的客户端签发/缓存 TTL 上限（不得延长；ADR §2）。
extension S3UrlScopeTtl on S3UrlScope {
  /// 后端签发 URL 的 TTL 上限（仅作文档/校验参考，实际以服务端 expires_at 为准）。
  int get urlTtlSeconds {
    switch (this) {
      case S3UrlScope.ordinary:
      case S3UrlScope.workspace:
        return 120;
      case S3UrlScope.eb:
        return 60;
      case S3UrlScope.public:
        return 0; // 不过期：public URL 无签发
    }
  }

  /// 客户端内存缓存上限（≤ URL TTL；普通 90s 为合同明示值）。
  int get cacheCeilingSeconds {
    switch (this) {
      case S3UrlScope.ordinary:
      case S3UrlScope.workspace:
        return 90;
      case S3UrlScope.eb:
        return 45;
      case S3UrlScope.public:
        return 0; // 不过期
    }
  }
}

/// 单条主体的短时 presigned GET URL 缓存项。
class S3DirectCachedUrl {
  const S3DirectCachedUrl(this.url, this.expiresAtSec);

  /// 后端签发的 presigned GET URL。
  final String url;

  /// 本地秒级失效时间戳（临近此点即视为过期需刷新）。
  final int expiresAtSec;
}

/// 统一的 S3 直连 URL 内存缓存（V3 B04）。
///
/// - 仅内存，绝不持久化（signed URL 不落 journal/localStorage/sqlite/日志）。
/// - key = 授权域 + 主体：`authDomain` 由调用方组合（如 `endpoint|uid`），
///   按**主体/授权域**隔离，不同账号/端点互不可见。
/// - 失效时间 = min(现在 + scope 缓存上限, 服务端 `expires_at` - 提前量)。
/// - [clearAll] 供账号切换/登出全清（经 [AssetUrlResolver.clear] 已接入
///   user_repo_local / account_local_data_service 的清链）。
class S3DirectUrlCache {
  S3DirectUrlCache({NowSecondsFn? now}) : _now = now ?? DateTimeHelper.second;

  /// 生产共享实例（所有直连 URL 缓存共用一个清链入口）。
  static final S3DirectUrlCache shared = S3DirectUrlCache();

  final NowSecondsFn _now;
  final Map<String, S3DirectCachedUrl> _entries = <String, S3DirectCachedUrl>{};

  /// expires_at 提前失效量（秒）：避免临界点拿到已过期 URL。
  static const int expiryLeadSeconds = 15;

  /// 组合缓存 key：授权域 + 主体（二者任一不同即互相隔离）。
  static String makeKey(String authDomain, String subject) =>
      '$authDomain\u241F$subject';

  /// 命中未过期缓存返回 URL；过期/不存在返回 null（过期项顺带清除）。
  String? peek(String authDomain, String subject) {
    final key = makeKey(authDomain, subject);
    final entry = _entries[key];
    if (entry == null) return null;
    if (_now() >= entry.expiresAtSec) {
      _entries.remove(key);
      return null;
    }
    return entry.url;
  }

  /// 写入缓存：`cacheCeilingSeconds` 为 scope 缓存上限；
  /// `expiresAtSec`（服务端签发过期）先到者为准。
  void put(
    String authDomain,
    String subject,
    String url, {
    required int cacheCeilingSeconds,
    int? expiresAtSec,
  }) {
    if (url.isEmpty) return;
    final int now = _now();
    int limit = now + cacheCeilingSeconds;
    if (expiresAtSec != null) {
      final int grantLimit = expiresAtSec - expiryLeadSeconds;
      // 已进入提前量窗口：不缓存（本调用仍可使用该 URL）。
      if (grantLimit <= now) return;
      if (grantLimit < limit) limit = grantLimit;
    }
    _entries[makeKey(authDomain, subject)] = S3DirectCachedUrl(url, limit);
  }

  /// 主动失效某主体缓存（下载发现签发 URL 已失效时调用）。
  void invalidate(String authDomain, String subject) =>
      _entries.remove(makeKey(authDomain, subject));

  /// 全清（登出/切换账号时调用；所有授权域一次性作废）。
  void clearAll() => _entries.clear();

  /// 当前缓存条数（测试/诊断用）。
  @visibleForTesting
  int get length => _entries.length;
}

/// object_key → 短时 presigned GET URL 解析器。
///
/// - 异步：经后端 `GET /api/v1/attachment/view_url` 换取短时签发 URL
///   （响应载荷 `{"url", "expires_at", "method"}`，合同 B01 §1）。
/// - TTL 缓存按 scope 分化（B04）：普通 120s/缓存 ≤90s；EB/CS 60s/≤45s；
///   头像等公开资源 public URL 直读不过期；workspace 120s/≤90s。
///   服务端 `expires_at` 与 scope 缓存上限**先到者先失效**。
/// - 并发合并：同一 (scope, object_key) 的并发请求复用同一次网络往返。
/// - 账号切换/登出：[clear] 全清（含共享 [S3DirectUrlCache.shared]）。
///
/// 设计动机：Garage bucket 未开公开读，下载一律走短时签发；同步渲染层
/// （build/ImageProvider 工厂）无法等待网络，故将解析下沉到 async 下载边界，
/// 详见 [AssetsService.isObjectKey] 与 IMBoyCacheManager 的分流逻辑。
class AssetUrlResolver {
  AssetUrlResolver._();

  static final AssetUrlResolver instance = AssetUrlResolver._();

  /// URL 缓存（生产为 [S3DirectUrlCache.shared]，账号切换清链经 [clear] 全清）。
  S3DirectUrlCache cache = S3DirectUrlCache.shared;

  /// 授权域前缀：resolver 自持域，与 talk/CS/workspace 域互相隔离。
  static const String _authDomain = 'asset-url-resolver';

  int _generation = 0;

  final Map<String, Future<String>> _inflight = <String, Future<String>>{};

  /// 测试可注入：替换网络获取（默认 [_fetchFromBackend]，返回仅含 url 的
  /// 旧形态；expires_at 未知时按 scope 缓存上限兜底）。
  @visibleForTesting
  ViewUrlFetcher? fetcherOverride;

  /// 测试可注入：返回带 expires_at 的签发结果（优先于 [fetcherOverride]）。
  @visibleForTesting
  S3DirectGrantFetcher? grantFetcherOverride;

  /// 测试可注入：替换时间源（默认 [DateTimeHelper.second]）。
  ///
  /// 缓存条目的过期判定与此时钟同源（[cache] 延迟绑定）。
  @visibleForTesting
  NowSecondsFn nowSeconds = DateTimeHelper.second;

  /// 创建独立实例（仅供测试，避免污染单例缓存/并发表）。
  ///
  /// 缓存时钟延迟绑定 [nowSeconds]：测试构造后替换时钟同样生效。
  @visibleForTesting
  AssetUrlResolver.forTest() {
    cache = S3DirectUrlCache(now: () => nowSeconds());
  }

  /// 渲染统一入口：object_key 走 presign view_url；legacy 完整 URL 走旧同步授权；
  /// public scope 直接返回公开 URL（零签发、不过期）。
  ///
  /// 供能 async 的消费点（消息映射、视频播放器等）调用，屏蔽来源差异。
  Future<String> resolveForDisplay(
    String input, {
    S3UrlScope scope = S3UrlScope.ordinary,
  }) async {
    if (scope == S3UrlScope.public) {
      return publicUrlFor(input);
    }
    if (!AssetsService.isObjectKey(input)) {
      return AssetsService.viewUrl(input).toString();
    }
    return resolve(input, scope: scope);
  }

  /// 公开资源（头像/表情等）直读 URL：零网络、零签发、不过期（ADR §2）。
  String publicUrlFor(String objectKey) => AssetsService.publicUrl(objectKey);

  /// 解析 object_key 为短时 presigned GET URL（命中缓存则零网络）。
  Future<String> resolve(
    String objectKey, {
    S3UrlScope scope = S3UrlScope.ordinary,
  }) {
    if (scope == S3UrlScope.public) {
      return Future<String>.value(publicUrlFor(objectKey));
    }
    final String subject = '${scope.name}\u241F$objectKey';
    final String? cached = cache.peek(_authDomain, subject);
    if (cached != null) {
      return Future<String>.value(cached);
    }
    final Future<String>? existing = _inflight[subject];
    if (existing != null) {
      return existing;
    }
    final Future<String> future = _fetch(objectKey, scope, subject);
    _inflight[subject] = future;
    return future;
  }

  /// 用户主动打开受限文件时重验权限，不复用缓存或进行中的旧签发。
  Future<String> resolveFresh(
    String objectKey, {
    S3UrlScope scope = S3UrlScope.ordinary,
  }) async {
    if (scope == S3UrlScope.public) {
      return publicUrlFor(objectKey);
    }
    return _authorizedUrl(objectKey, scope);
  }

  Future<String> _authorizedUrl(String objectKey, S3UrlScope scope) async {
    final generation = _generation;
    final S3DirectGrant grant = await _issueGrant(objectKey, scope);
    if (generation != _generation) {
      throw StateError('Attachment authorization context changed');
    }
    if (grant.url.isEmpty) {
      throw Exception('attachment view_url 响应缺少 url 字段');
    }
    return grant.url;
  }

  Future<S3DirectGrant> _issueGrant(String objectKey, S3UrlScope scope) async {
    final grantFetcher = grantFetcherOverride;
    final S3DirectGrant grant = grantFetcher != null
        ? await grantFetcher(objectKey)
        : fetcherOverride != null
        ? S3DirectGrant(await fetcherOverride!(objectKey))
        : await _fetchFromBackend(objectKey);
    if (grant.url.isEmpty) {
      throw Exception('attachment view_url 响应缺少 url 字段');
    }
    return grant;
  }

  Future<String> _fetch(
    String objectKey,
    S3UrlScope scope,
    String subject,
  ) async {
    final generation = _generation;
    try {
      final S3DirectGrant grant = await _issueGrant(objectKey, scope);
      if (generation != _generation) {
        throw StateError('Attachment authorization context changed');
      }
      cache.put(
        _authDomain,
        subject,
        grant.url,
        cacheCeilingSeconds: scope.cacheCeilingSeconds,
        expiresAtSec: grant.expiresAtSec,
      );
      return grant.url;
    } catch (e) {
      iPrint('AssetUrlResolver._fetch error for $objectKey: $e');
      rethrow;
    } finally {
      if (generation == _generation) _inflight.remove(subject);
    }
  }

  /// 默认网络获取：`GET /api/v1/attachment/view_url?object_key=`（JWT，走 HttpClient）。
  ///
  /// 响应载荷（合同 B01 §1）：`{"url", "expires_at", "method"}` + 既有 metadata。
  /// `expires_at` 兼容 unix 秒 int 与 ISO8601 字符串两种线格式。
  Future<S3DirectGrant> _fetchFromBackend(String objectKey) async {
    final resp = await HttpClient.client.get(
      API.attachmentViewUrl,
      queryParameters: <String, dynamic>{'object_key': objectKey},
    );
    if (!resp.ok) {
      throw Exception(
        'attachment view_url 请求失败: code=${resp.code} msg=${resp.msg}',
      );
    }
    final dynamic payload = resp.payload;
    final String? url = (payload is Map ? payload['url'] : null) as String?;
    if (url == null || url.isEmpty) {
      throw Exception('attachment view_url 响应缺少 url 字段');
    }
    return S3DirectGrant(url, expiresAtSec: _parseExpiresAtSec(payload));
  }

  /// 解析载荷 `expires_at`（unix 秒；兼容 ISO8601 字符串/毫秒时间戳）。
  static int? _parseExpiresAtSec(dynamic payload) {
    if (payload is! Map) return null;
    final dynamic raw = payload['expires_at'];
    if (raw is int && raw > 0) {
      // 秒 vs 毫秒：<1e12 视为秒。
      return raw.abs() < 1000000000000 ? raw : raw ~/ 1000;
    }
    if (raw is String && raw.isNotEmpty) {
      final int? asInt = int.tryParse(raw);
      if (asInt != null && asInt > 0) {
        return asInt.abs() < 1000000000000 ? asInt : asInt ~/ 1000;
      }
      final DateTime? parsed = DateTime.tryParse(raw);
      if (parsed != null) {
        return parsed.millisecondsSinceEpoch ~/ 1000;
      }
    }
    return null;
  }

  /// 主动失效某 object_key 缓存（如下载发现签发 URL 已失效时调用）。
  void invalidate(String objectKey, {S3UrlScope scope = S3UrlScope.ordinary}) =>
      cache.invalidate(_authDomain, '${scope.name}\u241F$objectKey');

  /// 清空全部缓存（登出/切换账号时调用）。
  ///
  /// 生产实例的 [cache] 为共享实例：这里一并作废 talk/CS/workspace 等所有
  /// 直连 URL 域（合同 §3：账号切换清全部 URL 缓存）。
  void clear() {
    _generation++;
    cache.clearAll();
    _inflight.clear();
  }
}

/// 直连 S3 presigned GET 的**无凭据**裸 HTTP 获取（合同 B01 §3）。
///
/// - 不经 [HttpClient] 统一链路：无拦截器 → 不注 JWT/Authorization、
///   不带 Cookie/visit token/业务头（`credentials: 'omit'` 等价语义）。
/// - 仅允许 presigned URL（X-Amz-Signature 查询签名），https（本地联调
///   限 localhost/127.0.0.1 http）；不跟随重定向（`redirect: 'error'`）。
/// - 签名 URL 只在内存中出现，绝不打日志。
class S3DirectHttp {
  S3DirectHttp._();

  /// 测试注入：替换字节获取（默认裸 Dio 真网路径）。
  @visibleForTesting
  static Future<Uint8List> Function(String url, {required int maxBytes})?
  fetchOverride;

  /// 测试注入：替换裸 Dio 出口（捕获 RequestOptions 可断言无凭据头）。
  @visibleForTesting
  static HttpClientAdapter? adapterOverride;

  static Dio _bareDio() {
    final dio = Dio(
      BaseOptions(
        responseType: ResponseType.bytes,
        followRedirects: false,
        maxRedirects: 0,
        validateStatus: (int? status) => status != null,
        // 显式空默认头：防 Dio/平台注入任何凭据。
        headers: const <String, String>{},
      ),
    );
    if (adapterOverride != null) {
      dio.httpClientAdapter = adapterOverride!;
    }
    return dio;
  }

  /// 校验并返回可直连的 presigned URL（非 presigned 一律拒绝）。
  static Uri requirePresignedUri(String url) {
    final uri = Uri.tryParse(url);
    final bool localHttp =
        uri != null &&
        uri.scheme == 'http' &&
        (uri.host == 'localhost' || uri.host == '127.0.0.1');
    if (uri == null ||
        !AssetsService.isPresignedUrl(url) ||
        !{'http', 'https'}.contains(uri.scheme) ||
        (!localHttp && uri.scheme != 'https') ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasFragment) {
      throw const FormatException('Invalid presigned direct URL');
    }
    return uri;
  }

  /// 直连获取字节；超过 [maxBytes] 即拒绝（S3 响应无分块预算，靠全量上限）。
  static Future<Uint8List> getBytes(String url, {required int maxBytes}) async {
    final override = fetchOverride;
    if (override != null) {
      return override(url, maxBytes: maxBytes);
    }
    final uri = requirePresignedUri(url);
    final dio = _bareDio();
    try {
      final response = await dio.getUri<List<int>>(uri);
      final status = response.statusCode ?? 0;
      if (status < 200 || status >= 300) {
        throw S3DirectHttpException(status);
      }
      final data = response.data;
      if (data == null) {
        throw const FormatException('Empty direct response');
      }
      final bytes = Uint8List.fromList(data);
      if (bytes.length > maxBytes) {
        throw const FormatException('Direct response exceeds byte budget');
      }
      return bytes;
    } finally {
      dio.close(force: true);
    }
  }
}

/// 直连获取的非 2xx 状态。
///
/// B4 Garage 实桶探针修正（GAP-1）：过期 presigned URL 返回 **400 "Date
/// is too old"**（非 AWS 式 403）→ 下载 URL 的可恢复 4xx（400/403/410…）
/// 视为 URL 失效并重新 mint；404 表示对象不存在/已删除，不重签。
class S3DirectHttpException implements Exception {
  const S3DirectHttpException(this.statusCode);

  final int statusCode;

  /// URL 失效族：400（签名过期）、403（拒绝/撤权）、410（过期等）。
  /// 404 表示对象不存在或已删除，重签不会使对象恢复。
  bool get isUrlInvalid =>
      statusCode >= 400 && statusCode < 500 && statusCode != 404;

  @override
  String toString() => 'S3DirectHttpException($statusCode)';
}
