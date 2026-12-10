import 'dart:async';

import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/router/app_router.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/service/app_logger.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/enterprise_notice_inbox.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/sqlite.dart';
import 'package:imboy/service/websocket_events.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:material_ui/material_ui.dart';

class EnterpriseNoticeHost extends StatefulWidget {
  const EnterpriseNoticeHost({
    super.key,
    required this.router,
    required this.navigatorKey,
    required this.child,
  });

  final GoRouter router;
  final GlobalKey<NavigatorState> navigatorKey;
  final Widget child;

  @override
  State<EnterpriseNoticeHost> createState() => _EnterpriseNoticeHostState();
}

class _EnterpriseNoticeHostState extends State<EnterpriseNoticeHost>
    with WidgetsBindingObserver {
  late final StreamSubscription<WebSocketStatusChangedEvent> _socket;
  DialogRoute<bool>? _dialog;
  AuthSessionScope? _runningSession;
  CancelToken? _cancel;
  bool _scheduled = false;
  bool _running = false;
  bool _requested = false;
  bool _eligible = false;

  bool get _canPresent =>
      mounted &&
      UserRepoLocal.to.isLoggedIn &&
      authSessionReader.isCurrent(authSessionReader.current) &&
      !isPublicAppPath(widget.router.routeInformationProvider.value.uri.path);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    authSessionReader.addListener(_changed);
    widget.router.routeInformationProvider.addListener(_changed);
    _socket = AppEventBus.on<WebSocketStatusChangedEvent>().listen((event) {
      if (event.status == 'connected') _request();
    });
    _changed();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    authSessionReader.removeListener(_changed);
    widget.router.routeInformationProvider.removeListener(_changed);
    unawaited(_socket.cancel());
    _cancel?.cancel();
    _dismiss();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _request();
  }

  void _changed() {
    final eligible = _canPresent;
    final session = _runningSession;
    final replaced = session != null && !authSessionReader.isCurrent(session);
    if (replaced) _cancel?.cancel();
    if (!eligible || replaced) _dismiss();
    if (eligible && (!_eligible || replaced)) _request();
    _eligible = eligible;
  }

  void _dismiss() {
    final dialog = _dialog;
    if (dialog == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (dialog.isActive) dialog.navigator?.removeRoute(dialog);
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _request() {
    _requested = true;
    if (_scheduled || _running || !mounted) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (_canPresent) unawaited(_deliver());
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  Future<void> _deliver() async {
    final session = authSessionReader.current;
    if (!authSessionReader.isCurrent(session)) return;
    _running = true;
    _runningSession = session;
    final cancel = CancelToken();
    _cancel = cancel;
    _requested = false;
    bool current() => mounted && authSessionReader.isCurrent(session);
    void requireCurrent() {
      if (!current()) throw StateError('Enterprise notice session changed');
    }

    try {
      final db = await SqliteService.to.db;
      requireCurrent();
      if (db == null) throw StateError('Enterprise notice inbox unavailable');
      final inbox = EnterpriseNoticeInbox(db, requireCurrent, cancel: cancel);
      await inbox.deliver((notice) => _show(notice, inbox, current));
    } catch (error) {
      if (current()) {
        AppLogger.warning('Enterprise notice delivery: ${error.runtimeType}');
      }
    } finally {
      _runningSession = null;
      _cancel = null;
      _running = false;
      if (_requested && _canPresent) _request();
    }
  }

  Future<bool> _show(
    EnterpriseNotice notice,
    EnterpriseNoticeInbox inbox,
    bool Function() current,
  ) async {
    final navigator = widget.navigatorKey.currentState;
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    if (!current() ||
        !_canPresent ||
        navigator == null ||
        (lifecycle != null && lifecycle != AppLifecycleState.resumed)) {
      return false;
    }
    final dialog = DialogRoute<bool>(
      context: navigator.context,
      barrierDismissible: false,
      builder: (_) => EnterpriseNoticeDialog(
        notice: notice,
        acknowledge: () => inbox.acknowledge(notice.id),
      ),
    );
    _dialog = dialog;
    try {
      final view = await navigator.push(dialog);
      if (!current() || view == null) return false;
      if (view && _canPresent) {
        unawaited(widget.router.push<void>('/organization/picker'));
      }
      return true;
    } finally {
      _dialog = null;
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class EnterpriseNoticeDialog extends StatefulWidget {
  const EnterpriseNoticeDialog({
    super.key,
    required this.notice,
    required this.acknowledge,
  });

  final EnterpriseNotice notice;
  final Future<void> Function() acknowledge;

  @override
  State<EnterpriseNoticeDialog> createState() => _EnterpriseNoticeDialogState();
}

class _EnterpriseNoticeDialogState extends State<EnterpriseNoticeDialog> {
  bool _saving = false;

  Future<void> _confirm(bool view) async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await widget.acknowledge();
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        Navigator.of(context).pop(view);
      }
    } catch (error) {
      AppLogger.warning(
        'Enterprise notice local confirmation: ${error.runtimeType}',
      );
      if (mounted && ModalRoute.of(context)?.isCurrent == true) {
        unawaited(AppLoading.showToast(t.common.operationFailedAgainLater));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(
      widget.notice.title.isEmpty
          ? t.organization.experienceUi.enterpriseSpaces
          : widget.notice.title,
    ),
    content: SingleChildScrollView(child: Text(widget.notice.body)),
    actions: [
      TextButton(
        onPressed: _saving ? null : () => _confirm(true),
        child: Text(t.organization.experienceUi.enterpriseSpaces),
      ),
      TextButton(
        onPressed: _saving ? null : () => _confirm(false),
        child: Text(t.common.buttonOk),
      ),
    ],
  );
}
