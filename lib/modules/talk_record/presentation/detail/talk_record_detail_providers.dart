/// 面聊记录（talk_record）详情域状态层（T16 UI）。
///
/// Provider 形态与 T10 一致：build.yaml `riverpod_generator.generate_for`
/// 白名单不含新文件，按 lib/page/CLAUDE.md「最小模板」使用手写
/// Notifier/Provider。服务/网关/播放后端全部注入点化——widget 测试零网络
/// 零平台通道（fixture 注入）。
///
/// 职责划分：
/// - [TalkRecordDetailNotifier]：记录元数据 + 摘要 + 重点（bind 模式，
///   对齐 T10 TalkRecordListNotifier）；笔记保存/转写重试；
/// - [TalkRecordSegmentsNotifier]：原文片段（本地搜索高亮）；
/// - [TalkRecordSpeakersNotifier]：发言人（显示名/认领/人工标记）；
/// - [TalkRecordPlayerNotifier]：受控回放会话（开票/续签/seek/进度）。
library;

import 'dart:async';
import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:imboy/modules/talk_record/talk_record_error.dart'
    show TalkRecordApiException;
import 'package:imboy/store/model/talk_record/talk_record_segment_model.dart';
import 'package:imboy/store/model/talk_record/talk_record_speaker_model.dart';
import 'package:imboy/store/model/workspace_model.dart' show EntityId;
import 'package:imboy/store/repository/user_repo_local.dart';

import 'talk_record_detail_service.dart';
import '../talk_record_auth.dart';
import 'talk_record_detail_request_fence.dart';
import 'talk_record_detail_states.dart';
export 'talk_record_detail_states.dart';
import 'talk_record_playback_service.dart';

part 'talk_record_player_provider.dart';

// ---------------------------------------------------------------------------
// 注入点（测试 override；T11+ 可换缓存实现）
// ---------------------------------------------------------------------------

final talkRecordDetailServiceProvider = Provider<TalkRecordDetailService>((
  ref,
) {
  return ApiTalkRecordDetailService();
});

final talkRecordPlaybackGatewayProvider = Provider<TalkRecordPlaybackGateway>((
  ref,
) {
  return TalkRecordApiPlaybackGateway();
});

final talkRecordPartsPlaybackGatewayProvider =
    Provider<TalkRecordPartsPlaybackGateway>((ref) {
      return TalkRecordApiPartsPlaybackGateway();
    });

/// 播放后端（just_audio 真实实现；测试注入 Fake，零平台通道）。
/// dispose 由 Provider 生命周期管理。
final talkRecordPlayerBackendProvider = Provider<TalkRecordPlayerBackend>((
  ref,
) {
  final backend = JustAudioTalkRecordPlayerBackend();
  void onAccountChanged() {
    // Native account guard stops immediately; invalidate cached UI tickets and
    // construct a fresh account-bound backend for the next authenticated view.
    ref.invalidate(talkRecordPlayerProvider);
    ref.invalidateSelf();
  }

  UserRepoLocal.to.addAuthListener(onAccountChanged);
  ref.onDispose(() {
    UserRepoLocal.to.removeAuthListener(onAccountChanged);
    backend.dispose();
  });
  return backend;
});

// If-Match 惯例：列表端点不回 ETag 头时以资源 revision 派生版本令牌
// （§11.2 每个可变资源 ETag/revision；T15 联调若改为逐项 ETag 头，仅
/// 需替换以下三个纯函数）。
String talkRecordSegmentEtagOf(TalkRecordSegmentModel s) =>
    'segment:${s.id}:${s.revision}';
String talkRecordSpeakerEtagOf(TalkRecordSpeakerModel s) =>
    'speaker:${s.id}:${s.revision}';

// ---------------------------------------------------------------------------
// 详情（记录 + 摘要 + 重点 + 笔记）
// ---------------------------------------------------------------------------

class TalkRecordDetailNotifier extends Notifier<TalkRecordDetailState> {
  late TalkRecordDetailRequestFence _requests;
  @override
  TalkRecordDetailState build() {
    final requests = TalkRecordDetailRequestFence(() => ref.mounted);
    _requests = requests;
    final remove = ref.read(talkRecordAuthSubscribeProvider)(() {
      requests.reset();
      if (ref.mounted) {
        state = const TalkRecordDetailState();
      }
    });
    ref.onDispose(() {
      requests.reset();
      remove();
    });
    return const TalkRecordDetailState();
  }

