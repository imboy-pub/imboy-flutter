import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/chat/message_scroll_provider.dart';

void main() {
  group('APP-01 Riverpod runtime resource release', () {
    test(
      'MessageScrollManager cancels its highlight timer on container dispose',
      () {
        fakeAsync((clock) {
          final container = ProviderContainer();
          final subscription = container.listen(
            messageScrollManagerProvider,
            (_, _) {},
          );
          final notifier = container.read(
            messageScrollManagerProvider.notifier,
          );

          notifier.highlightMessage('message-1');
          expect(clock.pendingTimers, hasLength(1));

          subscription.close();
          container.dispose();
          clock.flushMicrotasks();

          expect(
            clock.pendingTimers,
            isEmpty,
            reason:
                'disposing the owning ProviderContainer must cancel the '
                'MessageScrollManager highlight timer',
          );
        });
      },
    );

    test('runtime leak oracle rejects a deliberately unowned timer', () {
      fakeAsync((clock) {
        Timer(const Duration(seconds: 30), () {});
        expect(
          () => expect(clock.pendingTimers, isEmpty),
          throwsA(isA<TestFailure>()),
          reason:
              'the negative control proves the timer-leak assertion fails '
              'when cleanup is omitted',
        );
        for (final timer in clock.pendingTimers) {
          timer.cancel();
        }
      });
    });

    test('runtime leak oracle observes stream subscription cancellation', () {
      fakeAsync((clock) {
        final controller = StreamController<int>();
        var delivered = 0;
        final subscription = controller.stream.listen((_) => delivered++);

        controller.add(1);
        clock.flushMicrotasks();
        expect(delivered, 1);

        unawaited(subscription.cancel());
        controller.add(2);
        clock.flushMicrotasks();
        expect(delivered, 1);

        unawaited(controller.close());
        clock.flushMicrotasks();
        expect(clock.pendingTimers, isEmpty);
      });
    });
  });
}
