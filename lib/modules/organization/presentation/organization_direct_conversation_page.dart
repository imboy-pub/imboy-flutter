/// Organization direct conversation chat page (T22/T23).
///
/// History/search are read through the organization direct conversation
/// endpoints; sends reuse the existing Journal C2C send/retry/ACK pipeline with
/// conversation_kind/id and a domain-scoped local conversation key.
library;

import 'dart:async';

import 'package:imboy/modules/enterprise_announcements/announcement_native_reminders.dart';
import 'package:imboy/service/auth_session_scope.dart';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart' show Message;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/component/chat/message.dart' show confirmOpenFile;
import 'package:imboy/service/assets.dart';
import 'package:imboy/service/e2ee/attachment_open_registry.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/modules/organization/domain/organization_direct_message_item.dart';
import 'package:imboy/modules/organization/domain/organization_direct_read_state.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_api.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_cache.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_message_service.dart';
import 'package:imboy/modules/organization/presentation/organization_direct_composer.dart';
import 'package:imboy/modules/organization/presentation/organization_direct_message_bubble.dart';
import 'package:imboy/modules/organization/presentation/organization_direct_conversation_provider.dart';
import 'package:imboy/page/chat/chat/attachment_handler.dart';
import 'package:imboy/page/chat/chat/services/chat_network_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/store/model/message_model.dart';
import 'package:imboy/store/repository/message_repo_sqlite.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

class OrganizationDirectConversationPage extends ConsumerStatefulWidget {
  const OrganizationDirectConversationPage({
    super.key,
    required this.organizationId,
    required this.conversationId,
    this.peerUserId = '',
    this.peerTitle = '',
    this.peerAvatar = '',
  });

  final String organizationId;
  final String conversationId;
  final String peerUserId;
  final String peerTitle;
  final String peerAvatar;

  @override
  ConsumerState<OrganizationDirectConversationPage> createState() =>
      _OrganizationDirectConversationPageState();
}

