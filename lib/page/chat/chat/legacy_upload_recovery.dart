import 'dart:async' show unawaited;
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoButton;
import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/ui/flat_list_tile.dart';
import 'package:imboy/config/routes.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';
import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';
import 'package:imboy/store/repository/channel_repo_sqlite.dart';
import 'package:imboy/store/repository/conversation_repo_sqlite.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';

/// Only the original plaintext may be selected for a legacy upload retry.
bool matchesLegacyUpload(AttachmentUploadTask task, Uint8List bytes) =>
    bytes.length == task.plainSize &&
    sha256.convert(bytes).toString() == task.plainSha256;

/// UP-02：匹配重选沿用原消息锚点（消息标识不换新）；无锚点时返回 null，
/// 调用方按新消息路径处理。
String? legacyReselectMessageId(AttachmentUploadTask? task) =>
    (task?.anchorMsgId?.isNotEmpty ?? false) ? task!.anchorMsgId : null;

enum LegacyUploadRecoveryKind {
  directChat,
  groupChat,
  channel,
  moment,
  profile,
  unknown,
}

class LegacyUploadRecoveryEntry {
  const LegacyUploadRecoveryEntry({
    required this.task,
    required this.kind,
    required this.title,
    required this.route,
    this.peerId,
    this.chatType,
  });

  final AttachmentUploadTask task;
  final LegacyUploadRecoveryKind kind;
  final String title;
  final String? route;
  final String? peerId;
  final String? chatType;

  LegacyUploadRecoveryEntry copyWith({String? title}) =>
      LegacyUploadRecoveryEntry(
        task: task,
        kind: kind,
        title: title ?? this.title,
        route: route,
        peerId: peerId,
        chatType: chatType,
      );
}

/// Resolve a durable task to the business surface that owns it.
///
/// Chat rows already carry peer/type/message identity in business_intent.
/// Non-chat rows need a verified source; shared scope fields are ambiguous.
LegacyUploadRecoveryEntry legacyUploadRecoveryEntryFor(
  AttachmentUploadTask task,
) {
  Map<String, dynamic>? intent;
  final raw = task.businessIntent;
  if (raw != null) {
    try {
      intent = jsonDecode(raw) as Map<String, dynamic>;
    } on Object {
      intent = null;
    }
  }

  final peerId = intent?['peer_id']?.toString() ?? '';
  final chatType = intent?['chat_type']?.toString().toLowerCase() ?? '';
  if (peerId.isNotEmpty && {'c2c', 'c2g', 'c2s'}.contains(chatType)) {
    final messageId = task.anchorMsgId?.isNotEmpty == true
        ? task.anchorMsgId!
        : intent?['message_id']?.toString() ?? '';
    final query = <String, String>{'type': chatType.toUpperCase()};
    final requiresConfirmation = task.hasVerifiedChatRecoveryIdentity;
    if (requiresConfirmation) {
      if (task.stage != AttachmentUploadStage.abandoned) {
        query['upload_recovery_task'] = task.id;
      }
    } else if (messageId.isNotEmpty) {
      query['msg_id'] = messageId;
    }
    final queryString = Uri(queryParameters: query).query;
    return LegacyUploadRecoveryEntry(
      task: task,
      kind: chatType == 'c2g'
          ? LegacyUploadRecoveryKind.groupChat
          : LegacyUploadRecoveryKind.directChat,
      title: chatType == 'c2g' ? t.chat.groupChat : t.chat.chatMessage,
      route: '/chat/${Uri.encodeComponent(peerId)}?$queryString',
      peerId: peerId,
      chatType: chatType,
    );
  }

  if (task.scope == 'channel' || task.scope == 'moment') {
    final channel = task.scope == 'channel';
    final origin = AttachmentRecoveryOrigin.decode(task.recoveryOrigin);
    final scopeRef = task.scopeRef;
    final valid =
        origin?.surface.scope == task.scope &&
        (channel ? scopeRef?.isNotEmpty == true : scopeRef == null);
    final canResume =
        task.stage != AttachmentUploadStage.abandoned &&
        !isAttachmentRecoveryDispatching(task.lastError);
    final base = channel
        ? '/channel/${Uri.encodeComponent(scopeRef ?? '')}'
        : AppRoutes.momentCreate;
    final suffix = switch (origin?.surface) {
      AttachmentRecoverySurface.channelCompose => '/compose',
      AttachmentRecoverySurface.channelEdit => '/edit',
      _ => '',
    };
    return LegacyUploadRecoveryEntry(
      task: task,
      kind: channel
          ? LegacyUploadRecoveryKind.channel
          : LegacyUploadRecoveryKind.moment,
      title: switch (origin?.surface) {
        AttachmentRecoverySurface.channelCompose => t.channel.writeArticle,
        AttachmentRecoverySurface.channelEdit => t.channel.editChannel,
        AttachmentRecoverySurface.channelPublish => t.channel.publish,
        _ => channel ? t.channel.title : t.discovery.moments,
      },
      route: !valid
          ? null
          : canResume
          ? '$base$suffix?${Uri(queryParameters: {'upload_recovery_task': task.id}).query}'
          : isAttachmentRecoveryDispatching(task.lastError)
          ? switch (origin?.surface) {
              AttachmentRecoverySurface.momentCreate => AppRoutes.momentFeed,
              AttachmentRecoverySurface.channelCompose => base,
              _ => '$base$suffix',
            }
          : '$base$suffix',
    );
  }

  final profileSurface = AttachmentRecoveryOrigin.decode(task.recoveryOrigin)
      ?.surface;
  if (task.scope == 'public' &&
      task.scopeRef == null &&
      task.businessIntent == null &&
      profileSurface?.profileField != null) {
    final canResume =
        task.stage != AttachmentUploadStage.abandoned &&
        !isAttachmentRecoveryDispatching(task.lastError);
    final query = Uri(
      queryParameters: {
        'upload_recovery_task': task.id,
        'upload_recovery_surface': profileSurface!.name,
      },
    ).query;
    return LegacyUploadRecoveryEntry(
      task: task,
      kind: LegacyUploadRecoveryKind.profile,
      title: profileSurface == AttachmentRecoverySurface.profileAvatar
          ? t.account.avatar
          : t.common.personalBackground,
      route: canResume
          ? '/personal_info/profile?$query'
          : '/personal_info/profile',
    );
  }
  return LegacyUploadRecoveryEntry(
    task: task,
    kind: LegacyUploadRecoveryKind.unknown,
    title: t.common.legacyUploadRecoveryTitle,
    route: null,
  );
}

