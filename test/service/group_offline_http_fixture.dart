part of 'group_offline_revoke_http_test.dart';

class _LoopbackHttpTransport extends io.HttpOverrides {
  io.HttpClient open() =>
      super.createHttpClient(null)..findProxy = (_) => 'DIRECT';
}

const _original = '1817128709888509000';
const _action = '1817128709888509001';
const _createdAt = 1750000000000;
const _acceptedAt = 1750000000010;
const _revokedAt = 1750000000042;
const _originalSeq = 41;
const _actionSeq = 42;
const _term = 'draftpayload';

String _signedTestToken() {
  String segment(List<int> bytes) =>
      base64Url.encode(bytes).replaceAll('=', '');
  final header = segment(
    utf8.encode(jsonEncode({'alg': 'HS256', 'typ': 'JWT'})),
  );
  final claims = segment(
    utf8.encode(
      jsonEncode({'exp': 4102444800, 'uid': int.parse(backfillCurrentUid)}),
    ),
  );
  final signingInput = '$header.$claims';
  final key = utf8.encode('imboy-local-offline-test-fixture-signing-key');
  final signature = Hmac(sha256, key).convert(utf8.encode(signingInput));
  return '$signingInput.${segment(signature.bytes)}';
}

String _cursor(int sequence) {
  final marks = jsonEncode({backfillGroupId: sequence});
  return 'v2.${base64Url.encode(utf8.encode(marks)).replaceAll('=', '')}';
}

Map<String, dynamic> _row({
  required String id,
  required int sequence,
  required int createdAt,
  required int acceptedAt,
  String? terminal,
}) => {
  'msg_id': id,
  'from': backfillPeerUid,
  'to': backfillGroupId,
  'conv_seq': sequence,
  'created_at': createdAt,
  'server_ts': acceptedAt,
  'accepted_at': DateTime.fromMillisecondsSinceEpoch(
    acceptedAt,
    isUtc: true,
  ).toIso8601String(),
  'msg_type': terminal == null ? 'text' : 'custom',
  'e2ee': null,
  if (terminal != null) ...{
    'offline_terminal': terminal,
    'action': 'message_revoke_ack',
  },
  'payload': terminal == null
      ? {'text': _term}
      : {
          'action': 'message_revoke_ack',
          'original_msg_id': _original,
          'revoked_at': _revokedAt,
          'content': '',
        },
};

Map<String, dynamic> _originalRow({bool terminal = false}) => _row(
  id: _original,
  sequence: _originalSeq,
  createdAt: _createdAt,
  acceptedAt: _acceptedAt,
  terminal: terminal ? 'revoke' : null,
);

Map<String, dynamic> _actionRow() => _row(
  id: _action,
  sequence: _actionSeq,
  createdAt: _revokedAt,
  acceptedAt: _revokedAt,
  terminal: 'revoke_action',
);

class _PlainGroupArchiveApi extends MsgApi {
  @override
  Future<Map<String, dynamic>?> history({
    required String chatType,
    required String peerId,
    int afterSeq = 0,
    int limit = 50,
    String did = '',
  }) async {
    expect((chatType, peerId), ('c2g', backfillGroupId));
    final row = _originalRow()..remove('to');
    return {
      'messages': [
        {...row, 'chat_type': 'c2g', 'group_id': backfillGroupId},
      ],
      'next_seq': _originalSeq,
      'has_more': false,
    };
  }
}

class _GroupEditionArchiveApi extends MsgApi {
  _GroupEditionArchiveApi(this.pages);
  final Map<int, List<Map<String, dynamic>>> pages;

  @override
  Future<Map<String, dynamic>?> history({
    required String chatType,
    required String peerId,
    int afterSeq = 0,
    int limit = 50,
    String did = '',
  }) async {
    expect((chatType, peerId), ('c2g', backfillGroupId));
    final rows = pages[afterSeq]!;
    return {
      'messages': rows,
      'next_seq': rows
          .map((row) => row['conv_seq'] as int)
          .fold(afterSeq, (latest, seq) => seq > latest ? seq : latest),
      'has_more': false,
    };
  }
}

class _Round {
  const _Round({
    required this.next,
    required this.rows,
    required this.ackIds,
    required this.revoked,
    this.since,
    this.deleted = false,
    this.observe,
    this.complete = true,
  });

  final Future<void> Function()? observe;
  final bool complete;
  final int? since;
  final int next;
  final List<Map<String, dynamic>> rows;
  final List<String> ackIds;
  final bool revoked;
  final bool deleted;
}

Future<void> _observeCommitted(
  Database db, {
  required bool revoked,
  required bool deleted,
}) async {
  final rows = await db.query(
    'msg_c2g',
    where: 'id IN (?, ?)',
    whereArgs: [_original, _action],
  );
  if (deleted) {
    expect(rows, isEmpty);
    final fact = await GroupRevokeFacts.read(
      db,
      ownerDigest: AccountLocalTaskOwner.capture().storageDigest,
      groupId: backfillGroupId,
      sourceId: _original,
      sender: backfillPeerUid,
    );
    expect(fact, _revokedAt);
    return;
  }
  expect(rows, hasLength(1));
  final row = rows.single;
  expect(row['id'].toString(), _original);
  expect(row['conv_seq'], _originalSeq);
  expect(row['created_at'], _createdAt);
  expect(row['from_id'].toString(), backfillPeerUid);
  expect(row['to_id'].toString(), backfillGroupId);
  expect(row['accepted_at'], _acceptedAt);
  if (revoked) {
    expect(row['status'], IMBoyMessageStatus.peerRevoked);
    final payload = jsonDecode(row['payload'] as String) as Map;
    expect(payload['text'], '');
    expect(payload['revoke_time'], _revokedAt);
    expect(row['payload'], isNot(contains(_term)));
  } else {
    expect(row['payload'], contains(_term));
  }
}

