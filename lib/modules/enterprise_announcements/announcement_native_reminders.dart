import 'package:flutter/services.dart' show MethodChannel;
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/notification_payload_rules.dart';
import 'package:imboy/service/optional_sdk_consent.dart';

typedef _ReminderIdentity = ({AuthSessionScope session, Object grant});
typedef _AnnouncementCoordinate = ({String organization, String message});
typedef _Reminder = ({_AnnouncementCoordinate coordinate, Object version});

/// Tracks native reminders only while their account and consent are current.
class AnnouncementNativeReminders {
  AnnouncementNativeReminders(this._sessions, this._readGrant, this._clearById);

  static final instance = AnnouncementNativeReminders(
    authSessionReader,
    () => OptionalSdkConsent.instance.grant(OptionalSdkPurpose.push),
    clearJPushReminderById,
  );

  static const _limit = 128;

  final AuthSessionReader _sessions;
  final Object? Function() _readGrant;
  final Future<void> Function(int) _clearById;
  _ReminderIdentity? _identity;
  int _generation = 0;
  final _pending = <int, _Reminder>{};

  void remember(int id, NotificationAnnouncementRoute route) {
    if (_syncIdentity() == null) return;
    _pending.remove(id);
    _pending[id] = (coordinate: _coordinate(route), version: Object());
    if (_pending.length > _limit) _pending.remove(_pending.keys.first);
  }

  Object? version(int id) => _pending[id]?.version;

  bool matchesTap(
    int id,
    NotificationAnnouncementRoute route,
    Object? version,
  ) {
    final reminder = _pending[id];
    return version == reminder?.version &&
        (reminder == null || reminder.coordinate == _coordinate(route));
  }

  void forget(int id) => _pending.remove(id);

  void invalidate() {
    _generation++;
    _identity = null;
    _pending.clear();
  }

  Future<void> clearRead(
    String accountKey,
    NotificationAnnouncementRoute route,
  ) async {
    if (_pending.isEmpty) return;
    final identity = _syncIdentity();
    if (identity == null || identity.session.uid != accountKey) return;
    final generation = _generation;
    final coordinate = _coordinate(route);
    final ids = [
      for (final entry in _pending.entries)
        if (entry.value.coordinate == coordinate) entry.key,
    ];
    for (final id in ids) {
      if (_syncIdentity() != identity || _generation != generation) return;
      final reminder = _pending[id];
      if (reminder == null || reminder.coordinate != coordinate) continue;
      _pending.remove(id);
      try {
        await _clearById(id);
      } on Exception {
        if (_identity == identity &&
            _generation == generation &&
            _pending.length < _limit) {
          _pending.putIfAbsent(id, () => reminder);
        }
      }
    }
  }

  _ReminderIdentity? _syncIdentity() {
    final session = _sessions.current;
    final grant = _readGrant();
    final current = grant != null && _sessions.isCurrent(session)
        ? (session: session, grant: grant)
        : null;
    if (_identity != current) {
      invalidate();
      _identity = current;
    }
    return current;
  }

  static _AnnouncementCoordinate _coordinate(
    NotificationAnnouncementRoute route,
  ) => (organization: route.organizationId, message: route.messageId);
}

Future<void> clearJPushReminderById(int id) async {
  await const MethodChannel('jpush')
      .invokeMethod<bool>('clearNotification', id);
}
