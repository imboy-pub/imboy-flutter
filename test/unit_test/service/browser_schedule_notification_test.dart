@TestOn('browser')
library;

import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/browser_notification_web.dart';
import 'package:web/web.dart' as web;

void main() {
  test(
    'real browser reports schedule presentation',
    () async {
      final deadline = DateTime.now().add(const Duration(seconds: 35));
      while (web.Notification.permission != 'granted' &&
          DateTime.now().isBefore(deadline)) {
        await Future<void>.delayed(const Duration(milliseconds: 100));
      }
      expect(
        web.Notification.permission,
        'granted',
        reason: 'test origin ${web.window.location.origin}',
      );
      const group = 'pg30-real-browser-schedule';
      addTearDown(() => closeBrowserNotifications(group));
      for (var attempt = 0; attempt < 2; attempt++) {
        await showBrowserNotification(
          title: 'PG30 synthetic schedule',
          body: 'PG30 local browser presentation probe',
          group: group,
          id: 'stable-retry',
          requireCurrent: () {},
        );
      }
    },
    timeout: const Timeout(Duration(seconds: 50)),
    skip: !const bool.fromEnvironment('PG30_REAL_BROWSER_NOTIFICATIONS'),
  );

  test(
    'browser presentation controls confirmation and scoped cleanup',
    () async {
      final original = globalContext['Notification'];
      addTearDown(() {
        closeBrowserNotifications('account-a');
        closeBrowserNotifications('account-b');
        globalContext['Notification'] = original;
        globalContext.delete('testScheduleNotifications'.toJS);
      });
      globalContext.callMethod<JSAny?>(
        'eval'.toJS,
        '''
      globalThis.testScheduleNotifications = [];
      globalThis.Notification = class {
        static permission = 'denied';
        static rejectDisplay = false;
        constructor(title, options) {
          this.tag = options.tag;
          this.closed = false;
          testScheduleNotifications.push(this);
          queueMicrotask(() => {
            if (Notification.rejectDisplay) this.onerror?.(new Event('error'));
            else this.onshow?.(new Event('show'));
          });
        }
        close() { this.closed = true; }
      };
    '''
            .toJS,
      );

      Future<void> show(String group) => showBrowserNotification(
        title: 'Synthetic schedule',
        body: 'Synthetic event',
        group: group,
        id: '17',
        requireCurrent: () {},
      );

      await expectLater(show('account-a'), throwsStateError);
      final constructor = globalContext['Notification']! as JSObject;
      constructor['permission'] = 'granted'.toJS;
      constructor['rejectDisplay'] = true.toJS;
      await expectLater(show('account-a'), throwsStateError);
      constructor['rejectDisplay'] = false.toJS;
      await show('account-a');
      await show('account-b');
      await show('account-a');
      closeBrowserNotifications('account-a');

      final list =
          (globalContext['testScheduleNotifications']! as JSArray<JSObject>)
              .toDart;
      expect(list.map((item) => (item['tag']! as JSString).toDart), [
        'account-a:17',
        'account-a:17',
        'account-b:17',
        'account-a:17',
      ]);
      expect(list.map((item) => (item['closed']! as JSBoolean).toDart), [
        true,
        true,
        false,
        true,
      ]);
    },
  );
}