final Set<String> _presentedRecoveryTaskIds = <String>{};

Future<LegacyUploadRecoveryEntry> _resolveRecoveryEntry(
  AttachmentUploadTask task,
) async {
  final entry = legacyUploadRecoveryEntryFor(task);
  try {
    if (entry.peerId != null && entry.chatType != null) {
      final conversation = await ConversationRepo().findByPeerId(
        entry.chatType!.toUpperCase(),
        entry.peerId!,
      );
      final name = conversation?.displayTitle.trim() ?? '';
      if (name.isNotEmpty) {
        return entry.copyWith(title: '${entry.title} · $name');
      }
    } else if (entry.kind == LegacyUploadRecoveryKind.channel &&
        task.scopeRef != null) {
      final channel = await ChannelRepo().getChannel(task.scopeRef!);
      final name = channel?.name.trim() ?? '';
      if (name.isNotEmpty) {
        return entry.copyWith(title: '${entry.title} · $name');
      }
    }
  } on Object {
    // A missing local title must not block navigation to a known destination.
  }
  if (entry.peerId != null) {
    return entry.copyWith(title: '${entry.title} · ${entry.peerId}');
  }
  if (entry.kind == LegacyUploadRecoveryKind.channel && task.scopeRef != null) {
    return entry.copyWith(title: '${entry.title} · ${task.scopeRef}');
  }
  return entry;
}

