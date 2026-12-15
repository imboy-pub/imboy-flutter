import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/chat/enterprise_card_payload.dart';
import 'package:imboy/component/ui/resource_entry_tile.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/infrastructure/organization_api.dart'
    show OrganizationApiException;
import 'package:imboy/service/notification_payload_rules.dart';
import 'package:imboy/service/notification_provider.dart';

import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

import 'announcement_native_reminders.dart';
import 'enterprise_announcement_api.dart';

typedef AnnouncementScope = ({String accountKey, String organizationId});

final announcementNativeRemindersProvider =
    Provider<AnnouncementNativeReminders>(
      (_) => AnnouncementNativeReminders.instance,
    );

final announcementScopeProvider = Provider<AnnouncementScope>((ref) {
  return (
    accountKey: ref.watch(
      currentUserProvider.select((user) => user?.uid ?? ''),
    ),
    organizationId: ref.watch(
      workspaceShellProvider.select((shell) => shell.organizationId),
    ),
  );
});

final _listProvider = FutureProvider.autoDispose
    .family<
      EnterpriseAnnouncementPageData,
      ({AnnouncementScope scope, String? cursor})
    >(
      (ref, request) => ref
          .watch(enterpriseAnnouncementApiProvider)
          .list(request.scope.organizationId, cursor: request.cursor),
    );

final _detailProvider = FutureProvider.autoDispose
    .family<
      EnterpriseAnnouncement,
      ({AnnouncementScope scope, String messageId, Object route})
    >(
      (ref, request) => ref
          .watch(enterpriseAnnouncementApiProvider)
          .detail(request.scope.organizationId, request.messageId),
    );

class EnterpriseAnnouncementDetailRoute extends StatelessWidget {
  const EnterpriseAnnouncementDetailRoute({
    super.key,
    required this.accountKey,
    required this.organizationId,
    required this.messageId,
  });

  final String accountKey;
  final String organizationId;
  final String messageId;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(t.enterpriseAnnouncements.title)),
    body: EnterpriseAnnouncementsPage(
      key: ValueKey((accountKey, organizationId, messageId)),
      scope: (accountKey: accountKey, organizationId: organizationId),
      messageId: messageId,
      fromNotification: true,
    ),
  );
}

class EnterpriseAnnouncementsPage extends ConsumerStatefulWidget {
  const EnterpriseAnnouncementsPage({
    super.key,
    required this.scope,
    this.messageId,
    this.fromNotification = false,
  });

  final AnnouncementScope scope;
  final String? messageId;
  final bool fromNotification;

  @override
  ConsumerState<EnterpriseAnnouncementsPage> createState() =>
      _EnterpriseAnnouncementsPageState();
}

class _EnterpriseAnnouncementsPageState
    extends ConsumerState<EnterpriseAnnouncementsPage> {
  final _route = Object();
  bool _readPending = false;
  bool _readComplete = false;
  bool _readFailed = false;
  String? _cursor;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refresh);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _refresh() {
    if (!_matches(ref.read(announcementScopeProvider))) return;
    final id = widget.messageId;
    if (id != null) {
      ref.invalidate(_detailProvider(_detailRequest(id)));
    } else {
      ref.invalidate(_listProvider((scope: widget.scope, cursor: _cursor)));
    }
  }

  ({AnnouncementScope scope, String messageId, Object route}) _detailRequest(
    String id,
  ) => (scope: widget.scope, messageId: id, route: _route);

  bool _matches(AnnouncementScope active) =>
      widget.scope.accountKey.isNotEmpty &&
      widget.scope.accountKey == active.accountKey &&
      isValidAnnouncementNotificationId(widget.scope.organizationId) &&
      (widget.fromNotification ||
          widget.scope.organizationId == active.organizationId);

  @override
  Widget build(BuildContext context) {
    if (!_matches(ref.watch(announcementScopeProvider))) {
      return const SizedBox.shrink();
    }
    final messageId = widget.messageId;
    if (messageId != null) {
      if (!isValidAnnouncementNotificationId(messageId)) {
        return Center(child: Text(t.common.noData));
      }
      final data = ref.watch(_detailProvider(_detailRequest(messageId)));
      return _render(data, _details);
    }
    final data = ref.watch(
      _listProvider((scope: widget.scope, cursor: _cursor)),
    );
    return _render(data, _list);
  }

  Widget _render<T>(AsyncValue<T> data, Widget Function(T) content) =>
      data.when(
        skipLoadingOnRefresh: false,
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: TextButton(
            onPressed: _refresh,
            child: Text(t.common.buttonRetry),
          ),
        ),
        data: content,
      );

  Widget _list(EnterpriseAnnouncementPageData page) => ListView(
    children: [
      if (page.items.isEmpty) Center(child: Text(t.common.noData)),
      for (final item in page.items)
        ResourceEntryTile(
          title: item.title,
          subtitle: item.senderDisplayName,
          icon: CupertinoIcons.speaker_2,
          onTap: () => _openDetail(item.messageId),
        ),
      if (page.nextCursor != null && page.nextCursor != _cursor)
        TextButton(
          onPressed: () => setState(() => _cursor = page.nextCursor),
          child: Text(t.enterpriseAnnouncements.nextPage),
        ),
      TextButton(
        onPressed: () {
          _refresh();
          setState(() => _cursor = null);
        },
        child: Text(t.common.buttonRefresh),
      ),
    ],
  );

  Widget _details(EnterpriseAnnouncement item) {
    if (!_readComplete && !_readPending && !_readFailed) {
      _readPending = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _confirmRead(item));
    }
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.regular),
      children: [
        Text(item.title, style: Theme.of(context).textTheme.titleLarge),
        Text(item.senderDisplayName),
        Text(
          MaterialLocalizations.of(context)
              .formatCompactDate(item.deliveredAt.toLocal()),
        ),
        AppSpacing.verticalMedium,
        SelectableText(item.body),
        if (isValidCardUrl(item.url))
          TextButton(
            onPressed: () => openCardUrl(context, item.url),
            child: Text(t.organization.members.viewDetail),
          ),
        if (_readFailed)
          TextButton(
            onPressed: () => setState(() => _readFailed = false),
            child: Text(t.common.buttonRetry),
          ),
      ],
    );
  }

  Future<void> _confirmRead(EnterpriseAnnouncement item) async {
    if (!mounted) return;
    try {
      if (!_matches(ref.read(announcementScopeProvider))) return;
      if (!item.read) {
        await ref
            .read(enterpriseAnnouncementApiProvider)
            .markRead(widget.scope.organizationId, item.messageId);
      }
      if (!mounted || !_matches(ref.read(announcementScopeProvider))) return;
      _readComplete = true;
      final announcement = NotificationAnnouncementRoute(
        organizationId: widget.scope.organizationId,
        messageId: item.messageId,
      );
      await Future.wait([
        ref
            .read(notificationServiceProvider)
            .cancelOrganizationAnnouncement(announcement),
        ref
            .read(announcementNativeRemindersProvider)
            .clearRead(widget.scope.accountKey, announcement),
      ]);
    } on OrganizationApiException catch (error) {
      if (!mounted) return;
      setState(() => _readFailed = true);
      if (error.isUnauthorized || error.isForbidden || error.isNotFound) {
        _refresh();
      }
    } on Exception {
      if (mounted && !_readComplete) setState(() => _readFailed = true);
    } finally {
      _readPending = false;
    }
  }

  void _openDetail(String messageId) {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(t.enterpriseAnnouncements.title)),
          body: EnterpriseAnnouncementsPage(
            scope: widget.scope,
            messageId: messageId,
          ),
        ),
      ),
    );
  }
}
