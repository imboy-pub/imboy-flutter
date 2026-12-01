import 'package:flutter/widgets.dart';

import 'package:imboy/component/ui/app_back_scope.dart';

/// Back dismisses an active chat layer before leaving the conversation.
/// Input height includes safe areas, quotes and multiline drafts, so only the
/// composer's keyboard/panel state may prevent the route from popping.
class ChatBackScope extends StatelessWidget {
  const ChatBackScope({
    super.key,
    required this.inputLayerExpanded,
    required this.galleryVisible,
    required this.multiSelectActive,
    required this.hidePanels,
    required this.exitMultiSelect,
    required this.child,
  });

  final bool inputLayerExpanded;
  final bool galleryVisible;
  final bool multiSelectActive;
  final VoidCallback hidePanels;
  final VoidCallback exitMultiSelect;
  final Widget child;

  @override
  Widget build(BuildContext context) => AppBackScope<void>(
    canPop: !galleryVisible && !inputLayerExpanded && !multiSelectActive,
    edgeGestureEnabled: !galleryVisible,
    onPopInvokedWithResult: (didPop, _) {
      if (didPop) return;
      if (multiSelectActive) {
        exitMultiSelect();
      } else if (!galleryVisible && inputLayerExpanded) {
        hidePanels();
      }
    },
    child: child,
  );
}
