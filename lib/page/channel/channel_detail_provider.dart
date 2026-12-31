part of 'channel_provider.dart';

@riverpod
class ChannelDetailNotifier extends _$ChannelDetailNotifier {
  ChannelApi get _api => ref.read(channelApiProvider);
  String? _channelId;
  String? _requestedChannelId;
  String? get requestedChannelId => _requestedChannelId;
  final Set<String> _deletedChannelIds = {};
  // 叠页快照：切换目标前保存当前 personal 频道的完整状态，返回原目标时
  // 立即恢复渲染（J07：不用另一目标/清空态闪现）。受保护（workspace/未知
  // scope）内容按 C3 不做快照恢复；认证切换与频道删除事件会使快照失效。
  static const int _maxTargetSnapshots = 8;
  final Map<String, ChannelDetailState> _targetSnapshots = {};
  @visibleForTesting
  ChannelDetailState? debugSnapshotFor(String channelId) =>
      _targetSnapshots[channelId];
  @visibleForTesting
  void debugSeedSnapshot(String channelId, ChannelDetailState state) {
    _targetSnapshots[channelId] = state;
  }

  @visibleForTesting
  void debugSetChannelId(String? channelId) => _channelId = channelId;
  StreamSubscription<ChannelNewMessageEvent>? _channelNewMessageSub;
  StreamSubscription<ChannelMessageDeletedEvent>? _channelMessageDeletedSub;
  StreamSubscription<ChannelStateChangedEvent>? _channelStateChangedSub;
  // 消息分页 in-flight 互斥：state.isLoading 只在 loadChannel 置位，
  // loadMessages/loadMoreMessages 从不置位，故不能用它做并发守卫（会形同
  // 虚设导致快速滚动重复拉取/重复插入）。用独立私有标志。
  int? _loadingMoreGeneration;
  String? _messageCursor;
  int _messageGeneration = 0;
  int _channelLoadGeneration = 0;
  int _channelTargetGeneration = 0;
  // REST 返回前还不知道正式 ID，只在本次发布期间记录先到的删除事件。
  Set<String>? _removedDuringPublish;
  Set<String>? _removedDuringPage;

  void _advanceChannelTarget() {
    _channelTargetGeneration++;
    _removedDuringPublish = null;
    _removedDuringPage = null;
  }

  @override
  ChannelDetailState build() {
    UserRepoLocal.to.addAuthListener(_onAuthChanged);
    _channelNewMessageSub ??= AppEventBus.on<ChannelNewMessageEvent>().listen((
      event,
    ) {
      _handleRealtimeMessage(event);
    });
    _channelMessageDeletedSub ??= AppEventBus.on<ChannelMessageDeletedEvent>()
        .listen((event) {
          _handleRealtimeMessageDeleted(event);
        });
    _channelStateChangedSub ??= AppEventBus.on<ChannelStateChangedEvent>()
        .listen((event) {
          _handleChannelStateChanged(event);
        });
    ref.onDispose(() {
      UserRepoLocal.to.removeAuthListener(_onAuthChanged);
      _channelNewMessageSub?.cancel();
      _channelNewMessageSub = null;
      _channelMessageDeletedSub?.cancel();
      _channelMessageDeletedSub = null;
      _channelStateChangedSub?.cancel();
      _channelStateChangedSub = null;
    });

    return const ChannelDetailState();
  }

  void _onAuthChanged() {
    if (!ref.mounted) return;
    _channelId = null;
    _requestedChannelId = null;
    _deletedChannelIds.clear();
    _targetSnapshots.clear();
    _messageCursor = null;
    _messageGeneration++;
    _channelLoadGeneration++;
    _advanceChannelTarget();
    state = const ChannelDetailState();
  }

  /// 读取指定目标的最近快照（叠页返回/页面归属过滤兜底）。
  ChannelDetailState? snapshotFor(String channelId) =>
      _targetSnapshots[channelId];

  void _snapshotCurrentTarget() {
    final id = _channelId;
    final channel = state.channel;
    if (id == null || channel == null || channel.scope != 'personal') return;
    _targetSnapshots[id] = state.copyWith(
      isPublishing: false,
      isLoading: false,
      error: null,
    );
    while (_targetSnapshots.length > _maxTargetSnapshots) {
      _targetSnapshots.remove(_targetSnapshots.keys.first);
    }
  }

