import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/service/pending_chat_actions.dart';
import 'package:imboy/service/storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Journal WAL 群动作回执的出队语义：回执 id 就是客户端请求帧 id，
/// 所以它替代旧 ack 决定队列去留——只有「可重试拒绝」可以留在队列里。
const String _uid = '1817128709888507904';

Map<String, dynamic> _frame({
  required String action,
  String kind = 'read',
  String id = 'req-1',
  Object? retryable,
  String target = 'm-1',
}) => <String, dynamic>{
  'id': id,
  'ver': '2.0',
  'type': 'S2C',
  'from': '',
  'to': '9001',
  'msg_type': '',
  'action': action,
  'e2ee': null,
  'payload': <String, dynamic>{},
  'server_ts': 1,
  'action_kind': kind,
  'status': action == 'journal_action_accepted' ? 'accepted' : 'rejected',
  'target_msg_id': target,
  'retryable': ?retryable,
};

Future<List<RemoveFromRetryQueueRequestedEvent>> _capture(
  Future<void> Function() run,
) async {
  final events = <RemoveFromRetryQueueRequestedEvent>[];
  final sub = AppEventBus.on<RemoveFromRetryQueueRequestedEvent>().listen(
    events.add,
  );
  await run();
  await Future<void>.delayed(Duration.zero);
  await sub.cancel();
  return events;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
    await StorageService.to.setString(Keys.currentUid, _uid);
  });

  test('accepted receipt dequeues the request by its own frame id', () async {
    final events = await _capture(
      () => MessageS2CService.handleJournalActionReceiptForTest(
        _frame(action: 'journal_action_accepted'),
        accepted: true,
      ),
    );
    expect(events, hasLength(1));
    expect(events.single.messageId, 'req-1');
    expect(events.single.messageType, 'C2G');
    expect(events.single.reason, 'journal_action_accepted');
    expect(events.single.ownerUid, _uid);
  });

  test('a transient rejection keeps the request queued for backoff', () async {
    final events = await _capture(
      () => MessageS2CService.handleJournalActionReceiptForTest(
        _frame(action: 'journal_action_rejected', retryable: true),
        accepted: false,
      ),
    );
    expect(events, isEmpty);
  });

  test('an invalid rejection dequeues: retrying can never succeed', () async {
    final events = await _capture(
      () => MessageS2CService.handleJournalActionReceiptForTest(
        _frame(action: 'journal_action_rejected', retryable: false),
        accepted: false,
      ),
    );
    expect(events, hasLength(1));
    expect(events.single.reason, 'journal_action_rejected');
    expect(events.single.messageId, 'req-1');
  });

  test(
    'C2C read stays persisted until its authenticated final receipt',
    () async {
      final pending = PendingChatActions.instance;
      final first = {
        'from': _uid,
        'id': 'req-1',
        'type': 'C2C',
        'action': 'message_read',
      };
      final other = {...first, 'from': 'another-owner'};
      final unrelated = {...first, 'action': 'other'};
      await pending.update(
        PendingChatActions.readReceiptsKey,
        (entries) => entries.addAll([first, other, unrelated]),
        isCurrent: () => true,
      );
      await MessageS2CService.switchS2C(
        _frame(action: 'journal_action_rejected', retryable: true)
          ..['message_type'] = 'C2C',
        propagateErrors: true,
      );
      expect(
        await pending.snapshot(PendingChatActions.readReceiptsKey),
        hasLength(3),
      );
      await MessageS2CService.switchS2C(
        _frame(action: 'journal_action_accepted')..['message_type'] = 'C2C',
        propagateErrors: true,
      );
      expect(await pending.snapshot(PendingChatActions.readReceiptsKey), [
        other,
        unrelated,
      ]);
    },
  );

  test('a final C2C rejection dequeues only the C2C request', () async {
    final events = await _capture(
      () => MessageS2CService.handleJournalActionReceiptForTest(
        _frame(
          action: 'journal_action_rejected',
          kind: 'edit',
          retryable: false,
        )..['message_type'] = 'C2C',
        accepted: false,
      ),
    );
    expect(events.single.messageType, 'C2C');
    expect(events.single.messageId, 'req-1');
  });

  test('a receipt without a request id touches nothing', () async {
    for (final accepted in [true, false]) {
      final events = await _capture(
        () => MessageS2CService.handleJournalActionReceiptForTest(
          _frame(
            action: accepted
                ? 'journal_action_accepted'
                : 'journal_action_rejected',
            id: '',
            retryable: false,
          ),
          accepted: accepted,
        ),
      );
      expect(events, isEmpty);
    }
  });
}
