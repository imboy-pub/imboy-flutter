import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';

import 'package:imboy/modules/organization/domain/organization_direct_message_item.dart';
import 'package:imboy/theme/default/app_colors.dart';
import 'package:imboy/theme/default/app_spacing.dart';
import 'package:imboy/theme/default/font_types.dart';

/// One message bubble of the organization direct conversation list.
class OrganizationDirectMessageBubble extends StatelessWidget {
  const OrganizationDirectMessageBubble({
    super.key,
    required this.item,
    required this.brightness,
    this.onRetry,
  });

  final OrganizationDirectMessageItem item;
  final Brightness brightness;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: item.mine ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        key: ValueKey('org-direct-msg-${item.id}'),
        onTap: onRetry ?? item.openAttachment,
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: AppSpacing.allSmall,
          decoration: BoxDecoration(
            color: item.mine
                ? AppColors.primary
                : (brightness == Brightness.dark
                      ? AppColors.darkSurface
                      : AppColors.lightSurface),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            item.text,
            style: context.textStyle(
              FontSizeType.body,
              color: item.mine
                  ? AppColors.onPrimary
                  : AppColors.getTextColor(brightness),
            ),
          ),
        ),
      ),
    );
  }
}
