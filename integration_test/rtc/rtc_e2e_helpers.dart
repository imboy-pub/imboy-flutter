// integration_test/rtc/rtc_e2e_helpers.dart
//
// LK-TEST-01 RTC 真机集成测试公共设施。
//
// 前置由 dart-define 注入；正式 strict 模式缺项必须 fail。
//   --dart-define=APP_ENV=local
//   --dart-define=API_BASE_URL_OVERRIDE=http://<后端>:<port>
//   --dart-define=WS_URL_OVERRIDE=ws://<后端>:<port>/api/v1/ws
//   --dart-define=TEST_PHONE=<账号> --dart-define=TEST_PASSWORD=<密码>
//   --dart-define=TEST_EXPECTED_UID=<本机 uid>
//   --dart-define=PEER_UID=<对端 uid>（双机用例）
//   --dart-define=LK_RTC_RUN=true（真跑开关，防误触）
//
// 账号纪律：只允许本地后端合成账号（scripts/setup_test_data 或 PG 造数），
// 严禁真实用户数据（run 20260921T101700Z 租约约束）。

import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/extension/device_ext.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/config/init.dart' show AppInitializer, currentEnv;
import 'package:imboy/config/native_environment_selection.dart';
import 'package:imboy/main.dart' as app;
import 'package:imboy/service/secure_token_storage_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/service/storage_secure.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:livekit_client/livekit_client.dart' as lk;
import 'package:package_info_plus/package_info_plus.dart';

import '../enterprise/macos_storage_isolation.dart';
import '../flows/app_launcher.dart';
import '../flows/test_utils.dart';
import 'rtc_relay_stats_judge.dart';

export '../flows/test_utils.dart'
    show flowLog, takeScreenshot, settle, installPluginErrorFilter;

/// 真跑开关：所有 RTC 真机用例默认关闭，防 CI/误触拨出真实信令。
const lkRtcRunEnabled = bool.fromEnvironment('LK_RTC_RUN', defaultValue: false);

/// 正式验收模式（Task 10 runner 注入 LK_RTC_STRICT=true；判定方式与
/// rtc_relay_realdevice_test.dart 的 `_strict` 同源）。strict 下设备/入口
/// 条件缺失不得 markTestSkipped，必须 fail（进程非零退出，skip 不得当 PASS）。
const lkRtcStrict = bool.fromEnvironment('LK_RTC_STRICT', defaultValue: false);

const lkExpectedUid = String.fromEnvironment('TEST_EXPECTED_UID');
const lkPeerUid = String.fromEnvironment('PEER_UID');
const lkMedia = String.fromEnvironment('LK_RTC_MEDIA', defaultValue: 'video');
const _fixtureToken = String.fromEnvironment('TEST_TOKEN');
const _fixtureDeviceId = String.fromEnvironment('PG30_DEVICE_ID');
const _fixtureApi = String.fromEnvironment('API_BASE_URL_OVERRIDE');
const _fixtureWs = String.fromEnvironment('WS_URL_OVERRIDE');

/// 本轮呼叫共享 msgId（A/B 侧编排对齐用；主叫生成后随 offer 信令传递，
/// 这里仅作日志关联前缀）。
String lkRunTag([String prefix = 'lktest']) =>
    '$prefix-${DateTime.now().millisecondsSinceEpoch}';

/// 所有 RTC 前置失败共用此门；开发态可 skip，验收态必须非零退出。
bool rtcSetupUnavailable(String reason, {bool strict = lkRtcStrict}) {
  if (strict) fail('STRICT RTC: $reason');
  markTestSkipped(reason);
  return false;
}

bool _requireRtcBusinessAuthorization() {
  if (!FlowConfig.allowBusinessWrites) {
    return rtcSetupUnavailable('需 TEST_ALLOW_BUSINESS_WRITES=true');
  }
  if (!FlowConfig.hasExplicitTestEnvironment) {
    return rtcSetupUnavailable('需显式 API_BASE_URL 或 APP_ENV');
  }
  if (FlowConfig.targetsProduction) {
    return rtcSetupUnavailable('生产测试需独立的精确目标与资源授权入口');
  }
  return true;
}

