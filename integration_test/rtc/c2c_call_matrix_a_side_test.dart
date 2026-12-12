// integration_test/rtc/c2c_call_matrix_a_side_test.dart
//
// LK-TEST-01 · c2c 语音/视频呼叫矩阵 · 主叫 A 侧（真机）。
//
// 链路：A 登录 → 驱动 P2pCallScreenNotifier 发 offer 信令（真实 WS 发送）→
// 收 B ringing → 收 B answer → connect(joinRoom kind=c2c → LiveKit Room)→
// 双端媒体到达（remote track 订阅）→ 静音/摄像头切换 → 挂断 → 资源释放。
//
// 编排：先起 B 侧（c2c_call_matrix_b_side_test.dart），再起本测试。
// 运行（真机 A，示例 Android）：
//   flutter test integration_test/rtc/c2c_call_matrix_a_side_test.dart \
//     -d XWE6R19916004085 \
//     --dart-define=APP_ENV=local \
//     --dart-define=API_BASE_URL_OVERRIDE=http://192.168.x.x:19880 \
//     --dart-define=WS_URL_OVERRIDE=ws://192.168.x.x:19880/api/v1/ws \
//     --dart-define=TEST_PHONE=<A账号> --dart-define=TEST_PASSWORD=<A密码> \
//     --dart-define=TEST_EXPECTED_UID=<A uid> --dart-define=PEER_UID=<B uid> \
//     --dart-define=LK_RTC_MEDIA=video --dart-define=LK_RTC_RUN=true
//
// 前置：两台真机（Android XWE6R19916004085 / iPhone 00008140-...，任一不在线
// 则整组标 BLOCKED_DEVICE）；后端为本地 imboy 节点 + 本地 LiveKit（rtc_e2e_test.sh
// KEEP=1 产出）；A/B 为本地合成账号且互为好友。

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/webrtc/func.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_screen_page.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_screen_provider.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_state_machine.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/store/model/contact_model.dart';
import 'package:integration_test/integration_test.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:livekit_client/livekit_client.dart' as lk;

import 'pg30_bound_observer.dart';
import 'pg30_rtc_history_scope.dart';
import 'rtc_e2e_helpers.dart';

const _outgoingDelay = int.fromEnvironment(
  'PG30_OUTGOING_DELAY_SEC',
  defaultValue: 30,
);

const _connectedHoldSeconds = int.fromEnvironment(
  'TEST_C2C_CONNECTED_HOLD_SECONDS',
);