  Future<void> bind(EntityId recordId, {bool force = false}) async {
    if (!force &&
        state.recordId == recordId &&
        state.phase != TalkRecordDetailPhase.idle) {
      return;
    }
    _requests.reset();
    state = TalkRecordDetailState(recordId: recordId);
    await reload();
  }

  Future<void> reload() async {
    final id = state.recordId;
    if (id.isEmpty) {
      return;
    }
    final request = _requests.begin();
    state = state.copyWith(phase: TalkRecordDetailPhase.loading);
    try {
      final service = ref.read(talkRecordDetailServiceProvider);
      final record = await service.record(id);
      if (!request.current) {
        return;
      }
      if (record.data.isDeleted) {
        // §11.3：已删除记录仅返回清理状态白名单（无正文）——统一失效视图，
        // 不再请求摘要/重点，避免残留或虚构已删记录内容。
        state = state.copyWith(phase: TalkRecordDetailPhase.noAccess);
        return;
      }
      final summary = await service.summary(id);
      if (!request.current) {
        return;
      }
      final marks = await service.marks(id);
      if (!request.current) {
        return;
      }
      state = state.copyWith(
        phase: TalkRecordDetailPhase.ready,
        record: record.data,
        recordEtag: record.etag,
        summary: summary.data,
        marks: marks.list,
        notesPhase: TalkRecordNotesPhase.idle,
      );
    } on TalkRecordApiException catch (e) {
      if (request.current) {
        state = state.copyWith(
          phase: e.isNoAccess
              ? TalkRecordDetailPhase.noAccess
              : TalkRecordDetailPhase.failed,
        );
      }
    } on Object {
      if (request.current) {
        state = state.copyWith(phase: TalkRecordDetailPhase.failed);
      }
    }
  }

  Future<void> reloadAfterContentChange() => reload();

  Future<bool> saveNotes(String notes) async {
    final record = state.record;
    if (record == null) {
      return false;
    }
    final request = _requests.begin();
    final etag = state.recordEtag;
    state = state.copyWith(notesPhase: TalkRecordNotesPhase.saving);
    try {
      final updated = await ref
          .read(talkRecordDetailServiceProvider)
          .patchNotes(record.id, notes, ifMatch: etag);
      if (!request.current) {
        return false;
      }
      state = state.copyWith(
        record: updated.data,
        recordEtag: updated.etag,
        notesPhase: TalkRecordNotesPhase.saved,
      );
      return true;
    } on TalkRecordApiException catch (e) {
      if (request.current) {
        state = state.copyWith(
          notesPhase: e.isRevisionStale
              ? TalkRecordNotesPhase.conflict
              : TalkRecordNotesPhase.failed,
        );
      }
      return false;
    } on Object {
      if (request.current) {
        state = state.copyWith(notesPhase: TalkRecordNotesPhase.failed);
      }
      return false;
    }
  }

  Future<bool> retryTranscribe() async {
    final record = state.record;
    if (record == null) {
      return false;
    }
    final request = _requests.begin();
    try {
      final accepted = await ref
          .read(talkRecordDetailServiceProvider)
          .retryTranscribe(record.id);
      if (!request.current) {
        return false;
      }
      if (accepted) {
        await reload();
      }
      return accepted && request.scopeCurrent;
    } on Object {
      return false;
    }
  }
}

final talkRecordDetailProvider =
    NotifierProvider<TalkRecordDetailNotifier, TalkRecordDetailState>(
      TalkRecordDetailNotifier.new,
    );

// ---------------------------------------------------------------------------
// 原文片段
// ---------------------------------------------------------------------------

class TalkRecordSegmentsNotifier extends Notifier<TalkRecordSegmentsState> {
  late TalkRecordDetailRequestFence _requests;
  @override
  TalkRecordSegmentsState build() {
    final requests = TalkRecordDetailRequestFence(() => ref.mounted);
    _requests = requests;
    final remove = ref.read(talkRecordAuthSubscribeProvider)(() {
      requests.reset();
      if (ref.mounted) {
        state = const TalkRecordSegmentsState();
      }
    });
    ref.onDispose(() {
      requests.reset();
      remove();
    });
    return const TalkRecordSegmentsState();
  }

  Future<void> bind(EntityId recordId, {bool force = false}) async {
    if (!force &&
        state.recordId == recordId &&
        state.phase != TalkRecordSegmentsPhase.idle) {
      return;
    }
    _requests.reset();
    state = TalkRecordSegmentsState(recordId: recordId);
    await reload();
  }