/// 双机前置门：strict 缺项失败；开发态 skip 不算验收通过。
/// 返回 true 表示可继续。
bool requireTwoDeviceSetup(WidgetTester tester, String caseName) {
  if (!lkRtcRunEnabled) {
    return rtcSetupUnavailable('$caseName: 需 LK_RTC_RUN=true');
  }
  if (!FlowConfig.hasCredentials && _fixtureToken.isEmpty) {
    return rtcSetupUnavailable('$caseName: 需隔离测试会话或合成账号');
  }
  if (lkExpectedUid.isEmpty) {
    return rtcSetupUnavailable('$caseName: 需 TEST_EXPECTED_UID');
  }
  if (!_requireRtcBusinessAuthorization()) return false;
  return true;
}

/// 单机用例前置门。
bool requireOneDeviceSetup(WidgetTester tester, String caseName) {
  if (!lkRtcRunEnabled) {
    return rtcSetupUnavailable('$caseName: 需 LK_RTC_RUN=true');
  }
  if (!FlowConfig.hasCredentials) {
    return rtcSetupUnavailable('$caseName: 需 TEST_PHONE/TEST_PASSWORD');
  }
  if (!_requireRtcBusinessAuthorization()) return false;
  return true;
}

/// 登录到主 shell 并回到稳定态（复用 h2 流程；已在登录态则直通）。
/// 返回 false 表示环境不可用（非 strict 下已 skip；strict 下 App 入口
/// 状态超时视为设备/入口条件缺失，直接 fail 非零退出，不返回 false）。
Future<bool> ensureLoggedInAndIdle(WidgetTester tester) async {
  const isolateLogin = bool.fromEnvironment('PG30_RTC_ISOLATED_LOGIN_STORAGE');
  if (isolateLogin && _fixtureToken.isNotEmpty) {
    fail('RTC 隔离账号登录和签名会话不可同时启用');
  }
  if (_fixtureToken.isNotEmpty) {
    await _seedLoopbackFixtureSession(tester);
    await ensureAppLaunched(
      tester,
      maxSeconds: 20,
      launch: (tester) async {
        final testErrorHandler = FlutterError.onError;
        try {
          await tester.runAsync(app.bootstrap);
        } finally {
          FlutterError.onError = testErrorHandler;
        }
      },
    );
  } else {
    if (isolateLogin) {
      final api = Uri.tryParse(_fixtureApi);
      final ws = Uri.tryParse(_fixtureWs);
      if (!Platform.isMacOS ||
          !lkRtcStrict ||
          !lkRtcRunEnabled ||
          !FlowConfig.allowBusinessWrites ||
          FlowConfig.appEnv != 'local' ||
          api == null ||
          ws == null ||
          api.scheme != 'http' ||
          api.host != '127.0.0.1' ||
          ws.scheme != 'ws' ||
          ws.host != api.host ||
          ws.port != api.port ||
          ws.path != '/api/v1/ws' ||
          FlowConfig.apiBaseUrl != _fixtureApi) {
        fail('RTC 隔离登录储存仅适用于本机隔离 Backend 的 macOS 真机测试');
      }
      final root = await tester.runAsync(isolateMacosStorage);
      if (root == null) fail('无法创建隔离的 macOS 登录储存');
      addTearDown(() async {
        try {
          try {
            await tester.pumpWidget(const SizedBox.shrink());
          } finally {
            await tester.runAsync(AppInitializer.dispose);
          }
        } finally {
          await tester.runAsync(() async {
            try {
              await SqliteService.to.close();
            } finally {
              await clearMacosStorage(root);
            }
          });
        }
      });
    }
    await ensureAppLaunched(tester, maxSeconds: 20);
  }
  if (isolateLogin &&
      (Uri.tryParse(Env().apiBaseUrl)?.origin !=
              Uri.parse(_fixtureApi).origin ||
          Uri.tryParse(Env.effectiveWsUrl ?? '') != Uri.parse(_fixtureWs))) {
    fail('RTC 隔离账号登录的 Backend 绑定与实际连接不符');
  }
  if (!await ensureBackendAvailable()) {
    return rtcSetupUnavailable('后端不可达');
  }
  await dismissRecoveryGuide(tester);
  var entryReady = false;
  for (var i = 0; i < 90 && !entryReady; i++) {
    await dismissUpgradeDialog(tester);
    await _returnToPersonalWorkspaceIfNeeded(tester);
    entryReady =
        isOnLoginPage(tester) ||
        isOnWelcomePage(tester) ||
        isOnMainShell(tester);
    if (!entryReady) {
      await Future<void>.delayed(const Duration(seconds: 1));
      await tester.pump(const Duration(milliseconds: 300));
    }
  }
  if (!entryReady) {
    if (lkRtcStrict) {
      fail(
        'STRICT 模式（正式验收 runner）：App 入口状态超时，'
        '设备/入口条件缺失不得跳过，必须非零退出',
      );
    }
    markTestSkipped('App 入口状态超时，跳过');
    return false;
  }
  var loginDone = UserRepoLocal.to.isLoggedIn;
  if (_fixtureToken.isNotEmpty && !loginDone) {
    fail('隔离签名会话未加载');
  }
  for (var round = 0; round < 6 && !loginDone; round++) {
    if (isOnWelcomePage(tester)) {
      await leaveWelcomePage(tester);
      for (var i = 0; i < 90; i++) {
        if (isOnLoginPage(tester)) break;
        await Future<void>.delayed(const Duration(milliseconds: 500));
        await tester.pump(const Duration(milliseconds: 200));
      }
    }
    if (isOnLoginPage(tester)) {
      await dismissUpgradeDialog(tester);
      final ok = await performLogin(
        tester,
        phone: FlowConfig.testPhone,
        password: FlowConfig.testPassword,
      );
      if (ok) loginDone = true;
    }
    if (!loginDone) {
      await Future<void>.delayed(const Duration(seconds: 2));
      await settle(tester, maxSeconds: 2);
    }
  }
  if (!loginDone) {
    fail('登录失败：检查 TEST_PHONE/TEST_PASSWORD 与后端可用性');
  }
  await settle(tester, maxSeconds: 3);
  await _returnToPersonalWorkspaceIfNeeded(tester);
  // 登录后可能弹出 E2EE 恢复指南/升级框，统一清障。
  await dismissRecoveryGuide(tester);
  await dismissUpgradeDialog(tester);
  await settle(tester, maxSeconds: 2);
  return true;
}