  /// 切换目标后的初始状态：personal 快照立即恢复，其余走加载态。
  ChannelDetailState _restoredInitialState(String channelId) {
    final snapshot = _targetSnapshots[channelId];
    if (snapshot != null && snapshot.channel?.scope == 'personal') {
      return snapshot.copyWith(isLoading: false, error: null);
    }
    return const ChannelDetailState(isLoading: true);
  }

  /// 加载频道详情
  Future<void> loadChannel(String channelId) async {
    if (UserRepoLocal.to.isAuthTransitioning) return;
    _deletedChannelIds.clear();
    _requestedChannelId = channelId;
    final loadGeneration = ++_channelLoadGeneration;
    bool isCurrent() => ref.mounted && loadGeneration == _channelLoadGeneration;
    final service = ref.read(channelServiceProvider);
    if (_channelId != channelId) {
      _snapshotCurrentTarget();
      _advanceChannelTarget();
      _channelId = null;
      state = _restoredInitialState(channelId);
    } else if (state.channel != null && state.channel!.scope != 'personal') {
      _advanceChannelTarget();
      _channelId = null;
      state = _restoredInitialState(channelId);
    }
    _messageCursor = null;
    _messageGeneration++;

    // 1. 优先尝试从本地缓存加载并立即渲染（秒开），提前拿到并保留管理员/创建者等角色信息
    ChannelModel? cached;
    try {
      cached = await service.getChannel(channelId, isCurrent: isCurrent);
    } catch (error) {
      iPrint('loadChannel cache failed: $error');
      if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
      _channelId = null;
      _advanceChannelTarget();
      state = const ChannelDetailState().copyWith(error: t.common.loadError);
      return;
    }
    if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
    if (cached != null && _deletedChannelIds.contains(cached.id.toString())) {
      _invalidateDeletedChannel();
      return;
    }
    // 旧 SQLite 快照没有 scope，不能把来源未知当作个人频道离线展示。
    final protectedCache = cached != null && cached.scope != 'personal';
    if (cached != null && !protectedCache) {
      _channelId = cached.id.toString();
      state = state.copyWith(channel: cached, isLoading: true, error: null);
      // 预先拉取本地缓存的消息
      await loadMessages(cached.id.toString());
      if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
    } else {
      _channelId = null;
      state = const ChannelDetailState(isLoading: true);
    }

    try {
      // 2. 在后台静默/刷新网络最新详情，保证 has_purchased 等权益及消息的最终一致性
      ChannelModel? channel = cached != null && !protectedCache
          ? await service.refreshChannelChecked(
              cached.id.toString(),
              isCurrent: isCurrent,
            )
          : await service.refreshChannel(channelId, isCurrent: isCurrent);
      if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
      if (channel != null &&
          _deletedChannelIds.contains(channel.id.toString())) {
        _invalidateDeletedChannel();
        return;
      }
      if (channel == null && cached == null) {
        // 兼容通过 custom_id 进入详情的场景；该 API 结果同样必须落缓存。
        channel = await _api.getChannelByCustomIdChecked(channelId);
        if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
        if (_deletedChannelIds.contains(channel.id.toString())) {
          _invalidateDeletedChannel();
          return;
        }
        await service.cacheChannelSnapshot(
          channel,
          isCurrent: () =>
              isCurrent() &&
              !_deletedChannelIds.contains(channel!.id.toString()),
        );
        if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
        if (_deletedChannelIds.contains(channel.id.toString())) {
          _invalidateDeletedChannel();
          return;
        }
      }
      if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
      if (channel != null) {
        final effectiveChannelId = channel.id != '0'
            ? channel.id.toString()
            : channelId;
        _channelId = effectiveChannelId;
        state = state.copyWith(channel: channel, isLoading: false);
        // 静默刷新并载入最新消息
        await loadMessages(effectiveChannelId);
        if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
      } else if (cached != null && !protectedCache) {
        // 远端加载失败但本地已有缓存时，允许降级走本地缓存（无网络离线进入）
        state = state.copyWith(isLoading: false);
      } else {
        _channelId = null;
        state = state.copyWith(
          isLoading: false,
          error: protectedCache
              ? t.common.loadError
              : t.channel.channelNotFound,
        );
      }
    } catch (e) {
      iPrint('loadChannel failed: $e');
      if (!ref.mounted || loadGeneration != _channelLoadGeneration) return;
      final temporaryFailure =
          e is http.NetworkException ||
          (e is http.HttpException && {502, 503, 504}.contains(e.code));
      if (!temporaryFailure) {
        _channelId = null;
        _advanceChannelTarget();
        _messageGeneration++;
        state = const ChannelDetailState().copyWith(error: t.common.loadError);
        return;
      }
      if (cached != null && !protectedCache) {
        // 允许降级使用本地缓存，清除 loading 状态
        state = state.copyWith(isLoading: false);
      } else {
        _channelId = null;
        state = state.copyWith(isLoading: false, error: t.common.loadError);
      }
    }
  }

