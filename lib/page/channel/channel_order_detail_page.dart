import 'dart:async';

import 'package:imboy/component/ui/resource_page_layout.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/ui/common_bar.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/ui/app_loading.dart';

import 'package:imboy/component/ui/nodata_view.dart';
import 'package:imboy/component/ui/shimmer_list.dart';
import 'package:imboy/store/model/channel_order_model.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_radius.dart';
import 'package:imboy/theme/default/font_types.dart';
import 'package:imboy/i18n/strings.g.dart';

import 'channel_order_list_page.dart'
    show channelMyOrdersProvider, channelCurrencySymbol;
import 'channel_order_status_ui.dart';
import 'channel_provider.dart';
import 'channel_purchase_provider.dart' show channelOrderApiProvider;

/// 订单详情数据源（按订单号查询，复用 [channelOrderApiProvider]）。
final channelOrderDetailProvider = FutureProvider.autoDispose
    .family<ChannelOrderModel?, String>((ref, orderNo) async {
      final api = ref.watch(channelOrderApiProvider);
      return api.getOrder(orderNo);
    });

/// 退款编排。`state` 即 isRefunding 标志，进行中重复调用直接返回 false。
class ChannelRefundNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  /// 申请退款；仅已支付订单后端会受理。返回是否受理成功。
  Future<bool> refund(String orderNo, {String? reason}) async {
    if (state) return false;
    state = true;
    try {
      return await ref
          .read(channelOrderApiProvider)
          .refundOrder(orderNo, reason: reason);
    } finally {
      state = false;
    }
  }
}

final channelRefundProvider = NotifierProvider<ChannelRefundNotifier, bool>(
  ChannelRefundNotifier.new,
);

/// 取消待支付订单编排。`state` 即 isCancelling 标志，进行中重复调用直接返回 false。
class ChannelCancelNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  /// 取消订单；已支付订单由后端拒绝，必须改走退款。
  Future<bool> cancel(String orderNo) async {
    if (state) return false;
    state = true;
    try {
      return await ref.read(channelOrderApiProvider).cancelOrder(orderNo);
    } finally {
      state = false;
    }
  }
}

final channelCancelProvider = NotifierProvider<ChannelCancelNotifier, bool>(
  ChannelCancelNotifier.new,
);

/// 付费频道订单详情页。展示订单全字段；已支付订单提供退款入口。
class ChannelOrderDetailPage extends ConsumerWidget {
  const ChannelOrderDetailPage({super.key, required this.orderNo});

  final String orderNo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final brightness = Theme.of(context).brightness;
    final async = ref.watch(channelOrderDetailProvider(orderNo));

    return Scaffold(
      backgroundColor: AppColors.getBackgroundColor(brightness),
      // 由订单列表 push（channel_order_list_page → '/channel/order/:orderNo'），
      // GlassAppBar 默认不生成返回键，必须显式打开。
      appBar: GlassAppBar(
        title: t.channel.orderDetail,
        automaticallyImplyLeading: true,
      ),
      body: ResourcePageLayout(
        child: async.when(
          loading: () => const ShimmerList(),
          error: (_, _) => NoDataView(
            text: t.common.loadError,
            icon: CupertinoIcons.doc_plaintext,
            onTop: () => ref.invalidate(channelOrderDetailProvider(orderNo)),
          ),
          data: (order) {
            if (order == null) {
              return NoDataView(
                text: t.channel.noOrders,
                icon: CupertinoIcons.doc_plaintext,
              );
            }
            return _OrderDetailBody(order: order);
          },
        ),
      ),
    );
  }
}

class _OrderDetailBody extends ConsumerWidget {
  const _OrderDetailBody({required this.order});

  final ChannelOrderModel order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.t;
    final brightness = Theme.of(context).brightness;
    final (statusLabel, statusColor) = channelOrderStatusStyle(order.status, t);
    final isRefunding = ref.watch(channelRefundProvider);
    final isCancelling = ref.watch(channelCancelProvider);

