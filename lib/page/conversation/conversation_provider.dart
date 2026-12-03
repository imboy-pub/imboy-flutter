import 'dart:async';
import 'dart:convert';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:imboy/component/helper/func.dart';
import 'package:imboy/component/helper/datetime.dart';
import 'package:imboy/modules/messaging/public.dart' show isBurnExpiredAt;
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/message_preview_text.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/service/events/common_events.dart'
    show ConversationAuthoritySyncEvent;
import 'package:imboy/page/group/group_avatar_cache.dart';
import 'package:imboy/page/group/group_list/group_list_service.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/store/api/conversation_api.dart';
import 'package:imboy/store/model/contact_model.dart' show ContactModel;
import 'package:imboy/store/model/conversation_model.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/model/model_parse_utils.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/store/repository/contact_repo_sqlite.dart';
import 'package:imboy/store/repository/group_repo_sqlite.dart';
import 'package:imboy/store/repository/local_message_hide.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/message_read_repo.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'conversation_state.dart';
export 'conversation_state.dart';

part 'conversation_provider.g.dart';
part 'conversation_projection.dart';

// Riverpod Notifier for Conversation Logic
@riverpod
class ConversationNotifier extends _$ConversationNotifier {
  final Map<String, Timer> _debounceTimers = {};
  final ConversationApi _conversationApi;
  final Map<String, Future<bool>> _pendingDeletes = {};

  ConversationNotifier({ConversationApi? conversationApi})
    : _conversationApi = conversationApi ?? ConversationApi();

  @override
  ConversationState build() {
    // 添加 dispose 回调，清理资源
    ref.onDispose(() {
      // 取消所有活跃的定时器
      for (var timer in _debounceTimers.values) {
        timer.cancel();
      }
      _debounceTimers.clear();
      _batchUpdateTimer?.cancel();
      _pendingUpdates.clear();
      _snapshotOwners.clear();
    });

    return ConversationState();
  }

  // Set loading state
  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  // Set connection description
  void setConnectDesc(String desc) {
    state = state.copyWith(connectDesc: desc);
  }

  // Use a timer and map to batch state updates to prevent UI stuttering
  Timer? _batchUpdateTimer;
  final Map<String, ({String uid, int generation})> _snapshotOwners = {};
  final _computedTitles = Expando<bool>();
  int _conversationRevision = 0;
  int _listRequestGeneration = 0;
  final Map<String, int> _conversationKeyRevisions = {};
  final Map<String, int> _conversationRemovalGenerations = {};
  final _pendingUpdates = <String, _PendingConversationProjection>{};

  bool _isCurrentSession(String uid, int generation) {
    final session = UserRepoLocal.to;
    return ref.mounted &&
        !session.isClearingSession &&
        session.currentUid == uid &&
        session.isCurrentSession(generation);
  }

  // Derived member names are display-only; a persisted snapshot omits them.
  void _carryDerivedTitle(ConversationModel next, ConversationModel? previous) {
    if (next.type == 'C2G' &&
        next.title.trim().isEmpty &&
        next.computeTitle.trim().isEmpty &&
        _computedTitles[next] != true &&
        previous?.type == next.type &&
        previous?.uk3 == next.uk3) {
      next.computeTitle = previous!.computeTitle;
      if (_computedTitles[previous] == true) _computedTitles[next] = true;
    }
  }

  // Replace single conversation
  void replaceConversation(ConversationModel obj) {
    if (obj.uk3.isEmpty) return;
    // 检查 provider 是否仍然有效，避免在销毁后访问 state
    if (!ref.mounted) {
      iPrint('⚠️ [replaceConversation] ConversationNotifier 已释放，跳过更新');
      return;
    }

    final session = UserRepoLocal.to;
    if (session.isClearingSession) return;
    final owner = (
      uid: session.currentUid,
      generation: session.sessionGeneration,
    );
    final pending = _pendingUpdates[obj.uk3];
    final previous = pending != null
        ? (pending.uid == owner.uid && pending.generation == owner.generation
              ? pending.conversation
              : null)
        : (_snapshotOwners[obj.uk3] == owner
              ? state.conversationMap[obj.uk3]
              : null);
    _carryDerivedTitle(obj, previous);
    _conversationRevision++;
    _conversationKeyRevisions[obj.uk3] = _conversationRevision;
    _pendingUpdates[obj.uk3] = (
      conversation: obj,
      uid: session.currentUid,
      generation: session.sessionGeneration,
      visibilityRevision: ConversationRepo.visibilityRevision,
    );

    // If a timer is already running, wait for it to execute
    if (_batchUpdateTimer?.isActive ?? false) return;

    // Batch updates every 100ms to avoid full rebuilds on rapid events
    _batchUpdateTimer = Timer(const Duration(milliseconds: 100), () {
      if (!ref.mounted || _pendingUpdates.isEmpty) return;

      final newMap = Map<String, ConversationModel>.from(state.conversationMap);
      for (final entry in _pendingUpdates.entries) {
        final pending = entry.value;
        if (_canPublishProjection(pending)) {
          newMap[entry.key] = pending.conversation;
          _snapshotOwners[entry.key] = (
            uid: pending.uid,
            generation: pending.generation,
          );
        }
      }
      _pendingUpdates.clear();

      state = state.copyWith(conversationMap: newMap);
    });
  }

  // Remove conversation from map
  void removeConversationFromMap(String uk3) {
    _conversationRevision++;
    _conversationKeyRevisions[uk3] = _conversationRevision;
    _conversationRemovalGenerations[uk3] =
        (_conversationRemovalGenerations[uk3] ?? 0) + 1;
    _pendingUpdates.remove(uk3);
    _snapshotOwners.remove(uk3);
    final newMap = Map<String, ConversationModel>.from(state.conversationMap);
    newMap.remove(uk3);
    state = state.copyWith(conversationMap: newMap);
    // 同步清理该会话的未读计数
    removeConversationRemind(uk3);
  }