  /// 加载频道消息
  Future<void> loadMessages(
    String channelId, {
    int? cursor,
    int limit = 20,
  }) async {
    if (UserRepoLocal.to.isAuthTransitioning) return;
    if (cursor == null) {
      _messageCursor = null;
      _messageGeneration++;
    }
    await _loadMessagePage(channelId, cursor: cursor?.toString(), limit: limit);
  }

  Future<void> _loadMessagePage(
    String channelId, {
    String? cursor,
    int limit = 20,
  }) async {
    final generation = _messageGeneration;
    final removed = _removedDuringPage = <String>{...?_removedDuringPublish};
    bool current() =>
        ref.mounted &&
        generation == _messageGeneration &&
        identical(removed, _removedDuringPage);
    try {
      final page = await _api.getMessagesPage(
        channelId: channelId,
        cursor: cursor,
        limit: limit,
      );
      if (!current()) return;
      _messageCursor = page.nextCursor;
      final items = page.list.where((row) => !removed.contains(row.id));
      state = state.copyWith(
        messages: cursor == null
            ? items.toList(growable: false)
            : [...state.messages, ...items],
        hasMore: page.hasMore,
      );
    } catch (e) {
      iPrint('loadMessages failed: $e');
      if (!current()) return;
      state = state.copyWith(error: t.common.loadError);
    } finally {
      if (identical(removed, _removedDuringPage)) {
        _removedDuringPage = null;
      }
    }
  }

  /// 加载更多消息
  Future<void> loadMoreMessages() async {
    if (_channelId == null ||
        _loadingMoreGeneration == _messageGeneration ||
        !state.hasMore ||
        _messageCursor == null) {
      return;
    }
    final generation = _messageGeneration;
    _loadingMoreGeneration = generation;
    try {
      await _loadMessagePage(_channelId!, cursor: _messageCursor);
    } finally {
      if (_loadingMoreGeneration == generation) _loadingMoreGeneration = null;
    }
  }

  /// 发布消息
  ///
  /// 权限守卫：仅 creator/admin/editor 角色允许发布。
  /// 守卫在任何状态变更（isPublishing）和网络请求之前执行，
  /// 避免无权用户触发无谓的 API 调用与 UI 抖动。
  Future<bool> publishMessage({
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    String? expectedChannelId,
  }) async {
    if (_channelId == null || state.isPublishing) return false;
    if (expectedChannelId != null &&
        _channelId != expectedChannelId &&
        !(state.channel?.id.toString() == _channelId &&
            state.channel?.customId == expectedChannelId)) {
      return false;
    }
    final targetChannelId = _channelId!;
    final generation = _channelTargetGeneration;

    // 权限守卫：当频道已加载时，拒绝无发布权限的角色（订阅者/未订阅）。
    final currentChannel = state.channel;
    if (currentChannel != null && !currentChannel.userRole.canPublish) {
      return false;
    }

    final removed = _removedDuringPublish = <String>{...?_removedDuringPage};
    state = state.copyWith(isPublishing: true);

    try {
      final normalizedType = ChannelMessageType.fromMessageType(msgType);
      // 走 ChannelService：它会在 API 成功后执行 _messageRepo.saveMessage 落库。
      // 之前直连 _api.publishMessage 的写法会让新消息仅存在于内存 state 中，
      // 下次进入详情页要等 S2C 回显才能看到自己的发言。
      final message = await ref
          .read(channelServiceProvider)
          .publishMessage(
            channelId: targetChannelId,
            content: content,
            msgType: normalizedType,
            payload: payload,
          );

      if (!ref.mounted ||
          !identical(_removedDuringPublish, removed) ||
          generation != _channelTargetGeneration ||
          targetChannelId != _channelId) {
        return false;
      }
      return _finishPublish(message, removed);
    } catch (e) {
      iPrint('publishMessage failed: $e');
      if (ref.mounted &&
          identical(_removedDuringPublish, removed) &&
          generation == _channelTargetGeneration &&
          targetChannelId == _channelId) {
        state = state.copyWith(
          isPublishing: false,
          error: t.channel.publishFailed,
        );
      }
      return false;
    } finally {
      if (identical(_removedDuringPublish, removed)) {
        _removedDuringPublish = null;
      }
    }
  }

