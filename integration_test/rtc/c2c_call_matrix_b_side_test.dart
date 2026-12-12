// integration_test/rtc/c2c_call_matrix_b_side_test.dart
//
// LK-TEST-01 · c2c 语音/视频呼叫矩阵 · 被叫 B 侧（真机）。
//
// 链路：B 登录并保持 WS 在线 → 等 A 的 offer（来电全屏 IncomingCallView）→
// 接听（answer 信令 + joinRoom c2c）→ 双端媒体到达（remote track）→
// 等 A 挂断（bye）→ 资源释放。覆盖：被叫拒绝（第二用例）与晚到信令
// 容忍（重复 answer 幂等在 A 侧由 provider 闩保证，本侧验证 accept 后
// 通话页稳定）。
//
// 编排：先起本测试（B 侧等待来电），再起 A 侧。
// 运行（真机 B）：
//   flutter test integration_test/rtc/c2c_call_matrix_b_side_test.dart \
//     -d <B serial> --dart-define=APP_ENV=local \
//     --dart-define=API_BASE_URL_OVERRIDE=http://192.168.x.x:19880 \
//     --dart-define=WS_URL_OVERRIDE=ws://192.168.x.x:19880/api/v1/ws \
//     --dart-define=TEST_PHONE=<B账号> --dart-define=TEST_PASSWORD=<B密码> \
//     --dart-define=TEST_EXPECTED_UID=<B uid> --dart-define=PEER_UID=<A uid> \
//     --dart-define=LK_RTC_MEDIA=video --dart-define=LK_RTC_RUN=true \
//     --dart-define=LK_RTC_B_CASE=accept   # accept | decline
//
// 前置：两台真机；A/B 本地合成账号互为好友；后端+LiveKit 为
// rtc_e2e_test.sh KEEP=1 产物。任一设备不在线 → BLOCKED_DEVICE。

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/chat/p2p_call_screen/incoming_call_view.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_screen_page.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_screen_provider.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_state_machine.dart';
import 'package:imboy/service/websocket.dart';
import 'package:integration_test/integration_test.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:livekit_client/livekit_client.dart' as lk;

import 'pg30_bound_observer.dart';
import 'pg30_rtc_history_scope.dart';
import 'rtc_e2e_helpers.dart';

const _bCase = String.fromEnvironment('LK_RTC_B_CASE', defaultValue: 'accept');
const _incomingHoldSeconds = int.fromEnvironment(
  'TEST_C2C_INCOMING_HOLD_SECONDS',
);