  // Set conversation remind
  void setConversationRemindLocal(String uk3, int val) {
    if (uk3.isEmpty) return;
    final newRemindMap = Map<String, int>.from(state.conversationRemind);
    newRemindMap[uk3] = val;
    state = state.copyWith(conversationRemind: newRemindMap);
  }

  /// W09.a（J17.c）：显式目标 true/false 设置人工待处理。
  ///
  /// 服务端 user_setting 元数据（版本化）；**不写 unreadNum**（人工标记
  /// 不写 unread=1），真实水位零影响。失败上抛给调用方呈现（不假成功，
  /// J16.b），不自动取反重试。
  /// 各会话最近一次服务端权威偏好版本（CAS expected_version 来源）。
  final Map<String, int> _manualPendingVersions = {};

  /// W09.a（J17.c/J28.a）：启动/恢复时从服务端同步人工待处理元数据。
  ///
  /// 服务端列表是当前账号的权威集合：成功即**整体替换**本地标记与版本
  /// 缓存——C2C uk3（C2C_小id_大id）不含账号，跨账号残留版本会污染
  /// CAS，必须随替换一并清掉。失败/结果未知（null）保留本地状态不清
  /// 除（不假成功也不误擦），下次启动或重试再同步。uid/会话代次防护
  /// 与本类 _isCurrentSession 同款：账号切换/清除会话期间的迟到响应
  /// 一律丢弃。
  Future<void> syncManualPendingFromServer() async {
    final user = UserRepoLocal.to;
    final uid = user.currentUid;
    final session = user.sessionGeneration;
    if (uid.isEmpty || user.isClearingSession) return;
    List<Map<String, dynamic>>? rows;
    try {
      rows = await _conversationApi.manualPendingList();
    } catch (_) {
      return; // 请求异常=结果未知，保留现状
    }
    if (!ref.mounted ||
        !user.isCurrentSession(session) ||
        user.isClearingSession ||
        uid != user.currentUid) {
      return;
    }
    if (rows == null) return; // 请求失败/结果未知：保留现状（J16.b 不误擦）
    final map = <String, bool>{};
    final versions = <String, int>{};
    for (final row in rows) {
      final uk3 = '${row['uk3'] ?? ''}';
      if (uk3.isEmpty) continue;
      map[uk3] = '${row['value']}' == 'true';
      final v = int.tryParse('${row['version']}');
      if (v != null) versions[uk3] = v;
    }
    _manualPendingVersions
      ..clear()
      ..addAll(versions);
    state = state.copyWith(manualPending: map);
  }

  /// W09.a（J17.c）+ W09.c（J17.d）：显式目标 true/false 设置人工待处理。
  ///
  /// 服务端 user_setting 元数据（版本化 CAS）；**不写 unreadNum**（人工
  /// 标记不写 unread=1），真实水位零影响。冲突时回读服务端当前值：已达
  /// 目标即成功；未达目标则冲突可见（applied=false + conflict + 服务端
  /// 当前值，由调用方呈现最新值），不自动取反或无限覆盖（J17.d）。
  /// 请求失败/结果未知返回 (applied: false, conflict: false)，由调用方
  /// 按失败呈现，不与冲突混同。
  Future<({bool applied, bool conflict, bool? serverValue})> setManualPending(
    ConversationModel conversation,
    bool target,
  ) async {
    final uk3 = conversation.uk3;
    if (uk3.isEmpty) {
      return (applied: false, conflict: false, serverValue: null);
    }
    final result = await _conversationApi.setManualPending(
      uk3: uk3,
      value: target,
      expectedVersion: _manualPendingVersions[uk3],
    );
    if (result == null) {
      return (applied: false, conflict: false, serverValue: null);
    }
    if (result.conflict) {
      // 回读当前权威版本；已达目标即成功。
      _manualPendingVersions[uk3] = result.currentVersion;
      if (result.currentValue == target) {
        final newMap = Map<String, bool>.from(state.manualPending);
        newMap[uk3] = target;
        state = state.copyWith(manualPending: newMap);
        return (
          applied: true,
          conflict: true,
          serverValue: result.currentValue,
        );
      }
      final newMap = Map<String, bool>.from(state.manualPending);
      newMap[uk3] = result.currentValue;
      state = state.copyWith(manualPending: newMap);
      return (applied: false, conflict: true, serverValue: result.currentValue);
    }
    _manualPendingVersions[uk3] = result.version;
    final newMap = Map<String, bool>.from(state.manualPending);
    newMap[uk3] = target;
    state = state.copyWith(manualPending: newMap);
    return (applied: true, conflict: false, serverValue: null);
  }

  // Apply a full conversation snapshot from backend/local persistence.
  // This keeps in-memory list/remind state aligned with one authoritative model.
  void applyConversationSnapshot(ConversationModel conversation) {
    if (conversation.uk3.isEmpty) return;
    replaceConversation(conversation);
    setConversationRemindLocal(
      conversation.uk3,
      conversation.unreadNum > 0 ? conversation.unreadNum : 0,
    );
  }

  // Remove conversation remind
  void removeConversationRemind(String uk3) {
    final newRemindMap = Map<String, int>.from(state.conversationRemind);
    newRemindMap.remove(uk3);
    state = state.copyWith(conversationRemind: newRemindMap);
  }

  // 读取会话的"已读水位"（使用消息表 auto_id）
  int _getLastReadAutoId(ConversationModel conversation) {
    try {
      final v = conversation.payload?['last_read_auto_id'];
      if (v is int) return v;
      if (v is String) return int.tryParse(v) ?? 0;
      return 0;
    } catch (e) {
      iPrint('[ConversationProvider] _getLastReadAutoId failed: $e');
      return 0;
    }
  }

