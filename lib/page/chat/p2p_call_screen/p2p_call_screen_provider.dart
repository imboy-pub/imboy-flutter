import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/webrtc/enum.dart';
import 'package:imboy/component/webrtc/func.dart';
import 'package:imboy/component/webrtc/media_permission.dart';
import 'package:imboy/component/webrtc/session.dart';
import 'package:imboy/config/init.dart'
    show deviceId, p2pCallMsgId, p2pCallScreenOn;
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_constants.dart';
import 'package:imboy/page/chat/p2p_call_screen/p2p_call_state_machine.dart';
import 'package:imboy/store/api/rtc_room_api.dart';
import 'package:imboy/store/model/webrtc_signaling_model.dart';

import 'p2p_call_screen_state.dart';
import 'p2p_media_access.dart';

export 'p2p_call_screen_state.dart'
    show
        P2pCallScreenState,
        snapFloatingLeft,
        shouldSwapVideoLayout,
        formatCallDuration;

part 'p2p_call_screen_provider.g.dart';

/// 接通前本地预览轨的薄抽象：屏蔽 livekit 轨道类型。LocalVideoTrack 的
/// 构造函数是 @internal，测试包内无法构造，替身经由本接口注入。
abstract interface class LocalPreviewTrack {
  /// 可渲染的自视图轨（VideoTrackRenderer 输入）。
  VideoTrack? get videoTrack;

  Future<void> stop();

  Future<void> setCameraPosition(CameraPosition position);
}

class _LiveKitPreviewTrack implements LocalPreviewTrack {
  _LiveKitPreviewTrack(this.track);

  final LocalVideoTrack track;

  @override
  VideoTrack get videoTrack => track;

  @override
  Future<void> stop() => track.stop();

  @override
  Future<void> setCameraPosition(CameraPosition position) =>
      track.setCameraPosition(position);
}

/// P2P Call Screen Provider
///
/// LK-APP-01：媒体面迁移 LiveKit SFU（与群通话 rtc_room_provider 同一模式）。
/// 信令（邀请/响铃/接听/拒接/挂断）、状态机、悬浮窗 UX 全部保留原有实现；
/// offer/answer 信令退化为“邀请/接听”通知（payload 仅 media，无 SDP），
/// ICE candidate 彻底消失——媒体协商由 SFU 完成。
@riverpod
class P2pCallScreenNotifier extends _$P2pCallScreenNotifier {
  WebRTCSession? session;
  String media = 'video';
  bool caller = true;
  String msgId = '';

  // 页面 dispose 期间置位：阻止仍在飞行中的信令回调继续操作正在被
  // cleanUpP2P() 释放的 LiveKit Room（并发访问有崩溃风险）。
  bool _closing = false;

  // answer 信令幂等闩：只向页面广播一次 callStateAnswered（重复 answer /
  // 主叫 connect 尚未起身的竞态窗口内到达的第二条 answer 不再触发）。
  bool _answeredNotified = false;

  Timer? _answerTimer;
  Timer? _callTimer;
  int _callSeconds = 0;

  // NET-06 迟滞：对端连接质量持续 poor/lost 才进入"网络不稳定"提示，
  // 恢复稳定一段时间才退出；短暂抖动不闪横幅。
  Timer? _unstableEnterTimer;
  Timer? _unstableExitTimer;
  bool _remoteQualityPoor = false;

  // ===== LiveKit 媒体面（参照 rtc_room_provider） =====
  Room? _room;
  EventsListener<RoomEvent>? _listener;
  CameraPosition _cameraPosition = CameraPosition.front;
  bool _connecting = false;

  // ===== 接通前本地预览（响铃等待期的房外自视图） =====
  // 主叫 accept 前不 joinRoom（见 invitePeer 注释），但视频通话仍需让
  // 用户确认自己的摄像头已工作：用独立 LocalVideoTrack 房外采集、仅
  // 渲染不发布。connect()/挂断前必须先停掉——两路相机采集并发抢占
  // 设备，iOS 上会静默黑屏。
  LocalPreviewTrack? _previewTrack;

