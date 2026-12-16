/// HTTP client for organization-scoped direct conversations (T21/T22/T23).
///
/// Routes:
/// - POST /api/v1/organizations/:organization_id/direct-conversations
/// - GET  /api/v1/organizations/:organization_id/direct-conversations
/// - GET  /api/v1/organizations/:organization_id/direct-conversations/
///        :conversation_id/messages
/// - GET  /api/v1/organizations/:organization_id/direct-conversations/
///        :conversation_id/search
/// - POST /api/v1/organizations/:organization_id/direct-conversations/
///        :conversation_id/read
library;

import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart';
import 'package:imboy/store/model/channel_decimal_id.dart';

class OrganizationDirectApiException implements Exception {
  const OrganizationDirectApiException(this.code, this.message);

  final int code;
  final String message;

  bool get isUnauthorized => code == 401;
  bool get isForbidden => code == 403;
  bool get isUnavailable => code == 503;

  @override
  String toString() => 'OrganizationDirectApiException($code): $message';
}

class OrganizationDirectConversationApi extends HttpClient {
  Future<OrganizationDirectEnsureResult> ensure(
    String organizationId,
    String peerUserId,
  ) async {
    final resp = await post(
      '/api/v1/organizations/$organizationId/direct-conversations',
      data: {'peer_user_id': decimalIdForWire(peerUserId)},
    );
    return OrganizationDirectEnsureResult.fromJson(_ensureOk(resp));
  }

  Future<OrganizationDirectConversationPage> list(
    String organizationId, {
    String cursor = '',
    int limit = 50,
  }) async {
    final resp = await get(
      '/api/v1/organizations/$organizationId/direct-conversations',
      queryParameters: {
        if (cursor.isNotEmpty) 'cursor': cursor,
        'limit': limit,
      },
    );
    return OrganizationDirectConversationPage.fromJson(_ensureOk(resp));
  }

  Future<OrganizationDirectHistoryPage> history(
    String organizationId,
    String conversationId, {
    int afterSeq = 0,
    int limit = 50,
  }) async {
    final resp = await get(
      '/api/v1/organizations/$organizationId/direct-conversations/'
      '$conversationId/messages',
      queryParameters: {'after_seq': afterSeq, 'limit': limit},
    );
    return OrganizationDirectHistoryPage.fromJson(_ensureOk(resp));
  }

  Future<OrganizationDirectSearchPage> search(
    String organizationId,
    String conversationId,
    String keyword, {
    int limit = 20,
    int offset = 0,
  }) async {
    final resp = await get(
      '/api/v1/organizations/$organizationId/direct-conversations/'
      '$conversationId/search',
      queryParameters: {'keyword': keyword, 'limit': limit, 'offset': offset},
    );
    return OrganizationDirectSearchPage.fromJson(_ensureOk(resp));
  }

  Future<OrganizationDirectReadResult> markRead(
    String organizationId,
    String conversationId,
    List<String> msgIds,
  ) async {
    if (msgIds.isEmpty) {
      return OrganizationDirectReadResult(
        organizationId: organizationId,
        conversationId: conversationId,
        msgIds: const [],
        readAt: 0,
      );
    }
    final resp = await post(
      '/api/v1/organizations/$organizationId/direct-conversations/'
      '$conversationId/read',
      data: {'msg_ids': msgIds},
    );
    final payload = _ensureOk(resp);
    return OrganizationDirectReadResult.fromJson(payload);
  }

  Map<String, dynamic> _ensureOk(IMBoyHttpResponse resp) {
    if (!resp.ok) {
      throw OrganizationDirectApiException(resp.code, resp.msg);
    }
    return IMBoyHttpResponse.payloadAsMap(resp.payload);
  }
}
