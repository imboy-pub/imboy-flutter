import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/modules/organization/infrastructure/organization_api.dart'
    show OrganizationApiException;

final enterpriseAnnouncementApiProvider = Provider<EnterpriseAnnouncementApi>(
  (_) => EnterpriseAnnouncementApi(HttpClient.client),
);

class EnterpriseAnnouncement {
  EnterpriseAnnouncement.fromJson(Map<String, dynamic> json)
    : messageId = _parseMessageId(json['message_id']),
      announcementId = json['announcement_id'] as String,
      title = json['title'] as String,
      body = json['body'] as String,
      url = json['url'] as String,
      senderDisplayName = json['sender_display_name'] as String,
      important = json['important'] as bool,
      deliveredAt = _parseDeliveredAt(json['delivered_at']),
      read = json['read'] as bool;

  final String messageId;
  final String announcementId;
  final String title;
  final String body;
  final String url;
  final String senderDisplayName;
  final bool important;
  final DateTime deliveredAt;
  final bool read;

  static DateTime _parseDeliveredAt(Object? value) => switch (value) {
    int milliseconds => DateTime.fromMillisecondsSinceEpoch(
      milliseconds,
      isUtc: true,
    ),
    String timestamp => DateTime.parse(timestamp),
    _ => throw const FormatException('Invalid announcement delivery time'),
  };

  static String _parseMessageId(Object? value) {
    if (value is! String || !_positiveDecimal.hasMatch(value)) {
      throw const FormatException('Invalid announcement message ID');
    }
    return value;
  }
}

typedef EnterpriseAnnouncementPageData = ({
  List<EnterpriseAnnouncement> items,
  String? nextCursor,
});

final _positiveDecimal = RegExp(r'^[1-9][0-9]*$');

class EnterpriseAnnouncementApi {
  const EnterpriseAnnouncementApi(this._http);

  final HttpClient _http;

  Future<EnterpriseAnnouncementPageData> list(
    String organizationId, {
    String? cursor,
  }) async {
    final response = await _http.get(
      _path(organizationId),
      queryParameters: {'limit': 20, 'cursor': ?cursor},
    );
    final json = _payload(response);
    final items = json['items'] as List<dynamic>;
    return (
      items: [
        for (final item in items)
          EnterpriseAnnouncement.fromJson(item as Map<String, dynamic>),
      ],
      nextCursor: json['next_cursor'] as String?,
    );
  }

  Future<EnterpriseAnnouncement> detail(
    String organizationId,
    String messageId,
  ) async {
    final id = EnterpriseAnnouncement._parseMessageId(messageId);
    final response = await _http.get('${_path(organizationId)}/$id');
    final item = EnterpriseAnnouncement.fromJson(_payload(response));
    if (item.messageId != id) {
      throw const FormatException('Mismatched announcement message ID');
    }
    return item;
  }

  Future<void> markRead(String organizationId, String messageId) async {
    final id = EnterpriseAnnouncement._parseMessageId(messageId);
    final response = await _http.post('${_path(organizationId)}/$id/read');
    if (_payload(response)['read'] != true) {
      throw const FormatException('Invalid announcement read receipt');
    }
  }

  String _path(String organizationId) {
    if (!_positiveDecimal.hasMatch(organizationId)) {
      throw ArgumentError.value(organizationId, 'organizationId');
    }
    return '/api/v1/organizations/$organizationId/announcements';
  }

  Map<String, dynamic> _payload(IMBoyHttpResponse response) {
    if (!response.ok) {
      throw OrganizationApiException(response.code, response.msg);
    }
    return IMBoyHttpResponse.payloadAsMap(response.payload);
  }
}
