import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:imboy/component/helper/func.dart' show iPrint;
import 'package:imboy/i18n/strings.g.dart' show t;
import 'package:imboy/service/creation_receipt/channel_creation_receipt_service.dart';
import 'package:imboy/service/creation_receipt/creation_receipt_flow.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/store/model/channel_model.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';
import 'package:imboy/store/model/channel_message_model.dart';
import 'package:imboy/store/model/channel_stats_model.dart';
import 'package:imboy/store/api/channel_api.dart';
import 'package:imboy/component/http/http_exceptions.dart' as http;
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/app_core/feature_flags/app_manifest_service.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/websocket_events.dart'
    show WebSocketStatusChangedEvent;

import 'channel_di_provider.dart';
import 'channel_snapshot_sync.dart';

part 'channel_provider.g.dart';
part 'create_channel_state.dart';
part 'channel_detail_state.dart';
part 'channel_detail_provider.dart';
part 'channel_post_search_provider.dart';

/// 频道未读总数缓存（进程内）
///
/// 通过事件总线监听未读变化，在内存中维护一个同步可读的最新值，
/// 供 sync Provider 直接返回。
class _ChannelUnreadCountCache {
  _ChannelUnreadCountCache._();

  static final _ChannelUnreadCountCache instance = _ChannelUnreadCountCache._();

  final StreamController<void> _updates = StreamController<void>.broadcast();
  StreamSubscription<ChannelUnreadCountUpdatedEvent>? _unreadCountSub;
  StreamSubscription<ChannelNewMessageEvent>? _newMessageSub;
  StreamSubscription<WebSocketStatusChangedEvent>? _websocketStatusSub;
  StreamSubscription<ChannelStateChangedEvent>? _channelStateSub;

  bool _started = false;
  int _value = 0;

  int get value => _value;
  Stream<void> get updates => _updates.stream;

  void start() {
    if (_started) return;
    _started = true;

    // 冷启动优先做一次服务端权威对账，再刷新本地总未读缓存。
    unawaited(_syncFromServerAndDb(trigger: 'cache_start'));

    _unreadCountSub ??= AppEventBus.on<ChannelUnreadCountUpdatedEvent>().listen(
      (_) {
        unawaited(_syncFromDb());
      },
    );
    _newMessageSub ??= AppEventBus.on<ChannelNewMessageEvent>().listen((_) {
      unawaited(_syncFromDb());
    });
    _websocketStatusSub ??= AppEventBus.on<WebSocketStatusChangedEvent>()
        .listen((event) {
          if (event.status.toLowerCase() != 'connected') return;
          unawaited(_syncFromServerAndDb(trigger: 'ws_connected'));
        });
    // 订阅/退订/删除会改变总未读集合（例如退订一个有 5 条未读的频道，
    // 订阅行消失后 SUM 少 5）。不监听的话总未读缓存会滞留到下次推送或
    // 重连才会对齐。
    _channelStateSub ??= AppEventBus.on<ChannelStateChangedEvent>().listen((
      event,
    ) {
      switch (event.action) {
        case 'channel_unsubscribed':
        case 'channel_deleted':
        case 'channel_subscribed':
          unawaited(_syncFromDb());
          break;
        default:
          break;
      }
    });
  }

  Future<int> refresh() => _syncFromDb();

  Future<void> _syncFromServerAndDb({required String trigger}) async {
    await ChannelService.to.syncUnreadSummary(trigger: trigger);
    await _syncFromDb();
  }

  Future<int> _syncFromDb() async {
    try {
      final total = await ChannelService.to.getTotalUnreadCount();
      if (total != _value) {
        _value = total;
        if (!_updates.isClosed) {
          _updates.add(null);
        }
      }
      return _value;
    } catch (_) {
      return _value;
    }
  }
}

final _channelUnreadCountCache = _ChannelUnreadCountCache.instance;

/// 频道列表状态
class ChannelListState {
  final List<ChannelModel> channels;
  final bool isLoading;
  final bool hasMore;
  final String? cursor;
  final String? error;
  final bool syncError;
  final ChannelListState? managedSnapshot;