Future<void> _seedLoopbackFixtureSession(WidgetTester tester) async {
  final api = Uri.parse(_fixtureApi);
  final ws = Uri.parse(_fixtureWs);
  if (!lkRtcRunEnabled ||
      !FlowConfig.allowBusinessWrites ||
      FlowConfig.appEnv != 'local' ||
      FlowConfig.apiBaseUrl != _fixtureApi ||
      api.scheme != 'http' ||
      ws.scheme != 'ws' ||
      api.host != '127.0.0.1' ||
      ws.host != api.host ||
      ws.port != api.port ||
      ws.path != '/api/v1/ws' ||
      lkExpectedUid.isEmpty ||
      _fixtureDeviceId.isEmpty) {
    fail('隔离签名会话仅允许同一 loopback Backend 的 API 和 WebSocket');
  }
  if (await DeviceExt.did != _fixtureDeviceId) {
    fail('隔离签名会话与当前设备身份不符');
  }
  if (Platform.isMacOS &&
      const bool.fromEnvironment('PG30_ISOLATED_MACOS_KEYCHAIN')) {
    final package = await PackageInfo.fromPlatform();
    if (package.packageName != 'pub.imboy.app.pg30rtcqa') {
      fail('需要独立的 PG30 macOS 测试包');
    }
    final root = await tester.runAsync(
      () => isolateMacosStorage(usesDataProtectionKeychain: false),
    );
    if (root == null) fail('无法创建独立 macOS 测试存储');
    addTearDown(() async {
      try {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.runAsync(AppInitializer.dispose);
      } finally {
        await tester.runAsync(() async {
          try {
            await SqliteService.to.close();
          } finally {
            await clearMacosStorage(root);
          }
        });
      }
    });
  }
  await StorageService.init();
  final storage = StorageService.to;
  final previousEnv = storage.getString('env');
  if (storage.getString(Keys.currentUid).isNotEmpty ||
      StorageService.getMap(Keys.currentUser).isNotEmpty ||
      (await SecureTokenStorageService.getToken()).isNotEmpty ||
      (await SecureTokenStorageService.getRefreshToken()).isNotEmpty ||
      NativeEnvironmentSelection.credentialCleanupPending ||
      (previousEnv.isNotEmpty && previousEnv != 'local')) {
    fail('签名测试会话需要干净的独立 App 数据目录');
  }
  addTearDown(() async {
    await SecureTokenStorageService.clear();
    await storage.persistPreference(() => storage.remove(Keys.currentUid));
    await storage.persistPreference(() => storage.remove(Keys.currentUser));
    if (previousEnv.isEmpty) {
      await storage.persistPreference(() => storage.remove('env'));
    }
  });
  final environment = await NativeEnvironmentSelection.apply(
    buildEnvironment: 'local',
    native: true,
    clearConfiguration: (_, _) async => fail('拒绝切换持久化测试环境'),
  );
  if (environment != 'local') {
    fail('当前 App 环境选择与隔离签名会话不符');
  }
  currentEnv = environment;
  if (Uri.tryParse(Env().apiBaseUrl)?.origin != api.origin ||
      Uri.tryParse(Env.effectiveWsUrl ?? '') != ws) {
    fail('应用生效的 Backend 地址与隔离签名会话不符');
  }
  await storage.persistPreference(
    () => StorageService.setMap(Keys.currentUser, {
      'id': lkExpectedUid,
      'user_id': lkExpectedUid,
      'account': 'pg30-rtc-fixture',
      'nickname': 'PG30 RTC',
      'setting': <String, dynamic>{},
    }),
  );
  await SecureTokenStorageService.saveToken(_fixtureToken);
  await storage.persistPreference(
    () => storage.setString(Keys.currentUid, lkExpectedUid),
  );
  if (Platform.isMacOS &&
      const bool.fromEnvironment('PG30_ISOLATED_MACOS_KEYCHAIN')) {
    final inventory = await StorageSecureService.to.readAll();
    if (!inventory.containsValue(_fixtureToken)) {
      fail('隔离 Keychain 未读回测试会话');
    }
    flowLog('macOS 隔离 Keychain 清点已读回测试会话');
  }
}

