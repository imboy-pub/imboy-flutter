import 'package:sqflite_sqlcipher/sqflite.dart' show Transaction;
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/service/message_s2c.dart';
import 'package:imboy/store/api/channel_api.dart';
import 'package:imboy/store/repository/channel_message_repo_sqlite.dart';
import 'package:imboy/store/repository/channel_repo_sqlite.dart';

class _FakeChannelApi extends ChannelApi {}

/// 记录订阅行删除与 has_purchased 复位调用的假 repo。
class _FakeChannelRepo extends ChannelRepo {
  final List<String> deletedSubscriptions = <String>[];
  final List<String> resetHasPurchasedCalls = <String>[];

  @override
  Future<int> deleteSubscription(String channelId) async {
    deletedSubscriptions.add(channelId);
    return 1;
  }

  @override
  Future<int> resetHasPurchased(String channelId) async {
    resetHasPurchasedCalls.add(channelId);
    return 1;
  }
}

class _FakeChannelMessageRepo extends ChannelMessageRepo {
  final List<String> deletedChannelMessages = <String>[];

  @override
  Future<int> deleteMessagesByChannel(
    String channelId, {
    Transaction? txn,
  }) async {
    deletedChannelMessages.add(channelId);
    return 1;
  }
}

void main() {
  group('ChannelService S2C refund sync（G-C01）', () {
    test('S2C 分派注册表收录 channel_order_refunded', () {
      // 后端合同：S2C action=channel_order_refunded，
      // payload={channel_id: int(TSID 整数), order_no: string, refund_at: 毫秒时间戳}。
      // 未注册会被 FL-02 判为未知关键帧不确认，且 switch 无分支消费。
      expect(
        MessageS2CService.knownS2CActions,
        contains('channel_order_refunded'),
      );
    });

    test(
      'handleChannelOrderRefunded 镜像退订链：删订阅行+清消息+has_purchased 复位+广播事件',
      () async {
        final repo = _FakeChannelRepo();
        final messageRepo = _FakeChannelMessageRepo();
        final service = ChannelService.forTest(
          api: _FakeChannelApi(),
          repo: repo,
          messageRepo: messageRepo,
        );
        final events = <ChannelStateChangedEvent>[];
        final sub = AppEventBus.on<ChannelStateChangedEvent>().listen(
          events.add,
        );

        // channel_id 按后端合同为 TSID 整数
        await service.handleChannelOrderRefunded({
          'channel_id': 9007199254741003,
          'order_no': 'CH20261208000001',
          'refund_at': 1765150000000,
        });

        await Future<void>.delayed(const Duration(milliseconds: 10));
        await sub.cancel();

        expect(
          repo.deletedSubscriptions,
          equals(const ['9007199254741003']),
          reason: '退款后购买权益作废，订阅行必须删除（镜像退订）',
        );
        expect(
          messageRepo.deletedChannelMessages,
          equals(const ['9007199254741003']),
          reason: '退款后该频道不再可访问，本地消息级联清理',
        );
        expect(
          repo.resetHasPurchasedCalls,
          equals(const ['9007199254741003']),
          reason: '本地 has_purchased 必须复位，离线时不得继续放行付费内容',
        );
        expect(events, hasLength(1));
        expect(events.single.channelId, '9007199254741003');
        expect(events.single.action, 'channel_order_refunded');
        expect(
          events.single.payload['order_no'],
          'CH20261208000001',
          reason: '事件透传原始 payload，供订单 UI 消费',
        );
      },
    );

    test('handleChannelOrderRefunded 空 channel_id 直接短路', () async {
      final repo = _FakeChannelRepo();
      final messageRepo = _FakeChannelMessageRepo();
      final service = ChannelService.forTest(
        api: _FakeChannelApi(),
        repo: repo,
        messageRepo: messageRepo,
      );
      final events = <ChannelStateChangedEvent>[];
      final sub = AppEventBus.on<ChannelStateChangedEvent>().listen(events.add);

      await service.handleChannelOrderRefunded({
        'channel_id': '',
        'order_no': 'CH20261208000002',
        'refund_at': 1765150000000,
      });

      await Future<void>.delayed(const Duration(milliseconds: 10));
      await sub.cancel();

      expect(repo.deletedSubscriptions, isEmpty);
      expect(messageRepo.deletedChannelMessages, isEmpty);
      expect(repo.resetHasPurchasedCalls, isEmpty);
      expect(events, isEmpty, reason: '非法载荷不得广播事件误导 UI');
    });
  });
}