  // 设置会话"已读水位"（仅推进，不回退）
  Future<void> _setLastReadAutoId(
    ConversationModel conversation,
    int autoId,
  ) async {
    if (conversation.uk3.isEmpty) return;
    final current = _getLastReadAutoId(conversation);
    if (autoId <= current) return;

    final newPayload = <String, dynamic>{
      ...?conversation.payload,
      'last_read_auto_id': autoId,
    };
    await (ConversationRepo()).updateById(conversation.id, {
      ConversationRepo.payload: newPayload,
    });

    // 同步更新内存对象
    final uk3 = conversation.uk3;
    if (state.conversationMap.containsKey(uk3)) {
      final newMap = Map<String, ConversationModel>.from(state.conversationMap);
      newMap[uk3] = newMap[uk3]!.copyWith(payload: newPayload);
      state = state.copyWith(conversationMap: newMap);
    } else {
      // 不在 Map 中时，尽量更新传入对象的 payload
      conversation.payload = newPayload;
    }
  }

  Future<void> setConversationRemind(
    ConversationModel conversation,
    int val,
  ) async {
    final String uk3 = conversation.uk3;
    if (uk3.isEmpty) return;

    val = val > 0 ? val : 0;
    _debounceTimers[uk3]?.cancel();

    _debounceTimers[uk3] = Timer(const Duration(milliseconds: 500), () async {
      try {
        await (ConversationRepo()).updateById(conversation.id, {
          ConversationRepo.unreadNum: val,
          // C7-β：val=0 语义 = 进入聊天页清未读，同步清 mention_unread
          if (val == 0) ConversationRepo.mentionUnread: 0,
          ConversationRepo.isShow: 1,
        });

        setConversationRemindLocal(uk3, val);

        if (state.conversationMap.containsKey(uk3)) {
          final newMap = Map<String, ConversationModel>.from(
            state.conversationMap,
          );
          newMap[uk3] = val == 0
              ? newMap[uk3]!.copyWith(unreadNum: 0, mentionUnread: 0) // C7-β
              : newMap[uk3]!.copyWith(unreadNum: val);
          state = state.copyWith(conversationMap: newMap);
        }
      } catch (e, s) {
        iPrint('setConversationRemind error: $e ; $s');
      } finally {
        _debounceTimers.remove(uk3);
      }
    });
  }

  Future<void> increaseConversationRemind(
    ConversationModel conversation,
    int val,
  ) async {
    if (conversation.uk3.isEmpty) return;
    final current = state.conversationRemind[conversation.uk3] ?? 0;
    await setConversationRemind(conversation, current + val);
  }

  Future<void> decreaseConversationRemind(
    ConversationModel conversation,
    int val,
  ) async {
    if (conversation.uk3.isEmpty) return;
    final current = state.conversationRemind[conversation.uk3] ?? 0;
    await setConversationRemind(conversation, (current - val).clamp(0, 999999));
  }

  Future<void> replace(ConversationModel obj) async {
    if (obj.uk3.isEmpty) return;
    replaceConversation(obj);
  }

  // Get group title - temporary implementation until GroupListLogic is migrated
  Future<String> _getGroupTitle(String peerId) async {
    try {
      final group = await (GroupRepo()).findById(peerId);
      if (group != null && group.title.trim().isNotEmpty) {
        return group.title;
      }
    } catch (e) {
      iPrint('_getGroupTitle error: $e');
    }
    // BUG#4 根因：这里原本 `return peerId`，随后被 computeTitle 持久化写进
    // conversation.title —— gid 就此永久落库，渲染层再怎么加兜底也碰不到
    // （真机实测群会话标题一直是 `104603643803863040`）。
    // 缺名一律返回空串：不落库，交给渲染层统一兜底为「未命名」。
    return '';
  }

  Future<String> computeTitle(ConversationModel obj) async {
    String computedTitle = '';

    if (obj.type == 'C2G') {
      // 群组会话：如果设置了群名称，就应该取群名称；否则取 _groupListLogic.computeTitle 的结果
      final group = await (GroupRepo()).findById(obj.peerId.toString());
      if (group != null && group.title.trim().isNotEmpty) {
        computedTitle = group.title;
      } else {
        computedTitle = await _getGroupTitle(obj.peerId.toString());
      }
      if (computedTitle.isEmpty) {
        // 无名群：群列表页 / 聊天页都会回落到成员昵称拼接
        // （GroupListService.computeTitle），只有会话列表漏了这一跳，
        // 于是同一个群在群列表有名字、在会话列表却是「未命名」。
        //
        // 结果只写内存态 obj.computeTitle，**不落库**：派生名固化进 title
        // 就是 BUG#4 家族的老坑（成员改名后永不更新）。
        // computeTitle 取不到时返回空串，绝不回落 TSID。
        obj.computeTitle = (await GroupListService().computeTitle(
          obj.peerId.toString(),
        )).trim();
      }
    } else if (obj.type == 'C2C') {
      // 个人会话：获取联系人标题
      computedTitle = await _getContactTitle(obj.peerId.toString());
    }
    iPrint('ConversationNotifier: title computed type=${obj.type}');
    // 存量纠正：修复前 _getGroupTitle/_getContactTitle 缺名时返回 peerId，
    // 已经把 gid/uid 写进了 title 落库。这类历史脏值只靠新逻辑清不掉
    // （title 非空 → 渲染层兜底永远碰不到），必须在这里主动抹掉一次。
    if (obj.title.trim() == obj.peerId.toString()) {
      await (ConversationRepo()).updateById(obj.id, {
        ConversationRepo.title: '',
      });
      obj.title = '';
    }
    // 将计算结果持久化到数据库
    if (computedTitle.isNotEmpty) {
      await (ConversationRepo()).updateById(obj.id, {
        ConversationRepo.title: computedTitle,
      });
      obj.title = computedTitle; // 更新内存中的对象
    }
    _computedTitles[obj] = true;
    return computedTitle;
  }

  // Check if burn message is expired - temporary implementation
  bool isBurnExpiredPayload(Map<String, dynamic>? payload) {
    if (payload == null) return false;
    final burnAfter = payload['burn_after'];
    if (burnAfter == null || burnAfter == 0) return false;
    final createdAt = payload['created_at'];
    if (createdAt == null) return false;
    try {
      final createdTime = createdAt is int
          ? createdAt
          : int.tryParse(createdAt.toString()) ?? 0;
      final currentTime = DateTimeHelper.millisecond();
      return (currentTime - createdTime) > (burnAfter as num);
    } catch (e) {
      return false;
    }
  }