Future<void> _returnToPersonalWorkspaceIfNeeded(WidgetTester tester) async {
  final entry = find.byKey(const Key('workspace-return-personal-entry'));
  if (!tester.any(entry)) return;
  flowLog('[RTC] 企业工作区为空，切换到个人');
  await tester.tap(entry);
  await settle(tester, maxSeconds: 3);
}

/// 轮询直到条件成立或超时。返回是否成立。
Future<bool> pollUntil(
  FutureOr<bool> Function() cond, {
  WidgetTester? tester,
  Duration timeout = const Duration(seconds: 30),
  Duration interval = const Duration(milliseconds: 500),
  void Function(String progress)? onTick,
}) async {
  final deadline = DateTime.now().add(timeout);
  while (DateTime.now().isBefore(deadline)) {
    if (await cond()) return true;
    if (tester == null) {
      await Future<void>.delayed(interval);
    } else {
      await tester.pump(interval);
    }
    final remain = deadline.difference(DateTime.now()).inSeconds;
    onTick?.call('remain=${remain}s');
  }
  return cond();
}

/// 等待与通话类型匹配的真实媒体。视频不仅要求 camera publication/track，
/// 还要求本端已编码发送且远端已收到并解码出非零尺寸的视频帧。
Future<bool> waitForExpectedRtcMedia(
  lk.Room room, {
  required String media,
  required WidgetTester tester,
  Duration timeout = const Duration(seconds: 45),
  bool requireFrameGrowth = false,
  int growthIntervals = 1,
  Future<void> Function()? observe,
}) async {
  final deadline = DateTime.now().add(timeout);
  var nextLogAt = DateTime.fromMillisecondsSinceEpoch(0);
  ({Object? local, Object? remote, num sent, num decoded})? baseline;
  final interval = Stopwatch();
  var completed = 0;
  while (DateTime.now().isBefore(deadline)) {
    if (observe != null) await observe();
    if (media == 'audio') {
      final ready = room.remoteParticipants.values.any(
        (participant) => participant.audioTrackPublications.any(
          (publication) =>
              publication.subscribed &&
              !publication.muted &&
              publication.track is lk.RemoteAudioTrack,
        ),
      );
      if (ready) return true;
    } else {
      final localTrack = room.localParticipant?.videoTrackPublications
          .where(
            (publication) =>
                publication.source == lk.TrackSource.camera &&
                !publication.muted &&
                publication.track is lk.LocalVideoTrack,
          )
          .map((publication) => publication.track as lk.LocalVideoTrack)
          .firstOrNull;
      final remotePublication = room.remoteParticipants.values
          .expand((participant) => participant.videoTrackPublications)
          .where(
            (publication) =>
                publication.source == lk.TrackSource.camera &&
                publication.subscribed &&
                !publication.muted &&
                publication.track is lk.RemoteVideoTrack,
          )
          .firstOrNull;
      final remoteTrack = remotePublication?.track;

      final senderStats = await localTrack?.getSenderStats() ?? const [];
      final receiverStats = await remoteTrack?.getReceiverStats();
      final localReady = senderStats.any(
        (stats) =>
            (stats.bytesSent ?? 0) > 0 &&
            (stats.framesSent ?? 0) > 0 &&
            (stats.frameWidth ?? 0) > 0 &&
            (stats.frameHeight ?? 0) > 0,
      );
      final remoteReady =
          (receiverStats?.bytesReceived ?? 0) > 0 &&
          (receiverStats?.framesReceived ?? 0) > 0 &&
          (receiverStats?.framesDecoded ?? 0) > 0 &&
          (receiverStats?.frameWidth ?? 0) > 0 &&
          (receiverStats?.frameHeight ?? 0) > 0;
      final sent = senderStats.fold<num>(
        0,
        (total, stats) => total + (stats.framesSent ?? 0),
      );
      final decoded = receiverStats?.framesDecoded ?? 0;
      if (requireFrameGrowth) {
        final first = baseline;
        if (first != null && interval.elapsed >= const Duration(seconds: 5)) {
          flowLog('[RTC][VIDEO] stalled sent=$sent decoded=$decoded');
          return false;
        }
        if (localReady && remoteReady) {
          if (first == null ||
              !identical(first.local, localTrack) ||
              !identical(first.remote, remoteTrack)) {
            completed = 0;
          } else if (interval.elapsed >= const Duration(seconds: 2) &&
              sent > first.sent &&
              decoded > first.decoded) {
            completed++;
          } else {
            await tester.pump(const Duration(milliseconds: 500));
            continue;
          }
          baseline = (
            local: localTrack,
            remote: remoteTrack,
            sent: sent,
            decoded: decoded,
          );
          interval
            ..reset()
            ..start();
          flowLog(
            '[RTC][VIDEO] interval=$completed sent=$sent decoded=$decoded',
          );
        }
      }
      if (localReady &&
          remoteReady &&
          (!requireFrameGrowth || completed >= growthIntervals)) {
        flowLog(
          '[RTC][VIDEO] local sender=${_senderStats(senderStats)}; '
          'remote receiver=${_receiverStats(receiverStats)}',
        );
        return true;
      }

      if (DateTime.now().isAfter(nextLogAt)) {
        flowLog(
          '[RTC][VIDEO] publications=${_publicationSnapshot(room)}; '
          'local sender=${_senderStats(senderStats)}; '
          'remote receiver=${_receiverStats(receiverStats)}',
        );
        nextLogAt = DateTime.now().add(const Duration(seconds: 5));
      }
    }
    await tester.pump(const Duration(milliseconds: 500));
  }
  flowLog('[RTC][MEDIA][FAIL] ${_publicationSnapshot(room)}');
  return false;
}