  ChannelListState get managed => managedSnapshot ?? const ChannelListState();

  const ChannelListState({
    this.channels = const [],
    this.isLoading = false,
    this.hasMore = false,
    this.cursor,
    this.error,
    this.syncError = false,
    this.managedSnapshot,
  });

  ChannelListState copyWith({
    List<ChannelModel>? channels,
    bool? isLoading,
    bool? hasMore,
    String? cursor,
    String? error,
    bool clearCursor = false,
    ChannelListState? managed,
    bool? syncError,
  }) {
    return ChannelListState(
      channels: channels ?? this.channels,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      cursor: clearCursor ? null : (cursor ?? this.cursor),
      error: error,
      syncError: syncError ?? this.syncError,
      managedSnapshot: managed ?? managedSnapshot,
    );
  }
}

/// 频道列表 Notifier
@riverpod
class ChannelListNotifier extends _$ChannelListNotifier {
  ChannelApi get _api => ref.read(channelApiProvider);
  StreamSubscription<ChannelStateChangedEvent>? _stateChangedSub;
  Future<void>? _subscribedChannelsLoad;
  String? _account;
  int? _sessionGeneration;
  bool _authTransitioning = false;
  String? _subscribedLoadAccount;
  int _subscribedGeneration = 0;
  int _managedGeneration = 0;
  bool _refreshSubscribedAfterLoad = false;
  bool _refreshManagedAfterLoad = false;
  int _managedRequests = 0;

  @override
  ChannelListState build() {
    _account = UserRepoLocal.to.currentUid;
    _sessionGeneration = UserRepoLocal.to.sessionGeneration;
    _authTransitioning = UserRepoLocal.to.isAuthTransitioning;
    UserRepoLocal.to.addAuthListener(_onAuthChanged);
    // 订阅/退订/删除：S2C 广播后自动对齐本地列表，避免用户看到过时快照。
    _stateChangedSub ??= AppEventBus.on<ChannelStateChangedEvent>().listen(
      _handleChannelStateChanged,
    );
    ref.onDispose(() {
      _stateChangedSub?.cancel();
      _stateChangedSub = null;
      UserRepoLocal.to.removeAuthListener(_onAuthChanged);
    });
    return const ChannelListState();
  }

  void _handleChannelStateChanged(ChannelStateChangedEvent event) {
    if (!ref.mounted) return;
    _ensureAccount();
    switch (event.action) {
      case 'channel_unsubscribed':
      case 'channel_deleted':
        _subscribedGeneration++;
        if (_subscribedChannelsLoad != null) {
          _refreshSubscribedAfterLoad = true;
        }
        // 本地过滤即可，无需网络往返，保留分页游标。
        final next = state.channels
            .where((c) => c.id.toString() != event.channelId)
            .toList(growable: false);
        var managed = state.managed;
        if (event.action == 'channel_deleted') {
          _managedGeneration++;
          if (_managedRequests > 0) _refreshManagedAfterLoad = true;
          managed = managed.copyWith(
            channels: managed.channels
                .where((c) => c.id.toString() != event.channelId)
                .toList(growable: false),
            isLoading: false,
            error: managed.error,
          );
        }
        state = state.copyWith(
          channels: next,
          isLoading: false,
          managed: managed,
          error: state.error,
        );
        break;
      case 'channel_subscribed':
        // 新订阅需要完整 channel 数据，走一次权威拉取。
        if (_subscribedChannelsLoad != null) {
          _subscribedGeneration++;
          _refreshSubscribedAfterLoad = true;
        } else {
          unawaited(loadSubscribedChannels());
        }
        break;
      default:
        break;
    }
  }

  void _ensureAccount() {
    final user = UserRepoLocal.to;
    final account = user.currentUid;
    if (_account == account &&
        _sessionGeneration == user.sessionGeneration &&
        _authTransitioning == user.isAuthTransitioning) {
      return;
    }
    _account = account;
    _sessionGeneration = user.sessionGeneration;
    _authTransitioning = user.isAuthTransitioning;
    _subscribedGeneration++;
    _managedGeneration++;
    _refreshSubscribedAfterLoad = false;
    _refreshManagedAfterLoad = false;
    _subscribedChannelsLoad = null;
    _subscribedLoadAccount = null;
    state = const ChannelListState();
  }

