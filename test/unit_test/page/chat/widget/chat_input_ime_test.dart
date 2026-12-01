import 'package:flutter/foundation.dart' show TargetPlatform;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:imboy/component/chat/mention_provider.dart';
import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/config/env.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/widget/chat_input.dart';
import 'package:imboy/page/chat/widget/chat_input_types.dart';
import 'package:imboy/service/storage.dart';

class _EmptyMentionNotifier extends MentionNotifier {
  @override
  Future<void> loadGroupMembers(String groupId) async {}
}

void main() {
  setUpAll(() async {
    Env.uploadKey = 'test_dummy_upload_key';
    Env.uploadScene = 'test_scene';
    IMBoyCacheManager.debugLogEnabled = false;
    await StorageService.to.setString(Keys.currentUid, 'synthetic_ime_user');
  });

  tearDownAll(() async {
    IMBoyCacheManager.debugLogEnabled = true;
    await StorageService.to.remove(Keys.currentUid);
  });

  for (final type in ['C2C', 'C2G']) {
    testWidgets('$type sends normal IME flags and respects autocorrect choice', (
      tester,
    ) async {
      final height = ValueNotifier<double>(52);
      addTearDown(height.dispose);
      for (final autocorrect in [null, false]) {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              mentionNotifierProvider.overrideWith(_EmptyMentionNotifier.new),
            ],
            child: TranslationProvider(
              child: MaterialApp(
                theme: ThemeData(platform: TargetPlatform.android),
                home: Scaffold(
                  body: ChatInput(
                    type: type,
                    peerId: 'synthetic_ime_peer',
                    composerHeight: height,
                    autocorrect: autocorrect,
                    onSendPressed: (_) async => const ComposerSendReceipt(true),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.pump();
        await tester.showKeyboard(
          find.byKey(const Key('chat_message_input')),
        );
        // Inspect the platform channel configuration, not just widget fields.
        final config = tester.testTextInput.setClientArgs!;
        expect(config['enableSuggestions'], isTrue);
        expect(config['autocorrect'], autocorrect ?? true);
        expect(config['obscureText'], isFalse);
        expect(config['inputType']['name'], 'TextInputType.multiline');
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpAndSettle();
      }
    });
  }
}
