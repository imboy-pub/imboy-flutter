import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as chat_ui;
import 'package:flutter_test/flutter_test.dart';
import 'package:flyer_chat_text_message/flyer_chat_text_message.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/chat/chat_ui_media_builders.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('production text builder preserves the four source variants', (
    tester,
  ) async {
    final controller = InMemoryChatController(
      messages: const [
        TextMessage(id: 'direct', authorId: 'member', text: 'Direct message'),
        TextMessage(
          id: 'system',
          authorId: 'system',
          text: 'System message',
          metadata: {
            'origin': {
              'kind': 'integration_system',
              'integration_system_id': '42001',
              'sender_kind': 'system',
              'system_display_name': 'Registered OA',
            },
          },
        ),
        TextMessage(
          id: 'application',
          authorId: 'application',
          text: 'Application message',
          metadata: {
            'origin': {
              'kind': 'enterprise_application',
              'application_id': '42002',
              'sender_kind': 'application',
            },
          },
        ),
        TextMessage(
          id: 'delegated',
          authorId: 'member',
          text: 'Delegated message',
          metadata: {
            'origin': {
              'kind': 'enterprise_application',
              'application_id': '42002',
              'sender_kind': 'human',
              'sender_user_id': '42003',
            },
          },
        ),
      ],
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: chat_ui.Chat(
            currentUserId: 'viewer',
            chatController: controller,
            resolveUser: (id) async => User(id: id, name: id),
            builders: Builders(
              textMessageBuilder:
                  (
                    context,
                    message,
                    index, {
                    required isSentByMe,
                    groupStatus,
                  }) => chatUiTextMessageBuilder(
                    context,
                    message,
                    index,
                    isSentByMe: isSentByMe,
                    activeNames: const {},
                  ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(FlyerChatTextMessage), findsNWidgets(4));
    expect(find.text('Direct message'), findsOneWidget);
    expect(
      find.text('${t.enterpriseApp.badgeSystemSent} · Registered OA'),
      findsOneWidget,
    );
    expect(find.text(t.enterpriseApp.badgeAppDelegated), findsOneWidget);
    expect(find.text(t.enterpriseApp.badgeHumanDelegated), findsOneWidget);
    expect(find.text(t.enterpriseOa.markerNoE2ee), findsNWidgets(3));
  });
}
