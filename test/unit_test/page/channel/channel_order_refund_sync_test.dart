import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/channel_order_detail_page.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/page/channel/channel_purchase_provider.dart'
    show channelOrderApiProvider;
import 'package:imboy/store/api/channel_order_api.dart';
import 'package:imboy/store/model/channel_order_model.dart';

/// 退款受理成功、getOrder 回落已支付的假 API（不打网络）。
class _FakeChannelOrderApi extends ChannelOrderApi {
  final ChannelOrderModel order;

  _FakeChannelOrderApi(this.order);

  final refundCalls = <String>[];

  @override
  Future<ChannelOrderModel?> getOrder(String orderNo) async => order;

  @override
  Future<bool> refundOrder(String orderNo, {String? reason}) async {
    refundCalls.add(orderNo);
    return true;
  }
}

/// loadChannel 记录型详情替身（与 channel_detail_refund_sync_test 同模式）。
class _RecordingDetailNotifier extends ChannelDetailNotifier {
  final loadChannelCalls = <String>[];

  @override
  Future<void> loadChannel(String channelId) async {
    loadChannelCalls.add(channelId);
  }

  @override
  Future<void> loadMessages(
    String channelId, {
    int? cursor,
    int limit = 20,
  }) async {}
}

ChannelOrderModel _paidOrder() => ChannelOrderModel(
  id: 1,
  channelId: 1001,
  userId: 9007199254741002,
  orderNo: 'CH20261208000001',
  amount: 6.0,
  currency: 'CNY',
  status: ChannelOrderStatus.paid,
  paymentMethod: 'wallet',
  createdAt: DateTime.utc(2026, 12, 1),
);

void main() {
  testWidgets('G-C01 客户端发起退款受理成功后主动 loadChannel', (tester) async {
    final order = _paidOrder();
    final api = _FakeChannelOrderApi(order);
    final detail = _RecordingDetailNotifier();

    await tester.pumpWidget(
      TranslationProvider(
        child: ProviderScope(
          overrides: [
            channelOrderApiProvider.overrideWithValue(api),
            channelDetailProvider.overrideWith(() => detail),
          ],
          child: MaterialApp(
            builder: AppLoading.init(),
            home: ChannelOrderDetailPage(orderNo: order.orderNo),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // 已支付订单的退款入口
    await tester.tap(find.text(t.channel.refundApply));
    await tester.pumpAndSettle();
    // 确认弹窗
    await tester.tap(find.text(t.common.buttonConfirm));
    await tester.pumpAndSettle();

    expect(api.refundCalls, equals([order.orderNo]));
    expect(
      detail.loadChannelCalls,
      contains(order.channelId.toString()),
      reason:
          '退款受理成功后必须主动 loadChannel：订单页只刷新订单两个 '
          'provider，频道详情的 has_purchased/订阅态要等退款 S2C 才对齐，'
          'S2C 丢失或延迟时详情页权益滞留',
    );
  });
}
