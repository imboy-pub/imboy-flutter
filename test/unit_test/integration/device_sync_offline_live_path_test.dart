/// M08A 活路径接线集成测试（C-04 冻结 §8 S3）：
/// 1. 契约在 → C2C 批次事务内 applied 持久（T08 G2）+ 提交后 enqueueAck，
///    帧经真实 WS 通道形状断言（env/uid/did 来自认证会话作用域）；
/// 2. 契约缺 → 零接触回归（无表行、零帧，legacy ACK 语义不变）；
/// 3. 旧服务端（无 committed_seq 供给）→ 诚实窗口：不推进 applied、零帧。
library;

import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/feature_scope.dart';
import 'package:imboy/app_core/feature_flags/generated_product_features.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/init.dart' as init;
import 'package:imboy/service/message_offline.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import 'offline_cursor_recovery_support.dart';

const _testDeviceId = 'live-path-device';
const _testEnv = 'dev';
const _uid = '100';

class _CapturingSink implements WebSocketSink {
  final List<dynamic> sent = [];

  @override
  void add(dynamic data) => sent.add(data);

  @override
  Future<dynamic> close([int? closeCode, String? closeReason]) async => null;

  @override
  Future<dynamic> get done => Future.value();

  @override
  void addError(Object error, [StackTrace? stackTrace]) {}

  @override
  Future<dynamic> addStream(Stream<dynamic> stream) async {}
}

class _FakeChannel implements WebSocketChannel {
  final _CapturingSink _sink = _CapturingSink();

  @override
  WebSocketSink get sink => _sink;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// C2C 离线响应：响应级 committed_seq + 逐信封 conv_seq/committed_seq。
class _C2cOfflineAdapter implements HttpClientAdapter {
  _C2cOfflineAdapter({required this.frames, this.responseCommittedSeq});

