import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/modules/customer_service/domain/cs_session_flow.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_api.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_wal_cache.dart';
import 'package:imboy/modules/customer_service/infrastructure/cs_wal_history.dart';
import 'package:imboy/modules/enterprise/domain/enterprise_models.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

final _event = 'fenced-event:${List.filled(64, 'A').join()}';

class _Cache implements CsWalCache {
  int checkpoint = 0;
  bool failPersist = false;
  bool failConfirm = false;
  final unconfirmed = <CsWalAckTarget>{};
  final rows = <int, CsWalMessage>{};

  @override
  Future<int> position(String scope) async => checkpoint;

  @override
  Future<List<EnterpriseMessage>> restored(
    String scope,
    String organization,
    String conversation,
    int sequence,
  ) async => [
    for (var n = 1; n <= sequence; n++)
      rows[n]!.message.message.withDelivered(),
  ];

  @override
  Future<void> persist(String scope, CsWalMessage row) async {
    if (failPersist) throw StateError('Local store unavailable');
    rows[row.sequence] = row;
    unconfirmed.add((
      messageId: row.message.message.id,
      sequence: row.sequence,
      eventId: row.eventId,
    ));
    checkpoint = row.sequence;
  }

  @override
  Future<List<CsWalAckTarget>> pending(String scope, {int after = 0}) async =>
      unconfirmed
          .where((row) => row.sequence > after)
          .take(CsWalCache.pendingPageSize)
          .toList();

  @override
  Future<void> confirm(String scope, CsWalAckTarget target) async {
    if (failConfirm) throw StateError('Disconnected after server accepted ACK');
    unconfirmed.remove(target);
  }
}

class _Api extends CsApi {
  _Api(this.cache);

  final _Cache cache;
  bool failAck = false;
  bool failDiscovery = false;
  final failures = <int, CsApiException>{};
  final requests = <int>[];
  final acknowledged = <String>{};
  int attempts = 0;

  @override
  Future<CsHistoryMode> discoverConversationHistory(
    String a,
    String b,
    String c,
  ) async {
    if (failDiscovery) throw const CsApiException(503, 'service_unavailable');
    return CsHistoryMode.wal;
  }

  @override
  Future<CsWalPage> conversationWalPage(
    String a,
    String b,
    String c, {
    required int after,
    int? through,
  }) async {
    requests.add(after);
    final head = after == 0 ? 1 : after;
    return CsWalPage(after == 0 ? [_message()] : [], head, head, false);
  }

  @override
  Future<void> ackWalDelivery(
    String organization,
    String workspace,
    String conversation, {
    required String identityId,
    required CsWalAckTarget target,
  }) async {
    attempts++;
    expect(cache.rows[target.sequence]?.eventId, target.eventId);
    expect(cache.checkpoint, greaterThanOrEqualTo(target.sequence));
    expect(
      (organization, workspace, conversation, identityId),
      ('11', '22', '33', '55'),
    );
    if (failAck) throw const CsApiException(503, 'service_unavailable');
    if (failures[target.sequence] case final error?) throw error;
    acknowledged.add(target.eventId);
  }
}

CsWalMessage _message([int sequence = 1]) => CsWalMessage(
  CsConversationMessage(
    message: EnterpriseMessage(
      id: '${99 + sequence}',
      conversationId: '33',
      organizationId: '11',
      senderContactId: '66',
      content: 'durable visitor message',
    ),
  ),
  sequence,
  _event,
);

CsSessionFlow _flow(_Api api, _Cache cache) => CsSessionFlow(
  orgId: '11',
  sessionId: '44',
  identityId: '55',
  conversationId: '33',
  workspaceId: '22',
  csApi: api,
  walCache: () async => cache,
);