  void _onAuthChanged() {
    if (ref.mounted) _ensureAccount();
  }

  /// 加载订阅的频道列表
  ///
  /// 订阅动作、页面回到前台、下拉刷新和 S2C 事件可能同时要求刷新。
  /// 统一复用同一个 in-flight 请求，避免调用方各自 reload 造成按钮闪烁和重复 GET。
  Future<void> loadSubscribedChannels() {
    _ensureAccount();
    if (_authTransitioning) return Future.value();
    final inFlight = _subscribedChannelsLoad;
    if (inFlight != null && _subscribedLoadAccount == _account) return inFlight;

    final account = _account;
    final generation = ++_subscribedGeneration;
    final request = _loadSubscribedChannels(account, generation);
    late final Future<void> coordinatedRequest;
    coordinatedRequest = request.whenComplete(() {
      if (identical(_subscribedChannelsLoad, coordinatedRequest)) {
        _subscribedChannelsLoad = null;
        _subscribedLoadAccount = null;
        if (_refreshSubscribedAfterLoad && ref.mounted) {
          _refreshSubscribedAfterLoad = false;
          unawaited(loadSubscribedChannels());
        }
      }
    });
    _subscribedChannelsLoad = coordinatedRequest;
    _subscribedLoadAccount = account;
    return coordinatedRequest;
  }