  /// 标记已读
  ///
  /// 发布已恢复的附件消息：先按目标页当前性预留投递，成功后结算收据。
  Future<bool> publishRecoveredMessage({
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    String? expectedChannelId,
    required ReserveAttachmentRecoveryDispatch reserve,
  }) async {
    if (_channelId == null || state.isPublishing) return false;
    if (expectedChannelId != null &&
        _channelId != expectedChannelId &&
        !(state.channel?.id.toString() == _channelId &&
            state.channel?.customId == expectedChannelId)) {
      return false;
    }
    final targetChannelId = _channelId!;
    final generation = _channelTargetGeneration;
    final currentChannel = state.channel;
    if (currentChannel != null && !currentChannel.userRole.canPublish) {
      return false;
    }
    final removed = _removedDuringPublish = <String>{...?_removedDuringPage};
    state = state.copyWith(isPublishing: true);
    try {
      final normalizedType = ChannelMessageType.fromMessageType(msgType);
      final message = await ref
          .read(channelServiceProvider)
          .publishRecoveredMessage(
            channelId: targetChannelId,
            content: content,
            msgType: normalizedType,
            payload: payload,
            isTargetCurrent: () =>
                ref.mounted &&
                identical(_removedDuringPublish, removed) &&
                generation == _channelTargetGeneration &&
                targetChannelId == _channelId,
            reserve: reserve,
          );
      if (!ref.mounted ||
          !identical(_removedDuringPublish, removed) ||
          generation != _channelTargetGeneration ||
          targetChannelId != _channelId) {
        return false;
      }
      return _finishPublish(message, removed);
    } catch (e) {
      iPrint('publishRecoveredMessage failed: $e');
      if (ref.mounted &&
          identical(_removedDuringPublish, removed) &&
          generation == _channelTargetGeneration &&
          targetChannelId == _channelId) {
        state = state.copyWith(
          isPublishing: false,
          error: t.channel.publishFailed,
        );
      }
      return false;
    } finally {
      if (identical(_removedDuringPublish, removed)) {
        _removedDuringPublish = null;
      }
    }
  }

  bool _finishPublish(ChannelMessageModel? message, Set<String> removed) {
    if (message == null) {
      state = state.copyWith(
        isPublishing: false,
        error: t.channel.publishFailed,
      );
      return false;
    }
    final visible = removed.isEmpty
        ? state.messages
        : state.messages.where((row) => !removed.contains(row.id)).toList();
    final alreadyHandled =
        removed.contains(message.id) ||
        visible.any((row) => row.id == message.id);
    state = state.copyWith(
      messages: alreadyHandled ? visible : [message, ...visible],
      isPublishing: false,
      error: null,
    );
    return true;
  }

  /// 走 ChannelService，保证服务端、本地 DB、事件三者一致。
  /// 之前直连 _api.markAsRead 的写法会让本地 unread_count 与 UI 徽标
  /// 始终停留在旧值，必须走服务层。
  Future<void> markAsRead(String messageId) async {
    if (_channelId == null) return;
    await ChannelService.to.markAsRead(_channelId!, messageId);
  }

  void _handleRealtimeMessage(ChannelNewMessageEvent event) {
    if (_channelId == null || event.channelId != _channelId) return;
    if (!ref.mounted) return;

    try {
      final incoming = ChannelMessageModel.fromJson(event.message);
      if ((_removedDuringPublish?.contains(incoming.id) ?? false) ||
          (_removedDuringPage?.contains(incoming.id) ?? false)) {
        return;
      }
      final exists = state.messages.any((msg) => msg.id == incoming.id);
      if (exists) return;

      state = state.copyWith(messages: [incoming, ...state.messages]);
    } catch (_) {
      // 忽略解析失败，保留现有状态
    }
  }

  void _handleRealtimeMessageDeleted(ChannelMessageDeletedEvent event) {
    handleMessageDeletedEvent(event);
  }

  /// 让外部（测试或事件回调）明确执行删除逻辑
  void handleMessageDeletedEvent(ChannelMessageDeletedEvent event) {
    if (_channelId == null || event.channelId != _channelId) return;
    if (!ref.mounted) return;

    removeMessageLocally(event.messageId);
  }

