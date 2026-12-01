import 'dart:io';

import 'package:imboy/config/env.dart';
import 'package:imboy/config/init.dart';
import 'package:mime/mime.dart';

import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/service/asset_url_resolver.dart'
    show S3DirectUrlCache, S3UrlScope, S3UrlScopeTtl;
import 'package:imboy/store/repository/user_repo_local.dart';

import 'encrypter.dart';

import 'package:imboy/store/api/workspace_api.dart';
import 'package:imboy/store/model/workspace_model.dart';

class AssetsService {
  /// The server rechecks membership and resource ACL before signing.
  ///
  /// V3 直连（合同 B01 §1/§3 + ADR §2 workspace 120s）：/open 载荷 =
  /// `{url (presigned), expires_at}`；客户端缓存 ≤90s（scope workspace，
  /// `expires_at` 先到先失效），key 按 端点|账号 隔离，登出/切号经
  /// AssetUrlResolver.clear → S3DirectUrlCache.clearAll 全清。
  static Future<Uri> workspaceAttachmentUrl(
    EntityId workspaceId,
    EntityId id,
  ) async {
    final authDomain =
        'workspace|${Uri.parse(Env().apiBaseUrl).origin}|'
        '${UserRepoLocal.to.currentUid}';
    final subject = '$workspaceId:$id';
    final cached = S3DirectUrlCache.shared.peek(authDomain, subject);
    if (cached != null) {
      return validatedAttachmentUri(cached);
    }
    final (raw, expiresAtSec) = await WorkspaceApi().attachmentGrant(
      workspaceId,
      id,
    );
    S3DirectUrlCache.shared.put(
      authDomain,
      subject,
      raw,
      cacheCeilingSeconds: S3UrlScope.workspace.cacheCeilingSeconds,
      expiresAtSec: expiresAtSec,
    );
    return validatedAttachmentUri(raw);
  }

  /// 授权打开 URL 的形态校验（presigned 直连或一次性授权 URL 皆须 https/http）。
  static Uri validatedAttachmentUri(String raw) {
    final uri = Uri.parse(raw);
    if (!['https', 'http'].contains(uri.scheme) || uri.host.isEmpty) {
      throw const FormatException('Invalid authorized attachment URL');
    }
    return uri;
  }

  static Future<String?> mimeType(File file) async {
    String? mimeType = lookupMimeType(file.path);
    if (mimeType == null) {
      var dataHeader = await file.readAsBytes();
      mimeType = lookupMimeType(file.path, headerBytes: dataHeader);
    }
    return mimeType;
  }

  static String getImgPath(String name, {String format = 'png'}) {
    return 'assets/images/$name.$format';
  }

  /// Assets.authData() — uses in-memory cache populated by Env.getUploadKey()
  static Map<String, dynamic> authData() {
    int v = DateTimeHelper.second();
    // md5(a + v)

    // H8: read from in-memory cache only (populated from secure storage)
    final uploadKey = Env.uploadKeySync;
    if (uploadKey == null || uploadKey.isEmpty) {
      iPrint('AssetsService.authData: uploadKey is null or empty');
      // 返回空签名，调用方应检查 needRefresh 并等待刷新后重试
      return {'v': v, 'a': '', 's': Env.uploadScene ?? '', 'needRefresh': true};
    }

    String tk = EncrypterService.md5("$uploadKey$v").substring(8, 24);
    return {'v': v, 'a': tk, 's': Env.uploadScene ?? ''};
  }

  /// 同步版本：确保 uploadKey 可用后再生成签名
  /// 如果 uploadKey 为空，先等待刷新完成
  static Future<Map<String, dynamic>> authDataAsync() async {
    var data = authData();
    if (data['needRefresh'] == true) {
      await _refreshUploadKey();
      data = authData();
    }
    return data;
  }

  /// 异步刷新 uploadKey
  /// 当检测到 uploadKey 为空时调用
  static Future<void> _refreshUploadKey() async {
    try {
      // 检查用户是否已登录
      if (!UserRepoLocal.to.isLoggedIn) {
        iPrint('AssetsService._refreshUploadKey: User not logged in');
        return;
      }

      iPrint('AssetsService._refreshUploadKey: Attempting to refresh config');
      final result = await AppInitializer.initConfig();

      if (result.containsKey('error')) {
        iPrint(
          'AssetsService._refreshUploadKey: Failed to refresh - ${result['error']}',
        );
        // 配置刷新失败，可能需要重新登录
        // 这里可以通过事件总线通知需要重新登录
        return;
      }

      iPrint(
        'AssetsService._refreshUploadKey: Successfully refreshed uploadKey',
      );
    } catch (e, s) {
      iPrint('AssetsService._refreshUploadKey: Error - $e; $s');
    }
  }

  /// 检查并确保 uploadKey 可用
  /// 返回 true 表示 uploadKey 可用，false 表示需要处理（如重新登录）
  static bool ensureUploadKeyAvailable() {
    final uploadKey = Env.uploadKeySync;
    if (uploadKey == null || uploadKey.isEmpty) {
      iPrint('AssetsService.ensureUploadKeyAvailable: uploadKey not available');
      _refreshUploadKey();
      return false;
    }
    return true;
  }

  /// Garage presign object_key 形态：
  ///   · 合规形态 `u<uid>/...`（build_object_key/4 产出，客户端直传与新的服务端直传都走它）
  ///   · 存量形态 `file_<ts>_<hex>/<name>` —— 群相册/群文件早期服务端直传的裸 key
  ///
  /// 用于区分 Garage object_key 与旧 go-fastdfs 完整 URL（带 http scheme）。
  ///
  /// ⚠️ 存量形态**必须继续认**：生产上那批对象就实实在在存在
  /// `file_.../y2.png` 这个位置，改数据库不搬对象只会变成 404。
  /// 认不出来的后果是被甩进旧 go-fastdfs 的 HMAC 授权分支，
  /// 那套签名 Garage 不认 —— 群相册破图就是这么来的（BUG#89）。
  static final RegExp _objectKeyReg = RegExp(
    r'^(?:[a-zA-Z0-9_-]+/)*(?:u\d+|file_\d+_[0-9a-fA-F]+)/.+$',
  );

