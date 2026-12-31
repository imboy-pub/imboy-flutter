/// Characterization tests for [resolveMessageStatusIcon].
///
/// slice-C-11: `chat_page.dart` L1966-1998 内联的 MessageStatus switch
/// 依赖 MessageStatus 枚举返回 iconData + colorKey，
/// 零 Widget 依赖（颜色解析留给调用方），可独立单测钉死所有分支契约。
///
/// 契约（钉死）：
///   - sending  → (Icons.access_time,  'textSecondary')
///   - sent     → (Icons.done_all,     'primary')
///   - delivered → (Icons.done_all,    'primary')
///   - seen     → (Icons.done_all,     'sendMessageBg')
///   - error    → (Icons.error_outline,'error')
///   - null     → (null, null)
library;

import 'package:imboy/i18n/strings.g.dart' show t;
import 'package:imboy/page/chat/chat/services/message_handling_service.dart'
    show MessageHandlingService;
import 'package:imboy/service/message_retry.dart' show ManualRetryResult;
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/chat/chat/utils/message_status_icon_rules.dart';

void main() {
  test('手动重试分别提示已提交、已确认、等待确认和失败', () {
    final feedback = MessageHandlingService.retryFeedback;
    expect(feedback(ManualRetryResult.submitted), t.chat.retrySubmitted);
    expect(feedback(ManualRetryResult.confirmed), t.chat.chatStatusSent);
    expect(
      feedback(ManualRetryResult.unconfirmed),
      t.chat.retryAwaitingConfirmation,
    );
    expect(feedback(ManualRetryResult.failed), t.common.sendFailed);
    expect(ManualRetryResult.values.map(feedback).toSet(), hasLength(4));
  });

  test('结果待确认不提供重试，普通失败只允许本人重试', () {
    const held = TextMessage(
      id: 'held',
      authorId: 'owner',
      text: '保留原文',
      status: MessageStatus.error,
      metadata: {'_imboy_local_status': 42},
    );
    const failed = TextMessage(
      id: 'failed',
      authorId: 'owner',
      text: '保留原文',
      status: MessageStatus.error,
    );
    expect(isMessageOutcomeUnknown(held), isTrue);
    expect(
      isMessageOutcomeUnknown(held.copyWith(status: MessageStatus.sent)),
      isFalse,
    );
    expect(canOfferMessageRetry(held, 'owner'), isFalse);
    expect(canOfferMessageRetry(failed, 'owner'), isTrue);
    expect(canOfferMessageRetry(failed, 'other'), isFalse);
    expect(canOfferMessageRetry(failed, ''), isFalse);
  });

  group('resolveMessageStatusIcon', () {
    test('sending → access_time / textSecondary', () {
      final r = resolveMessageStatusIcon(MessageStatus.sending);
      expect(r.iconData, CupertinoIcons.clock);
      expect(r.colorKey, 'textSecondary');
    });

    test('sent → done_all / primary', () {
      final r = resolveMessageStatusIcon(MessageStatus.sent);
      expect(r.iconData, CupertinoIcons.checkmark_alt);
      expect(r.colorKey, 'primary');
    });

    test('delivered → done_all / primary（与 sent 同图标）', () {
      final r = resolveMessageStatusIcon(MessageStatus.delivered);
      expect(r.iconData, CupertinoIcons.checkmark_alt);
      expect(r.colorKey, 'primary');
    });

    test('seen → done_all / sendMessageBg', () {
      final r = resolveMessageStatusIcon(MessageStatus.seen);
      expect(r.iconData, CupertinoIcons.checkmark_alt);
      expect(r.colorKey, 'sendMessageBg');
    });

    test('error → error_outline / error', () {
      final r = resolveMessageStatusIcon(MessageStatus.error);
      expect(r.iconData, CupertinoIcons.exclamationmark_circle);
      expect(r.colorKey, 'error');
    });

    test('null → iconData null / colorKey null（不显示图标）', () {
      final r = resolveMessageStatusIcon(null);
      expect(r.iconData, isNull);
      expect(r.colorKey, isNull);
    });

    test('sent / delivered 图标同形，但读屏标签必须可区分', () {
      final sent = resolveMessageStatusIcon(MessageStatus.sent);
      final delivered = resolveMessageStatusIcon(MessageStatus.delivered);
      expect(sent.iconData, delivered.iconData);
      expect(sent.colorKey, delivered.colorKey);
      expect(sent.semanticLabel, isNot(delivered.semanticLabel));
    });

    test('每个可见状态都有非空读屏标签（a11y 契约）', () {
      const visible = [
        MessageStatus.sending,
        MessageStatus.sent,
        MessageStatus.delivered,
        MessageStatus.seen,
        MessageStatus.error,
      ];
      final labels = <String>{};
      for (final s in visible) {
        final label = resolveMessageStatusIcon(s).semanticLabel;
        expect(label, isNotNull, reason: '$s 缺读屏标签');
        expect(label, isNotEmpty, reason: '$s 读屏标签为空串');
        labels.add(label!);
      }
      // 五态标签互不相同，否则读屏用户仍分不清
      expect(labels.length, visible.length);
    });

    test('无图标状态不带读屏标签', () {
      expect(resolveMessageStatusIcon(null).semanticLabel, isNull);
    });
  });
}
