import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/channel_order_status_ui.dart';
import 'package:imboy/store/model/channel_order_model.dart';

void main() {
  // 权威状态映射（imboy/src/repo/channel_order_repo.erl:37-42）：
  // 0 pending / 1 paid / 2 refunded / 3 cancelled / 4 expired / 5 refunding。
  test('P3 订单状态→标签映射覆盖全部六个后端权威状态', () {
    final cases = <int, String>{
      ChannelOrderStatus.pending: t.channel.orderStatusPending,
      ChannelOrderStatus.paid: t.channel.orderStatusPaid,
      ChannelOrderStatus.refunded: t.channel.orderStatusRefunded,
      ChannelOrderStatus.cancelled: t.channel.orderStatusCancelled,
      ChannelOrderStatus.expired: t.channel.orderStatusExpired,
      // 此前 paywall sheet 的私有映射漏掉 refunding(5)，落 default「未知」
      ChannelOrderStatus.refunding: t.channel.orderStatusRefunding,
    };
    cases.forEach((status, expectedLabel) {
      final (label, color) = channelOrderStatusStyle(status, t);
      expect(label, expectedLabel, reason: 'status=$status 标签必须与权威映射一致');
      expect(color, isNotNull, reason: 'status=$status 必须有语义色');
    });
  });

  test('未知状态回退不崩溃（默认 pending 标签 + slate 色）', () {
    final (label, _) = channelOrderStatusStyle(99, t);
    expect(label, t.channel.orderStatusPending);
  });
}
