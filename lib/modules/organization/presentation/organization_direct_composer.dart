import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/theme/default/app_spacing.dart';

/// Composer bar of the organization direct conversation page.
class OrganizationDirectComposer extends StatelessWidget {
  const OrganizationDirectComposer({
    super.key,
    required this.input,
    required this.sending,
    required this.onAttach,
    required this.onImage,
    required this.onSend,
  });

  final TextEditingController input;
  final bool sending;
  final VoidCallback onAttach;
  final VoidCallback onImage;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: AppSpacing.allRegular,
        child: Row(
          children: [
            IconButton(
              key: const ValueKey('org-direct-attach'),
              tooltip: context.t.attachmentManager.title,
              icon: const Icon(CupertinoIcons.paperclip),
              onPressed: sending ? null : onAttach,
            ),
            IconButton(
              key: const ValueKey('org-direct-image'),
              tooltip: context.t.chat.image,
              icon: const Icon(CupertinoIcons.photo),
              onPressed: sending ? null : onImage,
            ),
            Expanded(
              child: TextField(
                key: const ValueKey('org-direct-input'),
                controller: input,
                minLines: 1,
                maxLines: 4,
                decoration: const InputDecoration(border: OutlineInputBorder()),
              ),
            ),
            AppSpacing.horizontalSmall,
            CupertinoButton.filled(
              key: const ValueKey('org-direct-send'),
              onPressed: sending ? null : onSend,
              child: Text(
                sending ? context.t.chat.sending : context.t.chat.send,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