  /// 阅后即焚消息过期处理
  /// 将会话的最后一条消息更新为"消息已销毁"提示
  Future<void> expireBurnMessage(ConversationModel cm, String msgId) async {
    try {
      final repo = ConversationRepo();
      await repo.updateById(cm.id, {
        'last_msg': '[消息已销毁]',
        'last_msg_at': DateTimeHelper.millisecond(),
      });
      // 刷新会话列表以反映变更
      await conversationsList();
    } catch (e) {
      iPrint('expireBurnMessage error: $e');
    }
  }

  String _normalizeAuthoritativeType(String rawType) {
    switch (rawType.trim().toLowerCase()) {
      case 'c2c':
        return 'C2C';
      case 'c2g':
        return 'C2G';
      // 企业频道会话（V3-23 矩阵 S3，matrix spec §5 落点 D3）。wire 值
      // `channel` 依据 spec §5 B1/B6 冻结方向：origin conversation_kind 扩
      // `channel` 取值、resource_type `msg_channel` 归一为 `channel`。
      // backend 频道消息通道（B1–B6）未落地前 authoritative pull 不会下发
      // 该值——此处先行解析容错：下发时不再被丢弃成空串（归入 CHANNEL，
      // 与 MessageFlowType.channel 对齐）。
      case 'channel':
        return 'CHANNEL';
      default:
        return '';
    }
  }

  int _parseAuthoritativeServerTs(dynamic rawTs) {
    final ts = parseModelInt(rawTs);
    if (ts > 0) return ts;
    return parseModelDateTime(
      rawTs,
      defaultValue: DateTime.fromMillisecondsSinceEpoch(0),
    ).millisecondsSinceEpoch;
  }

  String _resolveAuthoritativeMsgType(Map<String, dynamic> lastMsg) {
    final payload =
        parseModelJsonMap(lastMsg['payload']) ?? <String, dynamic>{};
    // ⚠️ 不要把 `lastMsg['type']` 加进这条回退链：那是**通道类型**（C2C/C2G），
    // 不是消息内容类型。原实现末档正是它 —— 一旦 msg_type 缺失（旧消息），
    // 会话的 msgType 就被写成字面量 `C2G`，渲染层任何类型判断都认不出来。
    final msgType = parseModelString(
      lastMsg['msg_type'] ?? payload['msg_type'],
    );
    if (msgType.isNotEmpty) return msgType;
    final text = parseModelString(lastMsg['text'] ?? payload['text']);
    return text.isNotEmpty ? 'text' : '';
  }

  String _resolveAuthoritativeSubtitle(
    Map<String, dynamic> lastMsg,
    String msgType,
  ) {
    final payload =
        parseModelJsonMap(lastMsg['payload']) ?? <String, dynamic>{};
    final text = parseModelString(lastMsg['text'] ?? payload['text']);
    if (text.isNotEmpty) return text;
    if (msgType == MessageType.text || msgType == MessageType.quote) {
      return parseModelString(lastMsg['content'] ?? payload['content']);
    }
    return '';
  }

  String _resolveAuthoritativeAvatar(Map<String, dynamic> lastMsg) {
    final payload =
        parseModelJsonMap(lastMsg['payload']) ?? <String, dynamic>{};
    return parseModelString(
      lastMsg['avatar'] ??
          lastMsg['from_avatar'] ??
          payload['avatar'] ??
          payload['from_avatar'],
    );
  }

  Future<void> _persistPinnedState(
    ConversationModel conversation,
    bool pinned,
  ) async {
    final repo = ConversationRepo();
    final updated = await SqliteService.to.transaction((txn) async {
      final current = await repo.findByPeerId(
        conversation.type,
        conversation.peerId,
        txn: txn,
      );
      if (current == null || current.id != conversation.id) return null;
      final authority = parseModelJsonMap(current.payload?['authoritative']);
      final payload = _mergeAuthoritativePayload(
        existingPayload: current.payload,
        serverTs: DateTimeHelper.millisecond(),
        isPinned: pinned,
        lastMsg: parseModelJsonMap(authority?['last_msg']) ?? const {},
      );
      await repo.updateById(current.id, {
        ConversationRepo.isShow: 1,
        ConversationRepo.payload: payload,
      }, txn: txn);
      return current.copyWith(payload: payload, isShow: 1);
    });
    if (updated != null) {
      SqliteService.to.clearQueryCache(ConversationRepo.tableName);
      applyConversationSnapshot(updated);
    }
  }

