/// T22/T23 organization direct conversation models, API contract, cache
/// isolation, and message extraction tests (no real backend/device).
library;

import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/modules/organization/domain/organization_direct_read_state.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_api.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_cache.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_message_service.dart';
import 'package:imboy/page/chat/chat/attachment_handler.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/message_model.dart';

const String _orgId = '7266418340025468930';
const String _peerId = '7266418340025468931';
const String _convId = '7266418340025469001';

class _RecordingAdapter implements HttpClientAdapter {
  _RecordingAdapter(this.statusCode, this.body);

  int statusCode;
  dynamic body;
  final List<(String, String, Object?, Map<String, dynamic>)> requests = [];

  void respond(int statusCode, dynamic body) {
    this.statusCode = statusCode;
    this.body = body;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requests.add((
      options.method,
      options.uri.path,
      options.data,
      Map<String, dynamic>.from(options.queryParameters),
    ));
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Map<String, dynamic> _ok(dynamic payload) => {
  'code': 0,
  'msg': 'success',
  'payload': payload,
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
          (call) async => null,
        );
    addTearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(
            const MethodChannel('plugins.it_nomads.com/flutter_secure_storage'),
            null,
          );
    });
  });

  _RecordingAdapter useAdapter(int statusCode, dynamic body) {
    final adapter = _RecordingAdapter(statusCode, body);
    HttpClient.adapterForTest = adapter;
    addTearDown(() => HttpClient.adapterForTest = null);
    return adapter;
  }

  group('domain keys', () {
    test('scoped uk3 parses and never matches personal C2C keys', () {
      final uk3 = organizationDirectUk3(_orgId, _convId);
      expect(uk3, 'ORG_DM:$_orgId:$_convId');
      final parsed = parseOrganizationDirectUk3(uk3);
      expect(parsed?.organizationId, _orgId);
      expect(parsed?.conversationId, _convId);
      expect(parseOrganizationDirectUk3('C2C_1_2'), isNull);
      expect(parseOrganizationDirectUk3('ORG_DM:$_orgId:$_convId:x'), isNull);
      expect(parseOrganizationDirectUk3('ORG_DM:a:1'), isNull);
    });

    test('crypto conversation id is domain-bound', () {
      final crypto = organizationDirectCryptoConversationId(_convId);
      expect(crypto, 'organization_direct:$_convId');
      expect(organizationDirectConversationIdFromCrypto(crypto), _convId);
      expect(organizationDirectConversationIdFromCrypto('1:2'), isNull);
      expect(
        organizationDirectConversationIdFromCrypto('organization_direct:a'),
        isNull,
      );
    });

    test('frame key detection sees either key', () {
      expect(isOrganizationDirectFrameKeys({'conversation_kind': 'x'}), isTrue);
      expect(isOrganizationDirectFrameKeys({'conversation_id': 1}), isTrue);
      expect(isOrganizationDirectFrameKeys({'type': 'C2C'}), isFalse);
    });
  });

  group('models', () {
    test('list/ensure parse int TSIDs without precision loss', () {
      final page = OrganizationDirectConversationPage.fromJson({
        'list': [
          {
            'id': 7266418340025469001,
            'organization_id': 7266418340025468930,
            'peer_user_id': 7266418340025468931,
            'peer_nickname': '同事',
            'peer_avatar': 'avatar',
            'unread_count': 3,
          },
        ],
        'has_more': true,
        'cursor': 7266418340025469001,
      });
      expect(page.list.single.id, _convId);
      expect(page.list.single.organizationId, _orgId);
      expect(page.list.single.peerUserId, _peerId);
      expect(page.list.single.displayTitle, '同事');
      expect(page.list.single.unreadCount, 3);
      expect(page.list.single.toJson()['unread_count'], 3);
      expect(page.list.single.copyWith(unreadCount: 0).unreadCount, 0);
      expect(page.cursor, _convId);
      expect(page.hasMore, isTrue);

      final ensured = OrganizationDirectEnsureResult.fromJson({
        'id': 7266418340025469001,
        'organization_id': 7266418340025468930,
        'peer_user_id': 7266418340025468931,
      });
      expect(ensured.id, _convId);
      expect(ensured.peerUserId, _peerId);
    });

    test('history/search parse messages, e2ee flag and conversation keys', () {
      final page = OrganizationDirectHistoryPage.fromJson({
        'messages': [
          {
            'msg_id': 'm1',
            'chat_type': 'c2c',
            'conv_seq': 3,
            'msg_type': 'text',
            'from': '1',
            'to': '2',
            'e2ee': null,
            'payload': {'text': 'hello'},
            'created_at': 1000,
            'server_ts': 1001,
            'accepted_at': 1002,
            'conversation_kind': 'organization_direct',
            'conversation_id': 7266418340025469001,
          },
          {
            'msg_id': 'm2',
            'chat_type': 'c2c',
            'conv_seq': 4,
            'msg_type': 'text',
            'from': '2',
            'to': '1',
            'e2ee': {'meta_version': 3},
            'payload': '',
            'created_at': 2000,
            'server_ts': 2001,
            'accepted_at': 2002,
            'conversation_kind': 'organization_direct',
            'conversation_id': 7266418340025469001,
          },
        ],
        'next_seq': 4,
        'has_more': false,
      });
      expect(page.messages, hasLength(2));
      expect(page.messages[0].conversationId, _convId);
      expect(page.messages[0].isEncrypted, isFalse);
      expect(page.messages[1].isEncrypted, isTrue);
      expect(page.nextSeq, 4);
      expect(page.hasMore, isFalse);

      final search = OrganizationDirectSearchPage.fromJson({
        'messages': [
          {
            'msg_id': 'm1',
            'msg_type': 'text',
            'payload': {'text': 'hello'},
            'e2ee': null,
            'conversation_id': 7266418340025469001,
          },
        ],
        'total': 1,
        'limit': 20,
        'offset': 0,
        'has_more': false,
      });
      expect(search.total, 1);
      expect(search.messages.single.msgId, 'm1');
    });
  });

  group('API contract', () {
    test('ensure posts integer peer_user_id', () async {
      final adapter = useAdapter(
        200,
        _ok({
          'id': 7266418340025469001,
          'organization_id': 7266418340025468930,
          'peer_user_id': 7266418340025468931,
        }),
      );
      final api = OrganizationDirectConversationApi();
      final result = await api.ensure(_orgId, _peerId);
      expect(result.id, _convId);
      final req = adapter.requests.single;
      expect(req.$1, 'POST');
      expect(req.$2, '/api/v1/organizations/$_orgId/direct-conversations');
      expect(req.$3, {'peer_user_id': int.parse(_peerId)});
    });

    test('list/history/search use expected routes and query', () async {
      final adapter = useAdapter(
        200,
        _ok({'list': <dynamic>[], 'has_more': false, 'cursor': 0}),
      );
      final api = OrganizationDirectConversationApi();
      await api.list(_orgId, cursor: _convId, limit: 50);
      expect(adapter.requests.single.$1, 'GET');
      expect(
        adapter.requests.single.$2,
        '/api/v1/organizations/$_orgId/direct-conversations',
      );
      expect(adapter.requests.single.$4, {'cursor': _convId, 'limit': 50});

      adapter.requests.clear();
      adapter.respond(
        200,
        _ok({'messages': <dynamic>[], 'next_seq': 0, 'has_more': false}),
      );
      await api.history(_orgId, _convId, afterSeq: 7, limit: 50);
      expect(
        adapter.requests.single.$2,
        '/api/v1/organizations/$_orgId/direct-conversations/$_convId/messages',
      );
      expect(adapter.requests.single.$4, {'after_seq': 7, 'limit': 50});

      adapter.requests.clear();
      adapter.respond(
        200,
        _ok({
          'messages': <dynamic>[],
          'total': 0,
          'limit': 20,
          'offset': 0,
          'has_more': false,
        }),
      );
      await api.search(_orgId, _convId, 'alpha', limit: 20, offset: 0);
      expect(
        adapter.requests.single.$2,
        '/api/v1/organizations/$_orgId/direct-conversations/$_convId/search',
      );
      expect(adapter.requests.single.$4, {
        'keyword': 'alpha',
        'limit': 20,
        'offset': 0,
      });
    });

    test('markRead posts msg_ids and parses read result', () async {
      final adapter = useAdapter(
        200,
        _ok({
          'organization_id': 7266418340025468930,
          'conversation_id': 7266418340025469001,
          'msg_ids': ['m1', 'm2'],
          'read_at': 1734249600000,
        }),
      );
      final api = OrganizationDirectConversationApi();
      final result = await api.markRead(_orgId, _convId, ['m1', 'm2']);
      expect(result.organizationId, _orgId);
      expect(result.conversationId, _convId);
      expect(result.msgIds, ['m1', 'm2']);
      expect(result.readAt, 1734249600000);
      final req = adapter.requests.single;
      expect(req.$1, 'POST');
      expect(
        req.$2,
        '/api/v1/organizations/$_orgId/direct-conversations/$_convId/read',
      );
      expect(req.$3, {
        'msg_ids': ['m1', 'm2'],
      });
    });

    test('markRead with empty ids performs no request', () async {
      final adapter = useAdapter(500, <String, dynamic>{
        'error': <String, dynamic>{},
      });
      final api = OrganizationDirectConversationApi();
      final result = await api.markRead(_orgId, _convId, const []);
      expect(adapter.requests, isEmpty);
      expect(result.msgIds, isEmpty);
    });

    test('403 maps to forbidden', () async {
      useAdapter(403, {
        'error': {'code': 403, 'message': 'forbidden'},
      });
      final api = OrganizationDirectConversationApi();
      await expectLater(
        api.list(_orgId),
        throwsA(
          isA<OrganizationDirectApiException>().having(
            (e) => e.isForbidden,
            'isForbidden',
            isTrue,
          ),
        ),
      );
    });
  });

  group('cache isolation', () {
    test('list cache is scoped by account and organization', () async {
      final cache = const OrganizationDirectConversationCache();
      final row = OrganizationDirectConversation(
        id: _convId,
        organizationId: _orgId,
        peerUserId: _peerId,
        peerNickname: '同事',
      );
      await cache.writeList('u1', _orgId, [row]);
      expect(cache.readList('u1', _orgId).single.id, _convId);
      expect(cache.readList('u2', _orgId), isEmpty);
      expect(cache.readList('u1', 'other-org'), isEmpty);
    });

    test('conversation to organization mapping is account scoped', () async {
      final cache = const OrganizationDirectConversationCache();
      await cache.rememberOrganization('u1', _orgId, _convId);
      expect(cache.readOrganizationForConversation('u1', _convId), _orgId);
      expect(cache.readOrganizationForConversation('u2', _convId), '');
      expect(cache.readOrganizationForConversation('u1', 'other'), '');
    });

    test(
      'clearConversation/clearOrganization purge stale cache on denial',
      () async {
        final cache = const OrganizationDirectConversationCache();
        final row = OrganizationDirectConversation(
          id: _convId,
          organizationId: _orgId,
          peerUserId: _peerId,
        );
        final message = OrganizationDirectHistoryMessage(
          msgId: 'm1',
          conversationId: _convId,
          from: _peerId,
          to: 'u1',
          payload: {'text': 'secret'},
          convSeq: 1,
          createdAt: 1000,
        );
        await cache.writeList('u1', _orgId, [row]);
        await cache.writeHistory('u1', _orgId, _convId, [message]);
        expect(cache.readOrganizationForConversation('u1', _convId), _orgId);

        await cache.clearConversation('u1', _orgId, _convId);
        expect(cache.readHistory('u1', _orgId, _convId), isEmpty);
        expect(cache.readOrganizationForConversation('u1', _convId), '');

        await cache.writeList('u1', _orgId, [row]);
        await cache.writeHistory('u1', _orgId, _convId, [message]);
        await cache.clearOrganization('u1', _orgId);
        expect(cache.readList('u1', _orgId), isEmpty);
        expect(cache.readHistory('u1', _orgId, _convId), isEmpty);
        expect(cache.readOrganizationForConversation('u1', _convId), '');
      },
    );

    test('history cache is scoped by account/org/conversation', () async {
      final cache = const OrganizationDirectConversationCache();
      final message = OrganizationDirectHistoryMessage(
        msgId: 'm1',
        conversationId: _convId,
        from: '1',
        to: '2',
        payload: {'text': 'hello'},
        convSeq: 1,
        createdAt: 1000,
      );
      await cache.writeHistory('u1', _orgId, _convId, [message]);
      expect(cache.readHistory('u1', _orgId, _convId).single.msgId, 'm1');
      expect(cache.readHistory('u1', _orgId, 'other-conv'), isEmpty);
      expect(cache.readHistory('u2', _orgId, _convId), isEmpty);
    });
  });

  group('attachment scope', () {
    test('ORG_DM uk3 derives org_dm scope before personal C2C', () {
      final uk3 = organizationDirectUk3(_orgId, _convId);
      final scope = ChatAttachmentHandler.deriveUploadScope(
        conversationUk3: uk3,
        currentUid: '100',
        peerId: _peerId,
        type: 'C2C',
      );
      expect(scope.scope, 'org_dm');
      expect(scope.scopeRef, 'org_dm:$_orgId:$_convId');
    });

    test('personal C2C/C2G/private derivation stays unchanged', () {
      final c2c = ChatAttachmentHandler.deriveUploadScope(
        conversationUk3: 'C2C_100_$_peerId',
        currentUid: '100',
        peerId: _peerId,
        type: 'C2C',
      );
      expect(c2c.scope, 'c2c');
      expect(c2c.scopeRef, 'c2c:100:$_peerId');
      final c2g = ChatAttachmentHandler.deriveUploadScope(
        conversationUk3: 'C2G_100_55',
        currentUid: '100',
        peerId: '55',
        type: 'C2G',
      );
      expect(c2g.scope, 'group');
      expect(c2g.scopeRef, '55');
      final unknown = ChatAttachmentHandler.deriveUploadScope(
        conversationUk3: 'ORG_DM:bad:1',
        currentUid: '100',
        peerId: _peerId,
        type: 'C2S',
      );
      expect(unknown.scope, 'private');
      expect(unknown.scopeRef, isNull);
    });

    test('seal request uses org_dm binding only when payload is encrypted', () {
      final scopeRef = 'org_dm:$_orgId:$_convId';
      final sealed = ChatAttachmentHandler.buildSealRequest(
        rolloutEnabled: true,
        payloadWillBeEncrypted: true,
        messageId: 'm1',
        conversationId: scopeRef,
        senderUid: '100',
        attachmentId: 'att1',
      );
      expect(sealed, isNotNull);
      expect(sealed!.bindingHash.length, 32);
      final plaintext = ChatAttachmentHandler.buildSealRequest(
        rolloutEnabled: true,
        payloadWillBeEncrypted: false,
        messageId: 'm1',
        conversationId: scopeRef,
        senderUid: '100',
        attachmentId: 'att1',
      );
      expect(plaintext, isNull);
    });
  });

  group('message extraction', () {
    test('extractText reads text and JSON string payloads', () {
      expect(
        OrganizationDirectMessageService.extractText({'text': 'hello'}),
        'hello',
      );
      expect(
        OrganizationDirectMessageService.extractText('{"text":"json"}'),
        'json',
      );
      expect(OrganizationDirectMessageService.extractText('plain'), 'plain');
      expect(OrganizationDirectMessageService.extractText(null), '');
    });

    test('decodeHistory returns plaintext text without decryption', () async {
      const service = OrganizationDirectMessageService();
      final decoded = await service.decodeHistory(
        const OrganizationDirectHistoryMessage(
          msgId: 'm1',
          conversationId: _convId,
          payload: {'text': 'hello org'},
        ),
      );
      expect(decoded.text, 'hello org');
      expect(decoded.encrypted, isFalse);
      expect(decoded.failed, isFalse);
    });
  });

  group('read state', () {
    const uid = '7266418340025468932';

    MessageModel localRow(String id, Object to, {int isAuthor = 0}) =>
        MessageModel(
          id,
          autoId: 0,
          type: 'C2C',
          status: 2,
          fromId: _peerId,
          toId: to,
          payload: const {'text': 'hi'},
          isAuthor: isAuthor,
          conversationUk3: '$_orgId:$_convId',
        );

    test('a realtime inbound row that only exists locally is pending', () {
      // Regression (T22 device window step 4): a message that arrived while the
      // page was open was never marked read until the page was reopened.
      final pending = pendingOrganizationDirectReadIds(
        uid: uid,
        history: const [],
        local: [localRow('m-rt-1', uid)],
        markedReadIds: const {},
      );
      expect(pending, ['m-rt-1']);
    });

    test('history and local rows are merged without duplicates', () {
      final pending = pendingOrganizationDirectReadIds(
        uid: uid,
        history: const [
          OrganizationDirectHistoryMessage(
            msgId: 'm-rt-1',
            conversationId: _convId,
            to: uid,
          ),
          OrganizationDirectHistoryMessage(
            msgId: 'm-hist-2',
            conversationId: _convId,
            to: uid,
          ),
        ],
        local: [localRow('m-rt-1', uid), localRow('m-rt-3', uid)],
        markedReadIds: const {'m-hist-2'},
      );
      expect(pending, ['m-rt-1', 'm-rt-3']);
    });

    test('own rows, other recipients and unknown ids are never marked', () {
      final pending = pendingOrganizationDirectReadIds(
        uid: uid,
        history: const [
          OrganizationDirectHistoryMessage(
            msgId: 'mine',
            conversationId: _convId,
            to: _peerId,
          ),
          OrganizationDirectHistoryMessage(
            msgId: '',
            conversationId: _convId,
            to: uid,
          ),
        ],
        local: [localRow('own-echo', _peerId, isAuthor: 1), localRow('', uid)],
        markedReadIds: const {},
      );
      expect(pending, isEmpty);
      expect(
        pendingOrganizationDirectReadIds(
          uid: '',
          history: const [],
          local: [localRow('m-rt-1', uid)],
          markedReadIds: const {},
        ),
        isEmpty,
      );
    });
  });

  group('read retry', () {
    test('retries after each failure up to the limit, then gives up', () {
      final retry = OrganizationDirectReadRetry(
        limit: 3,
        delay: const Duration(seconds: 2),
      );
      expect(retry.nextDelay(), const Duration(seconds: 2));
      expect(retry.nextDelay(), const Duration(seconds: 2));
      expect(retry.nextDelay(), const Duration(seconds: 2));
      expect(retry.nextDelay(), isNull);
      expect(retry.nextDelay(), isNull);
    });

    test('an accepted batch starts the count over', () {
      final retry = OrganizationDirectReadRetry(limit: 1);
      expect(retry.nextDelay(), isNotNull);
      expect(retry.nextDelay(), isNull);
      retry.reset();
      expect(retry.nextDelay(), isNotNull);
    });
  });
}