  /// 预览创建任务的串行链：startLocalPreview 幂等入队，stopLocalPreview
  /// 先 await 整条链再停轨，保证 Room 采集不会被在途的 getUserMedia 抢占。
  Future<void> _previewJob = Future.value();

  /// 测试注入：预览轨创建替身（单测不触碰平台相机通道）。
  @visibleForTesting
  Future<LocalPreviewTrack> Function(CameraCaptureOptions options)?
  previewTrackFactory;

  /// 接通前的本地预览轨；未创建 / 已停时为 null（页面据此回退头像背景）。
  LocalPreviewTrack? get previewTrack => _previewTrack;

  /// 测试注入：RtcRoomApi 替身（断言 joinRoom 调用时机/参数）。
  @visibleForTesting
  RtcRoomApi? rtcApiOverride;

  /// 测试注入：Room 连接替身（单测不触碰真实网络/平台通道）。
  @visibleForTesting
  Future<bool> Function(String wsUrl, String token)? roomConnectOverride;

  /// Use real LiveKit transport with test-specified ICE options.
  @visibleForTesting
  ConnectOptions? roomConnectOptionsOverride;

  RtcRoomApi get _rtcApi => rtcApiOverride ?? RtcRoomApi();

  /// LiveKit Room（ChangeNotifier），页面用 ListenableBuilder 监听
  /// 参与者/轨道变化来重取渲染轨道。
  Room? get room => _room;

  /// 回调函数
  void Function(WebRTCSession? session, WebRTCCallState state)?
  onCallStateChange;

  @override
  P2pCallScreenState build() {
    // provider 释放时统一取消所有定时器，避免定时器在 dispose 后写 state
    // 抛 "Cannot use Ref after disposed"（cleanup 原仅在手动挂断路径调用）
    ref.onDispose(cleanup);
    return const P2pCallScreenState();
  }

  void initSession({
    required WebRTCSession newSession,
    required String newMedia,
    required bool isCaller,
    required String newMsgId,
  }) {
    session = newSession;
    media = newMedia;
    caller = isCaller;
    msgId = newMsgId;
    // 登记当前活动通话：上游 MessageWebrtc 据此区分本通与旧通的终态
    // 信令（CALL-11）。
    p2pCallMsgId = newMsgId;
    _closing = false;
    _answeredNotified = false;
    _callSeconds = 0;
    _remoteQualityPoor = false;
    _unstableEnterTimer?.cancel();
    _unstableEnterTimer = null;
    _unstableExitTimer?.cancel();
    _unstableExitTimer = null;
  }