/// Present failed uploads from other conversations/surfaces without a blocking
/// global error overlay. Selecting a row returns to its original business page.
/// Manual entry points pass onlyUnseen: false to include dismissed tasks.
Future<bool> showLegacyUploadRecoveryInbox(
  BuildContext context,
  List<AttachmentUploadTask> tasks, {
  bool Function()? isCurrent,
  bool onlyUnseen = true,
}) async {
  final visibleTasks = tasks
      .where(
        (task) =>
            !onlyUnseen ||
            !_presentedRecoveryTaskIds.contains('${task.userId}:${task.id}'),
      )
      .toList();
  if (visibleTasks.isEmpty && onlyUnseen) return false;

  final entries = await Future.wait(visibleTasks.map(_resolveRecoveryEntry));
  if (!context.mounted || (isCurrent != null && !isCurrent())) return false;
  final selectedEntry = await showModalBottomSheet<LegacyUploadRecoveryEntry>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (sheetContext) => SizedBox(
      height: MediaQuery.sizeOf(sheetContext).height * 0.62,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.regular,
              AppSpacing.large,
              AppSpacing.regular,
              AppSpacing.small,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.common.legacyUploadRecoveryTitle,
                  style: Theme.of(sheetContext).textTheme.titleLarge,
                ),
                if (entries.isEmpty) ...[
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    t.common.noData,
                    style: Theme.of(sheetContext).textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: entries.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final entry = entries[index];
                final updated = DateTime.fromMillisecondsSinceEpoch(
                  entry.task.updatedAt,
                ).toLocal();
                final stamp =
                    '${updated.month.toString().padLeft(2, '0')}/'
                    '${updated.day.toString().padLeft(2, '0')} '
                    '${updated.hour.toString().padLeft(2, '0')}:'
                    '${updated.minute.toString().padLeft(2, '0')}';
                final status = switch (entry) {
                  _
                      when isAttachmentRecoveryDispatching(
                        entry.task.lastError,
                      ) =>
                    t.common.attachmentRecoveryCheckSubmission,
                  _
                      when entry.route == null &&
                          entry.kind == LegacyUploadRecoveryKind.channel =>
                    '${t.common.attachmentRecoveryUnavailable}\n'
                        '${t.common.attachmentRecoveryCheckSubmission}\n'
                        '${t.common.attachmentRecoveryReselect}',
                  _ when entry.route == null =>
                    t.common.attachmentRecoveryUnavailable,
                  _
                      when entry.task.stage ==
                              AttachmentUploadStage.abandoned &&
                          (entry.kind == LegacyUploadRecoveryKind.channel ||
                              entry.kind == LegacyUploadRecoveryKind.moment ||
                              entry.kind == LegacyUploadRecoveryKind.profile) =>
                    t.common.attachmentRecoveryReselect,
                  _
                      when entry.task.lastError ==
                              'upload cache lost; new task and key required' ||
                          entry.task.lastError ==
                              'cipher material lost; new task and key required' ||
                          entry.task.lastError ==
                              'upload session rejected; new task required' =>
                    t.common.attachmentRecoveryReselect,
                  _ => stamp,
                };
                return FlatListTile(
                  title: Text(entry.title),
                  subtitle: Text('${entry.task.fileName} · $status'),
                  onTap: entry.route == null
                      ? null
                      : () => Navigator.of(sheetContext).pop(entry),
                  trailing: entry.route == null
                      ? null
                      : Text(
                          t.common.details,
                          style: TextStyle(
                            color: AppColors.getIosBlue(
                              Theme.of(sheetContext).brightness,
                            ),
                          ),
                        ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: CupertinoButton(
              onPressed: () => Navigator.of(sheetContext).pop(),
              child: Text(t.common.cancel),
            ),
          ),
        ],
      ),
    ),
  );

  if (!context.mounted || (isCurrent != null && !isCurrent())) {
    return false;
  }
  if (selectedEntry == null) {
    _presentedRecoveryTaskIds.addAll(
      visibleTasks.map((task) => '${task.userId}:${task.id}'),
    );
    return false;
  }
  _presentedRecoveryTaskIds.add(
    '${selectedEntry.task.userId}:${selectedEntry.task.id}',
  );
  unawaited(context.push(selectedEntry.route!));
  return true;
}

/// 原记录保留；用户核对后可主动选择文件发起新消息。
Future<void> showLegacyUploadRecovery(
  BuildContext context,
  AttachmentUploadTask task, {
  required bool outboxMayExist,
  required Future<void> Function() selectAndSend,
}) async {
  final select = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text(t.common.legacyUploadRecoveryTitle),
      content: Text(
        outboxMayExist
            ? t.common.legacyUploadOutboxCheck
            : '${t.common.legacyUploadRecoveryBody}\n${task.fileName}',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(t.common.cancel),
        ),
        if (!outboxMayExist)
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(t.common.legacyUploadSelectOriginal),
          ),
      ],
    ),
  );
  if (select != true || !context.mounted) return;
  try {
    await selectAndSend();
  } on LegacyOutboxConflict {
    if (context.mounted) AppLoading.showError(t.common.legacyUploadOutboxCheck);
  } on Object {
    if (context.mounted) AppLoading.showError(t.common.uploadFailed);
  }
}

Future<bool> confirmChatAttachmentAction(
  BuildContext context,
  String label,
  String name,
) async =>
    await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(label),
        content: Text(name),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.t.common.buttonCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(label),
          ),
        ],
      ),
    ) ??
    false;
