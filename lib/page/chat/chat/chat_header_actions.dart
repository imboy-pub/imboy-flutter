import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'package:imboy/i18n/strings.g.dart';

import 'attachment_handler.dart';

/// Chat header actions share the page's captured account/session ownership.
List<Widget> buildChatHeaderActions({
  required int ownerGeneration,
  required bool Function() isCurrent,
  required VoidCallback onSettings,
  required Color color,
}) => [
  _FailedUploadRecoveryAction(
    ownerGeneration: ownerGeneration,
    isCurrent: isCurrent,
    color: color,
  ),
  IconButton(
    onPressed: onSettings,
    icon: Icon(CupertinoIcons.ellipsis, color: color),
    tooltip: t.common.chatSettings,
  ),
];

class _FailedUploadRecoveryAction extends StatefulWidget {
  const _FailedUploadRecoveryAction({
    required this.ownerGeneration,
    required this.isCurrent,
    required this.color,
  });

  final int ownerGeneration;
  final bool Function() isCurrent;
  final Color color;

  @override
  State<_FailedUploadRecoveryAction> createState() =>
      _FailedUploadRecoveryActionState();
}

class _FailedUploadRecoveryActionState
    extends State<_FailedUploadRecoveryAction> {
  bool _opening = false;

  Future<void> _open() async {
    if (_opening || !widget.isCurrent()) return;
    _opening = true;
    try {
      await ChatAttachmentHandler.showFailedUploads(
        context,
        ownerGeneration: widget.ownerGeneration,
        isCurrent: widget.isCurrent,
      );
    } finally {
      _opening = false;
    }
  }

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: _open,
    icon: Icon(CupertinoIcons.exclamationmark_circle, color: widget.color),
    tooltip: t.common.legacyUploadRecoveryTitle,
  );
}
