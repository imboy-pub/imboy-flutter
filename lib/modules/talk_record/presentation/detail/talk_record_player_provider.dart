part of 'talk_record_detail_providers.dart';

// ---------------------------------------------------------------------------
// 受控回放会话（播放器）
// ---------------------------------------------------------------------------

/// 受控回放 Notifier。
///
/// 会话生命周期（§4 playback + §11.3 撤权边界）：
/// 1. 首次播放/seek：`openTicket`（带 position_ms）→ backend.load(url)；
/// 2. **续签触发点**：play() 时与每个进度回调时检查票据
///    `needsRenew(now, renewLead)` → `renewTicket` → 换 URL 热载并保持
///    当前进度/播放态（无缝换源的真实策略由 T13/T15 联调定稿）；
/// 3. 续签/开票失败（撤权 → 404/403）→ 停止播放并置 failure/unavailable，
///    不回退到任何直读 URL；
/// 4. detach()：stop 并释放（预取量最小化，见后端声明）。
class TalkRecordPlayerNotifier extends Notifier<TalkRecordPlayerState> {
  static const Duration renewLead = Duration(seconds: 60);

  /// Range/源失败自动恢复预算（合同 B01 §3 + B4 GAP-1 修正：Garage 对过期
  /// presigned URL 返回 400 "Date is too old"，故任意 S3 4xx 均按 URL 失效
  /// 处理 → 重新 mint → 按当前播放位置 resume）。播放器侧拿不到 HTTP 状态，
  /// 以「票据已进入续签/过期窗口」为失败签名（presigned TTL 120s 内的 4xx
  /// 过期必然落此窗口）；预算按用户交互（play/seek/attach）重置，防坏源
  /// 无限重试。撤权场景：re-mint 被服务端拒绝 → 走既定停止路径。
  static const int _maxAutoResumeAttempts = 2;
  int _autoResumeBudget = _maxAutoResumeAttempts;
  late TalkRecordDetailRequestFence _requests;
  StreamSubscription<TalkRecordPlayerBackendState>? _subscription;
  TalkRecordPlaybackTicket? _ticket;
  TalkRecordPartsTicket? _partsTicket;
  int _partIndex = -1;
  bool _useParts = false;
  bool _movingPart = false;
  bool _completed = false;
  String? _loadedUrl;
  TalkRecordDetailRequest? _renewal;
  TalkRecordPlayerBackend? _attachedBackend;
  Future<void> _stopPending = Future<void>.value();
  Future<void> _sourcePending = Future<void>.value();
  int _sourceCount = 0;
  bool _sourceValid = false;

  @override
  TalkRecordPlayerState build() {
    final requests = TalkRecordDetailRequestFence(() => ref.mounted);
    _requests = requests;
    _clearSession();
    final remove = ref.read(talkRecordAuthSubscribeProvider)(() {
      requests.reset();
      _clearSession();
      if (ref.mounted) {
        state = const TalkRecordPlayerState();
      }
      unawaited(_stopAttached());
    });
    ref.onDispose(() {
      requests.reset();
      remove();
      _clearSession();
      unawaited(_stopAttached());
    });
    return const TalkRecordPlayerState();
  }

  TalkRecordPlayerBackend get _backend =>
      ref.read(talkRecordPlayerBackendProvider);

  void attach({
    required EntityId recordId,
    required int durationMs,
    required bool playbackAllowed,
    bool useParts = false,
  }) {
    if (state.recordId == recordId &&
        _useParts &&
        _partsTicket != null &&
        !useParts) {
      useParts = true;
    }
    if (state.recordId != recordId || _useParts != useParts) {
      _requests.reset();
      _clearSession();
      _useParts = useParts;
      unawaited(_stopAttached());
      state = TalkRecordPlayerState(
        recordId: recordId,
        durationMs: durationMs,
        unavailable: !playbackAllowed,
      );
    } else if (state.durationMs != durationMs ||
        state.unavailable == playbackAllowed) {
      if (!playbackAllowed && !state.unavailable) {
        _requests.reset();
        _clearSession();
        unawaited(_stopAttached());
      }
      state = state.copyWith(
        durationMs: durationMs,
        unavailable: !playbackAllowed,
      );
    }
    _attachedBackend = _backend;
    final scope = _requests.snapshot();
    _subscription ??= _attachedBackend!.states.listen((event) {
      if (scope.scopeCurrent) onBackendState(event);
    });
  }