// A ages the message leases before calling. B must wait without opening a
// second SQLCipher observer for the other account.
const _callerDelay = int.fromEnvironment('PG30_OUTGOING_DELAY_SEC');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'c2c 呼叫矩阵 B 侧: 来电→接听/拒绝→媒体/信令回收',
    (tester) async {
      expect(_callerDelay, inInclusiveRange(0, 2100));
      if (pg30BoundRun.isNotEmpty || _callerDelay > 0) {
        expect(lkRtcStrict, isTrue);
        expect(lkMedia, 'video');
        expect(lkRtcRequireMediaRelay, isTrue);
        expect(
          const bool.fromEnvironment('PG30_RTC_MEDIA_DURING_STOP'),
          isTrue,
        );
        expect(_bCase, 'accept');
        expect(_incomingHoldSeconds, 0);
      }
      await preparePg30RtcHistoryScope(tester, calleeCase: _bCase);
      if (!requireTwoDeviceSetup(tester, 'c2c-b-side')) return;
      if (lkPeerUid.isEmpty) {
        rtcSetupUnavailable('c2c-b-side: 需 PEER_UID');
        return;
      }
      installPluginErrorFilter();
      if (!await ensureLoggedInAndIdle(tester)) return;
      verifyPg30RtcHistoryEndpoint();

      final actualUid = UserRepoLocal.to.currentUid;
      if (actualUid != lkExpectedUid) {
        fail('本机 uid=$actualUid 与 TEST_EXPECTED_UID=$lkExpectedUid 不符');
      }

      Pg30BoundObserver? observer;
      if (pg30BoundRun.isNotEmpty) {
        expect(
          await pollUntil(
            () => WebSocketService.to.status == SocketStatus.connected,
            tester: tester,
            timeout: const Duration(seconds: 45),
          ),
          isTrue,
        );
        observer = Pg30BoundObserver();
      }

      // ── 1. 等来电（IncomingCallView 由真实 WS offer 触发，60s 铃窗）──────
      final incoming = find.byType(IncomingCallView);
      var okIncoming = await pollUntil(
        () async {
          await observer?.sample();
          return tester.any(incoming);
        },
        tester: tester,
        timeout: observer == null
            ? const Duration(seconds: 420 + _callerDelay)
            : const Duration(minutes: 35),
        onTick: (p) => flowLog('[B] 等待来电…$p'),
      );
      expect(okIncoming, isTrue, reason: '未收到 A 的来电（offer 信令未达）');

      if (_bCase == 'cancel') {
        flowLog('[B][READY] 等待主叫取消');
        expect(
          await pollUntil(
            () => !tester.any(incoming),
            tester: tester,
            timeout: const Duration(seconds: 25),
          ),
          isTrue,
          reason: '主叫取消后来电页未关闭',
        );
        flowLog('[B] 主叫取消后来电页已关闭');
        return;
      }
      if (_incomingHoldSeconds > 0) {
        flowLog('[B][READY] 来电页保持 ${_incomingHoldSeconds}s 供人工观察');
        await Future<void>.delayed(Duration(seconds: _incomingHoldSeconds));
        await tester.pump();
      }

      if (_bCase == 'decline') {
        // ── 拒绝路径：tap 拒绝 → 弹窗关闭 → A 侧应收到 busy ────────────────
        final declineBtn = find.descendant(
          of: incoming,
          matching: find.byIcon(CupertinoIcons.phone_down_circle_fill),
        );
        if (!tester.any(declineBtn)) {
          fail('来电视图拒绝按钮不存在');
        }
        await tester.tap(declineBtn);
        await settle(tester, maxSeconds: 3);
        var closed = await pollUntil(
          () => !tester.any(incoming),
          tester: tester,
          timeout: const Duration(seconds: 10),
        );
        expect(closed, isTrue, reason: '拒绝后来电视图应关闭');
        flowLog('[B] 已拒绝（busy 信令已发）');
        return;
      }

      if (_bCase == 'noanswer') {
        // ── 不接路径（CALL-06）：保持来电页直到 60s 铃窗超时自动收尾 ──────
        // 来电页 gTimer（CallTimeoutConfig 60s）到点自动 pop 并收敛记录；
        // 本分支只断言"超时后来电页已关闭"，不点任何按钮。
        final timedOut = await pollUntil(
          () => !tester.any(incoming),
          tester: tester,
          // 60s 铃窗 + 收尾余量
          timeout: const Duration(seconds: 90),
        );
        expect(timedOut, isTrue, reason: '来电页未在铃窗超时后自动关闭');
        flowLog('[B] 来电超时自动收尾（CALL-06）');
        await Future<void>.delayed(const Duration(milliseconds: 800));
        await tester.pump();
        return;
      }

      // ── 2. 接听：tap 接听 → answer 信令 → joinRoom c2c → Room 接通 ──────
      final answerBtn = find.descendant(
        of: incoming,
        matching: find.byIcon(
          lkMedia == 'audio' ? CupertinoIcons.phone : CupertinoIcons.videocam,
        ),
      );
      if (!tester.any(answerBtn)) {
        fail('来电视图接听按钮不存在');
      }
      final container = ProviderScope.containerOf(
        tester.element(find.byType(MaterialApp)),
      );
      // autoDispose provider：App 内部通常有全局监听保活；显式 listen 双保险。
      final keepAlive = container.listen(p2pCallScreenProvider, (_, _) {});
      if (observer != null) addTearDown(keepAlive.close);
      final notifier = container.read(p2pCallScreenProvider.notifier);
      if (lkRtcRequireMediaRelay) {
        notifier.roomConnectOptionsOverride = lkRtcRelayOptions;
        addTearDown(() async {
          notifier.roomConnectOptionsOverride = null;
          await notifier.releaseMedia();
        });
      }

      await tester.tap(answerBtn.last);
      await tester.pump(const Duration(milliseconds: 500));

      final callPage = find.byType(P2pCallScreenPage);
      final accepted = await pollUntil(
        () async {
          await observer?.sample();
          return !tester.any(incoming) && tester.any(callPage);
        },
        tester: tester,
        timeout: const Duration(seconds: 15),
      );
      expect(accepted, isTrue, reason: '点击接听后未进入真实通话页');
      flowLog('[B] 来电已接听，真实通话页已打开');

      final expectedId = notifier.msgId;
      expect(expectedId, isNotEmpty);
      var okConnected = await pollUntil(
        () async {
          await observer?.sample();
          return notifier.msgId == expectedId &&
              container.read(p2pCallScreenProvider).connected &&
              container.read(p2pCallScreenProvider).callStatus.phase ==
                  CallPhase.connected &&
              notifier.room?.connectionState == lk.ConnectionState.connected;
        },
        tester: tester,
        timeout: const Duration(seconds: 45),
        onTick: (p) => flowLog('[B] 等待媒体接通…$p'),
      );
      final roomConnected =
          notifier.room?.connectionState == lk.ConnectionState.connected;
      flowLog(
        '[B] roomConnected=$roomConnected stateConnected=${container.read(p2pCallScreenProvider).connected}',
      );
      expect(
        okConnected,
        isTrue,
        reason:
            '接听后 45s 未接通——ICE 真值 room.connectionState 必须 connected'
            '（joinRoom/LiveKit；provider 状态不单独计绿）',
      );

      // ── 3. 媒体到达：远端 track（A 的发布）───────────────────────────────
      final initialTime = container.read(p2pCallScreenProvider).callDuration;
      expect(
        await pollUntil(
          () =>
              notifier.msgId == expectedId &&
              container.read(p2pCallScreenProvider).connected &&
              container.read(p2pCallScreenProvider).callDuration != initialTime,
          tester: tester,
          timeout: const Duration(seconds: 5),
        ),
        isTrue,
        reason: '通话计时未推进',
      );
      flowLog('[RTC][TIMER] active msgId=$expectedId');
      final room = notifier.room;
      final remoteTrackSeen =
          room != null &&
          await waitForExpectedRtcMedia(
            room,
            media: lkMedia == 'audio' ? 'audio' : 'video',
            tester: tester,
            requireFrameGrowth: lkRtcRequireMediaRelay && lkMedia == 'video',
            growthIntervals: 5,
            observe: observer?.sample,
          );
      if (remoteTrackSeen) {
        flowLog('[B][PASS] $lkMedia 媒体已真实发送并到达');
      } else {
        fail(
          '$lkMedia 媒体未真实到达（视频必须有 camera track、发送帧、接收帧与非零尺寸；'
          '不得以任意 publication 计绿）',
        );
      }
      if (lkRtcRequireMediaRelay && lkMedia != 'audio') {
        expect(
          await waitForExpectedRtcMedia(
            room,
            media: 'audio',
            tester: tester,
            observe: observer?.sample,
          ),
          isTrue,
          reason: '同一视频房间必须订阅实际远端音轨',
        );
        flowLog('[B][PASS] 同一房间远端音轨已订阅');
        await verifyRtcMediaDuringStop(room, tester, observe: observer?.sample);
      }
      await verifyRtcMediaRelay(room, tester, observe: observer?.sample);
      await takeScreenshot(tester, 'lk_b_call_connected');

      // ── 4. 等 A 挂断：不覆盖页面回调，只认真实页面收尾/房间释放 ────
      var okBye = await pollUntil(
        () async {
          await observer?.sample();
          return !tester.any(callPage) && notifier.room == null;
        },
        tester: tester,
        timeout: const Duration(seconds: 120),
        onTick: (p) => flowLog('[B] 通话中…等 A 挂断 $p'),
      );
      expect(okBye, isTrue, reason: '120s 内未收到 A 的 bye 或资源未释放');
      await recordPg30RtcHistoryReceipt(
        tester,
        callId: expectedId,
        caller: false,
      );
      flowLog('[B] 收到 bye，通话页与 room 已释放');
      if (observer != null) await observer.finish(tester);
    },
    timeout: pg30BoundRun.isEmpty
        ? const Timeout(Duration(minutes: 12, seconds: _callerDelay))
        : const Timeout(Duration(minutes: 80)),
  );
}
