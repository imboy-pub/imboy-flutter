import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:imboy/component/chat/enterprise_card_payload.dart';
import 'package:imboy/component/ui/resource_entry_tile.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/workspace_shell/workspace_shell_provider.dart';
import 'package:imboy/store/repository/user_repo_provider.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

import 'enterprise_announcement_api.dart';

typedef AnnouncementScope = ({String accountKey, String organizationId});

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
      ({AnnouncementScope scope, String messageId})
    >(
      (ref, request) => ref
          .watch(enterpriseAnnouncementApiProvider)
          .detail(request.scope.organizationId, request.messageId),
    );

class EnterpriseAnnouncementsPage extends ConsumerStatefulWidget {
  const EnterpriseAnnouncementsPage({
    super.key,
    required this.scope,
    this.messageId,
  });

  final AnnouncementScope scope;
  final String? messageId;

  @override
  ConsumerState<EnterpriseAnnouncementsPage> createState() =>
      _EnterpriseAnnouncementsPageState();
}

class _EnterpriseAnnouncementsPageState
    extends ConsumerState<EnterpriseAnnouncementsPage> {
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
    if (ref.read(announcementScopeProvider) != widget.scope) return;
    final id = widget.messageId;
    if (id != null) {
      ref.invalidate(_detailProvider((scope: widget.scope, messageId: id)));
    } else {
      ref.invalidate(_listProvider((scope: widget.scope, cursor: _cursor)));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.scope.accountKey.isEmpty ||
        widget.scope.organizationId.isEmpty ||
        ref.watch(announcementScopeProvider) != widget.scope) {
      return const SizedBox.shrink();
    }
    final messageId = widget.messageId;
    if (messageId != null) {
      final data = ref.watch(
        _detailProvider((scope: widget.scope, messageId: messageId)),
      );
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

  Widget _details(EnterpriseAnnouncement item) => ListView(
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
    ],
  );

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