  void _clearSession() {
    unawaited(_subscription?.cancel());
    _subscription = null;
    _ticket = null;
    _partsTicket = null;
    _partIndex = -1;
    _movingPart = false;
    _completed = false;
    _loadedUrl = null;
    _renewal = null;
    _sourceValid = false;
    _autoResumeBudget = _maxAutoResumeAttempts;
  }

  Future<void> _stopAttached() {
    final backend = _attachedBackend;
    if (backend == null) {
      return _stopPending;
    }
    final stopping = Future<void>.sync(backend.stop);
    final pendingSource = _sourcePending;
    final hasPendingSource = _sourceCount > 0;
    return _stopPending =
        Future.wait<void>([_stopPending, stopping, pendingSource])
            .then((_) async {
              if (hasPendingSource) await backend.stop();
            })
            .then((_) {})
            .catchError(_cleanupFailed);
  }

  Future<bool> _loadSource(
    TalkRecordDetailRequest request,
    TalkRecordPlayerBackend backend,
    String url,
    int positionMs,
  ) async {
    final previous = _sourcePending;
    final finished = Completer<void>();
    _sourcePending = finished.future;
    _sourceCount++;
    try {
      await previous;
      if (!request.current) return false;
      await backend.load(url, initialPositionMs: positionMs);
      if (!request.current) {
        _sourceValid = false;
        await backend.stop();
        return false;
      }
      _sourceValid = true;
      return true;
    } finally {
      _sourceCount--;
      finished.complete();
    }
  }

  void _cleanupFailed(Object error, StackTrace stack) {
    developer.log(
      'Playback UI teardown failed',
      name: 'talk_record',
      error: error.runtimeType,
      stackTrace: stack,
    );
  }

  Future<void> toggle() async {
    if (state.unavailable) {
      return;
    }
    if (!state.playing) {
      await play();
      return;
    }
    final request = _requests.begin();
    try {
      await _backend.pause();
      if (request.current) {
        state = state.copyWith(playing: false);
      }
    } on Object {
      if (request.current) {
        state = state.copyWith(playing: false, failure: true);
      }
    }
  }

  Future<void> play() async {
    if (state.unavailable || state.recordId.isEmpty) {
      return;
    }
    if (_completed) {
      await seekTo(0);
      return;
    }
    // 用户主动交互：恢复预算重置（自动恢复仅限同一交互后的有限次数）。
    _autoResumeBudget = _maxAutoResumeAttempts;
    final request = _requests.begin();
    final backend = _backend;
    try {
      await _stopPending;
      if (!request.current) {
        return;
      }
      await _ensureTicket(request, backend);
      if (!request.current) {
        return;
      }
      state = state.copyWith(failure: false, playing: true);
      await backend.play();
    } on Object {
      await _failed(request);
    }
  }

  Future<void> seekTo(int positionMs, {bool autoplay = true}) async {
    if (state.unavailable || state.recordId.isEmpty) {
      return;
    }
    // 用户主动交互：恢复预算重置（同 play()）。
    _autoResumeBudget = _maxAutoResumeAttempts;
    final request = _requests.begin();
    _completed = false;
    final backend = _backend;
    final clamped = positionMs.clamp(0, _maxPosition);
    try {
      await _stopPending;
      if (!request.current) {
        return;
      }
      await _ensureTicket(request, backend, clamped);
      if (!request.current) {
        return;
      }
      await backend.seek(_partPosition(clamped));
      if (!request.current) {
        return;
      }
      state = state.copyWith(positionMs: clamped, failure: false);
      if (autoplay) {
        state = state.copyWith(playing: true);
        await backend.play();
      }
    } on Object {
      await _failed(request);
    }
  }

  Future<void> _failed(TalkRecordDetailRequest request) async {
    if (!request.current) {
      return;
    }
    await _stopAttached();
    if (request.current) {
      _ticket = null;
      _partsTicket = null;
      _partIndex = -1;
      _loadedUrl = null;
      state = state.copyWith(playing: false, loaded: false, failure: true);
    }
  }

