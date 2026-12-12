import 'package:flutter/foundation.dart' show kIsWeb;

import 'cs_api.dart';

enum CsHistoryMode { canonical, wal }

typedef CsWalAckTarget = ({String messageId, int sequence, String eventId});

class CsWalMessage {
  const CsWalMessage(this.message, this.sequence, this.eventId);

  final CsConversationMessage message;
  final int sequence;
  final String eventId;
}

class CsWalPage {
  const CsWalPage(this.messages, this.through, this.next, this.hasMore);

  final List<CsWalMessage> messages;
  final int through;
  final int next;
  final bool hasMore;
}

const csWalHistoryPageLimit = 64;
final _eventIdPattern = RegExp(r'^fenced-event:[0-9a-fA-F]{64}$');
final _decimal = RegExp(r'^(0|[1-9][0-9]*)$');

int csWalSequence(Object? raw) {
  final text = switch (raw) {
    int value => value.toString(),
    String value => value,
    _ => '',
  };
  final parsed = text.length <= 19 && _decimal.hasMatch(text)
      ? int.tryParse(text)
      : null;
  // A web cursor must round-trip without JavaScript integer rounding.
  if (parsed == null || (kIsWeb && parsed > 9007199254740991)) {
    throw const CsApiException(0, 'wal-sequence-invalid');
  }
  return parsed;
}

CsWalPage parseCsWalPage(
  Object? payload, {
  required String org,
  required String workspace,
  required String conversation,
  required int after,
  required int? through,
}) {
  if (payload is! Map || payload['messages'] is! List) {
    throw const CsApiException(0, 'wal-page-invalid');
  }
  final head = csWalSequence(payload['head']);
  final upper = csWalSequence(payload['through_seq']);
  final next = csWalSequence(payload['next_after']);
  final raw = payload['messages'] as List;
  if (after > next ||
      next > upper ||
      upper > head ||
      (through != null && through != upper) ||
      payload['has_more'] != (next < upper) ||
      raw.length != next - after ||
      raw.length > csWalHistoryPageLimit) {
    throw const CsApiException(0, 'wal-page-invalid');
  }
  final rows = <CsWalMessage>[];
  final ids = <String>{};
  final eventIds = <String>{};
  for (final value in raw) {
    if (value is! Map<String, dynamic>) {
      throw const CsApiException(0, 'wal-message-invalid');
    }
    final sequence = csWalSequence(value['wal_seq']);
    final eventId = value['wal_event_id'];
    final row = CsConversationMessage.fromJson(value);
    if (sequence != after + rows.length + 1 ||
        eventId is! String ||
        !_eventIdPattern.hasMatch(eventId) ||
        row.message.organizationId != org ||
        '${value['workspace_id']}' != workspace ||
        row.message.conversationId != conversation ||
        !_decimal.hasMatch(row.message.id) ||
        row.message.id == '0' ||
        !row.message.senderXorValid ||
        (value['sender_type'] != 'contact' &&
            value['sender_type'] != 'business_identity') ||
        value['body'] is! String ||
        !ids.add(row.message.id) ||
        !eventIds.add(eventId)) {
      throw const CsApiException(0, 'wal-message-invalid');
    }
    rows.add(CsWalMessage(row, sequence, eventId));
  }
  return CsWalPage(List.unmodifiable(rows), upper, next, next < upper);
}
