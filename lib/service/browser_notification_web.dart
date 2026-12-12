import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:imboy/service/auth_session_scope.dart';
import 'package:web/web.dart' as web;

final _active = <String, ({String group, void Function() close})>{};

Future<void> showBrowserNotification({
  required String title,
  required String body,
  required String group,
  required String id,
  required void Function() requireCurrent,
}) async {
  requireCurrent();
  if (globalContext['Notification'] == null ||
      web.Notification.permission != 'granted') {
    throw StateError('Browser notification permission is unavailable');
  }

  final tag = '$group:$id';
  _active[tag]?.close();
  final notification = web.Notification(
    title,
    web.NotificationOptions(body: body, tag: tag),
  );
  final shown = Completer<void>();
  bool closed = false;
  late final JSFunction onPageHide;
  late final void Function() checkSession;

  void forget() {
    authSessionReader.removeListener(checkSession);
    web.window.removeEventListener('pagehide', onPageHide);
    _active.remove(tag);
  }

  void close() {
    if (closed) return;
    closed = true;
    forget();
    notification.close();
    if (!shown.isCompleted) {
      shown.completeError(
        StateError('Browser notification closed before showing'),
      );
    }
  }

  checkSession = () {
    try {
      requireCurrent();
    } on Object {
      close();
    }
  };

  onPageHide = ((web.Event _) => close()).toJS;
  _active[tag] = (group: group, close: close);
  authSessionReader.addListener(checkSession);
  web.window.addEventListener('pagehide', onPageHide);
  notification.onshow = ((web.Event _) {
    if (!shown.isCompleted) shown.complete();
  }).toJS;
  notification.onerror = ((web.Event _) => close()).toJS;
  notification.onclose = ((web.Event _) => close()).toJS;

  try {
    await shown.future.timeout(const Duration(seconds: 5));
    requireCurrent();
  } on Object {
    close();
    rethrow;
  }
}

void closeBrowserNotifications(String group) {
  for (final entry in _active.values.toList(growable: false)) {
    if (entry.group == group) entry.close();
  }
}