  void onBackendState(TalkRecordPlayerBackendState value) {
    if (!ref.mounted || state.recordId.isEmpty) {
      return;
    }
    if (value.blocked) {
      _requests.reset();
      _ticket = null;
      _partsTicket = null;
      _partIndex = -1;
      _loadedUrl = null;
      state = state.copyWith(playing: false, loaded: false, failure: true);
      return;
    }
    if (value.failed) {
      final request = _requests.begin();
      // 失败事件自带最后已知位置（原生 errorStream 与进度流不同步）：
      // 先并入全局播放位置，保证「按当前播放位置 resume」取点不回跳。
      // parts 模式下 value.positionMs 为段内位置，需映射到全局。
      final parts = _partsTicket?.parts;
      final part = parts != null && _partIndex >= 0 && _partIndex < parts.length
          ? parts[_partIndex]
          : null;
      final failedGlobalMs = part == null
          ? value.positionMs
          : part.offsetMs + value.positionMs;
      if (failedGlobalMs > state.positionMs) {
        state = state.copyWith(positionMs: failedGlobalMs);
      }
      if (_shouldAutoResumeAfterFailure()) {
        // 直连合同 §3（+ GAP-1：任意 S3 4xx=URL 失效）→ 重新 mint →
        // 按当前播放位置 resume（预算内自动，一次失败至多恢复有限次）。
        unawaited(_autoResumeAfterSourceFailure(request));
        return;
      }
      state = state.copyWith(playing: false, loaded: false, failure: true);
      unawaited(_failed(request));
      return;
    }
    if (_movingPart) return;
    final parts = _partsTicket?.parts;
    final part = parts != null && _partIndex >= 0 && _partIndex < parts.length
        ? parts[_partIndex]
        : null;
    _completed =
        value.completed && (part == null || _partIndex + 1 >= parts!.length);
    state = state.copyWith(
      positionMs: part == null
          ? value.positionMs
          : part.offsetMs + value.positionMs,
      durationMs: part == null && value.durationMs > 0
          ? value.durationMs
          : state.durationMs,
      playing: value.playing && !value.completed,
      loaded: _loadedUrl != null,
    );
    if (value.completed && part != null && _partIndex + 1 < parts!.length) {
      unawaited(_advancePart(parts[_partIndex + 1].offsetMs));
      return;
    }
    unawaited(_maybeRenew());
  }

  Future<void> _advancePart(int position) async {
    if (_movingPart) return;
    _movingPart = true;
    final request = _requests.begin();
    try {
      await _ensurePartsAt(request, _backend, position);
      if (!request.current) return;
      state = state.copyWith(
        positionMs: position,
        playing: true,
        failure: false,
      );
      _movingPart = false;
      await _backend.play();
    } on Object {
      await _failed(request);
    } finally {
      _movingPart = false;
    }
  }

  /// 失败是否为「presigned URL 过期/失效」签名且预算可用：仅当当前票据
  /// 已进入续签窗口或已过期、且确有已加载源时才自动恢复；新鲜票据上的
  /// 失败（撤权断流/解码错误等）保持原语义（停止 + 可手动重试）。
  bool _shouldAutoResumeAfterFailure() {
    if (_autoResumeBudget <= 0 ||
        _renewal != null ||
        !_sourceValid ||
        state.recordId.isEmpty) {
      return false;
    }
    final now = DateTime.now();
    if (_useParts) {
      final ticket = _partsTicket;
      return ticket != null &&
          (ticket.isExpired(now) || ticket.needsRenew(now, renewLead));
    }
    final ticket = _ticket;
    return ticket != null &&
        (ticket.isExpired(now) || ticket.needsRenew(now, renewLead));
  }

  /// Range 失败恢复：重新 mint（服务端重验 ACL）→ 按当前播放位置热载 resume。
  Future<void> _autoResumeAfterSourceFailure(
    TalkRecordDetailRequest request,
  ) async {
    _autoResumeBudget--;
    final backend = _backend;
    try {
      if (_useParts) {
        final position = state.positionMs;
        _partsTicket = null;
        _partIndex = -1;
        await _ensurePartsAt(request, backend, position);
        if (!request.current) return;
        state = state.copyWith(playing: true, failure: false);
        await backend.play();
      } else {
        final fresh = await ref
            .read(talkRecordPlaybackGatewayProvider)
            .openTicket(state.recordId, positionMs: state.positionMs);
        if (!request.current) return;
        final position = state.positionMs;
        if (!await _loadSource(request, backend, fresh.url, position)) {
          return;
        }
        _ticket = fresh;
        _loadedUrl = fresh.url;
        state = state.copyWith(playing: true, loaded: true, failure: false);
        await backend.play();
      }
    } on Object {
      // re-mint 被拒（撤权 → 403/404）或恢复失败：走既定停止路径。
      await _failed(request);
    }
  }