  /// 处理对端信令（ringing/busy/bye/answer/track_state）。
  ///
  /// LiveKit 模式下媒体协商类信令（offer/answer/candidate）不再携带
  /// SDP/ICE：offer 由来电页处理；answer 只作为“被叫已接听”通知，
  /// 由主叫侧据此触发 joinRoom 接入媒体房。
  Future<void> onMessageP2P(WebRTCSession s, WebRTCSignalingModel msg) async {
    if (_closing) {
      iPrint('> rtc onMessageP2P: 正在关闭中，忽略信令 ${msg.webRtcType}');
      return;
    }
    iPrint("> rtc onMessageP2P ${msg.webRtcType}");

    // 安全校验：验证信令消息发送方是否为当前会话的合法对等端
    if (msg.from != s.peerId &&
        msg.webRtcType != 'peers' &&
        msg.webRtcType != 'heartbeat') {
      iPrint(
        '> rtc WARNING: message from unexpected peer ${msg.from}, expected ${s.peerId}',
      );
      return;
    }

    switch (msg.webRtcType) {
      case 'ringing':
        // 同一 peer 连续拨号时，迟到的响铃信令仍只属于原通话。
        if (msg.msgId == msgId) {
          onCallStateChange?.call(s, WebRTCCallState.callStateRinging);
        }
        break;
      case 'busy':
        // 与 bye 同规（CALL-11）：迟到的旧通话 busy 不得打断当前通话。
        if (msg.msgId == msgId) {
          onCallStateChange?.call(s, WebRTCCallState.callStateBusy);
        } else {
          iPrint('> rtc busy: stale busy (msgId mismatch), ignored');
        }
        break;
      case 'answer':
        // 主叫侧：被叫已接听。msgId 匹配（被叫沿用主叫 invite 的 msgId）
        // 防止串话；幂等闩防重复 answer 重复触发 joinRoom。
        if (msg.msgId == msgId && !_answeredNotified) {
          _answeredNotified = true;
          onCallStateChange?.call(s, WebRTCCallState.callStateAnswered);
        } else {
          iPrint('> rtc answer: stale/duplicate answer, dropping');
        }
        break;
      case 'bye':
        // 幽灵 bye 防御：双方共用同一 msgId（主叫生成、随邀请传递），
        // 用它区分迟到 bye 属于哪一通通话。
        if (msg.msgId == msgId) {
          onCallStateChange?.call(s, WebRTCCallState.callStateBye);
        } else {
          iPrint(
            '> rtc bye: stale bye for sid ${s.sid} (msgId mismatch), ignored',
          );
        }
        break;
      case 'track_state':
        // 对端摄像头开关的信令同步：驱动本端 remoteVideoOff 占位 UI。
        // 对端相同也需核对 msgId，避免旧通话信令污染新通话画面。
        if (msg.msgId == msgId && ref.mounted && !_closing) {
          final videoOn = msg.payload['video'] as bool? ?? true;
          state = state.copyWith(remoteVideoOff: !videoOn);
        }
        break;
      default:
        // offer/peers/heartbeat/leave/candidate：LiveKit 模式无 P2P 媒体
        // 协商，统一忽略（candidate 已随 1:1 RTCPeerConnection 链路移除）。
        break;
    }
  }

  @visibleForTesting
  Future<bool> Function(MediaPermissionTarget) mediaAccess =
      checkP2pMediaAccess;

  @visibleForTesting
  Future<bool> Function(
    String,
    Map<String, dynamic>, {
    required String msgId,
    required String to,
    String? debug,
  })
  signalSender = sendWebRTCMsg;

  bool get _active => ref.mounted && !_closing && !state.callStatus.isTerminal;

  Future<bool> _admit(WebRTCSession current) async {
    for (final target in [
      MediaPermissionTarget.microphone,
      if (media == 'video') MediaPermissionTarget.camera,
    ]) {
      if (!_active || current != session) return false;
      var granted = false;
      try {
        granted = await mediaAccess(target);
      } on Object catch (error) {
        iPrint('> rtc media access failed: ${error.runtimeType}');
      }
      if (!_active || current != session) return false;
      if (!granted) {
        updateStateError(
          t.common.permissionAcquisitionFailed,
          permissionTarget: target,
        );
        return false;
      }
    }
    return true;
  }

  /// 权限通过后才允许对端响铃。接听前不建房、不发布媒体。
  Future<bool> invitePeer({
    required String msgId,
    required String peer,
    required String media,
  }) async {
    final current = session;
    if (current == null ||
        current.peerId != peer ||
        this.msgId != msgId ||
        this.media != media ||
        !await _admit(current)) {
      return false;
    }
    final sent = await signalSender(
      'offer',
      {'media': media},
      msgId: msgId,
      to: current.peerId,
      debug: 'from_invitePeer',
    );
    if (!sent || !_active || session != current) return false;
    onCallStateChange?.call(current, WebRTCCallState.callStateNew);
    return true;
  }

  Future<bool> answerInvite() async {
    final current = session;
    if (current == null) return false;
    if (!await _admit(current)) {
      if (_active && current == session) {
        await signalSender('busy', {}, msgId: msgId, to: current.peerId);
      }
      return false;
    }
    return signalSender(
      'answer',
      {'media': media},
      msgId: msgId,
      to: current.peerId,
      debug: 'from_answerInvite',
    );
  }

