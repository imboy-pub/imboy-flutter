import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:imboy/component/ui/nodata_view.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/channel_detail_page.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/store/model/channel_model.dart';

/// 详情 provider 替身：loadChannel 直接注入给定频道，避免网络。
class _StaticDetailNotifier extends ChannelDetailNotifier {
  _StaticDetailNotifier(this.channel);

  final ChannelModel channel;

  @override
  Future<void> loadChannel(String channelId) async {
    state = state.copyWith(channel: channel, isLoading: false, error: null);
    debugSetChannelId(channel.id.toString());
  }

  @override
  Future<void> loadMessages(
    String channelId, {
    int? cursor,
    int limit = 20,
  }) async {}
}

ChannelModel _paidLockedChannel() => ChannelModel(
  id: 7001,
  name: 'Paid Channel',
  creatorId: 1002,
  visibility: 0,
  accessType: 1,
  joinPolicy: 3,
  hasPurchased: false,
  isSubscribed: false,
  createdAt: DateTime.utc(2026),
  updatedAt: DateTime.utc(2026),
);

void main() {
  testWidgets('G-F01 flag 关闭时付费频道锁定区渲染兜底空态而非白屏', (tester) async {
    // 当前生成产物 compiledChannelPaywall 在 feature flag 关闭时恒返回 null；
    // 详情页 paywall 分支（channel_detail_page _buildBody）不得渲染空白。
    final notifier = _StaticDetailNotifier(_paidLockedChannel());
    await tester.pumpWidget(
      TranslationProvider(
        child: ProviderScope(
          overrides: [channelDetailProvider.overrideWith(() => notifier)],
          child: MaterialApp(
            home: ChannelDetailPage(channelId: '7001', autoLoadStats: false),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NoDataView), findsOneWidget);
    expect(find.text(t.channel.paywallUnavailable), findsOneWidget);
    expect(find.text(t.channel.paywallUnavailableHint), findsOneWidget);
  });
}
