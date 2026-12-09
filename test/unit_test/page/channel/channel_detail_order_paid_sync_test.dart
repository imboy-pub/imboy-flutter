import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/store/model/channel_model.dart';

/// loadChannel 记录型替身（与 channel_detail_refund_sync_test 同模式）。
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
  test('G-C15 channel_order_paid 事件驱动详情权威重拉（多端购买同步）', () async {
    final notifier = _RecordingDetailNotifier();
    final container = ProviderContainer(
      overrides: [channelDetailProvider.overrideWith(() => notifier)],
    );
    addTearDown(container.dispose);

    // build() 订阅 AppEventBus；预置详情页正持有该频道（归属过滤放行）
    container.read(channelDetailProvider.notifier);
    notifier.debugSetChannelId('1003');

    AppEventBus.fire(
      ChannelStateChangedEvent(
        channelId: '1003',
        action: 'channel_order_paid',
        payload: const {'channel_id': '1003', 'order_no': 'CH20261208000003'},
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(
      notifier.loadChannelCalls,
      contains('1003'),
      reason:
          '多端购买后本端详情页必须权威重拉：另一台设备的支付让 '
          'has_purchased/订阅态变化，内存态快照不重拉则本端仍显示付费墙',
    );
  });

  test('channel_order_paid 不属于当前详情目标时不重拉', () async {
    final notifier = _RecordingDetailNotifier();
    final container = ProviderContainer(
      overrides: [channelDetailProvider.overrideWith(() => notifier)],
    );
    addTearDown(container.dispose);

    container.read(channelDetailProvider.notifier);
    notifier.debugSetChannelId('2002');

    AppEventBus.fire(
      ChannelStateChangedEvent(
        channelId: '1003',
        action: 'channel_order_paid',
        payload: const {'channel_id': '1003'},
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(
      notifier.loadChannelCalls,
      isNot(contains('1003')),
      reason: '归属过滤：他频道购买事件不得触发当前目标重拉',
    );
  });
}