Future<void> _exercise(
  Database db,
  List<_Round> rounds, {
  Future<void> Function(int)? beforeRound,
  Map<String, Object?>? historyContextResponse,
  String historyChatType = 'c2g',
  String historyPeerId = backfillGroupId,
  Future<void> Function()? beforeHistoryResponse,
  Future<void> Function()? liveCheck,
}) async {
  final token = _signedTestToken();
  FlutterSecureStorage.setMockInitialValues({'secure_token': token});
  final server = await io.HttpServer.bind(io.InternetAddress.loopbackIPv4, 0);
  final endpoint = 'http://127.0.0.1:${server.port}';
  final client = HttpClient(
    options: BaseOptions(
      baseUrl: endpoint,
      contentType: 'application/json',
      followRedirects: false,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 5),
    ),
    retryEnabled: false,
  );
  client.dio.httpClientAdapter = IOHttpClientAdapter(
    createHttpClient: _LoopbackHttpTransport().open,
  );
  client.dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (request, handler) {
        final uri = request.uri;
        final known =
            uri.scheme == 'http' &&
            uri.host == '127.0.0.1' &&
            uri.port == server.port &&
            (const [API.msgOffline, API.msgOfflineAck].contains(uri.path) ||
                (historyContextResponse != null && uri.path == API.msgHistory));
        if (known) {
          handler.next(request);
        } else {
          handler.reject(
            DioException(
              requestOptions: request,
              message: 'Outside the loopback fixture',
            ),
          );
        }
      },
    ),
  );
  final observedHttp = <String>[];
  client.dio.interceptors.add(
    InterceptorsWrapper(
      onResponse: (reply, handler) {
        observedHttp.add(
          '${reply.requestOptions.method} ${reply.data.runtimeType} '
          '${reply.requestOptions.responseType} '
          '${reply.headers.value('content-type')} '
          '${reply.data is String ? (reply.data as String).length : -1}',
        );
        handler.next(reply);
      },
    ),
  );
  final previousFeatures = AppFeatureRegistry.snapshot;
  AppFeatureRegistry.replaceSnapshotForTest({
    ...previousFeatures,
    'e2ee': false,
  });
  serviceContainer.put(client);
  final service = MessageOfflineService.instance;
  MessageOfflineService.resetLocalCursors();
  service.onInit();

  var roundIndex = 0;
  var historyCalls = 0;
  var expectingAck = false;
  Object? requestError;
  StackTrace? requestStack;
  final requests = server.listen((request) async {
    final response = request.response;
    void sendJson(Map<String, Object?> body) {
      final bytes = utf8.encode(jsonEncode(body));
      response.headers.set('content-type', 'application/json');
      response.contentLength = bytes.length;
      response.add(bytes);
    }

    try {
      expect(request.headers.value('authorization') == token, isTrue);
      final route = (request.method, request.uri.path);
      if (route == ('GET', API.msgHistory) && historyContextResponse != null) {
        expect(request.uri.queryParameters, {
          'chat_type': historyChatType,
          'peer_id': historyPeerId,
          'target_msg_id': _original,
          'limit': '1',
        });
        historyCalls++;
        await beforeHistoryResponse?.call();
        sendJson(historyContextResponse);
        return;
      }
      expect(roundIndex, lessThan(rounds.length));
      final round = rounds[roundIndex];
      if (route == ('GET', API.msgOffline)) {
        expect(expectingAck, isFalse);
        expect(
          request.uri.queryParameters['c2g_cursor'],
          round.since == null ? isNull : _cursor(round.since!),
        );
        sendJson({
          'code': 0,
          'payload': {
            'c2g': {
              'list': round.rows,
              'has_more': false,
              'next_cursor': _cursor(round.next),
              'next_last_msg_at': round.revoked ? _revokedAt : _createdAt,
            },
          },
        });
        expectingAck = true;
      } else if (route == ('POST', API.msgOfflineAck)) {
        expect(expectingAck, isTrue);
        final body = jsonDecode(await utf8.decoder.bind(request).join()) as Map;
        expect(body['type'], 'C2G');
        expect(body['msg_ids'], round.ackIds);
        final observe = round.observe;
        if (observe != null) {
          await observe();
        } else {
          await _observeCommitted(
            db,
            revoked: round.revoked,
            deleted: round.deleted,
          );
        }
        sendJson({'code': 0, 'payload': {}});
        expectingAck = false;
        roundIndex++;
      } else {
        fail('Unexpected request ${request.method} ${request.uri.path}');
      }
    } catch (error, stack) {
      requestError = error;
      requestStack = stack;
      response.statusCode = io.HttpStatus.internalServerError;
      sendJson({'code': 500});
    } finally {
      await response.close();
    }
  });

  try {
    await liveCheck?.call();
    if (requestError != null) {
      Error.throwWithStackTrace(requestError!, requestStack!);
    }
    if (historyContextResponse != null) expect(historyCalls, 1);
    for (var index = 0; index < rounds.length; index++) {
      await beforeRound?.call(index);
      final complete = await service.requestPull(
        source: 'group_offline_revoke_http',
        force: true,
      );
      if (requestError != null) {
        Error.throwWithStackTrace(requestError!, requestStack!);
      }
      expect(complete, rounds[index].complete, reason: observedHttp.join("\n"));
      expect(roundIndex, index + 1);
      expect(expectingAck, isFalse);
    }
  } finally {
    service.onDispose();
    client.dio.close(force: true);
    await requests.cancel();
    await server.close(force: true);
    serviceContainer.clear();
    AppFeatureRegistry.replaceSnapshotForTest(previousFeatures);
  }
}