Future<void> verifyRtcMediaDuringStop(
  lk.Room room,
  WidgetTester tester, {
  Future<void> Function()? observe,
}) async {
  if (!const bool.fromEnvironment('PG30_RTC_MEDIA_DURING_STOP')) return;
  flowLog('[RTC][PG_STOP] READY');
  flowLog('[RTC][PG_STOP] SAMPLE');
  expect(
    await waitForExpectedRtcMedia(
      room,
      media: 'video',
      tester: tester,
      timeout: const Duration(seconds: 36),
      requireFrameGrowth: true,
      growthIntervals: 9,
      observe: observe,
    ),
    isTrue,
    reason: '停库取样期间必须继续发送并解码新视频帧',
  );
  expect(
    await waitForExpectedRtcMedia(
      room,
      media: 'audio',
      tester: tester,
      observe: observe,
    ),
    isTrue,
  );
  await verifyRtcMediaRelay(room, tester, observe: observe);
  flowLog('[RTC][PG_STOP] VERIFIED');
}

String _publicationSnapshot(lk.Room room) {
  final local =
      room.localParticipant?.trackPublications.values
          .map(
            (publication) =>
                'local(kind=${publication.kind},source=${publication.source},'
                'muted=${publication.muted},track=${publication.track.runtimeType})',
          )
          .join(', ') ??
      'local(none)';
  final remote = room.remoteParticipants.values
      .expand((participant) => participant.trackPublications.values)
      .map(
        (publication) =>
            'remote(kind=${publication.kind},source=${publication.source},'
            'muted=${publication.muted},subscribed=${publication.subscribed},'
            'track=${publication.track.runtimeType})',
      )
      .join(', ');
  return '$local; ${remote.isEmpty ? 'remote(none)' : remote}';
}

