import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/modules/enterprise_announcements/announcement_native_reminders.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/notification_payload_rules.dart';

class _Sessions extends ChangeNotifier implements AuthSessionReader {
  @override
  AuthSessionScope current = (uid: '7', generation: 1, transitioning: false);

  @override
  bool get transitionFailed => false;

  @override
  bool isCurrent(AuthSessionScope captured) => current == captured;
}

const _first = NotificationAnnouncementRoute(
  organizationId: '54',
  messageId: '91',
);
const _second = NotificationAnnouncementRoute(
  organizationId: '55',
  messageId: '91',
);

void main() {
  test(
    'read clears only matching native IDs and replay clears nothing twice',
    () async {
      final sessions = _Sessions();
      addTearDown(sessions.dispose);
      final cleared = <int>[];
      final store = AnnouncementNativeReminders(
        sessions,
        () => true,
        (id) async => cleared.add(id),
      );
      store.remember(10, _first);
      store.remember(11, _second);
      store.remember(12, _first);
      await store.clearRead('8', _first);
      expect(cleared, isEmpty);
      await store.clearRead('7', _first);
      await store.clearRead('7', _first);
      expect(cleared, [10, 12]);
      await store.clearRead('7', _second);
      expect(cleared, [10, 12, 11]);
    },
  );

  test(
    'identity and consent changes discard previously recorded IDs',
    () async {
      final sessions = _Sessions();
      addTearDown(sessions.dispose);
      final cleared = <int>[];
      Object? grant = Object();
      final store = AnnouncementNativeReminders(
        sessions,
        () => grant,
        (id) async => cleared.add(id),
      );
      store.remember(10, _first);
      sessions.current = (uid: '8', generation: 2, transitioning: false);
      await store.clearRead('8', _first);
      expect(cleared, isEmpty);
      store.remember(20, _first);
      grant = null;
      await store.clearRead('8', _first);
      expect(cleared, isEmpty);
      grant = Object();
      store.remember(21, _first);
      await store.clearRead('8', _first);
      expect(cleared, [21]);
    },
  );
  test(
    'read clearing claims an ID once and rejects an older event version',
    () async {
      final sessions = _Sessions();
      addTearDown(sessions.dispose);
      final inFlight = Completer<void>();
      final cleared = <int>[];
      final store = AnnouncementNativeReminders(sessions, () => true, (id) {
        cleared.add(id);
        return inFlight.future;
      });
      store.remember(10, _first);
      final previous = store.version(10);
      store.remember(10, _second);
      expect(store.matchesTap(10, _first, previous), isFalse);

      final first = store.clearRead('7', _second);
      await store.clearRead('7', _second);
      expect(cleared, [10]);
      inFlight.complete();
      await first;
    },
  );
}
