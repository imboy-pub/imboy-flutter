@TestOn('browser')
library;

import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/service/browser_notification_web.dart';

// Only the deterministic case runs here: the PR runner blocks any skipped
// test, so an opt-in real-browser permission probe cannot live in this file.
// Real-browser schedule evidence comes from the PG30 schedule notification
// device driver under integration_test/rtc/.
void main() {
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
