/// 钉住 `GroupVoteService.handleVoteEnded` 的事件发射契约（G-11 回归）。
///
/// 背景：:229 处曾对 WS 推送 payload 的 `data['group_id']` 做硬 cast
/// （`groupId as String`）。group_id 是松散 JSON 字段：一旦对端/网关
/// 下发非 String（如 int 形态的 TSID），硬 cast 抛 TypeError，被方法级
/// catch 吞掉，`VoteEndedEvent` 直接丢失（AppEventBus.fire 不执行）。
///
/// 契约：
///   1. group_id 为 String（现网正常形态）→ 发射 VoteEndedEvent，字段原样；
///   2. group_id 为非 String（int）→ 仍发射 VoteEndedEvent（经
///      parseModelString 容错解析），不得因类型不符而吞事件。
///
/// 运行：flutter test test/unit_test/service/group_vote_service_test.dart
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/event_bus.dart' show AppEventBus;
import 'package:imboy/service/group_vote_service.dart'
    show GroupVoteService, VoteEndedEvent;

/// 订阅 VoteEndedEvent，执行 [action]，返回期间收到的首个事件（无则 null）。
Future<VoteEndedEvent?> _collectEventDuring(
  Future<void> Function() action,
) async {
  final events = <VoteEndedEvent>[];
  final sub = AppEventBus.on<VoteEndedEvent>().listen(events.add);
  try {
    await action();
    // event_bus_plus 派发可能走异步微任务，给一帧排空时间
    await Future<void>.delayed(const Duration(milliseconds: 10));
  } finally {
    await sub.cancel();
  }
  return events.isEmpty ? null : events.first;
}

void main() {
  group('GroupVoteService.handleVoteEnded — VoteEndedEvent 发射契约', () {
    test('group_id 为 String（目标行现网输入形态）→ 事件发射且字段原样', () async {
      final event = await _collectEventDuring(
        () => GroupVoteService.to.handleVoteEnded({
          'group_id': '7001',
          'vote_id': 'v-9',
        }),
      );

      expect(event, isNotNull, reason: 'String 形态 payload 必须发射投票结束事件');
      expect(event!.groupId, '7001');
      expect(event.voteId, 'v-9');
    });

    test('group_id 为非 String（int）→ 事件仍发射，不得被硬 cast 吞掉', () async {
      final event = await _collectEventDuring(
        () => GroupVoteService.to.handleVoteEnded({
          'group_id': 7001,
          'vote_id': 42,
        }),
      );

      expect(
        event,
        isNotNull,
        reason:
            'group_id 非 String 时硬 cast 抛 TypeError 被方法级 catch '
            '吞掉，投票结束事件丢失——这是 G-11 登记的缺陷面',
      );
      expect(event!.groupId, '7001', reason: '非 String group_id 需容错解析');
      expect(event.voteId, '42');
    });
  });
}
