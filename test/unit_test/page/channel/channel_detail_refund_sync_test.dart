import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/store/model/channel_model.dart';

/// loadChannel 记录型替身：模拟权威重拉并同步 _channelId 归属态。
class _RecordingDetailNotifier extends ChannelDetailNotifier {
  final loadChannelCalls = <String>[];

  @override
  Future<void> loadChannel(String channelId) async {
    loadChannelCalls.add(channelId);
    debugSetChannelId(channelId);
    state = state.copyWith(
      channel: ChannelModel(
        id: int.parse(channelId),
        name: 'channel-$channelId',
        creatorId: 1,
        createdAt: DateTime.utc(2026),
        updatedAt: DateTime.utc(2026),
      ),
      isLoading: false,
    );
  }

  @override
  Future<void> loadMessages(
    String channelId, {
    int? cursor,
    int limit = 20,
  }) async {}
}

void main() {
  test('G-C01 channel_order_refunded 事件驱动详情权威重拉', () async {
    final notifier = _RecordingDetailNotifier();
    final container = ProviderContainer(
      overrides: [channelDetailProvider.overrideWith(() => notifier)],
    );
    addTearDown(container.dispose);

    // build() 订阅 AppEventBus；预置详情页正持有该频道（归属过滤放行）
    container.read(channelDetailProvider.notifier);
    notifier.debugSetChannelId('1001');

    AppEventBus.fire(
      ChannelStateChangedEvent(
        channelId: '1001',
        action: 'channel_order_refunded',
        payload: const {
          'channel_id': '1001',
          'order_no': 'CH20261208000001',
          'refund_at': 1765150000000,
        },
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(
      notifier.loadChannelCalls,
      contains('1001'),
      reason:
          '退款事件必须触发详情权威重拉：订阅行已删、has_purchased 已复位，'
          '内存态 channel 快照若不重拉，付费门与订阅按钮将滞留旧权益',
    );
  });

  test('channel_order_refunded 不属于当前详情目标时不重拉', () async {
    final notifier = _RecordingDetailNotifier();
    final container = ProviderContainer(
      overrides: [channelDetailProvider.overrideWith(() => notifier)],
    );
    addTearDown(container.dispose);

    container.read(channelDetailProvider.notifier);
    notifier.debugSetChannelId('2002');

    AppEventBus.fire(
      ChannelStateChangedEvent(
        channelId: '1001',
        action: 'channel_order_refunded',
        payload: const {'channel_id': '1001'},
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(
      notifier.loadChannelCalls,
      isNot(contains('1001')),
      reason: '归属过滤：他频道退款事件不得触发当前目标重拉',
    );
  });
}
