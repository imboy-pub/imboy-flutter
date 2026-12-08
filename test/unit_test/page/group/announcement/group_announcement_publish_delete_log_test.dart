/// 钉住 `GroupAnnouncementNotifier` publish/delete 失败路径的可观测性（G-12）。
///
/// 背景：公告发布/删除的 catch 曾为空 catch——吞错且零日志，线上
/// 「发布公告一直失败」不可观测。修复仅补日志（保持吞错语义与控制流
/// 不变，仍返回 false、不向外抛）。
///
/// 契约：
///   1. 网络异常时 publishAnnouncement/deleteAnnouncement 返回 false，
///      不向外抛（吞错语义保持）；
///   2. 失败必须留下日志（经 iPrint → debugPrint 可捕获）。
///
/// 复用仓内既有模式：
///   - debugPrint 捕获：同 payment_launcher_test.dart；
///   - serviceContainer.put 注入 Stub HttpClient（HttpClient.client 是
///     serviceContainer 定位，非构造注入）。
///
/// 运行：flutter test test/unit_test/page/group/announcement/group_announcement_publish_delete_log_test.dart
library;

import 'package:dio/dio.dart' show Options, CancelToken, ProgressCallback;
import 'package:flutter/foundation.dart' show debugPrint, DebugPrintCallback;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_client.dart' show HttpClient;
import 'package:imboy/component/http/http_response.dart' show IMBoyHttpResponse;
import 'package:imboy/component/http/http_transformer.dart'
    show HttpTransformer;
import 'package:imboy/config/init.dart' show serviceContainer;
import 'package:imboy/page/group/announcement/group_announcement_provider.dart'
    show GroupAnnouncementNotifier, groupAnnouncementProvider;

/// post 一律抛确定性异常的 Stub（HttpClient ctor 在 flutter_test 下可构造，
/// 同 GroupMemberApi 子类先例）。
class _ThrowingHttpClient extends HttpClient {
  int postCalls = 0;
  String? lastUri;

  @override
  Future<IMBoyHttpResponse> post(
    String uri, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    HttpTransformer? httpTransformer,
  }) async {
    postCalls++;
    lastUri = uri;
    // ignore: only_throw_errors
    throw Exception('network down (stub)');
  }
}

void main() {
  late ProviderContainer container;
  final logs = <String>[];
  DebugPrintCallback? originalDebugPrint;
  final stub = _ThrowingHttpClient();

  setUp(() {
    logs.clear();
    stub.postCalls = 0;
    stub.lastUri = null;
    // 注入 Stub：HttpClient.client 经 serviceContainer.get<HttpClient>() 定位
    serviceContainer.put<HttpClient>(stub);
    container = ProviderContainer();
    // iPrint 在 kDebugMode 下走 debugPrint，测试态恒为 debug——捕获之
    originalDebugPrint = debugPrint;
    debugPrint = (String? message, {int? wrapWidth}) {
      if (message != null) logs.add(message);
    };
  });

  tearDown(() {
    debugPrint = originalDebugPrint!;
    container.dispose();
  });

  GroupAnnouncementNotifier notifier() =>
      container.read(groupAnnouncementProvider('g1').notifier);

  group('公告 publish/delete 失败路径 — 吞错不外抛 + 必留日志 (G-12)', () {
    test('publishAnnouncement 网络异常 → 返回 false 且记录日志', () async {
      final ok = await notifier().publishAnnouncement('季度目标同步');

      expect(ok, isFalse, reason: '吞错语义保持：失败返回 false，不向外抛');
      expect(stub.postCalls, 1, reason: '应真实走到 POST /group_notice/add');
      expect(stub.lastUri, '/api/v1/group_notice/add');
      expect(
        logs.any((l) => l.contains('发布公告失败')),
        isTrue,
        reason:
            '空 catch 吞错且零日志是 G-12 登记的缺陷面：'
            '线上发布失败必须可在日志观测到',
      );
    });

    test('deleteAnnouncement 网络异常 → 返回 false 且记录日志', () async {
      final ok = await notifier().deleteAnnouncement('notice-1');

      expect(ok, isFalse, reason: '吞错语义保持：失败返回 false，不向外抛');
      expect(stub.postCalls, 1, reason: '应真实走到 POST /group_notice/delete');
      expect(stub.lastUri, '/api/v1/group_notice/delete');
      expect(
        logs.any((l) => l.contains('删除公告失败')),
        isTrue,
        reason:
            '空 catch 吞错且零日志是 G-12 登记的缺陷面：'
            '线上删除失败必须可在日志观测到',
      );
    });
  });
}