  Future<void> syncAuthoritativeConversations({
    String trigger = 'manual',
  }) async {
    const source = 'server_authoritative_pull';
    // LAY-04：捕获会话身份，迟到的失败/成功不得污染切换后的新账号状态。
    final session = UserRepoLocal.to;
    final syncUid = session.currentUid;
    final syncGeneration = session.sessionGeneration;
    final fetchRevision = ConversationRepo.visibilityRevision;
    int fetchedCount = 0;
    int synced = 0;
    try {
      final entries = await _conversationApi.listMine();
      fetchedCount = entries.length;

      // The bounded server list omits some local history. Only merge entries
      // it returns; a missing row does not imply deletion.
      if (!_isCurrentSession(syncUid, syncGeneration)) return;

      // An empty authoritative pull has nothing to persist. Skip the
      // transaction entirely so the success event does not depend on the
      // local database being open (fresh install, or host tests without
      // an injected database — the db==null guard in SqliteService throws).
      if (entries.isEmpty) {
        iPrint('ConversationNotifier: authoritative sync finished, items=0');
        AppEventBus.fireTracked(
          ConversationAuthoritySyncEvent(
            trigger: trigger,
            source: source,
            fetchedCount: fetchedCount,
            syncedCount: synced,
            success: true,
          ),
        );
        if (state.loadError.isNotEmpty &&
            _isCurrentSession(syncUid, syncGeneration)) {
          state = state.copyWith(loadError: '');
        }
        return;
      }

      final repo = ConversationRepo();
      await SqliteService.to.transaction((txn) async {
        if (!_isCurrentSession(syncUid, syncGeneration)) {
          throw StateError('Conversation sync session changed');
        }
        for (final entry in entries) {
          final peerId = parseModelString(entry['conversation_id']);
          final type = _normalizeAuthoritativeType(
            parseModelString(entry['conversation_type']),
          );
          if (peerId.isEmpty || type.isEmpty) {
            continue;
          }
          bool canApplyVisibility() =>
              ConversationRepo.canApplyVisibilityProjection(
                fetchRevision,
                syncUid,
                type,
                peerId,
              );
          if (!canApplyVisibility()) continue;
          final serverTs = _parseAuthoritativeServerTs(entry['server_ts']);
          final lastMsgId = parseModelString(entry['last_msg_id']);
          final lastMsg =
              parseModelJsonMap(entry['last_msg']) ?? <String, dynamic>{};
          final isPinned = parseModelBool(entry['is_pinned']);
          final msgType = _resolveAuthoritativeMsgType(lastMsg);
          final subtitle = _resolveAuthoritativeSubtitle(lastMsg, msgType);
          final avatar = _resolveAuthoritativeAvatar(lastMsg);

          final existing = await repo.findByPeerId(type, peerId, txn: txn);
          if (!_isCurrentSession(syncUid, syncGeneration)) {
            throw StateError('Conversation sync session changed');
          }
          final shouldAdvance =
              existing == null ||
              (serverTs > 0 && serverTs >= existing.lastTime);
          final head = _projectAuthorityHead(
            type: type,
            existing: existing,
            incomingId: lastMsgId,
            incomingTerminal: _isAuthoritativeTerminal(lastMsg, msgType),
            shouldAdvance: shouldAdvance,
          );
          String? mergedSubtitle = head.suppressed ? null : subtitle;
          if (existing != null && shouldAdvance && !head.suppressed) {
            mergedSubtitle = await _mergeAuthoritativeSubtitle(
              existing: existing,
              incomingId: lastMsgId,
              lastMsg: lastMsg,
              subtitle: subtitle,
              ownerUid: syncUid,
              txn: txn,
            );
          }
          final payload = _mergeAuthoritativePayload(
            existingPayload: existing?.payload,
            serverTs: serverTs,
            isPinned: isPinned,
            lastMsg: mergedSubtitle == null ? const {} : lastMsg,
            terminalHeadId: head.terminalId,
          );
          if (existing == null) {
            if (!canApplyVisibility()) continue;
            final created = ConversationModel(
              id: 0,
              peerId: peerId,
              avatar: avatar,
              title: '',
              subtitle: mergedSubtitle ?? '',
              type: type,
              msgType: msgType,
              lastTime: serverTs,
              lastMsgId: lastMsgId,
              unreadNum: 0,
              isShow: 1,
              payload: payload,
            );
            await repo.insert(created, txn: txn);
            synced++;
            continue;
          }

          final data = <String, dynamic>{
            ConversationRepo.isShow: 1,
            ConversationRepo.payload: payload,
          };

          // An exact-ID terminal report can clear content without moving the head.
          if (shouldAdvance ||
              (lastMsgId.isNotEmpty &&
                  lastMsgId == existing.lastMsgId &&
                  lastMsgId == head.terminalId)) {
            data[ConversationRepo.subtitle] = mergedSubtitle ?? '';
          }
          if (shouldAdvance) {
            data[ConversationRepo.lastTime] = serverTs;
            if (lastMsgId.isNotEmpty) {
              data[ConversationRepo.lastMsgId] = lastMsgId;
            }
            if (msgType.isNotEmpty) {
              data[ConversationRepo.msgType] = msgType;
            }
            if (existing.avatar.isEmpty && avatar.isNotEmpty) {
              data[ConversationRepo.avatar] = avatar;
            }
          }

          if (!canApplyVisibility()) continue;
          await repo.updateById(existing.id, data, txn: txn);
          synced++;
        }
        if (!_isCurrentSession(syncUid, syncGeneration)) {
          throw StateError('Conversation sync session changed');
        }
      });
      if (!_isCurrentSession(syncUid, syncGeneration)) return;
      if (synced > 0) {
        SqliteService.to.clearQueryCache(ConversationRepo.tableName);
      }

      iPrint(
        'ConversationNotifier: authoritative sync finished, items=$synced',
      );
      AppEventBus.fireTracked(
        ConversationAuthoritySyncEvent(
          trigger: trigger,
          source: source,
          fetchedCount: fetchedCount,
          syncedCount: synced,
          success: true,
        ),
      );
      // LAY-04：成功后清除失败哨兵（仅在先前有错时写，避免多余 rebuild）。
      if (state.loadError.isNotEmpty &&
          _isCurrentSession(syncUid, syncGeneration)) {
        state = state.copyWith(loadError: '');
      }
    } catch (e) {
      iPrint(
        'ConversationNotifier: authoritative sync failed: ${e.runtimeType}',
      );
      AppEventBus.fireTracked(
        ConversationAuthoritySyncEvent(
          trigger: trigger,
          source: source,
          fetchedCount: fetchedCount,
          syncedCount: synced,
          success: false,
        ),
      );
      // LAY-04：权威拉取失败置哨兵——空态渲染据此区分「失败后本地为空」
      // 与「真空」。有本地缓存（列表非空）时 UI 不消费此字段，不打扰。
      if (_isCurrentSession(syncUid, syncGeneration)) {
        state = state.copyWith(loadError: 'conversation_sync_failed');
      }
    }
  }

  Future<bool> setConversationPinned(
    ConversationModel conversation,
    bool pinned,
  ) async {
    if (conversation.peerId == '0' || conversation.type.isEmpty) {
      return false;
    }

    final ok = pinned
        ? await _conversationApi.pin(
            conversationId: conversation.peerId.toString(),
            type: conversation.type,
          )
        : await _conversationApi.unpin(
            conversationId: conversation.peerId.toString(),
            type: conversation.type,
          );
    if (!ok) {
      return false;
    }

    await _persistPinnedState(conversation, pinned);
    return true;
  }