  /// 判断 [input] 是否为 Garage presign object_key（而非 go-fastdfs 完整 URL）。
  ///
  /// 规则：非空、不含 `://`（无 scheme）、允许部署前缀段后接 `u<digits>/` 或 `file_<ts>_<hex>/`。
  static bool isObjectKey(String input) {
    if (input.isEmpty) return false;
    if (input.contains('://') || input.contains('\\')) return false;
    try {
      // Check original segments before Uri normalizes dot paths.
      for (final raw in input.split('/')) {
        final part = Uri.decodeComponent(raw);
        if (part.isEmpty ||
            part == '.' ||
            part == '..' ||
            part.contains('/') ||
            part.contains('\\') ||
            RegExp(r'[\x00-\x1f\x7f]').hasMatch(part)) {
          return false;
        }
      }
    } on FormatException {
      return false;
    } on ArgumentError {
      return false;
    }
    final uri = Uri.tryParse(input);
    if (uri == null ||
        uri.hasScheme ||
        uri.hasAuthority ||
        uri.hasQuery ||
        uri.hasFragment) {
      return false;
    }
    return _objectKeyReg.hasMatch(input);
  }

  /// 公开资源（scope=public，如头像/表情）直读 URL：
  /// `public_base_url + '/' + object_key`。
  ///
  /// ⚠️ 仅供**字段语义为公开资源**的渲染（头像等）直拼，零 DB 查询、不签名、
  /// 不调 view_url、可 CDN（见 resource-access-control.md §9）。
  /// 消息附件等受限资源**不得**走此方法，须经 view_url 鉴权签发。
  static String publicUrl(String objectKey) {
    return '${Env.publicBaseUrl}/$objectKey';
  }

  /// 获取URL地址的 v 参数，和当前时间做比较，再决定是否重新生成授权令牌
  /// Assets.viewUrl
  /// 异步版本：当 uploadKey 可能为空时使用
  /// 先确保 uploadKey 已加载，再生成带签名的 URL
  static Future<Uri> viewUrlAsync(String url) async {
    if (isPresignedUrl(url)) return Uri.parse(url);
    if (isObjectKey(url)) {
      return Uri(path: url);
    }
    int now = DateTimeHelper.second();
    int diff = 3600;

    Uri u = Uri.parse(url);

    int v = 0;
    final vParam = u.queryParameters['v'];
    if (vParam != null && vParam.isNotEmpty) {
      v = int.tryParse(vParam) ?? 0;
    }

    if (v > 0 && now < (v + diff)) {
      return u;
    }

    final data = await authDataAsync();
    Map<String, String> q = Map<String, String>.from(u.queryParameters)
      ..addAll({
        's': data['s']?.toString() ?? '',
        'a': data['a']?.toString() ?? '',
        'v': data['v'].toString(),
      });
    return Uri(
      scheme: u.scheme,
      host: u.host,
      path: u.path,
      port: u.port,
      queryParameters: q,
    );
  }

  /// S3 查询签名覆盖完整查询串，消费方不能再追加旧授权或缩放参数。
  static bool isPresignedUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null || !{'http', 'https'}.contains(uri.scheme)) return false;
    final query = uri.queryParameters;
    return query['X-Amz-Algorithm'] == 'AWS4-HMAC-SHA256' &&
        (query['X-Amz-Credential']?.isNotEmpty ?? false) &&
        (query['X-Amz-Signature']?.isNotEmpty ?? false);
  }

  static Uri viewUrl(String url) {
    if (isPresignedUrl(url)) return Uri.parse(url);
    // Garage object_key：同步层不解析，原样透传给 async 下载边界
    // （IMBoyCacheManager / AssetUrlResolver）换取短时 presigned URL。
    if (isObjectKey(url)) {
      return Uri(path: url);
    }
    int now = DateTimeHelper.second();
    int diff = 3600; // 1hour

    // Map<String, dynamic> cache = {};
    // 从服务器去授权码，缓存，服务器设定的缓存时间，
    // 判断有授权码，直接设置响应；
    // 否则，通过aes加密方式想服务器请求授权令牌，并且缓存之

    Uri u = Uri.parse(url);

    // 修复：安全解析 v 参数，避免 int.parse("null") 错误
    int v = 0;
    final vParam = u.queryParameters['v'];
    if (vParam != null && vParam.isNotEmpty) {
      v = int.tryParse(vParam) ?? 0;
    }

    // debugPrint("> viewUrl $v if ${v > 0 && now < (v + diff)} | $url ");
    if (v > 0 && now < (v + diff)) {
      return u;
    }
    Map<String, dynamic> data = authData();
    Map<String, String> q = Map<String, String>.from(u.queryParameters)
      ..addAll({
        's': data['s']?.toString() ?? '',
        'a': data['a']?.toString() ?? '',
        'v': data['v'].toString(),
      });
    // debugPrint("viewUrl 2 ${Uri(
    //   scheme: u.scheme,
    //   host: u.host,
    //   path: u.path,
    //   port: u.port,
    //   queryParameters: q,
    // ).toString()}");
    return Uri(
      scheme: u.scheme,
      host: u.host,
      path: u.path,
      port: u.port,
      queryParameters: q,
    );
  }
}
