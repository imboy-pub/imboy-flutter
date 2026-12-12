Future<void> showBrowserNotification({
  required String title,
  required String body,
  required String group,
  required String id,
  required void Function() requireCurrent,
}) async => throw UnsupportedError('Browser notifications unavailable');

void closeBrowserNotifications(String group) {}