/// 与 B 侧的 LK_RTC_B_CASE 对齐：decline 时被叫拒接回 busy，
/// A 侧不得按接通/媒体路径断言。
const _bCase = String.fromEnvironment('LK_RTC_B_CASE', defaultValue: 'accept');

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'c2c 呼叫矩阵 A 侧: 呼出→响铃→接通→媒体→静音/翻转→挂断释放',
    (tester) async {
      if (pg30BoundRun.isNotEmpty) {
        expect(lkRtcStrict, isTrue);
        expect(lkMedia, 'video');
        expect(lkRtcRequireMediaRelay, isTrue);
        expect(
          const bool.fromEnvironment('PG30_RTC_MEDIA_DURING_STOP'),
          isTrue,
        );
        expect(_bCase, 'accept');
        expect(_outgoingDelay, inInclusiveRange(0, 2100));
      }
      await preparePg30RtcHistoryScope(tester, calleeCase: _bCase);
      if (!requireTwoDeviceSetup(tester, 'c2c-a-side')) return;
      if (lkPeerUid.isEmpty) {
        rtcSetupUnavailable('c2c-a-side: 需 PEER_UID');
        return;
      }
      installPluginErrorFilter();
      final media = lkMedia == 'audio' ? 'audio' : 'video';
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
        final delay = Stopwatch()..start();
        flowLog('PG30_BOUND_OUTGOING_WAIT $_outgoingDelay');
        while (delay.elapsed < const Duration(seconds: _outgoingDelay)) {
          await observer.sample();
          await tester.pump(const Duration(milliseconds: 500));
        }
        expect(WebSocketService.to.status == SocketStatus.connected, isTrue);
        flowLog('PG30_BOUND_OUTGOING_START $pg30BoundRun');
      }

      final app = find.byType(MaterialApp);
      final container = ProviderScope.containerOf(tester.element(app));
      // autoDispose provider：App 内部通常有全局监听保活；显式 listen 双保险。
      final keepAlive = container.listen(p2pCallScreenProvider, (_, _) {});
      if (observer != null) addTearDown(keepAlive.close);

      // ── 1. 从真实通话页呼出：页面负责 offer/信令订阅/joinRoom ───────
      await openCallScreen(
        tester.element(app),
        ContactModel(peerId: int.parse(lkPeerUid), nickname: 'RTC B'),
        {'media': media},
        caller: true,
      );
      final callPage = find.byType(P2pCallScreenPage);
      final pageOpened = await pollUntil(
        () async {
          await observer?.sample();
          return tester.any(callPage);
        },
        tester: tester,
        timeout: const Duration(seconds: 15),
      );
      expect(pageOpened, isTrue, reason: '主叫通话页未打开');
      final notifier = container.read(p2pCallScreenProvider.notifier);
      if (lkRtcRequireMediaRelay) {
        notifier.roomConnectOptionsOverride = lkRtcRelayOptions;
        addTearDown(() async {
          notifier.roomConnectOptionsOverride = null;
          await notifier.releaseMedia();
        });
      }
      flowLog('[A] 真实通话页已打开 media=$media msgId=${notifier.msgId}');

      if (_bCase == 'decline') {
        // ── decline 路径：被叫拒接 → busy 终态 → 通话页自动收尾 ─────────
        // 断言只认终态收尾（页面关闭 + room 未建），不与 ringing 断言耦合：
        // 拒接够快时 busy 可在 ringing 状态可观测之前到达并直接收尾。
        final busyClosed = await pollUntil(
          () => !tester.any(callPage) && notifier.room == null,
          tester: tester,
          timeout: const Duration(seconds: 60),
        );
        expect(busyClosed, isTrue, reason: '未收到 B 的 busy 或通话页未收尾');
        flowLog('[A] 已收到 busy（拒接），通话页与 room 已收尾');
        // busy 同为事件总线异步派发的对端回流；给本地记录收敛留出时间。
        await Future<void>.delayed(const Duration(milliseconds: 800));
        await tester.pump();
        await takeScreenshot(tester, 'lk_a_call_declined');
        return;
      }

      if (_bCase == 'noanswer') {
        // ── noanswer 路径（CALL-06/07）：对端不接或完全离线 ─────────────
        // B 在线不接：B 回 ringing 后无人 answer，answerTimer 兜底；
        // B 完全离线：连 ringing 都没有，同样由 answerTimer 收尾。
        // 断言：answerTimer 到点后通话页收尾、room 未建、无残留。
        final timedOut = await pollUntil(
          () => !tester.any(callPage) && notifier.room == null,
          tester: tester,
          // answerTimer 上限 + ringing 窗口 + 收尾延迟，取 150s 安全界
          timeout: const Duration(seconds: 150),
        );
        expect(timedOut, isTrue, reason: '对端未接听时超时收尾未完成（页/room 残留）');
        flowLog('[A] 无人接听超时收尾完成（CALL-06/07）');
        // 给 bye/记录收敛留派发窗口（与挂断路径同理）
        await Future<void>.delayed(const Duration(milliseconds: 1200));
        await tester.pump();
        await takeScreenshot(tester, 'lk_a_call_noanswer');
        return;
      }

      // ── 2. 等 B ringing（真实 WS 回流；超时 45s）─────────────────────────
      var okRinging = await pollUntil(
        () async {
          final ringing =
              container.read(p2pCallScreenProvider).callStatus.phase ==
              CallPhase.ringing;
          await observer?.sample();
          return ringing;
        },
        tester: tester,
        timeout: const Duration(seconds: 45),
      );
      expect(okRinging, isTrue, reason: '未收到 B 侧 ringing 信令');
      flowLog('[A] 已收到 B 侧 ringing');

      if (_bCase == 'cancel') {
        // Give the isolated outage controller time to stop PostgreSQL.
        await Future<void>.delayed(const Duration(seconds: 8));
        final cancel = find.byIcon(CupertinoIcons.phone_down_fill);
        expect(tester.any(cancel), isTrue, reason: '响铃时取消按钮不可用');
        await tester.tap(cancel.last);
        expect(
          await pollUntil(
            () => !tester.any(callPage) && notifier.room == null,
            tester: tester,
            timeout: const Duration(seconds: 15),
          ),
          isTrue,
          reason: '主叫取消后通话页或房间仍在',
        );
        flowLog('[A] 主叫取消已收尾');
        await Future<void>.delayed(const Duration(milliseconds: 1200));
        await tester.pump();
        return;
      }

      // ── 3. 等 B answer 后由页面自动 joinRoom 并进入 connected ────────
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
        timeout: const Duration(seconds: 120),
      );
      expect(
        okConnected,
        isTrue,
        reason: 'B 未接听或双方未进入同一 LiveKit C2C Room（120s）',
      );
      flowLog('[A] answer 已收到，LiveKit Room 已接通');

      // ── 4. 媒体到达：远端 track 订阅（B 侧也会 publish）──────────────────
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
            media: media,
            tester: tester,
            requireFrameGrowth: lkRtcRequireMediaRelay && media == 'video',
            growthIntervals: 5,
            observe: observer?.sample,
          );
      if (remoteTrackSeen) {
        flowLog('[A][PASS] $media 媒体已真实发送并到达');
      } else {
        fail(
          '$media 媒体未真实到达（视频必须有 camera track、发送帧、接收帧与非零尺寸；'
          '不得以任意 publication 计绿）',
        );
      }
      flowLog('[A] connected=$okConnected remoteTrack=$remoteTrackSeen');
      if (lkRtcRequireMediaRelay && media == 'video') {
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
        flowLog('[A][PASS] 同一房间远端音轨已订阅');
        await verifyRtcMediaDuringStop(room, tester, observe: observer?.sample);
      }
      await verifyRtcMediaRelay(room, tester, observe: observer?.sample);
      await takeScreenshot(tester, 'lk_a_call_connected');
      if (_connectedHoldSeconds > 0) {
        flowLog('[A][READY] 通话页保持 ${_connectedHoldSeconds}s 供人工观察');
        if (observer == null) {
          await Future<void>.delayed(Duration(seconds: _connectedHoldSeconds));
          await tester.pump();
        } else {
          final hold = Stopwatch()..start();
          while (hold.elapsed < Duration(seconds: _connectedHoldSeconds)) {
            await observer.sample();
            await tester.pump(const Duration(milliseconds: 500));
          }
        }
      }

      // ── 5. 静音 / 摄像头切换（状态断言 + 不抛错）─────────────────────────
      await notifier.turnMicrophone();
      expect(
        container.read(p2pCallScreenProvider).micOff,
        isTrue,
        reason: '静音后 micOff 应为 true',
      );
      await notifier.turnMicrophone();
      expect(
        container.read(p2pCallScreenProvider).micOff,
        isFalse,
        reason: '取消静音后 micOff 应为 false',
      );
      if (media == 'video') {
        final before = container.read(p2pCallScreenProvider).isFrontCamera;
        await notifier.switchCamera();
        expect(
          container.read(p2pCallScreenProvider).isFrontCamera != before,
          isTrue,
          reason: '前后摄像头切换应翻转 isFrontCamera',
        );
        await notifier.turnCamera();
        expect(
          container.read(p2pCallScreenProvider).cameraOff,
          isTrue,
          reason: '关闭摄像头后 cameraOff 应为 true',
        );
        await notifier.turnCamera();
      }

      // ── 6. 挂断 → 资源释放────────────────────────────────────────────────
      final hangup = find.byIcon(CupertinoIcons.phone_down_fill);
      expect(tester.any(hangup), isTrue, reason: '通话页挂断按钮不可用');
      await tester.tap(hangup.last);
      final released = await pollUntil(
        () async {
          await observer?.sample();
          return !tester.any(callPage) && notifier.room == null;
        },
        tester: tester,
        timeout: const Duration(seconds: 15),
      );
      expect(released, isTrue, reason: '挂断后通话页与 LiveKit Room 必须释放');
      flowLog('[A] 挂断完成，room 已释放');
      // bye 经事件总线异步派发（fire → 微任务 → outbox gate → WS 写入），
      // 实测真机上在 pollUntil 返回之后才落到 socket；测试进程随即退出会
      // 截断这条链，对端将等不到 bye。给终态信令留出派发时间再收尾。
      await Future<void>.delayed(const Duration(milliseconds: 1200));
      await tester.pump();
      flowLog('[A] bye 派发窗口已保留');
      await recordPg30RtcHistoryReceipt(
        tester,
        callId: expectedId,
        caller: true,
      );
      await takeScreenshot(tester, 'lk_a_call_ended');
      if (observer != null) await observer.finish(tester);
    },
    timeout: pg30BoundRun.isEmpty
        ? const Timeout(Duration(minutes: 6))
        : const Timeout(Duration(minutes: 80)),
  );
}
