import 'package:imboy/i18n/strings.g.dart';
import 'package:material_ui/material_ui.dart';

/// SEC-10b：登录成功后展示服务端下发的企业通知。
/// 返回 true 表示用户选择“查看企业”，由调用方决定导航。
Future<bool> showEnterpriseNotices(
  BuildContext context,
  List<Map<String, dynamic>> notices,
) async {
  if (notices.isEmpty) return false;
  final titles = notices
      .map((n) => (n['title'] ?? '').toString())
      .where((s) => s.isNotEmpty)
      .toList(growable: false);
  final bodies = notices
      .map((n) => (n['body'] ?? '').toString())
      .where((s) => s.isNotEmpty)
      .toList(growable: false);
  final view = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      title: Text(
        titles.isEmpty
            ? t.organization.experienceUi.enterpriseSpaces
            : titles.join('\n'),
      ),
      content: SingleChildScrollView(child: Text(bodies.join('\n\n'))),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(t.organization.experienceUi.enterpriseSpaces),
        ),
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(false),
          child: Text(t.common.buttonOk),
        ),
      ],
    ),
  );
  return view == true;
}