  Future<void> reload() async {
    final id = state.recordId;
    if (id.isEmpty) {
      return;
    }
    final request = _requests.begin();
    state = state.copyWith(phase: TalkRecordSegmentsPhase.loading);
    try {
      final page = await ref.read(talkRecordDetailServiceProvider).segments(id);
      if (!request.current) {
        return;
      }
      state = state.copyWith(
        phase: TalkRecordSegmentsPhase.ready,
        segments: page.list,
      );
    } on Object {
      if (request.current) {
        state = state.copyWith(phase: TalkRecordSegmentsPhase.failed);
      }
    }
  }

  void setQuery(String q) {
    if (state.recordId.isNotEmpty) {
      state = state.copyWith(query: q.trim());
    }
  }
}

final talkRecordSegmentsProvider =
    NotifierProvider<TalkRecordSegmentsNotifier, TalkRecordSegmentsState>(
      TalkRecordSegmentsNotifier.new,
    );

// ---------------------------------------------------------------------------
// 发言人
// ---------------------------------------------------------------------------

class TalkRecordSpeakersNotifier extends Notifier<TalkRecordSpeakersState> {
  late TalkRecordDetailRequestFence _requests;
  @override
  TalkRecordSpeakersState build() {
    final requests = TalkRecordDetailRequestFence(() => ref.mounted);
    _requests = requests;
    final remove = ref.read(talkRecordAuthSubscribeProvider)(() {
      requests.reset();
      if (ref.mounted) {
        state = const TalkRecordSpeakersState();
      }
    });
    ref.onDispose(() {
      requests.reset();
      remove();
    });
    return const TalkRecordSpeakersState();
  }

  Future<void> bind(EntityId recordId, {bool force = false}) async {
    if (!force &&
        state.recordId == recordId &&
        state.phase != TalkRecordSpeakersPhase.idle) {
      return;
    }
    _requests.reset();
    state = TalkRecordSpeakersState(recordId: recordId);
    await reload();
  }

  Future<void> reload() async {
    final id = state.recordId;
    if (id.isEmpty) {
      return;
    }
    final request = _requests.begin();
    state = state.copyWith(phase: TalkRecordSpeakersPhase.loading);
    try {
      final list = await ref.read(talkRecordDetailServiceProvider).speakers(id);
      if (!request.current) {
        return;
      }
      state = state.copyWith(
        phase: TalkRecordSpeakersPhase.ready,
        speakers: list,
        claimConflict: false,
      );
    } on Object {
      if (request.current) {
        state = state.copyWith(phase: TalkRecordSpeakersPhase.failed);
      }
    }
  }

  Future<bool> setDisplayName(EntityId speakerId, String name) =>
      _patch(speakerId, displayName: name);
  Future<bool> markColleague(EntityId speakerId, EntityId userId) =>
      _patch(speakerId, matchedUserId: userId);
  Future<bool> _patch(
    EntityId speakerId, {
    String? displayName,
    EntityId? matchedUserId,
  }) async {
    TalkRecordSpeakerModel? speaker;
    for (final s in state.speakers) {
      if (s.id == speakerId) {
        speaker = s;
      }
    }
    if (speaker == null) {
      return false;
    }
    final id = state.recordId;
    final request = _requests.begin();
    try {
      await ref
          .read(talkRecordDetailServiceProvider)
          .patchSpeaker(
            id,
            speakerId,
            displayName: displayName,
            matchedUserId: matchedUserId,
            ifMatch: talkRecordSpeakerEtagOf(speaker),
          );
      if (!request.current) {
        return false;
      }
      await reload();
      return request.scopeCurrent;
    } on Object {
      return false;
    }
  }

  Future<bool> claimSelf(EntityId speakerId) async {
    final id = state.recordId;
    if (id.isEmpty) {
      return false;
    }
    final request = _requests.begin();
    try {
      await ref
          .read(talkRecordDetailServiceProvider)
          .claimSpeaker(id, speakerId);
      if (!request.current) {
        return false;
      }
      await reload();
      return request.scopeCurrent;
    } on TalkRecordApiException catch (e) {
      if (request.current && e.isConflict) {
        state = state.copyWith(claimConflict: true);
      }
      return false;
    } on Object {
      return false;
    }
  }
}

final talkRecordSpeakersProvider =
    NotifierProvider<TalkRecordSpeakersNotifier, TalkRecordSpeakersState>(
      TalkRecordSpeakersNotifier.new,
    );