  final List<Map<String, dynamic>> frames;
  final int? responseCommittedSeq;
  final acknowledged = <String>{};

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    late Map<String, dynamic> payload;
    if (options.path == API.msgOffline) {
      final cursor = options.queryParameters['c2c_last_msg_at'] as int? ?? 0;
      final pending = frames
          .where(
            (frame) =>
                (frame['created_at'] as int) >= cursor &&
                !acknowledged.contains(frame['msg_id']),
          )
          .toList();
      payload = {
        'c2c': {
          'list': pending,
          'has_more': false,
          if (pending.isNotEmpty)
            'next_last_msg_at': pending
                .map((f) => f['created_at'] as int)
                .reduce((a, b) => a > b ? a : b),
          if (responseCommittedSeq != null)
            'committed_seq': responseCommittedSeq,
        },
      };
    } else if (options.path == API.msgOfflineAck) {
      final data = options.data is Map
          ? options.data as Map
          : jsonDecode(options.data as String) as Map;
      acknowledged.addAll((data['msg_ids'] as List).cast<String>());
      payload = {};
    } else {
      throw StateError('unexpected endpoint: ${options.path}');
    }
    return ResponseBody.fromString(
      jsonEncode({'code': 0, 'payload': payload}),
      200,
      headers: {
        'content-type': ['application/json'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> _frame(String id, int createdAt, int seq) => {
  ...fl04C2cFrame(id, createdAt),
  'conv_seq': seq,
};

Future<void> _activateManifestContract() async {
  FeatureScope.bind(endpoint: 'http://live-path.test', uid: _uid);
  await StorageService.setMap(FeatureScope.cacheKey(Keys.appManifest), {
    // loadFromCache 读 envelope{body, etag} 两层结构
    'body': {
      'manifest_hash': productFeatureManifestHash,
      'manifest_schema_version': productFeatureSchemaVersion,
      'compiled_features': compiledProductFeatures.toList(),
      'features': {
        for (final feature in compiledProductFeatures) feature: true,
      },
      'message_contracts': {
        'journal_device_cursor': {
          'version': 1,
          'partitions': ['c2c'],
        },
      },
    },
    'etag': null,
  });
  AppManifestService.loadFromCache();
}

Future<Map<String, dynamic>?> _waitForDeviceAckEnvelope(
  _CapturingSink sink,
) async {
  final deadline = DateTime.now().add(const Duration(seconds: 5));
  while (sink.sent.isEmpty && DateTime.now().isBefore(deadline)) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  if (sink.sent.isEmpty) return null;
  final raw = sink.sent.first;
  return jsonDecode(raw is String ? raw : utf8.decode(raw as List<int>))
      as Map<String, dynamic>;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('contract active: batch txn persists applied, post-commit enqueue '
      'sends frozen device_ack frame, confirm closes the claim', () async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: _uid});
    await StorageService.init();
    final db = await fl04OpenDb();
    SqliteService.setDbForTest(db);
    await fl04InstallToken(int.parse(_uid));
    final originalDevice = init.deviceId;
    final originalEnv = init.currentEnv;
    final originalFeatures = AppFeatureRegistry.snapshot;
    init.deviceId = _testDeviceId;
    init.currentEnv = _testEnv;
    AppFeatureRegistry.replaceSnapshotForTest({
      ...originalFeatures,
      'e2ee': false,
    });
    await _activateManifestContract();

    final container = ProviderContainer();
    MessageRepo.setProviderContainer(container);
    final ws = WebSocketService.to;
    final channel = _FakeChannel();
    ws.channelForTest = channel;
    ws.statusForTest = SocketStatus.connected;

    final adapter = _C2cOfflineAdapter(
      frames: [
        _frame('live-msg-1', 1000, 1),
        // 第二帧信封级 committed_seq（C-04 §2 供给面 1）。
        {..._frame('live-msg-2', 2000, 2), 'committed_seq': 2},
      ],
      responseCommittedSeq: 2,
    );
    HttpClient.adapterForTest = adapter;
    init.serviceContainer.put(HttpClient());
    final service = MessageOfflineService.instance;
    try {
      expect(
        await service.requestPull(source: 'live-path', force: true),
        isTrue,
      );
      // legacy 毫秒游标/ACK 语义不受影响。
      expect(adapter.acknowledged, {'live-msg-1', 'live-msg-2'});

      // 批次事务内 applied 持久（T08 G2）：提交成功后行内三水位落库。
      final rows = await db.query(
        'device_sync_cursor',
        where: 'partition_key = ?',
        whereArgs: ['c2c:100:200'],
      );
      expect(rows, hasLength(1));
      final row = rows.single;
      expect(row['env'], _testEnv);
      expect(row['uid'], _uid);
      expect(row['did'], _testDeviceId);
      expect(row['applied_seq'], 2);
      expect(row['committed_seq'], 2);
      expect(row['acked_seq'], 0);
      // 机器未走 beginBootstrap 引导流（另卡交付），applied 追平后
      // phase 保持 bootstrap —— 与交付的休眠机合同一致。
      expect(row['phase'], 'bootstrap');
      expect(row['last_event_id'], 'live-msg-2');

      // 提交后 enqueueAck → 经真实 WS 通道发出冻结帧。
      final envelope = await _waitForDeviceAckEnvelope(channel._sink);
      expect(envelope, isNotNull);
      expect(envelope!['type'], 'C2C');
      expect(envelope['action'], 'device_ack');
      expect(envelope['id'], isNotEmpty);
      final payload = envelope['payload'] as Map<String, dynamic>;
      expect(payload['env'], _testEnv);
      expect(payload['uid'], _uid);
      expect(payload['did'], _testDeviceId);
      expect(payload['partition_key'], 'c2c:100:200');
      expect(payload['applied_seq'], '2');
      expect(payload['last_event_id'], 'live-msg-2');
      expect(payload['protocol_version'], 1);

      // 下行 CONFIRM 经 _dispatchBusinessMessage 拦截汇回流 → 认领关闭，
      // 不再重发。
      expect(ws.onDeviceAckFrame, isNotNull);
      ws.onDeviceAckFrame!({
        'action': 'device_ack_confirm',
        'partition_key': 'c2c:100:200',
        'acked_seq': '2',
        'correlation': 'live-msg-2',
      });
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(channel._sink.sent, hasLength(1), reason: '确认后不再重发');
    } finally {
      service.onDispose();
      expect(ws.onDeviceAckFrame, isNull, reason: '拆除断开下行拦截汇');
      HttpClient.adapterForTest = null;
      init.serviceContainer.clear();
      AppFeatureRegistry.replaceSnapshotForTest(originalFeatures);
      init.deviceId = originalDevice;
      init.currentEnv = originalEnv;
      SqliteService.setDbForTest(null);
      await db.close();
    }
  });

  test(
    'contract missing: zero-touch regression (no rows, no frames)',
    () async {
      SharedPreferences.setMockInitialValues({Keys.currentUid: _uid});
      await StorageService.init();
      final db = await fl04OpenDb();
      SqliteService.setDbForTest(db);
      await fl04InstallToken(int.parse(_uid));
      final originalDevice = init.deviceId;
      final originalEnv = init.currentEnv;
      final originalFeatures = AppFeatureRegistry.snapshot;
      init.deviceId = _testDeviceId;
      init.currentEnv = _testEnv;
      AppFeatureRegistry.replaceSnapshotForTest({
        ...originalFeatures,
        'e2ee': false,
      });
      // 不激活 manifest 契约（休眠基线）。绑定不同 scope 使 _checkScope
      // 清空上一用例遗留的 manifest 缓存。
      FeatureScope.bind(endpoint: 'http://dormant.test', uid: _uid);

      final container = ProviderContainer();
      MessageRepo.setProviderContainer(container);
      final ws = WebSocketService.to;
      final channel = _FakeChannel();
      ws.channelForTest = channel;
      ws.statusForTest = SocketStatus.connected;

      final adapter = _C2cOfflineAdapter(
        frames: [_frame('dormant-msg-1', 1000, 1)],
        responseCommittedSeq: 1,
      );
      HttpClient.adapterForTest = adapter;
      init.serviceContainer.put(HttpClient());
      final service = MessageOfflineService.instance;
      try {
        expect(
          await service.requestPull(source: 'dormant', force: true),
          isTrue,
        );
        expect(adapter.acknowledged, {'dormant-msg-1'});
        await Future<void>.delayed(const Duration(milliseconds: 100));
        expect(channel._sink.sent, isEmpty, reason: '休眠期零帧');
        expect(ws.onDeviceAckFrame, isNull);
        // 休眠期零写入：表由 v42 迁移在所有设备创建（expand-then-contract），
        // 但休眠路径不得写入任何行（零接触=零行、零帧；legacy ACK 不变）。
        final rows = await db.query('device_sync_cursor');
        expect(rows, isEmpty, reason: '休眠期零表访问（零行落库）');
      } finally {
        service.onDispose();
        HttpClient.adapterForTest = null;
        init.serviceContainer.clear();
        AppFeatureRegistry.replaceSnapshotForTest(originalFeatures);
        init.deviceId = originalDevice;
        init.currentEnv = originalEnv;
        SqliteService.setDbForTest(null);
        await db.close();
      }
    },
  );

  test('old server (no committed supply): honest window — no applied claim, '
      'no frame', () async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: _uid});
    await StorageService.init();
    final db = await fl04OpenDb();
    SqliteService.setDbForTest(db);
    await fl04InstallToken(int.parse(_uid));
    final originalDevice = init.deviceId;
    final originalEnv = init.currentEnv;
    final originalFeatures = AppFeatureRegistry.snapshot;
    init.deviceId = _testDeviceId;
    init.currentEnv = _testEnv;
    AppFeatureRegistry.replaceSnapshotForTest({
      ...originalFeatures,
      'e2ee': false,
    });
    await _activateManifestContract();