  void startLocalPreview() {
    if (media != 'video' ||
        _room != null ||
        _connecting ||
        _previewTrack != null ||
        _closing) {
      return;
    }
    _previewJob = _previewJob.then((_) => _doStartLocalPreview());
  }

  Future<void> _doStartLocalPreview() async {
    if (_closing || _previewTrack != null) return;
    try {
      final Future<LocalPreviewTrack> Function(CameraCaptureOptions) create =
          previewTrackFactory ?? _createDefaultPreviewTrack;
      final track = await create(
        CameraCaptureOptions(cameraPosition: _cameraPosition),
      );
      // 创建等待期间用户可能已挂断/接房：立即停掉，绝不带病上岗。
      if (_closing || _previewTrack != null) {
        await track.stop();
        return;
      }
      _previewTrack = track;
      if (ref.mounted) state = state.copyWith(localPreviewReady: true);
    } on Object catch (e) {
      // on Object 而非 on Exception：这里跑在 _previewJob 任务链上，
      // 未捕获的 Error 会毒化后续入队的任务。
      iPrint('> rtc local preview failed: $e');
      updateStateError(
        t.common.permissionAcquisitionFailed,
        permissionTarget: MediaPermissionTarget.camera,
      );
    }
  }

  /// 默认预览轨：房外直接开相机（不 joinRoom、不发布）。
  Future<LocalPreviewTrack> _createDefaultPreviewTrack(
    CameraCaptureOptions options,
  ) async {
    final track = await LocalVideoTrack.createCameraTrack(options);
    return _LiveKitPreviewTrack(track);
  }

  /// 停掉接通前预览轨（connect / 挂断释放前调用）。先等在途创建完成
  /// 再停轨清状态；未开启过时为安全 no-op。
  Future<void> stopLocalPreview() async {
    await _previewJob;
    final track = _previewTrack;
    _previewTrack = null;
    if (ref.mounted && state.localPreviewReady) {
      state = state.copyWith(localPreviewReady: false);
    }
    try {
      await track?.stop();
    } on Object catch (e) {
      iPrint('> rtc stop local preview error: $e');
    }
  }

  /// accept 之后接入媒体：joinRoom(kind=c2c) 拿 LiveKit 入场券并连接。
  ///
  /// 两端因后端对称房间名（双 uid 排序）落到同一 room。
  /// 失败返回 false（不抛出），由页面走 failed 收尾。
  Future<bool> connect({required String peerId}) async {
    final current = session;
    if (current == null || current.peerId != peerId || !_active) {
      return false;
    }
    // A repeat trigger while connecting or already in the room is a success:
    // the page tears the call down on false, so it must never mean "in flight".
    if (_room != null || _connecting) return true;
    _connecting = true;
    try {
      // 先停掉房外预览轨：Room 建立后由 setCameraEnabled 重新采集，
      // 两路并发抢相机设备会黑屏/失败。
      await stopLocalPreview();
      if (!_active || session != current) return false;
      final res = await _rtcApi.joinRoom(
        kind: 'c2c',
        targetId: peerId,
        did: deviceId,
      );
      // joinRoom 失败原因已由 RtcRoomApi 透出（后端中文 msg）
      if (res == null) {
        iPrint(
          '> rtc connect: joinRoom returned null (grant rejected or empty fields)',
        );
        return false;
      }
      if (!_active || session != current) return false;
      final connectRoom = roomConnectOverride ?? _connectRoom;
      return await connectRoom(res['wsUrl'] ?? '', res['token'] ?? '');
    } finally {
      _connecting = false;
    }
  }

  // flutter_webrtc 的 getUserMedia 会把 PlatformException 转为字符串。
  bool _isMediaFailure(Object error) =>
      error is Exception ||
      (error is String && error.startsWith('Unable to getUserMedia:'));

