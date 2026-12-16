import 'package:imboy/store/model/message_model.dart';

/// One row of the organization direct conversation list, merged from the
/// server history and the locally persisted table.
class OrganizationDirectMessageItem {
  const OrganizationDirectMessageItem({
    required this.id,
    required this.mine,
    required this.createdAt,
    required this.text,
    this.failed = false,
    this.pending,
    this.openAttachment,
  });

  final String id;
  final bool mine;
  final int createdAt;
  final String text;
  final bool failed;
  final MessageModel? pending;
  final void Function()? openAttachment;
}