void main() {
  test('native WAL cursor preserves signed 64-bit precision', () {
    const max = '9223372036854775807';
    expect(csWalSequence(max).toString(), max);
    expect(
      () => csWalSequence('9223372036854775808'),
      throwsA(isA<CsApiException>()),
    );
    expect(() => csWalSequence('-1'), throwsA(isA<CsApiException>()));
  });

  test('target conflicts cannot block later pending ACK pages', () async {
    final cache = _Cache();
    final api = _Api(cache);
    for (var sequence = 1; sequence <= 67; sequence++) {
      await cache.persist('fixture', _message(sequence));
      if (sequence <= 65) {
        api.failures[sequence] = const CsApiException(
          409,
          'cs_ack_target_unavailable',
        );
      }
    }
    api.failures[66] = const CsApiException(503, 'service_unavailable');
    final flow = _flow(api, cache);
    addTearDown(flow.dispose);
    await flow.loadNativeWalFirst();
    await Future<void>.delayed(Duration.zero);
    expect(api.attempts, 66);
    expect(cache.unconfirmed.length, 67);
    expect(flow.walAckError?.code, 503);

    api.failures.remove(66);
    await flow.loadNativeWalFirst();
    await Future<void>.delayed(Duration.zero);
    expect(
      cache.unconfirmed.map((row) => row.sequence),
      orderedEquals(List.generate(65, (index) => index + 1)),
    );
    expect(api.attempts, greaterThanOrEqualTo(68));
  });

  test(
    'authorization refusal stops pending ACKs for the entire scope',
    () async {
      final cache = _Cache();
      await cache.persist('fixture', _message());
      await cache.persist('fixture', _message(2));
      final api = _Api(cache)
        ..failures[1] = const CsApiException(403, 'cs_seat_inactive');
      final flow = _flow(api, cache);
      addTearDown(flow.dispose);
      await flow.loadNativeWalFirst();
      await Future<void>.delayed(Duration.zero);
      expect(api.attempts, 1);
      expect(cache.unconfirmed.length, 2);
      expect(flow.readRevoked, isTrue);
    },
  );

  test('SQLCipher-compatible store restores scoped ordered rows after close and reopen', () async {
    sqfliteFfiInit();
    final dir = await Directory.systemTemp.createTemp('cs-wal-local-');
    final path = '${dir.path}/seat.db';
    addTearDown(() => dir.delete(recursive: true));
    final db = await databaseFactoryFfi.openDatabase(path);
    final first = await CsSqliteWalCache.open(db);
    await first.persist('seat-a', _message());
    expect(await first.position('seat-a'), 1);
    expect((await first.pending('seat-a')).single.eventId, _event);
    await db.close();
    final reopened = await databaseFactoryFfi.openDatabase(path);
    addTearDown(reopened.close);
    final second = await CsSqliteWalCache.open(reopened);
    expect(await second.position('seat-a'), 1);
    expect(
      (await second.restored('seat-a', '11', '33', 1)).single.content,
      'durable visitor message',
    );
    expect(await second.position('seat-b'), 0);
    expect(await second.restored('seat-b', '11', '33', 0), isEmpty);
    final target = (await second.pending('seat-a')).single;
    expect(target.eventId, _event);
    expect(
      (await second.restored('seat-a', '11', '33', 1)).single.delivered,
      isFalse,
    );
    await second.confirm('seat-a', target);
    await second.persist('seat-a', _message());
    expect(await second.pending('seat-a'), isEmpty);
    expect(
      (await second.restored('seat-a', '11', '33', 1)).single.delivered,
      isTrue,
    );
    await expectLater(
      second.persist('seat-a', CsWalMessage(_message().message, 2, _event)),
      throwsA(isA<CsApiException>()),
    );
  });

  test('a failed local write never sends the device ACK', () async {
    final cache = _Cache()..failPersist = true;
    final api = _Api(cache);
    final flow = _flow(api, cache);
    addTearDown(flow.dispose);
    expect(await flow.loadLatest(), isEmpty);
    expect(api.acknowledged, isEmpty);
    expect(cache.checkpoint, 0);
    expect(flow.historyError?.message, 'history-local-write-failed');
  });

  for (final ackCommittedBeforeCrash in [false, true]) {
    test(
      'pending ACK survives restart with server commit: $ackCommittedBeforeCrash',
      () async {
        final cache = _Cache()..failConfirm = ackCommittedBeforeCrash;
        final api = _Api(cache)..failAck = !ackCommittedBeforeCrash;
        final flow = _flow(api, cache);
        addTearDown(flow.dispose);
        expect((await flow.loadLatest()).single.id, '100');
        await Future<void>.delayed(Duration.zero);
        expect(cache.rows.keys, [1]);
        expect(cache.checkpoint, 1);
        expect(cache.unconfirmed.single.eventId, _event);
        expect(flow.messages.single.delivered, isFalse);
        expect(api.acknowledged.contains(_event), ackCommittedBeforeCrash);
        flow.dispose();

        api.failAck = false;
        cache.failConfirm = false;
        final reopened = _flow(api, cache);
        addTearDown(reopened.dispose);
        expect(await reopened.loadLatest(), isEmpty);
        await Future<void>.delayed(Duration.zero);
        expect(cache.unconfirmed, isEmpty);
        expect(reopened.messages.single.id, '100');
        expect(reopened.messages.single.delivered, isTrue);
        expect(api.requests, [0, 1]);
        expect(api.attempts, 2);
        expect(api.acknowledged, {_event});
      },
    );
  }

  test(
    'unavailable scope discovery does not switch to canonical history',
    () async {
      final cache = _Cache();
      final api = _Api(cache)..failDiscovery = true;
      final flow = _flow(api, cache);
      addTearDown(flow.dispose);
      expect(await flow.loadLatest(), isEmpty);
      expect(flow.historyError?.code, 503);
      expect(api.requests, isEmpty);
    },
  );

  test(
    'WAL replay must match exact scope, cursor and ordered complete rows',
    () {
      final raw = <String, dynamic>{
        'id': '100',
        'organization_id': '11',
        'workspace_id': '22',
        'conversation_id': '33',
        'sender_type': 'contact',
        'sender_contact_id': '66',
        'body': 'durable visitor message',
        'wal_seq': 1,
        'wal_event_id': _event,
      };
      final page = <String, dynamic>{
        'messages': [raw],
        'head': 2,
        'through_seq': 1,
        'next_after': 1,
        'has_more': false,
      };
      CsWalPage parse(Map<String, dynamic> input) => parseCsWalPage(
        input,
        org: '11',
        workspace: '22',
        conversation: '33',
        after: 0,
        through: 1,
      );
      expect(parse(page).messages.single.eventId, _event);
      for (final corrupt in [
        {...page, 'through_seq': 2},
        {
          ...page,
          'messages': [
            <String, dynamic>{...raw, 'workspace_id': '999'},
          ],
        },
        {
          ...page,
          'messages': [
            <String, dynamic>{...raw, 'wal_seq': 2},
          ],
        },
        {...page, 'messages': <Object>[]},
      ]) {
        expect(() => parse(corrupt), throwsA(isA<CsApiException>()));
      }
    },
  );
}