  Future<void> _maybeRenew() async {
    if (_useParts) {
      final ticket = _partsTicket;
      if (_renewal != null ||
          ticket == null ||
          !state.playing ||
          !ticket.needsRenew(DateTime.now(), renewLead)) {
        return;
      }
      final request = _requests.snapshot();
      _renewal = request;
      _movingPart = true;
      var resume = false;
      try {
        _partsTicket = null;
        _partIndex = -1;
        await _ensurePartsAt(request, _backend, state.positionMs);
        resume = request.current && state.playing;
      } on Object {
        await _failed(request);
      } finally {
        _movingPart = false;
        if (identical(_renewal, request)) _renewal = null;
      }
      if (resume && request.current) {
        try {
          await _backend.play();
        } on Object {
          await _failed(request);
        }
      }
      return;
    }
    final ticket = _ticket;
    if (_renewal != null ||
        ticket == null ||
        !state.playing ||
        !ticket.needsRenew(DateTime.now(), renewLead)) {
      return;
    }
    final request = _requests.snapshot();
    _renewal = request;
    final backend = _backend;
    final id = state.recordId;
    var resume = false;
    try {
      final renewed = await ref
          .read(talkRecordPlaybackGatewayProvider)
          .renewTicket(id, ticket);
      if (!request.current) {
        return;
      }
      final position = state.positionMs, playing = state.playing;
      if (!await _loadSource(request, backend, renewed.url, position)) {
        return;
      }
      _ticket = renewed;
      _loadedUrl = renewed.url;
      resume = playing;
    } on Object {
      await _failed(request);
    } finally {
      if (identical(_renewal, request)) {
        _renewal = null;
      }
    }
    if (resume && request.current) {
      try {
        await backend.play();
      } on Object {
        await _failed(request);
      }
    }
  }

  Future<void> _ensureTicket(
    TalkRecordDetailRequest request,
    TalkRecordPlayerBackend backend, [
    int? targetPosition,
  ]) async {
    if (_useParts) {
      await _ensurePartsAt(
        request,
        backend,
        targetPosition ?? state.positionMs,
      );
      return;
    }
    final now = DateTime.now(), ticket = _ticket;
    if (ticket != null && !ticket.isExpired(now) && _sourceValid) {
      if (ticket.needsRenew(now, renewLead)) {
        await _maybeRenew();
      }
      return;
    }
    final id = state.recordId, position = state.positionMs;
    final fresh = await ref
        .read(talkRecordPlaybackGatewayProvider)
        .openTicket(id, positionMs: position);
    if (!request.current) {
      return;
    }
    if (!await _loadSource(request, backend, fresh.url, position)) {
      return;
    }
    _ticket = fresh;
    _loadedUrl = fresh.url;
    state = state.copyWith(loaded: true);
  }

  int _partPosition(int position) {
    final parts = _partsTicket?.parts;
    if (parts == null || _partIndex < 0 || _partIndex >= parts.length) {
      return position;
    }
    return (position - parts[_partIndex].offsetMs).clamp(
      0,
      parts[_partIndex].durationMs,
    );
  }

  Future<void> _ensurePartsAt(
    TalkRecordDetailRequest request,
    TalkRecordPlayerBackend backend,
    int position,
  ) async {
    var ticket = _partsTicket;
    if (ticket == null || !DateTime.now().isBefore(ticket.expiresAt)) {
      ticket = await ref
          .read(talkRecordPartsPlaybackGatewayProvider)
          .openTicket(state.recordId);
      if (!request.current) return;
      _partsTicket = ticket;
      _partIndex = -1;
    }
    final parts = ticket.parts;
    var index = parts.indexWhere((p) => position < p.offsetMs + p.durationMs);
    if (index < 0) index = parts.length - 1;
    if (!_sourceValid ||
        _partIndex != index ||
        _loadedUrl != parts[index].url) {
      final wasMoving = _movingPart;
      _movingPart = true;
      try {
        final loaded = await _loadSource(
          request,
          backend,
          parts[index].url,
          (position - parts[index].offsetMs).clamp(0, parts[index].durationMs),
        );
        if (!loaded) return;
      } finally {
        _movingPart = wasMoving;
      }
      if (!request.current) return;
      _partIndex = index;
      _loadedUrl = parts[index].url;
      state = state.copyWith(
        loaded: true,
        durationMs: parts.last.offsetMs + parts.last.durationMs,
      );
    }
  }

  int get _maxPosition => state.durationMs > 0 ? state.durationMs : 1 << 40;

  Future<void> detach() async {
    _requests.reset();
    _clearSession();
    final request = _requests.snapshot();
    await _stopAttached();
    if (request.current) {
      state = state.copyWith(playing: false, loaded: false);
    }
  }

  Future<void> scrubTo(int positionMs) => seekTo(positionMs, autoplay: false);
}

final talkRecordPlayerProvider =
    NotifierProvider<TalkRecordPlayerNotifier, TalkRecordPlayerState>(
      TalkRecordPlayerNotifier.new,
    );
