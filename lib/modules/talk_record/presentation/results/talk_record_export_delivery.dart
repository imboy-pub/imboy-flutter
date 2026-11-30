/// Downloads a scoped export: direct S3 presigned GET (V3, no credentials) or
/// legacy same-origin ticket via the authenticated client during transition.
library;

import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_transformer.dart';
import 'package:imboy/modules/talk_record/application/talk_record_local_binding.dart';
import 'package:imboy/modules/talk_record/application/talk_record_recording_runtime.dart';
import 'package:imboy/modules/talk_record/talk_record_error.dart';
import 'package:imboy/service/assets.dart' show AssetsService;

enum TalkRecordExportSaveResult { saved, cancelled, stale }

typedef TalkRecordExportSave = Future<Uri?> Function({
  required String fileName,
  required Uint8List bytes,
  required String mimeType,
});
typedef TalkRecordExportFetch = Future<ResponseBody> Function(String path);

class TalkRecordExportDelivery {
  TalkRecordExportDelivery({
    TalkRecordExportFetch? fetch,
    TalkRecordExportFetch? directFetch,
    TalkRecordExportSave? save,
    TalkRecordAccount Function()? account,
    this.maxBytes = 16 * 1024 * 1024,
  }) : _fetch = fetch ?? _authenticatedFetch,
       _directFetch = directFetch ?? _unauthenticatedDirectFetch,
       _save = save ?? _saveFile,
       _account = account ?? currentTalkRecordAccount;

  final TalkRecordExportFetch _fetch;

  /// V3 直连获取（presigned GET，无凭据；合同 B01 §3）。测试可注入。
  final TalkRecordExportFetch _directFetch;
  final TalkRecordExportSave _save;
  final TalkRecordAccount Function() _account;
  final int maxBytes;

  TalkRecordAccount get account => _account();

  Future<TalkRecordExportSaveResult> deliver({
    required String url,
    required String recordId,
    required String exportId,
    required String extension,
    required TalkRecordAccount owner,
    required bool Function() isCurrent,
  }) async {
    bool current() => owner.valid && _account() == owner && isCurrent();
    if (!current()) return TalkRecordExportSaveResult.stale;
    // V3 直连：presigned GET 无凭据直取；过渡期同源 ticket 走原鉴权链。
    // 失败（403/410/过期）→ 上层 requestDownload 重新 mint 后重试（§2：
    // export 不续签，失败重新授权）。
    final bool direct = AssetsService.isPresignedUrl(url);
    final path = direct
        ? url
        : scopedPath(url, owner.endpoint, recordId, exportId);
    final body = await (direct ? _directFetch : _fetch)(path);
    if (body.statusCode != 200) {
      await body.stream.listen(null).cancel();
      throw TalkRecordApiException(body.statusCode, 'export_download_failed');
    }
    final builder = BytesBuilder(copy: false);
    await for (final chunk in body.stream) {
      if (!current()) return TalkRecordExportSaveResult.stale;
      if (builder.length + chunk.length > maxBytes) {
        throw const TalkRecordApiException(413, 'export_too_large');
      }
      builder.add(chunk);
    }
    if (!current()) return TalkRecordExportSaveResult.stale;
    final bytes = builder.takeBytes();
    if (bytes.isEmpty) throw const TalkRecordApiException(502, 'empty_export');
    final ext = extension == 'md' ? 'md' : 'txt';
    try {
      final result = await _save(
        fileName: 'talk-record-export.$ext',
        bytes: bytes,
        mimeType: ext == 'md' ? 'text/markdown' : 'text/plain',
      );
      if (!current()) return TalkRecordExportSaveResult.stale;
      return result == null
          ? TalkRecordExportSaveResult.cancelled
          : TalkRecordExportSaveResult.saved;
    } finally {
      bytes.fillRange(0, bytes.length, 0);
    }
  }

  static String scopedPath(
    String raw,
    String endpoint,
    String rid,
    String eid,
  ) {
    final base = Uri.parse(endpoint);
    final parsed = Uri.parse(raw);
    final uri = base.resolveUri(parsed);
    final expected = '/api/v1/talk-records/$rid/exports/$eid/download';
    if (!{'http', 'https'}.contains(base.scheme) ||
        uri.origin != base.origin ||
        uri.userInfo.isNotEmpty ||
        uri.fragment.isNotEmpty ||
        uri.path != expected ||
        uri.queryParametersAll.length != 1 ||
        uri.queryParametersAll['ticket']?.length != 1 ||
        (uri.queryParameters['ticket'] ?? '').isEmpty) {
      throw const TalkRecordApiException(422, 'invalid_export_ticket');
    }
    return '$expected?${uri.query}';
  }

  static Future<ResponseBody> _authenticatedFetch(String path) async {
    final response = await HttpClient.client.get(
      path,
      options: Options(
        responseType: ResponseType.stream,
        followRedirects: false,
        headers: {'accept': 'text/plain, text/markdown'},
      ),
      httpTransformer: _ExportStreamTransformer(),
    );
    if (!response.ok) {
      throw TalkRecordApiException(response.code, 'export_download_failed');
    }
    return response.payload as ResponseBody;
  }

  /// V3 直连：presigned S3 GET 的**裸**请求——不建 JWT/拦截器链（无
  /// Authorization/Cookie/业务头；credentials omit 合同 B01 §3）。
  /// 只加 accept 内容协商头；不跟随重定向。
  static Future<ResponseBody> _unauthenticatedDirectFetch(String url) async {
    final dio = Dio(
      BaseOptions(
        responseType: ResponseType.stream,
        followRedirects: false,
        maxRedirects: 0,
        validateStatus: (int? status) => status != null,
        // 显式空默认头：防 Dio/平台注入任何凭据。
        headers: const <String, String>{},
      ),
    );
    try {
      final response = await dio.fetch<ResponseBody>(
        RequestOptions(
          path: url,
          method: 'GET',
          responseType: ResponseType.stream,
          followRedirects: false,
          headers: {'accept': 'text/plain, text/markdown'},
        ),
      );
      return response.data as ResponseBody;
    } on DioException catch (e) {
      throw TalkRecordApiException(
        e.response?.statusCode ?? 0,
        'export_download_failed',
      );
    } finally {
      dio.close(force: true);
    }
  }

  static Future<Uri?> _saveFile({
    required String fileName,
    required Uint8List bytes,
    required String mimeType,
  }) =>
      FilePicker.saveFile(fileName: fileName, bytes: bytes, mimeType: mimeType);
}

class _ExportStreamTransformer extends HttpTransformer {
  @override
  IMBoyHttpResponse parse(Response<dynamic> response, String uri) {
    final mime = (response.headers.value('content-type') ?? '')
        .split(';')
        .first
        .trim();
    if (response.statusCode != 200 ||
        response.data is! ResponseBody ||
        !{'text/plain', 'text/markdown'}.contains(mime)) {
      final body = response.data;
      if (body is ResponseBody) body.stream.listen(null).cancel();
      return IMBoyHttpResponse.failure(
        errCode: response.statusCode == 200 ? 502 : response.statusCode ?? 502,
        errMsg: 'export_download_failed',
      );
    }
    return IMBoyHttpResponse.success(response.data);
  }
}