class _OrganizationDirectConversationPageState
    extends ConsumerState<OrganizationDirectConversationPage> {
  OrganizationDirectMessageService get _service =>
      ref.read(organizationDirectMessageServiceProvider);
  final _cache = const OrganizationDirectConversationCache();
  final _input = TextEditingController();
  final _search = TextEditingController();
  final _listScroll = ScrollController();
  final _subscriptions = <StreamSubscription<dynamic>>[];

  List<OrganizationDirectHistoryMessage> _history = const [];
  List<MessageModel> _local = const [];
  AuthSessionScope? _localSession;
  final Map<String, String> _localText = {};
  final Map<String, DecodedOrganizationDirectMessage> _decoded = {};
  int _nextSeq = 0;
  bool _hasMore = false;
  bool _attachmentAccessDenied = false;
  bool _loading = false;
  bool _loadingMore = false;
  bool _sending = false;
  String? _error;
  final Set<String> _markedReadIds = <String>{};
  bool _markingRead = false;
  bool _markReadQueued = false;
  final _readRetryPolicy = OrganizationDirectReadRetry();
  Timer? _readRetry;
  bool _followNewest = true;
  String _listSignature = '';

  bool _searchActive = false;
  bool _searching = false;
  List<OrganizationDirectHistoryMessage> _searchResults = const [];
  int _searchTotal = 0;
  bool _searchHasMore = false;
  final Map<String, DecodedOrganizationDirectMessage> _searchDecoded = {};

  String get _uk3 =>
      organizationDirectUk3(widget.organizationId, widget.conversationId);

  String get _uid => UserRepoLocal.to.currentUid;

  @override
  void initState() {
    super.initState();
    final uid = _uid;
    if (uid.isNotEmpty) {
      final cached = _cache.readHistory(
        uid,
        widget.organizationId,
        widget.conversationId,
      );
      _history = cached;
      unawaited(_bootstrapCached(cached));
    }
    _subscriptions.add(
      AppEventBus.on<DataWrapperEvent<dynamic>>().listen((event) {
        if (event.dataType == 'OrganizationDirectSaved') {
          final data = event.data;
          if (data is Map &&
              '${data['organization_id']}' == widget.organizationId &&
              '${data['conversation_id']}' == widget.conversationId) {
            unawaited(_onLocalSaved());
          }
          return;
        }
        if (event.dataType != 'OrganizationDirectHistoryMessage') return;
        final data = event.data;
        if (data is! OrganizationDirectHistoryMessage) return;
        if (data.conversationId != widget.conversationId) return;
        unawaited(_appendIncoming(data));
      }),
    );
    unawaited(_refresh());
  }

  @override
  void dispose() {
    for (final sub in _subscriptions) {
      unawaited(sub.cancel());
    }
    _input.dispose();
    _search.dispose();
    _listScroll.dispose();
    _readRetry?.cancel();
    super.dispose();
  }

  Future<void> _bootstrapCached(
    List<OrganizationDirectHistoryMessage> cached,
  ) async {
    await _loadLocal();
    await _decodeMessages(cached);
    if (mounted) setState(() {});
  }

  Future<void> _appendIncoming(OrganizationDirectHistoryMessage message) async {
    if (!mounted) return;
    if (_history.any((row) => row.msgId == message.msgId)) return;
    final decoded = await _service.decodeHistory(message);
    if (!mounted) return;
    setState(() {
      _history = [..._history, message]..sort(_compareHistory);
      _decoded[message.msgId] = decoded;
      if (message.convSeq > _nextSeq) _nextSeq = message.convSeq;
    });
    await _persistCache();
    await _loadLocal();
    await _markVisibleRead();
  }

  /// A row saved by the realtime path is on screen at once: reload the local
  /// rows and mark it read instead of waiting for the next history refresh.
  Future<void> _onLocalSaved() async {
    await _loadLocal();
    await _markVisibleRead();
  }

  Future<void> _markVisibleRead() async {
    if (!mounted) return;
    // A row that lands while a batch is in flight is picked up by the rerun.
    if (_markingRead) {
      _markReadQueued = true;
      return;
    }
    final uid = _uid;
    final pending = pendingOrganizationDirectReadIds(
      uid: uid,
      history: _history,
      local: _local,
      markedReadIds: _markedReadIds,
    );
    if (pending.isEmpty) return;
    _markingRead = true;
    try {
      final api = ref.read(organizationDirectConversationApiProvider);
      for (var start = 0; start < pending.length; start += 64) {
        if (!mounted) return;
        final end = (start + 64).clamp(0, pending.length).toInt();
        final batch = pending.sublist(start, end);
        final session = authSessionReader.current;
        final result = await api.markRead(
          widget.organizationId,
          widget.conversationId,
          batch,
        );
        if (!mounted) return;
        if (result.organizationId == widget.organizationId &&
            result.conversationId == widget.conversationId &&
            session.uid == uid &&
            authSessionReader.isCurrent(session)) {
          await AnnouncementNativeReminders.instance.clearDirectRead(
            uid,
            result.organizationId,
            result.conversationId,
            result.msgIds.where(batch.contains),
          );
        }
        _markedReadIds.addAll(result.msgIds.isEmpty ? batch : result.msgIds);
      }
      _readRetryPolicy.reset();
      if (!mounted) return;
      ref.invalidate(
        organizationDirectConversationsProvider((
          uid: uid,
          organizationId: widget.organizationId,
        )),
      );
    } on Object {
      // Personal read state is never touched by organization direct failures;
      // unmarked ids are picked up again by the retry or a later refresh.
      _scheduleReadRetry();
    } finally {
      _markingRead = false;
      if (_markReadQueued && mounted) {
        _markReadQueued = false;
        unawaited(_markVisibleRead());
      }
    }
  }

  /// Retries a failed mark-read a few times, then gives up so a dead endpoint
  /// is not polled forever (a later refresh or reopen picks the ids up again).
  void _scheduleReadRetry() {
    final delay = _readRetryPolicy.nextDelay();
    if (!mounted || delay == null) return;
    _readRetry?.cancel();
    _readRetry = Timer(delay, () {
      _readRetry = null;
      unawaited(_markVisibleRead());
    });
  }

  Future<void> _refresh() async {
    if (_loading) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final api = ref.read(organizationDirectConversationApiProvider);
      await _loadLocal();
      final page = await api.history(
        widget.organizationId,
        widget.conversationId,
        afterSeq: 0,
        limit: 50,
      );
      await _decodeMessages(page.messages);
      if (!mounted) return;
      setState(() {
        final merged = <String, OrganizationDirectHistoryMessage>{
          for (final row in _history) row.msgId: row,
          for (final row in page.messages) row.msgId: row,
        };
        _history = merged.values.toList()..sort(_compareHistory);
        _nextSeq = page.nextSeq;
        _hasMore = page.hasMore;
        _attachmentAccessDenied = false;
        _loading = false;
      });
      await _persistCache();
      await _loadLocal();
      await _markVisibleRead();
    } on OrganizationDirectApiException catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.isForbidden || e.isUnauthorized ? '' : e.message;
        if (e.isForbidden || e.isUnauthorized) {
          _attachmentAccessDenied = true;
          _history = const [];
          _decoded.clear();
        }
      });
      if (e.isForbidden || e.isUnauthorized) {
        final uid = _uid;
        if (uid.isNotEmpty) {
          await _cache.clearConversation(
            uid,
            widget.organizationId,
            widget.conversationId,
          );
        }
      }
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = e.toString();
      });
    }
  }

  Future<void> _loadMore() async {
    if (_loadingMore || !_hasMore) return;
    setState(() => _loadingMore = true);
    try {
      final api = ref.read(organizationDirectConversationApiProvider);
      final page = await api.history(
        widget.organizationId,
        widget.conversationId,
        afterSeq: _nextSeq,
        limit: 50,
      );
      await _decodeMessages(page.messages);
      if (!mounted) return;
      setState(() {
        final merged = <String, OrganizationDirectHistoryMessage>{
          for (final row in _history) row.msgId: row,
          for (final row in page.messages) row.msgId: row,
        };
        _history = merged.values.toList()..sort(_compareHistory);
        _nextSeq = page.nextSeq;
        _hasMore = page.hasMore;
        _loadingMore = false;
      });
      await _persistCache();
      await _markVisibleRead();
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _loadingMore = false;
        _error = e.toString();
      });
    }
  }

  Future<void> _decodeMessages(
    List<OrganizationDirectHistoryMessage> rows,
  ) async {
    for (final row in rows) {
      if (_decoded.containsKey(row.msgId)) continue;
      final local = _localText[row.msgId];
      if (local != null && row.msgType != 'file' && row.msgType != 'image') {
        _decoded[row.msgId] = DecodedOrganizationDirectMessage(
          text: local,
          encrypted: row.isEncrypted,
        );
        continue;
      }
      _decoded[row.msgId] = await _service.decodeHistory(row);
    }
  }

  Future<void> _persistCache() async {
    final uid = _uid;
    if (uid.isEmpty) return;
    await _cache.writeHistory(
      uid,
      widget.organizationId,
      widget.conversationId,
      _history,
    );
  }

  Future<void> _loadLocal() async {
    try {
      final session = authSessionReader.current;
      final rows = await _service.localMessages(_uk3);
      if (!mounted ||
          (session.uid.isNotEmpty && !authSessionReader.isCurrent(session)) ||
          (session.uid.isEmpty && authSessionReader.current != session)) {
        return;
      }
      setState(() {
        _localSession = session;
        _local = rows;
        _localText
          ..clear()
          ..addEntries(
            rows.map(
              (row) => MapEntry(
                row.id,
                OrganizationDirectMessageService.extractText(row.payload),
              ),
            ),
          );
      });
    } on Object {
      // Local message cache may be unavailable before DB init.
    }
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty || _sending) return;
    setState(() => _sending = true);
    try {
      final peer = widget.peerUserId.isNotEmpty
          ? widget.peerUserId
          : await _resolvePeer();
      if (peer.isEmpty) {
        if (mounted) {
          setState(() => _sending = false);
        }
        return;
      }
      await _service.sendText(
        organizationId: widget.organizationId,
        conversationId: widget.conversationId,
        peerUserId: peer,
        text: text,
      );
      if (!mounted) return;
      _input.clear();
      setState(() => _sending = false);
      await _loadLocal();
    } on Object catch (e) {
      if (!mounted) return;
      setState(() => _sending = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  Future<String> _resolvePeer() async {
    final uid = _uid;
    if (uid.isEmpty) return '';
    final cache = ref.read(organizationDirectConversationCacheProvider);
    for (final row in cache.readList(uid, widget.organizationId)) {
      if (row.id == widget.conversationId) return row.peerUserId;
    }
    return '';
  }

  Future<void> _retry(MessageModel row) async {
    await _service.retryFailed(row.id);
    await _loadLocal();
  }

  Future<void> _pickAttachment({bool image = false}) async {
    final peer = widget.peerUserId.isNotEmpty
        ? widget.peerUserId
        : await _resolvePeer();
    if (peer.isEmpty) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.t.common.operationFailedAgainLater)),
        );
      }
      return;
    }
    if (!mounted) return;
    final handler = ChatAttachmentHandler(
      peerId: peer,
      conversationUk3: _uk3,
      type: 'C2C',
      onMessageCreated: _onAttachmentMessage,
    );
    if (image) {
      await handler.handleImageFileSelection(context);
    } else {
      await handler.handleFileSelection(context);
    }
    await _loadLocal();
  }

  Future<bool> _onAttachmentMessage(Message message) async {
    final network = const ChatNetworkService();
    final model = network.getMsgFromTMsg('C2C', _uk3, message);
    final repo = MessageRepo(tableName: MessageRepo.c2cTable);
    await repo.insert(model, outbound: true);
    final sent = await network.sendWsMsg(model);
    if (mounted) await _loadLocal();
    return sent;
  }

  Future<void> _runSearch() async {
    final keyword = _search.text.trim();
    if (keyword.isEmpty) {
      setState(() {
        _searchActive = false;
        _searchResults = const [];
        _searchDecoded.clear();
      });
      return;
    }
    setState(() {
      _searchActive = true;
      _searching = true;
    });
    try {
      final api = ref.read(organizationDirectConversationApiProvider);
      final page = await api.search(
        widget.organizationId,
        widget.conversationId,
        keyword,
        limit: 20,
        offset: 0,
      );
      final decoded = <String, DecodedOrganizationDirectMessage>{};
      for (final row in page.messages) {
        decoded[row.msgId] = await _service.decodeHistory(row);
      }
      if (!mounted) return;
      setState(() {
        _searching = false;
        _searchResults = page.messages;
        _searchTotal = page.total;
        _searchHasMore = page.hasMore;
        _searchDecoded
          ..clear()
          ..addAll(decoded);
      });
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _searchResults = const [];
        _error = e.toString();
      });
    }
  }

  Future<void> _loadMoreSearch() async {
    if (_searching || !_searchHasMore) return;
    final keyword = _search.text.trim();
    if (keyword.isEmpty) return;
    setState(() => _searching = true);
    try {
      final api = ref.read(organizationDirectConversationApiProvider);
      final page = await api.search(
        widget.organizationId,
        widget.conversationId,
        keyword,
        limit: 20,
        offset: _searchResults.length,
      );
      final decoded = <String, DecodedOrganizationDirectMessage>{};
      for (final row in page.messages) {
        decoded[row.msgId] =
            _searchDecoded[row.msgId] ?? await _service.decodeHistory(row);
      }
      if (!mounted) return;
      setState(() {
        _searching = false;
        _searchResults = [..._searchResults, ...page.messages];
        _searchTotal = page.total;
        _searchHasMore = page.hasMore;
        _searchDecoded.addAll(decoded);
      });
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _searching = false;
        _error = e.toString();
      });
    }
  }

  void _closeSearch() {
    _search.clear();
    setState(() {
      _searchActive = false;
      _searchResults = const [];
      _searchDecoded.clear();
    });
  }

  static int _compareHistory(
    OrganizationDirectHistoryMessage a,
    OrganizationDirectHistoryMessage b,
  ) {
    final seq = a.convSeq.compareTo(b.convSeq);
    if (seq != 0) return seq;
    final time = a.createdAt.compareTo(b.createdAt);
    return time != 0 ? time : a.msgId.compareTo(b.msgId);
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(currentUserProvider.select((user) => user?.uid));
    final brightness = Theme.of(context).brightness;
    final title = widget.peerTitle.isNotEmpty
        ? widget.peerTitle
        : (widget.peerUserId.isNotEmpty ? widget.peerUserId : _uk3);
    return Scaffold(
      appBar: AppBar(
        title: Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          IconButton(
            key: const ValueKey('org-direct-refresh'),
            tooltip: context.t.groupList.refresh,
            icon: const Icon(CupertinoIcons.arrow_clockwise),
            onPressed: _refresh,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: AppSpacing.allRegular,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const ValueKey('org-direct-search-input'),
                    controller: _search,
                    textInputAction: TextInputAction.search,
                    decoration: InputDecoration(
                      hintText: context.t.common.searchHint,
                      prefixIcon: const Icon(CupertinoIcons.search, size: 18),
                    ),
                    onSubmitted: (_) => unawaited(_runSearch()),
                  ),
                ),
                if (_searchActive)
                  IconButton(
                    key: const ValueKey('org-direct-search-close'),
                    tooltip: context.t.common.clear,
                    icon: const Icon(CupertinoIcons.clear),
                    onPressed: _closeSearch,
                  ),
              ],
            ),
          ),
          if (_searchActive)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.regular,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      '${context.t.common.searchResults} ($_searchTotal)',
                      style: context.textStyle(
                        FontSizeType.caption2,
                        color: AppColors.getTextColor(
                          brightness,
                          isSecondary: true,
                        ),
                      ),
                    ),
                  ),
                  CupertinoButton(
                    key: const ValueKey('org-direct-search-run'),
                    padding: EdgeInsets.zero,
                    minimumSize: const Size(44, 44),
                    onPressed: () => unawaited(_runSearch()),
                    child: Text(context.t.common.search),
                  ),
                ],
              ),
            ),
          Expanded(
            child: _searchActive
                ? _searchList(brightness)
                : _messageList(brightness),
          ),
          if (!_searchActive) _composer(),
        ],
      ),
    );
  }

  Widget _searchList(Brightness brightness) {
    if (_searching && _searchResults.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_searchResults.isEmpty) {
      return Center(child: Text(context.t.common.searchNoResults));
    }
    return ListView.separated(
      padding: AppSpacing.allRegular,
      itemCount: _searchResults.length + (_searchHasMore ? 1 : 0),
      separatorBuilder: (_, _) => Divider(
        height: 0.5,
        color: AppColors.getIosSeparator(brightness).withValues(alpha: 0.3),
      ),
      itemBuilder: (context, index) {
        if (index >= _searchResults.length) {
          return Center(
            child: CupertinoButton(
              key: const ValueKey('org-direct-search-more'),
              onPressed: _searching ? null : () => unawaited(_loadMoreSearch()),
              child: Text(context.t.common.loadMore),
            ),
          );
        }
        final row = _searchResults[index];
        final decoded = _searchDecoded[row.msgId];
        return ListTile(
          key: ValueKey('org-direct-search-${row.msgId}'),
          title: Text(decoded?.text ?? ''),
          subtitle: Text(
            row.from == _uid ? context.t.chat.sendMessage : row.from,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        );
      },
    );
  }

  VoidCallback? _attachmentAction(
    OrganizationDirectHistoryMessage row,
    DecodedOrganizationDirectMessage? decoded,
  ) {
    if (_attachmentAccessDenied ||
        (row.msgType != 'file' && row.msgType != 'image') ||
        decoded == null ||
        decoded.failed) {
      return null;
    }
    final payload = decoded.attachmentPayload;
    if (payload is! Map) return null;
    final key = payload['uri'];
    if (key is! String || !AssetsService.isObjectKey(key)) return null;
    return () {
      if (!mounted || _attachmentAccessDenied) return;
      if (payload.containsKey('attachment_descriptor')) {
        final descriptor = payload['attachment_descriptor'];
        if (descriptor is! Map ||
            descriptor['object_key'] != key ||
            !AttachmentOpenRegistry.registerFromMessage(
              payload: payload,
              messageId: row.msgId,
              chatType: 'C2C',
              fromUid: row.from,
              toUid: row.to,
              conversationScopeRef: organizationDirectAttachmentScopeRef(
                widget.organizationId,
                row.conversationId,
              ),
            )) {
          return;
        }
      }
      unawaited(
        confirmOpenFile(context, key, fileName: decoded.text, revalidate: true),
      );
    };
  }

  VoidCallback? _localAttachmentAction(MessageModel row) {
    final session = authSessionReader.current;
    OrganizationDirectHistoryMessage? project(MessageModel candidate) =>
        OrganizationDirectMessageService.localPlainAttachmentHistory(
          candidate,
          uid: session.uid,
          organizationId: widget.organizationId,
          conversationId: widget.conversationId,
        );
    if (_attachmentAccessDenied ||
        _localSession != session ||
        !authSessionReader.isCurrent(session) ||
        project(row) == null) {
      return null;
    }
    return () {
      if (!mounted ||
          _attachmentAccessDenied ||
          _localSession != session ||
          !authSessionReader.isCurrent(session)) {
        return;
      }
      // Recheck the current local row, not an older bubble's cached payload.
      for (final current in _local) {
        if (current.id != row.id) continue;
        final projected = project(current);
        if (projected == null) return;
        _attachmentAction(
          projected,
          DecodedOrganizationDirectMessage(
            text: OrganizationDirectMessageService.extractText(current.payload),
            attachmentPayload: current.payload,
          ),
        )?.call();
        return;
      }
    };
  }

  Widget _messageList(Brightness brightness) {
    if (_loading && _history.isEmpty && _local.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    final items = <OrganizationDirectMessageItem>[];
    final historyIds = <String>{};
    for (final row in _history) {
      historyIds.add(row.msgId);
      final local = _localText[row.msgId];
      items.add(
        OrganizationDirectMessageItem(
          id: row.msgId,
          mine: row.from == _uid,
          createdAt: row.createdAt,
          text: local ?? _decoded[row.msgId]?.text ?? '',
          failed: local == null && _decoded[row.msgId]?.failed == true,
          openAttachment: _attachmentAction(row, _decoded[row.msgId]),
        ),
      );
    }
    for (final row in _local) {
      if (historyIds.contains(row.id)) continue;
      items.add(
        OrganizationDirectMessageItem(
          id: row.id,
          mine: row.isAuthor == 1,
          createdAt: row.createdAt,
          text: _localText[row.id] ?? '',
          failed: row.status == IMBoyMessageStatus.error,
          pending: row,
          openAttachment: _localAttachmentAction(row),
        ),
      );
    }
    items.sort((a, b) => a.createdAt.compareTo(b.createdAt));
    if (items.isEmpty) {
      _listSignature = '';
      _followNewest = true;
      return Center(
        child: Text(
          _error == null || _error!.isEmpty ? '' : _error!,
          style: context.textStyle(
            FontSizeType.footnote,
            color: AppColors.iosGray,
          ),
        ),
      );
    }
    _trackNewest(items);
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: _onListScroll,
      child: ListView.builder(
        controller: _listScroll,
        key: ValueKey('org-direct-messages-${widget.conversationId}'),
        padding: AppSpacing.allRegular,
        itemCount: items.length + (_hasMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index >= items.length) {
            return Center(
              child: CupertinoButton(
                key: const ValueKey('org-direct-load-more'),
                onPressed: _loadingMore ? null : () => unawaited(_loadMore()),
                child: Text(
                  _loadingMore
                      ? context.t.common.loading
                      : context.t.common.loadMore,
                ),
              ),
            );
          }
          final item = items[index];
          return OrganizationDirectMessageBubble(
            item: item,
            brightness: brightness,
            onRetry: item.failed && item.pending != null
                ? () => unawaited(_retry(item.pending!))
                : null,
          );
        },
      ),
    );
  }

  /// The list follows the newest row only while the reader is at (or near) the
  /// bottom; a reader higher up keeps their position when a row arrives.
  bool _onListScroll(ScrollUpdateNotification notification) {
    if (notification.depth != 0) return false;
    final position = notification.metrics;
    _followNewest =
        position.maxScrollExtent - position.pixels < AppSpacing.xxxLarge;
    return false;
  }

  /// Scrolls to the newest row once a changed list has been laid out.
  void _trackNewest(List<OrganizationDirectMessageItem> items) {
    final signature = '${items.length}:${items.last.id}';
    if (signature == _listSignature) return;
    _listSignature = signature;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_followNewest || !_listScroll.hasClients) return;
      _listScroll.jumpTo(_listScroll.position.maxScrollExtent);
    });
  }

  Widget _composer() => OrganizationDirectComposer(
    input: _input,
    sending: _sending,
    onAttach: () => unawaited(_pickAttachment()),
    onImage: () => unawaited(_pickAttachment(image: true)),
    onSend: () => unawaited(_send()),
  );
}