  void _handleChannelStateChanged(ChannelStateChangedEvent event) {
    if (!ref.mounted) return;
    if (event.action == 'channel_deleted') {
      _targetSnapshots.remove(event.channelId);
      if (_channelId == null && _requestedChannelId != null) {
        _deletedChannelIds.add(event.channelId);
      }
      if (event.channelId == _channelId ||
          event.channelId == _requestedChannelId) {
        _invalidateDeletedChannel();
        return;
      }
    }
    if (_channelId == null || event.channelId != _channelId) return;

    switch (event.action) {
      case 'message_ack':
        final localId = channelDecimalId(
          event.payload['local_id'],
          allowNegative: true,
        );
        final realId = channelDecimalId(event.payload['real_id']);
        if (localId != null && realId != null) {
          final updated = state.messages
              .map((m) => m.id == localId ? m.copyWith(id: realId) : m)
              .toList();
          state = state.copyWith(messages: updated);
        }
        break;
      case 'channel_updated':
        final channelData = event.payload['channel'];
        if (channelData is Map) {
          state = state.copyWith(
            channel: ChannelModel.fromJson(
              Map<String, dynamic>.from(channelData),
            ),
          );
        }
        break;
      case 'channel_message_edited':
        // 后端 channel_message_edited 推送：原地替换该条消息内容
        // （本地库已由 ChannelService 同步更新，此处只刷内存态）
        final editedId = event.payload['message_id']?.toString() ?? '';
        final newContent = event.payload['content']?.toString() ?? '';
        if (editedId.isNotEmpty) {
          final updated = state.messages
              .map(
                (m) => m.id.toString() == editedId
                    ? m.copyWith(content: newContent)
                    : m,
              )
              .toList(growable: false);
          state = state.copyWith(messages: updated);
        }
        break;
      case 'channel_order_refunded':
        // G-C01：退款反向同步。S2C 链已删订阅行并复位本地 has_purchased，
        // 内存态 channel 快照必须权威重拉，否则付费门/订阅按钮滞留旧权益。
        unawaited(loadChannel(event.channelId));
        break;
      case 'channel_order_paid':
        // G-C15：多端购买反向同步。另一台设备支付让 has_purchased 变化，
        // 本端正打开的详情不重拉则付费墙滞留（与相邻 action 分支同风格）。
        unawaited(loadChannel(event.channelId));
        break;
      default:
        break;
    }
  }

  void _invalidateDeletedChannel() {
    _channelId = null;
    _messageCursor = null;
    _channelLoadGeneration++;
    _advanceChannelTarget();
    _messageGeneration++;
    state = const ChannelDetailState().copyWith(
      error: t.channel.channelDeleted,
    );
  }

  /// 立刻更新消息的置顶状态，不等待后端推送
  void updateMessagePinned(String messageId, bool pinned) {
    final updated = state.messages
        .map(
          (message) => message.id.toString() == messageId
              ? message.copyWith(isPinned: pinned)
              : message,
        )
        .toList(growable: false);
    state = state.copyWith(messages: updated);
  }

  /// 立刻更新指定消息的点赞反应状态，供详情卡片与阅读页双向高保真同步
  void updateMessageReaction(String messageId, bool liked, int totalLikes) {
    final updated = state.messages
        .map((message) {
          if (message.id.toString() == messageId) {
            // 构造新的 reactionSummary
            final Map<String, int> summary = Map<String, int>.from(
              message.reactionSummary ?? {},
            );
            summary[ChannelReactionType.like] = totalLikes;

            // 构造新的 myReactions
            final List<String> myReactions = List<String>.from(
              message.myReactions,
            );
            if (liked) {
              if (!myReactions.contains(ChannelReactionType.like)) {
                myReactions.add(ChannelReactionType.like);
              }
            } else {
              myReactions.remove(ChannelReactionType.like);
            }

            return message.copyWith(
              reactionSummary: summary,
              myReactions: myReactions,
            );
          }
          return message;
        })
        .toList(growable: false);
    state = state.copyWith(messages: updated);
  }

  /// 立刻从列表移除指定消息
  void removeMessageLocally(String messageId) {
    _removedDuringPublish?.add(messageId);
    _removedDuringPage?.add(messageId);
    final nextMessages = state.messages
        .where((message) => message.id.toString() != messageId)
        .toList(growable: false);
    if (nextMessages.length == state.messages.length) return;
    state = state.copyWith(messages: nextMessages);
  }
}

/// 创建频道 Notifier
