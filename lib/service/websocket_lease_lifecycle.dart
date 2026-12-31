part of 'websocket.dart';

/// The server renews peer grants on heartbeat, but refreshing HTTP credentials
/// cannot extend the socket handshake. Keep only the deadline and peer IDs.
class _SocketLeaseLifecycle {
  _SocketLeaseLifecycle(this.socket);

  final WebSocketService socket;
  int? deadline;
  Future<void>? _renewing;
  int? _preparedGeneration;
  final _peers = <String>{};

  bool get hasPreparedPeers =>
      _preparedGeneration == socket._connectionGeneration && _peers.isNotEmpty;

  void invalidate() {
    deadline = null;
    _preparedGeneration = null;
    _peers.clear();
  }

  Future<void>? renewIfExpired() {
    if (_renewing != null) return _renewing;
    final expires = deadline;
    if (kIsWeb ||
        socket.status != SocketStatus.connected ||
        expires == null ||
        DateTimeHelper.second() < expires) {
      return null;
    }
    final session = UserRepoLocal.to.sessionGeneration;
    final owner = UserRepoLocal.to.currentUid;
    final generation = socket._connectionGeneration;
    // Publish the shared future before closeSocket notifies synchronous listeners.
    return _renewing = Future<void>.microtask(() async {
      if (!socket._ownsConnection(generation, owner, session)) return;
      await socket.closeSocket();
      if (socket._initialized &&
          socket._ownsConnection(generation + 1, owner, session)) {
        await socket.openSocket(from: 'handshake_expired');
      }
    }).whenComplete(() => _renewing = null);
  }

  Future<bool> prepare(String peer) async {
    if (kIsWeb || peer.isEmpty || !isWebWriterReady) return false;
    final session = UserRepoLocal.to.sessionGeneration;
    final renewal = renewIfExpired();
    if (renewal != null) {
      await renewal;
    } else if (socket.status != SocketStatus.connected) {
      final pending = socket._connectCompleter;
      if (socket._connecting && pending != null) {
        await pending.future;
      } else {
        await socket.openSocket(from: 'journal_c2c_lease');
      }
    }
    final ownerUid = UserRepoLocal.to.currentUid;
    final generation = socket._connectionGeneration;
    if (socket.status != SocketStatus.connected ||
        !socket._ownsConnection(generation, ownerUid, session)) {
      return false;
    }
    if (_preparedGeneration != generation) {
      _peers.clear();
      _preparedGeneration = generation;
    }
    if (_peers.contains(peer)) return true;
    final request = jsonEncode({
      'id': Xid().toString(),
      'type': 'C2C',
      'action': 'journal_c2c_lease',
      'from': ownerUid,
      'msg_type': 'custom',
      'to': peer,
      'payload': {'peer_id': peer},
      'created_at': DateTimeHelper.millisecond(),
    });
    if (!socket.sendDirect(request)) return false;
    _peers.add(peer);
    return true;
  }
}