    final container = ProviderContainer();
    MessageRepo.setProviderContainer(container);
    final ws = WebSocketService.to;
    final channel = _FakeChannel();
    ws.channelForTest = channel;
    ws.statusForTest = SocketStatus.connected;

    // 信封与响应都无 committed_seq（旧服务端形态）。
    final adapter = _C2cOfflineAdapter(
      frames: [_frame('honest-msg-1', 1000, 1)],
    );
    HttpClient.adapterForTest = adapter;
    init.serviceContainer.put(HttpClient());
    final service = MessageOfflineService.instance;
    try {
      expect(
        await service.requestPull(source: 'honest-window', force: true),
        isTrue,
      );
      expect(adapter.acknowledged, {'honest-msg-1'});
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(channel._sink.sent, isEmpty, reason: '无 committed 供给 → 零帧');
      final rows = await db.query('device_sync_cursor');
      expect(rows, isEmpty, reason: '无 committed 供给 → 不宣称 applied');
    } finally {
      service.onDispose();
      HttpClient.adapterForTest = null;
      init.serviceContainer.clear();
      AppFeatureRegistry.replaceSnapshotForTest(originalFeatures);
      init.deviceId = originalDevice;
      init.currentEnv = originalEnv;
      SqliteService.setDbForTest(null);
      await db.close();
    }
  });
}