  Future<bool> deleteConversationRemote(ConversationModel conversation) {
    if (conversation.peerId == '0' || conversation.type.isEmpty) {
      return Future.value(false);
    }
    final account = UserRepoLocal.to.currentUid;
    // 会话唯一键（非凭据）；变量命名触发 gitleaks generic-api-key 误报
    final key = conversation.uk3; // gitleaks:allow
    final pending = _pendingDeletes[key];
    if (pending != null) return pending;
    final request = _deleteConversationRemote(conversation, account, key)
        .whenComplete(() {
          _pendingDeletes.remove(key);
        });
    _pendingDeletes[key] = request;
    return request;
  }

  Future<bool> _deleteConversationRemote(
    ConversationModel conversation,
    String account,
    String key,
  ) async {
    try {
      final ok = await _conversationApi.deleteConversation(
        conversationId: conversation.peerId.toString(),
        type: conversation.type,
      );
      if (!ok || UserRepoLocal.to.currentUid != account) return false;
      final hidden = await ConversationRepo().hideForAccount(
        account: account,
        kind: conversation.type,
        peer: conversation.peerId,
      );
      if (!hidden) return false;
      if (!ref.mounted || UserRepoLocal.to.currentUid != account) return false;
      removeConversationFromMap(key);
      removeConversationRemind(key);
      return true;
    } catch (error) {
      iPrint('deleteConversationRemote failed: $error');
      return false;
    }
  }

  Future<bool> restoreConversationRemote({
    required String peerId,
    required String type,
  }) async {
    if (peerId.isEmpty || type.isEmpty) {
      return false;
    }

    final ok = await _conversationApi.restoreConversation(
      conversationId: peerId,
      type: type,
    );
    if (!ok) {
      return false;
    }

    await syncAuthoritativeConversationList(trigger: 'conversation_restore');
    return true;
  }

  Future<List<Map<String, dynamic>>> authoritativePinnedList() {
    return _conversationApi.pinnedList();
  }

