import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/active_conversation_notifier.dart';
import 'package:imboy/service/message_conversation_utils.dart';

void main() {
  test('leaving a chat immediately restores incoming unread increments', () {
    final container = ProviderContainer.test();
    final notifier = container.read(activeConversationProvider.notifier);
    final leave = notifier.setActiveConversation('peer');
    int delta() => computeConversationUnreadIncrement(
      isFromCurrentUser: false,
      isUserInChat: notifier.isConversationActive('peer'),
    );
    expect(delta(), 0);
    leave();
    expect(delta(), 1);
  });

  for (final next in ['peer', 'other']) {
    test('old page cannot clear newer activation for $next', () {
      final container = ProviderContainer.test();
      final notifier = container.read(activeConversationProvider.notifier);
      final leave = notifier.setActiveConversation('peer');
      final exitNext = notifier.setActiveConversation(next);
      notifier.updateActiveTime();
      leave();
      expect(notifier.isConversationActive(next), isTrue);
      exitNext();
      expect(notifier.isConversationActive(next), isFalse);
    });
  }
}