  Future<void> _loadSubscribedChannels(String? account, int generation) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      // W07.b/c（C2）：manifest 声明 list_contracts（恰为整数 1）时走
      // 签名游标协议（首页 token=null）；未声明 → legacy page/size 路径
      // 逐字不变（J27.a/b）。两族 envelope 均为 ChannelPageResult 形状。
      final result = AppManifestService.manifest?.listCursorGateEnabled ?? false
          ? await _api.getSubscribedChannelsCursorPage(limit: 50)
          : await _api.getSubscribedChannelsPage(limit: 50);
      // 检查 provider 是否仍然有效
      if (!ref.mounted ||
          account != UserRepoLocal.to.currentUid ||
          generation != _subscribedGeneration) {
        return;
      }
      state = state.copyWith(
        channels: result.list,
        isLoading: false,
        syncError: false,
        hasMore: result.hasMore,
        cursor: result.nextCursor,
        clearCursor: result.nextCursor == null,
      );
      // 列表可用后异步对账本地订阅 + 未读汇总，失败不阻断页面渲染。
      // 必须先对账订阅表再对账未读：订阅表缺行时未读 UPDATE 是空操作，
      // 未读汇总对账只能修正已存在的行（Slice-1 回归，840919d0 移除了
      // 冷启动 syncSubscribedChannels 调用点）。
      unawaited(() async {
        bool isCurrent() =>
            ref.mounted &&
            !_authTransitioning &&
            account != null &&
            account.isNotEmpty &&
            account == UserRepoLocal.to.currentUid &&
            generation == _subscribedGeneration;
        if (!isCurrent()) return;
        final repo = ref.read(channelServiceProvider).repo;
        final stored = await syncChannelSnapshot(
          repo: repo,
          channels: result.list,
          isCurrent: isCurrent,
        );
        if (!isCurrent()) return;
        final synced =
            stored &&
            await syncChannelUnreadSnapshot(api: _api, isCurrent: isCurrent);
        if (isCurrent() && !synced) {
          state = state.copyWith(syncError: true, error: state.error);
        }
      }());
    } catch (e) {
      iPrint('loadSubscribedChannels failed: $e');
      if (!ref.mounted ||
          account != UserRepoLocal.to.currentUid ||
          generation != _subscribedGeneration) {
        return;
      }
      state = state.copyWith(isLoading: false, error: t.common.loadError);
    }
  }

  /// 加载更多订阅频道
  Future<void> loadMoreSubscribedChannels() async {
    _ensureAccount();
    if (_authTransitioning) return;
    if (state.isLoading || !state.hasMore || state.cursor == null) return;

    state = state.copyWith(isLoading: true, error: null);
    final account = _account;
    final generation = _subscribedGeneration;

    try {
      final result =
          (AppManifestService.manifest?.listCursorGateEnabled ?? false)
          ? await _api.getSubscribedChannelsCursorPage(
              token: state.cursor,
              limit: 50,
            )
          : await _api.getSubscribedChannelsPage(
              cursor: state.cursor,
              limit: 50,
            );
      if (!ref.mounted ||
          account != UserRepoLocal.to.currentUid ||
          generation != _subscribedGeneration) {
        return;
      }

      state = state.copyWith(
        channels: [...state.channels, ...result.list],
        isLoading: false,
        hasMore: result.hasMore,
        cursor: result.nextCursor,
      );
      // W07.d（J26.a/b）：每一页（含尾页）都先落订阅再计数；任一页
      // 失败保留已完成部分且 syncError 可见，绝不按缺席删除。
      unawaited(() async {
        bool isCurrent() =>
            ref.mounted &&
            !_authTransitioning &&
            account != null &&
            account.isNotEmpty &&
            account == UserRepoLocal.to.currentUid &&
            generation == _subscribedGeneration;
        if (!isCurrent()) return;
        final repo = ref.read(channelServiceProvider).repo;
        final stored = await syncChannelSnapshot(
          repo: repo,
          channels: result.list,
          isCurrent: isCurrent,
        );
        if (!isCurrent()) return;
        final synced =
            stored &&
            await syncChannelUnreadSnapshot(api: _api, isCurrent: isCurrent);
        if (isCurrent() && !synced) {
          state = state.copyWith(syncError: true, error: state.error);
        }
      }());
    } catch (e) {
      iPrint('loadMoreSubscribedChannels failed: $e');
      if (!ref.mounted ||
          account != UserRepoLocal.to.currentUid ||
          generation != _subscribedGeneration) {
        return;
      }
      state = state.copyWith(isLoading: false, error: t.common.loadError);
    }
  }

  /// 加载管理的频道列表
  Future<void> loadManagedChannels() async {
    _ensureAccount();
    if (_authTransitioning) return;
    final account = _account;
    final generation = ++_managedGeneration;
    _managedRequests++;
    state = state.copyWith(
      managed: state.managed.copyWith(isLoading: true),
      error: state.error,
    );

    try {
      final channels = await _api.getManagedChannels();
      if (!ref.mounted ||
          account != UserRepoLocal.to.currentUid ||
          generation != _managedGeneration) {
        return;
      }
      state = state.copyWith(
        managed: ChannelListState(channels: channels),
        error: state.error,
      );
    } catch (e) {
      iPrint('loadManagedChannels failed: $e');
      if (!ref.mounted ||
          account != UserRepoLocal.to.currentUid ||
          generation != _managedGeneration) {
        return;
      }
      state = state.copyWith(
        managed: state.managed.copyWith(
          isLoading: false,
          error: t.common.loadError,
        ),
        error: state.error,
      );
    } finally {
      _managedRequests--;
      if (_refreshManagedAfterLoad && ref.mounted && _managedRequests == 0) {
        _refreshManagedAfterLoad = false;
        unawaited(loadManagedChannels());
      }
    }
  }

  /// 搜索频道
  Future<List<ChannelModel>> searchChannels(String keyword) =>
      _api.searchChannels(keyword);

  /// 订阅频道
  ///
  /// 走 ChannelService.subscribeChannel 以保证：
  ///   1. 调用 /api/v1/channel/:id/subscribe
  ///   2. 拉取频道信息并 saveChannel 到本地
  ///   3. saveSubscription 写入本地订阅表
  /// 旧实现直连 _api.subscribe 会跳过 2/3 步，导致冷启动后订阅关系丢失。
  Future<ChannelSubscribeOutcome> subscribeChannel(String channelId) async {
    try {
      final result = await ref
          .read(channelServiceProvider)
          .subscribeChannelResult(channelId);
      if (result == ChannelSubscribeOutcome.completed) {
        await loadSubscribedChannels();
      }
      return result;
    } catch (e) {
      return ChannelSubscribeOutcome.failed;
    }
  }

  /// 取消订阅频道
  ///
  /// 走 ChannelService.unsubscribeChannel 以保证本地 deleteSubscription
  /// 同步执行，避免订阅表里残留孤儿行（getTotalUnreadCount 仍把它计入 SUM）。
  Future<bool> unsubscribeChannel(String channelId) async {
    try {
      final success = await ChannelService.to.unsubscribeChannel(channelId);
      if (success) {
        await loadSubscribedChannels();
      }
      return success;
    } catch (e) {
      return false;
    }
  }
}

