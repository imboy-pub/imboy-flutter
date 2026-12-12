part of 'cs_session_flow.dart';

extension CsSessionWal on CsSessionFlow {
  /// An already scoped native conversation can recover WAL independently
  /// of the PostgreSQL-backed session detail and unread counters.
  Future<bool> loadNativeWalFirst() async {
    if (_walCacheFactory == null ||
        !_current ||
        readRevoked ||
        [
          orgId,
          workspaceId,
          conversationId,
          sessionId,
          identityId,
        ].any((id) => id.isEmpty)) {
      return false;
    }
    final scope = _scope();
    try {
      if (await _discoverHistory(scope) == CsHistoryMode.canonical) {
        return false;
      }
      if (_same(scope)) await _consumeWal(scope);
    } on CsApiException catch (error) {
      if (_same(scope)) _historyFailure(error);
      _scheduleWalCatchUp(scope);
    } catch (_) {
      if (_same(scope)) {
        _historyFailure(const CsApiException(0, 'history-local-write-failed'));
      }
      _scheduleWalCatchUp(scope);
    }
    return true;
  }

  Future<CsHistoryMode> _discoverHistory(String scope) async {
    if (_walCacheFactory == null) return CsHistoryMode.canonical;
    if (_walScope == scope) return CsHistoryMode.wal;
    final mode = await _csApi.discoverConversationHistory(
      orgId,
      workspaceId,
      conversationId,
    );
    if (_same(scope) && mode == CsHistoryMode.wal) {
      _walScope = scope;
      hasOlder = false;
    }
    return mode;
  }

  Future<List<EnterpriseMessage>> _consumeWal(String scope) {
    final existing = _walRead;
    if (existing != null) return existing;
    final operation = _drainWal(scope);
    _walRead = operation;
    return operation.whenComplete(() {
      if (identical(_walRead, operation)) _walRead = null;
      _scheduleWalCatchUp(scope);
    });
  }

  Future<List<EnterpriseMessage>> _drainWal(String scope) async {
    final cache = _walCache ?? await _walCacheFactory!();
    if (!_same(scope)) return const [];
    _walCache = cache;
    var after = await cache.position(scope);
    if (!_same(scope)) return const [];
    if (_walHydratedScope != scope) {
      final saved = await cache.restored(scope, orgId, conversationId, after);
      if (!_same(scope)) return const [];
      messages = saved;
      _walHydratedScope = scope;
    }
    _startPendingWalAcks(cache, scope);
    final fresh = <EnterpriseMessage>[];
    int? through;
    for (var pageNumber = 0; pageNumber < 20; pageNumber++) {
      final page = await _csApi.conversationWalPage(
        orgId,
        workspaceId,
        conversationId,
        after: after,
        through: through,
      );
      if (!_same(scope)) return const [];
      through = page.through;
      final batch = await _consumeWalPage(scope, cache, page);
      if (!_same(scope)) return const [];
      fresh.addAll(batch);
      after = page.next;
      _walHasMore = page.hasMore;
      if (!page.hasMore) break;
    }
    historyError = null;
    return fresh;
  }

  Future<List<EnterpriseMessage>> _consumeWalPage(
    String scope,
    CsWalCache cache,
    CsWalPage page,
  ) async {
    final batch = <EnterpriseMessage>[];
    for (final row in page.messages) {
      if (!_same(scope)) return const [];
      await cache.persist(scope, row);
      if (!_same(scope)) return const [];
      final message = row.message.message;
      messages = List.unmodifiable([
        ...messages.where((existing) => existing.id != message.id),
        message,
      ]);
      cursor = message.id;
      batch.add(message);
    }
    _startPendingWalAcks(cache, scope);
    return batch;
  }

  void _startPendingWalAcks(CsWalCache cache, String scope) {
    if (_walAcks != null || !_same(scope)) return;
    final operation = _drainPendingWalAcks(cache, scope);
    _walAcks = operation;
    unawaited(
      operation.whenComplete(() {
        if (identical(_walAcks, operation)) _walAcks = null;
        if (_same(scope)) onChanged?.call();
      }),
    );
  }

  Future<void> _drainPendingWalAcks(CsWalCache cache, String scope) async {
    try {
      if (_walAckScope != scope) {
        _walAckScope = scope;
        _walAckAfter = 0;
      }
      if (_walAckAfter == 0) walAckError = null;
      for (var page = 0; page < 4; page++) {
        final pending = await cache.pending(scope, after: _walAckAfter);
        if (!_same(scope)) return;
        for (final target in pending) {
          await _attemptWalAck(cache, scope, target);
          if (!_same(scope)) return;
          _walAckAfter = target.sequence;
        }
        if (pending.length < CsWalCache.pendingPageSize) {
          _walAckAfter = 0;
          return;
        }
      }
    } on CsApiException catch (error) {
      if (_same(scope)) {
        walAckError = error;
        if (error.isForbidden || error.isUnauthorized) _historyFailure(error);
      }
    } catch (_) {
      if (_same(scope)) {
        walAckError = const CsApiException(0, 'wal-ack-local-write-failed');
      }
    }
  }

  Future<void> _attemptWalAck(
    CsWalCache cache,
    String scope,
    CsWalAckTarget target,
  ) async {
    try {
      await _csApi.ackWalDelivery(
        orgId,
        workspaceId,
        conversationId,
        identityId: identityId,
        target: target,
      );
    } on CsApiException catch (error) {
      if (error.code != 409 ||
          !const {
            'cs_ack_target_mismatch',
            'cs_ack_target_unavailable',
            'cs_ack_legacy_target_required',
          }.contains(error.message)) {
        rethrow;
      }
      // Keep the exact pending target so a subsequent recovery can retry it.
      // A target-specific refusal does not prevent later rows being ACKed.
      if (_same(scope)) walAckError = error;
      return;
    }
    if (!_same(scope)) return;
    await cache.confirm(scope, target);
    if (!_same(scope)) return;
    messages = messages
        .map((row) => row.id == target.messageId ? row.withDelivered() : row)
        .toList(growable: false);
  }

  void _scheduleWalCatchUp(String scope) {
    if (_walCacheFactory == null || !_same(scope)) return;
    _walRetry?.cancel();
    _walRetry = Timer(const Duration(seconds: 5), () async {
      if (!_same(scope)) return;
      await refreshLoadedHistory();
      if (_same(scope)) onChanged?.call();
    });
  }
}