String _senderStats(Iterable<dynamic> stats) => stats
    .map(
      (item) =>
          'bytes=${item.bytesSent},frames=${item.framesSent},'
          'size=${item.frameWidth}x${item.frameHeight},fps=${item.framesPerSecond}',
    )
    .join('|');

String _receiverStats(dynamic stats) =>
    'bytes=${stats?.bytesReceived},received=${stats?.framesReceived},'
    'decoded=${stats?.framesDecoded},'
    'size=${stats?.frameWidth}x${stats?.frameHeight},fps=${stats?.framesPerSecond}';

const lkRtcRequireMediaRelay = bool.fromEnvironment(
  'LK_RTC_REQUIRE_MEDIA_RELAY',
);
const lkRtcRelayOptions = lk.ConnectOptions(
  rtcConfiguration: lk.RTCConfiguration(
    iceTransportPolicy: lk.RTCIceTransportPolicy.relay,
  ),
);

/// The media matrix uses actual selected pairs from the room carrying tracks.
Future<void> verifyRtcMediaRelay(
  lk.Room room,
  WidgetTester tester, {
  Future<void> Function()? observe,
}) async {
  if (!lkRtcRequireMediaRelay) return;

  FrameVerdict? latest;
  final passed = await pollUntil(
    () async {
      if (observe != null) await observe();
      final frame = await sampleRtcRelayFrame(room);
      latest = evaluateFrame(frame, requireTls: false);
      return latest!.isPass;
    },
    tester: tester,
    timeout: const Duration(seconds: 20),
  );
  final verdict = latest;
  final roles = verdict?.relayByPc.map(
    (role, result) => MapEntry(role, result.verdict),
  );
  final types = verdict?.relayByPc.map(
    (role, result) => MapEntry(role, result.evidence['local_candidate_type']),
  );
  flowLog('[media-relay] selected local types=$types');
  flowLog('[media-relay] result=${verdict?.aggregateRelay} local_pc=$roles');
  expect(passed, isTrue, reason: '本端实际媒体连接未证明使用 TURN relay');
}

/// 采样 publisher/subscriber 两条 pc 的 getStats 快照。
/// 采不到（pc 未建立/对象缺失/getStats 抛错）记 missing 原因，不编造。
Future<StatsPollFrame> sampleRtcRelayFrame(lk.Room room) async {
  final collectedAt = DateTime.now();
  // ignore: invalid_use_of_internal_member
  final engine = room.engine;
  final samples = <PcStatsSample>[];

  Future<void> sampleOne(String role, Object? transport) async {
    if (transport == null) {
      samples.add(
        PcStatsSample.unavailable(
          pcRole: role,
          sampledAt: collectedAt,
          reason: 'transport not established yet',
        ),
      );
      return;
    }
    final pc = (transport as dynamic).pc as dynamic;
    if (pc == null) {
      samples.add(
        PcStatsSample.unavailable(
          pcRole: role,
          sampledAt: collectedAt,
          reason: 'peer connection object unavailable on transport',
        ),
      );
      return;
    }
    try {
      final reports = await pc.getStats() as List<dynamic>;
      samples.add(
        parseStatsReports(
          pcRole: role,
          reports: reports,
          sampledAt: collectedAt,
        ),
      );
    } catch (e) {
      samples.add(
        PcStatsSample.unavailable(
          pcRole: role,
          sampledAt: collectedAt,
          reason: 'getStats() failed: $e',
        ),
      );
    }
  }

  // engine.subscriber/publisher 为 livekit_client @internal 成员，测试显式 ignore。
  // ignore: invalid_use_of_internal_member
  await sampleOne('subscriber', engine.subscriber);
  // ignore: invalid_use_of_internal_member
  await sampleOne('publisher', engine.publisher);
  return StatsPollFrame(collectedAt: collectedAt, pcSamples: samples);
}