  @visibleForTesting
  Future<bool> publishLocalMedia(LocalParticipant participant) async {
    final current = session;
    if (!_active || current == null) return false;
    var target = MediaPermissionTarget.microphone;
    try {
      final mic = await participant.setMicrophoneEnabled(true);
      if (!_active || current != session) return false;
      if (mic == null || mic.muted) throw Exception('microphone unavailable');
      if (media != 'video' || state.cameraOff) return true;
      target = MediaPermissionTarget.camera;
      final camera = await participant.setCameraEnabled(
        true,
        cameraCaptureOptions: CameraCaptureOptions(
          cameraPosition: _cameraPosition,
        ),
      );
      if (camera == null || camera.muted) throw Exception('camera unavailable');
      return _active && current == session;
    } on Object catch (e) {
      if (!_isMediaFailure(e)) rethrow;
      updateStateError(
        t.common.permissionAcquisitionFailed,
        permissionTarget: target,
      );
      return false;
    }
  }

  Future<bool> _connectRoom(String wsUrl, String token) async {
    final current = session;
    if (current == null || !_active) return false;
    final room = Room();
    // await 前先登记：connecting 中页面 pop 触发释放时才能拿到这个 room
    // 去取消连接，否则竞态窗口内释放流程摸到 null、connect 完成后反而
    // 把已释放的 Room 复活（同 rtc_room_provider 的教训）。
    _room = room;
    try {
      final options = roomConnectOptionsOverride;
      if (options == null) {
        await room.connect(wsUrl, token);
      } else {
        await room.connect(wsUrl, token, connectOptions: options);
      }
      if (!_active || session != current || _room != room) {
        await _disposeRoom(room);
        return false;
      }
      final listener = room.createListener()
        ..on<RoomReconnectingEvent>((_) => setReconnecting(true))
        ..on<RoomResumingEvent>((_) => setReconnecting(true))
        ..on<RoomReconnectedEvent>((_) => setReconnecting(false))
        ..on<ParticipantConnectionQualityUpdatedEvent>((e) {
          // 只跟踪对端质量：本端质量由本端自己的重连/权限路径负责。
          if (e.participant is RemoteParticipant) {
            _onRemoteQuality(e.connectionQuality);
          }
        })
        ..on<RoomDisconnectedEvent>((e) {
          if (_closing || !ref.mounted) return;
          // 非本端挂断的彻底断开 = 链路故障（对应原 ICE 重启耗尽语义），
          // 与对端挂断（bye 信令 → callStateBye）区分。
          iPrint('> rtc Room disconnected: reason=${e.reason}');
          setReconnecting(false);
          onCallStateChange?.call(session, WebRTCCallState.callStateFailed);
        });
      _listener = listener;

      final participant = room.localParticipant;
      if (participant == null ||
          !await publishLocalMedia(participant) ||
          !await _waitForPeerAudio(room, current)) {
        await _disposeRoom(room);
        return false;
      }
      return true;
    } on Exception catch (e) {
      iPrint('> rtc connect failed: $e');
      await _disposeRoom(room);
      if (_room == room) _room = null;
      return false;
    }
  }

