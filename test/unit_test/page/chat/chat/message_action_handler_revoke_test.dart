import 'package:shared_preferences/shared_preferences.dart';
import 'package:imboy/service/storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/chat/message_action_handler.dart';
import 'package:imboy/page/chat/widget/chat_input.dart';
import 'package:imboy/store/model/conversation_model.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
  });

  for (final status in [
    MessageStatus.error,
    MessageStatus.sending,
    MessageStatus.sent,
  ]) {
    testWidgets(
      'delete for everyone never applies revoke expiry to $status and keeps the route',
      (tester) async {
        final conversation = ConversationModel(
          id: 1,
          peerId: '200',
          avatar: '',
          title: '',
          subtitle: '',
          type: 'C2C',
          msgType: 'text',
          unreadNum: 0,
        );
        final message = ImageMessage(
          id: 'original',
          authorId: '100',
          source: 'local.png',
          status: status,
          createdAt: DateTime.now().subtract(const Duration(minutes: 3)),
        );
        await tester.pumpWidget(
          ProviderScope(
            child: TranslationProvider(
              child: MaterialApp(
                builder: AppLoading.init(),
                home: Builder(
                  builder: (context) => TextButton(
                    onPressed: () => Navigator.of(context).push<void>(
                      MaterialPageRoute(
                        builder: (_) => Consumer(
                          builder: (context, ref, _) {
                            final handler = MessageActionHandler(
                              type: 'C2C',
                              peerId: '200',
                              conversation: conversation,
                              ref: ref,
                              chatInputKey: GlobalKey<ChatInputState>(),
                              onEditingMessageIdChanged: (_) {},
                            );
                            return Scaffold(
                              body: TextButton(
                                onPressed: () => handler
                                    .deleteMessageForEveryone(context, message),
                                child: const Text('delete for everyone'),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    child: const Text('open chat'),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('open chat'));
        await tester.pumpAndSettle();
        await tester.tap(find.text('delete for everyone'));
        await tester.pumpAndSettle();
        expect(find.text('delete for everyone'), findsOneWidget);
        expect(find.text('open chat'), findsNothing);
        expect(find.text(t.common.revokeExpired), findsNothing);
        if (status == MessageStatus.sent) {
          // A stale menu from a previous session must not send any action.
          expect(
            find.text(t.common.deleteFailedPleaseTryAgain),
            findsOneWidget,
          );
        }
        if (status == MessageStatus.error) {
          expect(find.text(t.common.sendFailed), findsOneWidget);
        }
        await tester.pump(const Duration(seconds: 4));
        await tester.pumpWidget(const SizedBox.shrink());
      },
    );
  }
}