  Future<List<ConversationModel>> conversationsList({
    String type = '',
    bool recalculateRemind = true,
    bool syncAuthoritative = false,
    String syncTrigger = 'manual',
  }) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final sessionGeneration = session.sessionGeneration;
    final requestGeneration = ++_listRequestGeneration;
    try {
      if (syncAuthoritative) {
        await syncAuthoritativeConversations(trigger: syncTrigger);
      }
      bool isCurrentRequest() =>
          _isCurrentSession(uid, sessionGeneration) &&
          requestGeneration == _listRequestGeneration;
      List<ConversationModel> li = [];
      // 合并同一请求期间的变更，最多补查一次本地库；不重复权威同步，
      // 持续收消息时也不会无限等待。新请求/账号失效则不再补查。
      for (var attempt = 0; attempt < 2; attempt++) {
        if (!isCurrentRequest()) return li;
        final revision = _conversationRevision;
        final visibilityRevision = ConversationRepo.visibilityRevision;
        final keyRevisions = Map<String, int>.from(_conversationKeyRevisions);
        li = await (ConversationRepo()).list(type: type);
        if (!isCurrentRequest()) return li;
        await Future.wait(
          li.map((obj) async {
            if (obj.title.isEmpty) {
              obj.title = await computeTitle(obj);
            }
          }),
        );
        if (!isCurrentRequest()) return li;
        await _cleanupExpiredBurnLastMessages(li);
        if (!isCurrentRequest()) return li;
        if (recalculateRemind) {
          final recounted = await Future.wait(
            li.map(
              (cm) => _recountConversation(
                cm,
                publishSnapshot: false,
                isCurrentRequest: isCurrentRequest,
              ),
            ),
          );
          li = recounted.whereType<ConversationModel>().toList();
        }
        if (!isCurrentRequest()) return li;
        final changedKeys = {
          for (final entry in _conversationKeyRevisions.entries)
            if (entry.value != keyRevisions[entry.key]) entry.key,
        };
        if (revision != _conversationRevision && attempt == 0) continue;

        bool isVisible(ConversationModel c) =>
            c.isShow == 1 &&
            ConversationRepo.canApplyVisibilityProjection(
              visibilityRevision,
              uid,
              c.type,
              c.peerId,
            );
        final newMap = {
          for (final c in li)
            if (isVisible(c) && !changedKeys.contains(c.uk3)) c.uk3: c,
        };
        for (final key in changedKeys) {
          final pending = _pendingUpdates[key];
          final current = pending != null && _canPublishProjection(pending)
              ? pending.conversation
              : state.conversationMap[key];
          if (current != null &&
              isVisible(current) &&
              (type.isEmpty || current.type == type)) {
            newMap[key] = current;
          }
        }
        _pendingUpdates.clear();
        final visible = newMap.values.toList();
        final newReminds = {
          ...state.conversationRemind,
          for (final c in visible) c.uk3: c.unreadNum > 0 ? c.unreadNum : 0,
        };
        unawaited(_warmupGroupAvatars(visible));
        _snapshotOwners.removeWhere((key, _) => !newMap.containsKey(key));
        for (final key in newMap.keys) {
          _snapshotOwners[key] = (uid: uid, generation: sessionGeneration);
        }
        state = state.copyWith(
          conversationMap: newMap,
          conversationRemind: recalculateRemind ? newReminds : null,
          isLoading: false,
        );
        return visible;
      }
      return li;
    } catch (e) {
      iPrint('conversationsList error=${e.runtimeType}');
      return [];
    } finally {
      if (_isCurrentSession(uid, sessionGeneration) &&
          requestGeneration == _listRequestGeneration) {
        state = state.copyWith(isLoading: false);
      }
    }
  }

  Future<void> syncAuthoritativeConversationList({
    String trigger = 'manual',
  }) async {
    await conversationsList(syncAuthoritative: true, syncTrigger: trigger);
  }

  /// 群头像拼图预热：只预热「拼图分支」的群 —— 已设置自定义头像的群
  /// 单图直出、不加载成员、不碰缓存（产品规则）。
  Future<void> _warmupGroupAvatars(List<ConversationModel> li) async {
    for (final c in li) {
      if (c.type != 'C2G' || c.avatar.isNotEmpty) {
        continue;
      }
      unawaited(
        GroupAvatarMemberCache.instance.load(
          c.peerId.toString(),
          defaultGroupAvatarLoader,
        ),
      );
    }
  }

  Future<void> refreshConversationListLocal({
    bool recalculateRemind = true,
  }) async {
    await conversationsList(recalculateRemind: recalculateRemind);
  }

  Future<void> _cleanupExpiredBurnLastMessages(
    List<ConversationModel> conversations,
  ) async {
    try {
      if (conversations.isEmpty) return;
      final repo = ConversationRepo();

      for (int i = 0; i < conversations.length; i++) {
        final cm = conversations[i];
        if (cm.lastMsgId.isEmpty) continue;

        final tb = MessageRepo.getTableName(cm.type);
        if (tb.isEmpty) continue;
        final mRepo = MessageRepo(tableName: tb);
        final MessageModel? lastMsg = await mRepo.find(cm.lastMsgId);
        if (lastMsg == null) continue;

        if (!isBurnExpiredPayload(lastMsg.payloadMap)) {
          continue;
        }

        await expireBurnMessage(cm, cm.lastMsgId);
        final updated = await repo.findById(cm.id);
        if (updated != null) {
          conversations[i] = updated;
        }
      }
    } catch (e) {
      iPrint(
        '[ConversationProvider] _cleanupExpiredBurnLastMessages failed: '
        '${e.runtimeType}',
      );
    }
  }

  /// 删除会话和消息后同步移除列表项。
  Future<bool> removeConversation(ConversationModel cm) async {
    final key = cm.uk3;
    if (key.isEmpty) return false;
    try {
      await ConversationRepo().deleteConversation(cm);

      removeConversationFromMap(key);
      return true;
    } catch (e) {
      iPrint('removeConversation error=${e.runtimeType}');
      return false;
    }
  }

  Future<void> hideConversation(int cid) async {
    try {
      await ConversationRepo().updateById(cid, {ConversationRepo.isShow: 0});
      final uk3 = state.conversationMap.entries
          .firstWhere(
            (e) => e.value.id == cid,
            orElse: () => MapEntry('', ConversationModel.empty()),
          )
          .key;
      if (uk3.isNotEmpty) {
        removeConversationFromMap(uk3);
      }
    } catch (e) {
      iPrint('hideConversation error=${e.runtimeType}');
    }
  }

  Future<List<ConversationModel>> updateLastMsg(
    String msgId,
    Map<String, dynamic> data,
  ) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    if (msgId.isEmpty || uid.isEmpty || !_isCurrentSession(uid, generation)) {
      return [];
    }
    final updateData = Map<String, dynamic>.from(data);
    try {
      if (updateData.containsKey(ConversationRepo.payload) &&
          updateData[ConversationRepo.payload] is Map) {
        updateData[ConversationRepo.payload] = jsonEncode(
          updateData[ConversationRepo.payload],
        );
      }

      Database? db = await SqliteService.to.db;
      if (db == null || !_isCurrentSession(uid, generation)) return [];

      String where =
          "${ConversationRepo.userId}=? and ${ConversationRepo.lastMsgId}=?";
      List<String> whereArgs = [uid, msgId];

      await db.update(
        ConversationRepo.tableName,
        updateData,
        where: where,
        whereArgs: whereArgs,
      );
      if (!_isCurrentSession(uid, generation)) return [];
      final items = await ConversationRepo().search(where, whereArgs);
      return _isCurrentSession(uid, generation) ? items : [];
    } catch (e) {
      iPrint('updateLastMsg error=${e.runtimeType}');
      return [];
    }
  }

  Future<void> updateConversationByMsgId(
    String msgId,
    Map<String, dynamic> data,
  ) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    if (msgId.isEmpty || uid.isEmpty || !_isCurrentSession(uid, generation)) {
      return;
    }
    try {
      List<ConversationModel> items = await updateLastMsg(msgId, data);
      if (!_isCurrentSession(uid, generation)) return;
      for (var item in items) {
        if (!_isCurrentSession(uid, generation)) return;
        await replace(item);
        if (!_isCurrentSession(uid, generation)) return;
        AppEventBus.fireData(item);
        iPrint(
          'updateConversationByMsgId: 更新会话 ${item.uk3} 的 lastMsgStatus 为 ${item.lastMsgStatus}',
        );
      }
    } catch (e) {
      iPrint('updateConversationByMsgId error=${e.runtimeType}');
    }
  }

  /// Refresh an already persisted status without overwriting a newer message.
  void applyPersistedLastMessageStatus({
    required String ownerUid,
    required int generation,
    required String conversationUk3,
    required String messageId,
    required int status,
  }) {
    if (!_isCurrentSession(ownerUid, generation)) return;
    final owner = (uid: ownerUid, generation: generation);
    final pending = _pendingUpdates[conversationUk3];
    final previous = pending != null
        ? (pending.uid == ownerUid && pending.generation == generation
              ? pending.conversation
              : null)
        : (_snapshotOwners[conversationUk3] == owner
              ? state.conversationMap[conversationUk3]
              : null);
    if (previous == null ||
        previous.lastMsgId != messageId ||
        !{
          IMBoyMessageStatus.sending,
          IMBoyMessageStatus.pendingRetry,
          IMBoyMessageStatus.error,
          IMBoyMessageStatus.outcomeUnknown,
        }.contains(previous.lastMsgStatus)) {
      return;
    }
    final updated = previous.copyWith(lastMsgStatus: status);
    replaceConversation(updated);
    AppEventBus.fireData(updated);
  }

  Future<ConversationModel> createConversation({
    required String type,
    required String peerId,
    required String avatar,
    required String title,
    int lastTime = 0,
    String subtitle = '',
  }) async {
    ConversationRepo repo = ConversationRepo();
    ConversationModel? m = await repo.findByPeerId(type, peerId);
    if (m == null) {
      await repo.insert(
        ConversationModel.fromJson({
          ConversationRepo.peerId: peerId,
          ConversationRepo.avatar: avatar,
          ConversationRepo.title: title,
          ConversationRepo.subtitle: subtitle,
          ConversationRepo.lastTime: lastTime,
          ConversationRepo.lastMsgId: '',
          ConversationRepo.lastMsgStatus: 1,
          ConversationRepo.unreadNum: 0,
          ConversationRepo.type: type,
          ConversationRepo.msgType: '',
          ConversationRepo.isShow: 1,
          ConversationRepo.payload: <String, dynamic>{},
        }),
      );
      m = await repo.findByPeerId(type, peerId);
      if (m != null && m.uk3.isNotEmpty) {
        // 检查 provider 是否仍然有效，避免在销毁后访问 state
        if (ref.mounted) {
          final newMap = Map<String, ConversationModel>.from(
            state.conversationMap,
          );
          newMap[m.uk3] = m;
          state = state.copyWith(conversationMap: newMap);
        }
      }
    }
    // 确保返回非空值
    if (m == null) {
      throw StateError('Failed to create conversation for peerId: $peerId');
    }
    return m;
  }

  Future<void> recalculateAllReminds(List<ConversationModel> list) async {
    await Future.wait(list.map((cm) => recalculateConversationRemind(cm)));
  }

  Future<void> recalculateConversationRemind(ConversationModel cm) async {
    await _recountConversation(cm);
  }

  Future<ConversationModel?> _recountConversation(
    ConversationModel cm, {
    bool publishSnapshot = true,
    bool Function()? isCurrentRequest,
  }) async {
    final session = UserRepoLocal.to;
    final uid = session.currentUid;
    final generation = session.sessionGeneration;
    final removalGeneration = _conversationRemovalGenerations[cm.uk3] ?? 0;
    bool isCurrent() =>
        _isCurrentSession(uid, generation) &&
        (isCurrentRequest?.call() ?? true) &&
        removalGeneration == (_conversationRemovalGenerations[cm.uk3] ?? 0);
    if (cm.uk3.isEmpty || !isCurrent()) return null;
    try {
      _debounceTimers.remove(cm.uk3)?.cancel();
      final db = await SqliteService.to.db;
      if (db == null || !isCurrent()) return null;
      final current = await MessageReadRepo.recount(db, cm.id);
      if (current == null || current.isShow != 1 || !isCurrent()) return null;
      // A private list rebuild already computed this current request's name.
      // Public recounts only inherit from a snapshot published by this session.
      if (!publishSnapshot ||
          _snapshotOwners[cm.uk3] == (uid: uid, generation: generation)) {
        _carryDerivedTitle(current, cm);
      }
      if (publishSnapshot) applyConversationSnapshot(current);
      return current;
    } catch (e) {
      iPrint('recalculateConversationRemind error=${e.runtimeType}');
      // 重算失败不应让仍有效的列表行消失；保留原持久化快照。
      return isCurrent() && cm.isShow == 1 ? cm : null;
    }
  }

  // 依据一组消息ID推进"已读水位"至这些消息中的最大 auto_id，然后重算未读数
  Future<void> advanceReadWatermarkByMsgIds(
    ConversationModel cm,
    List<String> msgIds,
  ) async {
    if (cm.uk3.isEmpty || msgIds.isEmpty) return;
    final lifetime = ref.keepAlive();
    try {
      String tb = MessageRepo.getTableName(cm.type);
      final placeholders = List.filled(msgIds.length, '?').join(',');
      final where =
          "${MessageRepo.conversationUk3} = ? and ${MessageRepo.isAuthor} = ? and ${MessageRepo.id} IN ($placeholders)";
      final whereArgs = [cm.uk3, 0, ...msgIds];

      final int? maxAutoId = await SqliteService.to.pluck<int>(
        'MAX(${MessageRepo.autoId})',
        tb,
        where: where,
        whereArgs: whereArgs,
      );
      if (maxAutoId != null) {
        await _setLastReadAutoId(cm, maxAutoId);
        await recalculateConversationRemind(cm);
      }
    } catch (e) {
      iPrint('advanceReadWatermarkByMsgIds error=${e.runtimeType}');
    } finally {
      lifetime.close();
    }
  }

  // 将水位推进到当前会话"来自对方"的最新消息（用于"标为已读"）
  Future<void> advanceWatermarkToLatest(ConversationModel cm) async {
    if (cm.uk3.isEmpty) return;
    final lifetime = ref.keepAlive();
    try {
      String tb = MessageRepo.getTableName(cm.type);
      final int? maxAutoId = await SqliteService.to.pluck<int>(
        'MAX(${MessageRepo.autoId})',
        tb,
        where:
            "${MessageRepo.conversationUk3} = ? and ${MessageRepo.isAuthor} = ?",
        whereArgs: [cm.uk3, 0],
      );
      if (maxAutoId != null) {
        await _setLastReadAutoId(cm, maxAutoId);
        await recalculateConversationRemind(cm);
      }
    } catch (e) {
      iPrint('advanceWatermarkToLatest error=${e.runtimeType}');
    } finally {
      lifetime.close();
    }
  }

  /// 获取联系人标题(用于C2C会话)
  Future<String> _getContactTitle(String peerId) async {
    if (peerId.trim().isEmpty || peerId == '0') {
      return '';
    }

    try {
      ContactModel? c = await ContactRepo().findByUid(peerId, autoFetch: true);
      if (c != null) {
        return c.title;
      }
    } catch (e) {
      iPrint('_getContactTitle error=${e.runtimeType}');
    }

    // 同 _getGroupTitle：缺名不返回 uid，避免把内部 ID 写进 title 落库
    return '';
  }

  // Compute avatar for group - temporary implementation
  Future<String> computeGroupAvatar(String groupId) async {
    try {
      final group = await (GroupRepo()).findById(groupId.toString());
      if (group != null && group.avatar.isNotEmpty) {
        return group.avatar;
      }
    } catch (e) {
      iPrint('computeGroupAvatar error: $e');
    }
    return '';
  }
}
