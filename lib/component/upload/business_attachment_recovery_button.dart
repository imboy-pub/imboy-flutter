import 'dart:io';
import 'dart:typed_data';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/upload/resumable_attachment_uploader.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/store/api/attachment_api.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';
import 'package:imboy/store/repository/user_repo_local.dart';
import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';

class BusinessAttachmentRecoveryButton extends StatefulWidget {
  const BusinessAttachmentRecoveryButton({
    super.key,
    required this.surface,
    this.scopeRef,
    this.enabled = true,
    required this.onRecovered,
  });

  final AttachmentRecoverySurface surface;
  final String? scopeRef;
  final bool enabled;
  final void Function(RecoveredBusinessAttachment) onRecovered;

  @override
  State<BusinessAttachmentRecoveryButton> createState() =>
      _BusinessAttachmentRecoveryButtonState();
}

class _BusinessAttachmentRecoveryButtonState
    extends State<BusinessAttachmentRecoveryButton> {
  bool _busy = false;
  String? _recovered;

  static Future<Uint8List?> _pickSource() async {
    final result = await FilePicker.pickFiles();
    if (result.length != 1) return null;
    final path = result.single.path;
    if (path == null) throw StateError('selected file path unavailable');
    final file = File(path);
    final size = await file.length();
    if (size <= 0 || size > AttachmentApi.maxUploadBytes) {
      throw BusinessRecoverySourceError.mismatch;
    }
    return file.readAsBytes();
  }

  Future<void> _recover(String taskId) async {
    if (_busy || !widget.enabled) return;
    final actor = UserRepoLocal.to;
    final uid = actor.currentUid;
    final generation = actor.sessionGeneration;
    final surface = widget.surface;
    final scopeRef = widget.scopeRef;
    final route = ModalRoute.of(context);
    final strings = context.t.common;
    bool isCurrent() =>
        mounted &&
        route?.isCurrent == true &&
        widget.enabled &&
        widget.surface == surface &&
        widget.scopeRef == scopeRef &&
        actor.currentUid == uid &&
        actor.isCurrentSession(generation) &&
        !actor.isAuthTransitioning;
    if (uid.isEmpty || !isCurrent()) return;
    setState(() => _busy = true);
    try {
      final recovered =
          await ResumableAttachmentUploader(
            encrypt: false,
            requireCurrent: () {
              if (!isCurrent()) {
                throw StateError('upload recovery page changed');
              }
            },
          ).recoverBusinessAttachment(
            taskId: taskId,
            userId: uid,
            surface: surface,
            scopeRef: scopeRef,
            pickSource: _pickSource,
          );
      if (!isCurrent()) return;
      widget.onRecovered(recovered);
      setState(() => _recovered = taskId);
    } on BusinessRecoverySourceError catch (error) {
      if (!isCurrent()) return;
      switch (error) {
        case BusinessRecoverySourceError.mismatch:
          AppLoading.showError(
            '${strings.legacyUploadRecoveryMismatch} '
            '${strings.attachmentRecoveryReselect}',
          );
        case BusinessRecoverySourceError.cacheLost:
          AppLoading.showError(strings.attachmentRecoveryReselect);
        case BusinessRecoverySourceError.cancelled:
          break;
      }
    } on Object {
      if (isCurrent()) {
        AppLoading.showError(strings.attachmentRecoveryUnavailable);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final router = GoRouter.maybeOf(context);
    final route = ModalRoute.of(context);
    if (router == null || route == null || route.settings is! Page) {
      return const SizedBox.shrink();
    }
    final taskId = GoRouterState.of(context)
        .uri
        .queryParameters['upload_recovery_task'];
    if (taskId == null || taskId.isEmpty || _recovered == taskId) {
      return const SizedBox.shrink();
    }
    return CupertinoButton(
      onPressed: _busy || !widget.enabled ? null : () => _recover(taskId),
      child: Text(
        _busy
            ? context.t.common.uploading
            : context.t.common.attachmentRecoveryContinue,
      ),
    );
  }
}

Future<SettleAttachmentRecoveryDispatch> reserveRecoveredAttachmentDispatch({
  required AttachmentRecoverySurface surface,
  required String? scopeRef,
  required Iterable<String> keys,
  required bool Function() isCurrent,
  String? requestId,
}) {
  final actor = UserRepoLocal.to;
  final uid = actor.currentUid;
  final generation = actor.sessionGeneration;
  return AttachmentUploadTaskRepo().reserveRecoveryDispatch(
    userId: uid,
    surface: surface,
    scopeRef: scopeRef,
    keys: keys,
    requestId: requestId,
    isCurrent: () =>
        isCurrent() &&
        uid.isNotEmpty &&
        actor.currentUid == uid &&
        actor.isCurrentSession(generation) &&
        !actor.isAuthTransitioning,
  );
}

Future<void> settleRecoveredAttachmentSubmission(
  SettleAttachmentRecoveryDispatch? settle,
) async {
  try {
    await settle?.call(submitted: true);
  } on Object {
    // Publishing already succeeded; a missing local receipt must not fail it.
  }
}