/// 频道详情 Notifier
@riverpod
class CreateChannelNotifier extends _$CreateChannelNotifier {
  final ChannelApi _api = ChannelApi();

  @override
  CreateChannelState build() {
    return const CreateChannelState();
  }

  /// 创建频道
  Future<ChannelModel?> createChannel({
    required String name,
    String? description,
    String? avatar,
    int visibility = 0,
    int accessType = 0,
    int joinPolicy = 0,
    String? customId,
    List<String>? tags,
  }) async {
    state = state.copyWith(
      isCreating: true,
      error: null,
      clearCreatedChannel: true,
    );

    try {
      // W04.d.c：受理合同路径（manifest 能力门开启时启用；恢复重放/只查
      // 一律原键原载荷）。capabilityMissing 且无未知意图 → 回落既有键less
      // 路径（行为零变化）；已有未知意图时绝不剥键走旧 POST。
      final receipt = await ChannelCreationReceiptService()
          .createOrRecoverChannel(
            account: UserRepoLocal.to.currentUid,
            name: name,
            description: description,
            avatar: avatar,
            visibility: visibility,
            accessType: accessType,
            joinPolicy: joinPolicy,
            customId: customId,
            tags: tags,
          );
      if (!ref.mounted) return null;
      if (receipt.ok) {
        // 成功 payload 即频道对象 + 增量字段（request_id/creation_state）。
        final channel = ChannelModel.fromJson(receipt.payload);
        state = CreateChannelState(isCreating: false, createdChannel: channel);
        return channel;
      }
      if (!(receipt.failure == CreationFlowFailure.capabilityMissing &&
          !receipt.pendingIntentBlocked)) {
        // conflict/notAccepted/unknownPending：意图保留，重试继续恢复；
        // expired/unavailable：意图已清，可重新发起（新键）；
        // capabilityMissing+未知意图：不剥键，展示恢复不可用。
        state = CreateChannelState(
          isCreating: false,
          error: receipt.errorText ?? t.channel.creationRecoveryUnavailable,
        );
        return null;
      }
      // 能力未启用且无未知意图：既有键less路径（行为零变化）。
      final channel = await _api.createChannel(
        name: name,
        description: description,
        avatar: avatar,
        visibility: visibility,
        accessType: accessType,
        joinPolicy: joinPolicy,
        customId: customId,
        tags: tags,
      );

      if (!ref.mounted) return null;
      if (channel != null) {
        state = CreateChannelState(isCreating: false, createdChannel: channel);
        return channel;
      } else {
        state = CreateChannelState(
          isCreating: false,
          error: t.common.operationFailedAgainLater,
        );
        return null;
      }
    } catch (e) {
      iPrint('createChannel failed: $e');
      if (!ref.mounted) return null;
      state = CreateChannelState(
        isCreating: false,
        error: t.common.operationFailedAgainLater,
      );
      return null;
    }
  }

  /// 重置状态
  void reset() {
    state = const CreateChannelState();
  }
}

/// 频道未读计数 Provider（简单同步版本，用于快速访问）
@riverpod
int channelUnreadCount(Ref ref) {
  _channelUnreadCountCache.start();

  final sub = _channelUnreadCountCache.updates.listen((_) {
    if (ref.mounted) {
      ref.invalidateSelf();
    }
  });

  ref.onDispose(sub.cancel);
  return _channelUnreadCountCache.value;
}

/// 刷新频道未读计数
///
/// 调用此方法从数据库获取最新的未读总数
Future<int> refreshChannelUnreadCount() async {
  return await _channelUnreadCountCache.refresh();
}