    return ListView(
      padding: AppSpacing.allRegular,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.getSurfaceColor(brightness),
            borderRadius: AppRadius.card,
          ),
          child: Column(
            children: [
              _row(context, t.channel.orderNo, order.orderNo),
              _row(context, t.channel.orderChannel, _channelName()),
              _row(
                context,
                t.channel.orderAmount,
                '${channelCurrencySymbol(order.currency)}'
                '${order.amount.toStringAsFixed(2)}',
              ),
              _statusRow(context, t, statusLabel, statusColor),
              _row(
                context,
                t.channel.orderPaymentMethod,
                _payLabel(order.paymentMethod, t),
              ),
              _row(context, t.channel.orderCreatedAt, _date(order.createdAt)),
              if (order.paymentAt != null)
                _row(context, t.channel.orderPaidAt, _date(order.paymentAt)),
              if (order.subscriptionStartAt != null &&
                  order.subscriptionEndAt != null)
                _row(
                  context,
                  t.channel.orderSubscriptionPeriod,
                  '${_date(order.subscriptionStartAt)} ~ '
                  '${_date(order.subscriptionEndAt)}',
                ),
            ],
          ),
        ),
        if (order.status == ChannelOrderStatus.paid) ...[
          AppSpacing.verticalXLarge,
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.iosRed,
                side: const BorderSide(color: AppColors.iosRed),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: isRefunding ? null : () => _onRefund(context, ref),
              child: Text(t.channel.refundApply),
            ),
          ),
        ],
        if (order.status == ChannelOrderStatus.pending) ...[
          AppSpacing.verticalXLarge,
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => context.go('/channel/${order.channelId}'),
              child: Text(t.channel.orderContinuePay),
            ),
          ),
          AppSpacing.verticalMedium,
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.iosRed,
                side: const BorderSide(color: AppColors.iosRed),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: isCancelling ? null : () => _onCancel(context, ref),
              child: Text(t.channel.cancelOrder),
            ),
          ),
        ],
      ],
    );
  }

  String _channelName() =>
      (order.channelName == null || order.channelName!.isEmpty)
      ? '#${order.channelId}'
      : order.channelName!;

  // ponytail: DateTime.toString() 取日期段即可，无需引入 intl。
  // 上限：格式固定 YYYY-MM-DD，且按 DateTime 自带时区渲染——后端若把时间字段
  // 从毫秒时间戳改成带 Z 的 ISO 串，parseModelDateTime 会走 DateTime.parse 得到
  // isUtc=true，toString() 显示 UTC 日期，凌晨的支付/退款时间会差一天。
  // 升级触发：需要展示到时分（订单详情比列表更可能要求精确到支付时刻）、或
  // 上线非中国区时，引 intl 的 DateFormat 并先 .toLocal()；与
  // channel_order_list_page 的同款 ponytail 一并改。
  String _date(DateTime? d) => d == null ? '-' : d.toString().split(' ').first;

  String _payLabel(String method, Translations t) => switch (method) {
    'wallet' => t.channel.payWallet,
    'alipay' => t.channel.payAlipay,
    'wechat' => t.channel.payWechat,
    _ => method,
  };

  Future<void> _onRefund(BuildContext context, WidgetRef ref) async {
    final t = context.t;
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(t.channel.refundConfirmTitle),
        content: Text(t.channel.refundConfirmMessage),
        actions: [
          CupertinoButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(t.common.buttonCancel),
          ),
          CupertinoButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(t.common.buttonConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final ok = await ref
        .read(channelRefundProvider.notifier)
        .refund(order.orderNo);
    if (!context.mounted) return;
    if (ok) {
      AppLoading.showSuccess(t.channel.refundSuccess);
      ref.invalidate(channelOrderDetailProvider(order.orderNo));
      ref.invalidate(channelMyOrdersProvider);
      // G-C01：受理成功即主动权威重拉频道详情。退款 S2C
      // （channel_order_refunded）稍后也会对齐，这里不等推送——
      // S2C 延迟/丢失时详情页的 has_purchased/订阅态会滞留已购买快照。
      unawaited(
        ref
            .read(channelDetailProvider.notifier)
            .loadChannel(order.channelId.toString()),
      );
    }
    // 失败提示已由 ChannelOrderApi.refundOrder 统一弹出。
  }

  Future<void> _onCancel(BuildContext context, WidgetRef ref) async {
    final t = context.t;
    final confirmed = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(t.channel.cancelOrderConfirmTitle),
        content: Text(t.channel.cancelOrderConfirmMessage),
        actions: [
          CupertinoButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(t.common.buttonCancel),
          ),
          CupertinoButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(t.common.buttonConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    final ok = await ref
        .read(channelCancelProvider.notifier)
        .cancel(order.orderNo);
    if (!context.mounted) return;
    if (ok) {
      AppLoading.showSuccess(t.channel.cancelOrderSuccess);
      ref.invalidate(channelOrderDetailProvider(order.orderNo));
      ref.invalidate(channelMyOrdersProvider);
    }
    // 失败提示已由 ChannelOrderApi.cancelOrder 统一弹出。
  }

  Widget _row(BuildContext context, String label, String value) {
    final brightness = Theme.of(context).brightness;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 88,
            child: Text(
              label,
              style: context.textStyle(
                FontSizeType.normal,
                color: AppColors.slateText,
              ),
            ),
          ),
          AppSpacing.horizontalMedium,
          Expanded(
            child: Text(
              value,
              style: context.textStyle(
                FontSizeType.normal,
                color: AppColors.getTextColor(brightness),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusRow(
    BuildContext context,
    Translations t,
    String value,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 88,
            child: Text(
              t.channel.orderStatusLabel,
              style: context.textStyle(
                FontSizeType.normal,
                color: AppColors.slateText,
              ),
            ),
          ),
          AppSpacing.horizontalMedium,
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value,
              style: context.textStyle(
                FontSizeType.small,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