  // 本端发布成功仍可能只有单边入房。只接受本通对端的麦克风轨。
  Future<bool> _waitForPeerAudio(Room room, WebRTCSession current) async {
    final timer = Stopwatch()..start();
    while (_active &&
        session == current &&
        _room == room &&
        timer.elapsed < const Duration(seconds: 20)) {
      if (hasPeerAudio(room.remoteParticipants.values, current.peerId)) {
        return true;
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }
    return false;
  }

  @visibleForTesting
  bool hasPeerAudio(Iterable<RemoteParticipant> participants, String peerId) =>
      participants.any(
        (peer) =>
            peer.identity.startsWith('${peerId}_') &&
            peer.audioTrackPublications.any(
              (pub) =>
                  pub.source == TrackSource.microphone &&
                  pub.subscribed &&
                  !pub.muted &&
                  pub.track is RemoteAudioTrack,
            ),
      );

  void sendBusy(String msgId, String to) {
    sendWebRTCMsg('busy', {}, msgId: msgId, to: to);
  }

  /// 本机挂断/关页：发 bye 信令并释放 LiveKit Room。
  void sendBye(String msgId) {
    final currentSession = session;
    if (currentSession == null) {
      iPrint('> rtc sendBye: session is null, skipping');
      return;
    }
    sendWebRTCMsg(
      'bye',
      {'sid': currentSession.sid},
      msgId: msgId,
      to: currentSession.peerId,
    );
    unawaited(releaseMedia());
  }

  /// 释放 LiveKit 连接与轨道（挂断 = 离开 Room + 释放 track/连接）。
  Future<void> releaseMedia() async {
    await stopLocalPreview();
    final listener = _listener;
    final room = _room;
    _listener = null;
    _room = null;
    try {
      await listener?.dispose();
      await room?.disconnect();
      await room?.dispose();
    } on Exception catch (e) {
      iPrint('> rtc releaseMedia error: $e');
    }
  }

  Future<void> _disposeRoom(Room room) async {
    if (_room != room) return;
    await _listener?.dispose();
    _listener = null;
    if (_room == room) _room = null;
    await room.disconnect();
    await room.dispose();
  }

  Future<void> cleanUpP2P() async {
    // 先置位再做任何异步清理：阻止仍在飞行中的 onMessageP2P 继续读写
    // 即将被释放的 LiveKit Room。
    _closing = true;
    _unstableEnterTimer?.cancel();
    _unstableEnterTimer = null;
    _unstableExitTimer?.cancel();
    _unstableExitTimer = null;
    await releaseMedia();
    // ⚠️ 不在此处复位 _closing：关闭流程是异步的，飞行中的原生回调可能
    // 随后到达；复位由下一通通话的 initSession 完成。
    // 归属判定（CALL-11）：releaseMedia 的异步窗口内对端重拨可能已接管
    // 全局登记（指向新一通 msgId），此时开关归属新登记不得复位；标识为
    // null 时已被终态 handler 或 dispose 复位（开关同为 false 或待此处
    // 收敛），置 false 幂等无害。
    if (p2pCallMsgId == msgId || p2pCallMsgId == null) {
      p2pCallScreenOn = false;
      if (p2pCallMsgId == msgId) p2pCallMsgId = null;
    }
  }

  /// 前后镜头切换（本地 camera track 的采集方位）。
  Future<void> switchCamera() async {
    final pubs = _room?.localParticipant?.videoTrackPublications ?? const [];
    LocalVideoTrack? track;
    for (final p in pubs) {
      if (p.source == TrackSource.camera && p.track is LocalVideoTrack) {
        track = p.track as LocalVideoTrack;
        break;
      }
    }
    // 接通前（响铃等待）只有房外预览轨：同样支持切换前后镜头。
    // 无任何可用轨时保持原语义：不翻转方位。
    if (track != null) {
      _cameraPosition = _cameraPosition.switched();
      await track.setCameraPosition(_cameraPosition);
    } else if (_previewTrack != null) {
      _cameraPosition = _cameraPosition.switched();
      await _previewTrack!.setCameraPosition(_cameraPosition);
    } else {
      return;
    }
    if (ref.mounted) {
      state = state.copyWith(
        isFrontCamera: _cameraPosition == CameraPosition.front,
      );
    }
  }

  /// 通话建立时应用初始音频路由：视频通话默认扬声器、音频通话默认听筒。
  /// 必须在 Room 接入后调用一次，否则 iOS 上 UI 显示"扩音开"而实际
  /// 音频仍从听筒出（首态与真实路由不符）。
  void setInitialSpeaker(bool speakerOn) {
    state = state.copyWith(speakerOn: speakerOn);
    applyInitialAudioRoute();
  }

  Future<void> applyInitialAudioRoute() async {
    try {
      await AudioManager.instance.setSpeakerOutputPreferred(state.speakerOn);
    } on Exception catch (_) {
      // 桌面平台无扬声器/听筒概念，忽略。
    }
  }

  Future<void> switchSpeaker(bool speakerOn) async {
    try {
      await AudioManager.instance.setSpeakerOutputPreferred(speakerOn);
    } on Exception catch (_) {
      // 桌面平台无扬声器/听筒概念，忽略。
    }
    if (ref.mounted) {
      state = state.copyWith(speakerOn: speakerOn);
    }
  }

  Future<void> turnMicrophone() async {
    iPrint("> rtc turnMicrophone");
    final lp = _room?.localParticipant;
    if (lp == null) return;
    final nextEnabled = state.micOff;
    try {
      await lp.setMicrophoneEnabled(nextEnabled);
      if (ref.mounted) state = state.copyWith(micOff: !nextEnabled);
    } on Object catch (e) {
      if (!_isMediaFailure(e)) rethrow;
      iPrint('> rtc turnMicrophone failed: $e');
    }
  }

  Future<void> turnCamera() async {
    final lp = _room?.localParticipant;
    if (lp == null) {
      // 接通前只有房外预览轨：直接开/关预览。不发 track_state——对端
      // 尚未接入房间，接房后以本端真实发布状态为准（_connectRoom 会
      // 尊重 cameraOff）。
      final nextOff = !state.cameraOff;
      if (ref.mounted) state = state.copyWith(cameraOff: nextOff);
      if (nextOff) {
        await stopLocalPreview();
      } else {
        startLocalPreview();
      }
      return;
    }
    final muted = !state.cameraOff;
    try {
      await lp.setCameraEnabled(!muted);
    } on Object catch (e) {
      if (!_isMediaFailure(e)) rethrow;
      iPrint('> rtc turnCamera failed: $e');
      return;
    }
    if (ref.mounted) state = state.copyWith(cameraOff: muted);
    // 摄像头开关通过信令同步给对端（后端对 webrtc_* 整包透传，无需改动），
    // 对端据此显示"对方已关闭摄像头"占位，而不是无差别黑屏。
    final currentSession = session;
    if (currentSession != null) {
      sendWebRTCMsg(
        'track_state',
        {'video': !muted},
        msgId: msgId,
        to: currentSession.peerId,
      );
    }
  }

  /// 用信令/本地事件驱动状态机，返回迁移后的状态（页面据此决定收尾动作）。
  CallStatus applySignal(CallSignal signal) {
    final next = state.callStatus.apply(signal);
    if (next != state.callStatus) {
      state = state.copyWith(callStatus: next);
    }
    return next;
  }

  void updateStateError(
    String message, {
    MediaPermissionTarget? permissionTarget,
  }) {
    if (!ref.mounted) return;
    state = state.copyWith(
      errorMessage: message,
      permissionTarget: permissionTarget,
      clearPermissionTarget: permissionTarget == null,
    );
  }

  void updateConnected(bool isConnected, {double? width}) {
    state = state.copyWith(
      connected: isConnected,
      localX: width != null
          // localX 与页面的 Positioned(right: localX) 保持同一坐标语义。
          // 旧实现把屏幕宽度减进来，导致窄屏时小窗直接跑到屏幕外。
          ? CallUILayoutConfig.localVideoOffsetX
          : state.localX,
      localY: CallUILayoutConfig.localVideoInitialY,
    );
  }

  void setReconnecting(bool v) {
    // Room 事件来自原生层：provider 已释放（页面关闭）后写 state 会抛
    // "Cannot use Ref after disposed"。
    if (!ref.mounted) return;
    state = state.copyWith(reconnecting: v);
    if (v) {
      // 升级为持续中断档：轻度"网络不稳定"让位于重连横幅。
      _unstableEnterTimer?.cancel();
      _unstableEnterTimer = null;
    }
  }

  /// NET-06：对端连接质量变化的迟滞状态机。进入需持续 poor/lost 3 秒，
  /// 退出需恢复稳定 5 秒，避免瞬时抖动造成提示闪烁。
  void _onRemoteQuality(ConnectionQuality quality) {
    final poor =
        quality == ConnectionQuality.poor || quality == ConnectionQuality.lost;
    if (poor == _remoteQualityPoor) return;
    _remoteQualityPoor = poor;
    _unstableEnterTimer?.cancel();
    _unstableEnterTimer = null;
    _unstableExitTimer?.cancel();
    _unstableExitTimer = null;
    if (poor) {
      _unstableEnterTimer = Timer(const Duration(seconds: 3), () {
        if (!ref.mounted || state.reconnecting) return;
        state = state.copyWith(networkUnstable: true);
      });
    } else {
      _unstableExitTimer = Timer(const Duration(seconds: 5), () {
        if (!ref.mounted) return;
        state = state.copyWith(networkUnstable: false);
      });
    }
  }

  /// CALL-10："返回当前通话"——取消最小化回到全屏通话。
  void restoreFromFloating() {
    if (!ref.mounted) return;
    state = state.copyWith(minimized: false);
  }

  /// App 回到前台（LIFE-02/03）：复查本通是否已结束、媒体权限与轨道，
  /// 按用户既有选择恢复采集；权限仍拒绝时保留横幅与设置入口，不虚报
  /// 已恢复（MEDIA-02/03："打开过设置"不等于已授权）。
  Future<void> onAppResumed() async {
    if (_closing || !ref.mounted) return;
    if (state.callStatus.isTerminal) return;
    final target = state.permissionTarget;
    if (target == null) return;

    final granted = await isMediaPermissionGranted(target);
    if (!granted || _closing || !ref.mounted) return;

    var recovered = true;
    final lp = _room?.localParticipant;
    try {
      if (target == MediaPermissionTarget.microphone) {
        if (lp != null) {
          await lp.setMicrophoneEnabled(!state.micOff);
        }
      } else if (media == 'video' && !state.cameraOff) {
        if (lp != null) {
          await lp.setCameraEnabled(
            true,
            cameraCaptureOptions: CameraCaptureOptions(
              cameraPosition: _cameraPosition,
            ),
          );
        } else {
          // 接通前：重试房外预览轨（预览失败是相机权限横幅的常见来源）。
          startLocalPreview();
        }
      }
    } on Object catch (e) {
      if (!_isMediaFailure(e)) rethrow;
      iPrint('> rtc onAppResumed: media retry failed: $e');
      recovered = false;
    }
    if (!recovered || _closing || !ref.mounted) return;
    // 权限已授予且轨道重建成功：清除旧的失败横幅。
    state = state.copyWith(errorMessage: '', clearPermissionTarget: true);
  }

  void startCallTimer(void Function() onUpdate) {
    _callTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      // 同帧竞态兜底：provider 已释放则自行取消，不再写 state
      if (!ref.mounted) {
        timer.cancel();
        return;
      }
      _callSeconds++;
      state = state.copyWith(callDuration: formatCallDuration(_callSeconds));
      onUpdate();
    });
  }

  void stopCallTimer() {
    _callTimer?.cancel();
    _callTimer = null;
  }

  void stopAnswerTimer() {
    _answerTimer?.cancel();
    _answerTimer = null;
  }

  void startAnswerTimer(VoidCallback onTimeout) {
    // 重复起臂时先撤旧的，否则旧 Timer 无人持有也不会被取消。
    _answerTimer?.cancel();
    _answerTimer = Timer(
      const Duration(seconds: CallTimeoutConfig.answerTimeout),
      () {
        onTimeout();
      },
    );
  }

  void toggleShowTool() {
    state = state.copyWith(showTool: !state.showTool);
  }

  void toggleMinimized() {
    state = state.copyWith(minimized: !state.minimized);
  }

  void updateLocalPosition(double x, double y) {
    state = state.copyWith(localX: x, localY: y);
  }

  /// 进入悬浮窗：设定初始小窗位置（由页面用 MediaQuery 算出右上角）并最小化。
  void enterFloating(double x, double y) {
    state = state.copyWith(floatX: x, floatY: y, minimized: true);
  }

  void updateFloatPosition(double x, double y) {
    state = state.copyWith(floatX: x, floatY: y);
  }

  void cleanup() {
    _callTimer?.cancel();
    _answerTimer?.cancel();
    _unstableEnterTimer?.cancel();
    _unstableEnterTimer = null;
    _unstableExitTimer?.cancel();
    _unstableExitTimer = null;
  }
}
