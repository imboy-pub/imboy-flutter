import 'http_exceptions.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/helper/ntp.dart';

class IMBoyHttpResponse {
  late bool ok;
  late int code;
  late String msg;
  dynamic payload;

  /// Transport and envelope metadata remain separate from business payloads.
  int? httpStatus;
  int? businessCode;
  int? retryAfterMs;
  Map<String, dynamic> metadata = const {};

  bool get degraded => metadata['degraded'] == true;

  HttpException? error;

  // IMBoyHttpResponse._internal({this.ok = false});

  IMBoyHttpResponse.success(this.payload, {Object? serverTimestamp}) {
    ok = true;
    code = 0;
    msg = 'success';

    // 当前协议从 envelope 取毫秒时钟；保留旧版 payload 内 sv_ts 的兼容。
    // 独立传入，避免向业务 payload 注入协议元数据。
    final timestamp =
        serverTimestamp ?? (payload is Map ? payload['sv_ts'] : null);
    if (timestamp != null) {
      try {
        final serverTs = int.parse('$timestamp');
        NtpHelper.updateOffsetFromServer(serverTs);
      } catch (e) {
        // sv_ts 仅用于 NTP 时间偏移校正，解析失败不影响响应本身，
        // 但仍记录一下便于排查持续的时钟漂移问题。
        iPrint('[HttpResponse] parse sv_ts failed: $e');
      }
    }
  }

  IMBoyHttpResponse.failure({String? errMsg, int? errCode, dynamic payload}) {
    error = BadRequestException(message: errMsg, code: errCode);
    msg = errMsg ?? 'unknown error';
    code = errCode ?? 1;
    this.payload = payload ?? <String, dynamic>{};
    ok = false;
    // iPrint("IMBoyHttpResponse_failure code $code");
    // iPrint("IMBoyHttpResponse_failure msg $msg");
    // iPrint("IMBoyHttpResponse_failure payload ${payload.toString()}");
  }

  IMBoyHttpResponse.failureFormResponse({dynamic payload}) {
    error = BadResponseException(payload);
    code = 1;
    msg = 'bad response';
    this.payload = payload ?? <String, dynamic>{};
    ok = false;
  }

  IMBoyHttpResponse.failureFromError({
    HttpException? error,
    int? errCode,
    String? errMsg,
  }) {
    this.error = error ?? UnknownException();
    code = errCode ?? this.error!.code;
    msg = errMsg ?? this.error!.message;
    payload = <String, dynamic>{};
    ok = false;
  }

  /// 安全地将 payload 转为 `Map<String, dynamic>`。
  /// payload 为 Map 时转换返回，否则返回空 Map。
  /// 用于替代 `resp.payload as Map<String, dynamic>` 裸 cast。
  ///
  /// 放宽为 `is Map` + `Map.from`（J17.d r12 取证）：transformer 的
  /// _enrichPayload 用 spread 合入 envelope 顶层 extras（conflict/current）
  /// 后，运行时类型推断为 `Map<dynamic, dynamic>`——严格
  /// `is Map<String, dynamic>` 检查拒绝它并返回空 map，CAS 冲突回读键
  /// 全部丢失。浅拷贝
  /// 的键值引用语义不变，嵌套 map 交由二次 payloadAsMap 同规则转换。
  static Map<String, dynamic> payloadAsMap(dynamic payload) =>
      payload is Map ? Map<String, dynamic>.from(payload) : <String, dynamic>{};

  /// 安全地将 payload 中的字段转为 `List<Map<String, dynamic>>`。
  /// 字段缺失或类型不匹配时返回空列表。
  /// 非 Map 元素（如 E2EE 密文消息的 String payload）会被过滤，
  /// 这是有意的防御行为。用于替代 `payload['list'] as List?` 裸 cast。
  static List<Map<String, dynamic>> payloadList(
    dynamic payload, [
    String key = 'list',
  ]) {
    if (payload is! Map) return [];
    final raw = payload[key];
    if (raw is! List) return [];
    return raw.whereType<Map<String, dynamic>>().toList();
  }

  /// 安全地将 payload 中的字段转为 int。
  /// 字段缺失或类型不匹配时返回 null；String 会尝试解析。
  /// 用于替代 `payload['count'] as int` 裸 cast。
  static int? payloadInt(dynamic payload, String key) {
    if (payload is! Map) return null;
    final raw = payload[key];
    if (raw is int) return raw;
    if (raw is String) return int.tryParse(raw);
    return null;
  }

  /// 安全地将 payload 中的字段转为 String。
  /// 字段缺失或类型不匹配时返回 null；非 String 值走 toString。
  /// 用于替代 `payload['token'] as String` 裸 cast。
  static String? payloadStr(dynamic payload, String key) {
    if (payload is! Map) return null;
    final raw = payload[key];
    if (raw is String) return raw;
    return raw?.toString();
  }

  /// 请求失败时抛出，把失败信号从"返回值"变回"异常"。
  ///
  /// HttpClient 从不抛异常（`on Exception catch (e) => handleException(...)`，
  /// 断网更是走前置 NetworkException 分支直接 return），所以 API 层写
  /// `if (!resp.ok) return <空列表>` 就把网络失败压成了"没有数据"，
  /// 上层 service 的 try/catch 与页面的失败态分支全部变成死代码。
  ///
  /// 只在**页面已具备失败态 UI** 的链路上调用；调用方必须有 catch，
  /// 否则静默空态会变成未捕获崩溃。
  void throwIfFailed() {
    if (ok) return;
    throw error ?? UnknownException();
  }
}
