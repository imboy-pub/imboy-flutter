import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/voice_record/voice_widget.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/page/channel/widgets/channel_publish_bar.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/channel_model.dart';
import 'package:imboy/theme/providers/theme_provider.dart';
import 'package:imboy/theme/theme_manager.dart';
import 'package:imboy/utils/chat_draft_keys.dart';

ChannelModel _channel(int id) => ChannelModel(
  id: id,
  name: 'synthetic channel',
  userRole: ChannelUserRole.creator,
  isSubscribed: true,
  creatorId: 1,
  createdAt: DateTime(2024, 1, 1),
  updatedAt: DateTime(2024, 1, 1),
);

class _Publisher extends ChannelDetailNotifier {
  final result = Completer<bool>();
  int calls = 0;
  @override
  ChannelDetailState build() => ChannelDetailState(
    channel: _channel(1001),
    isLoading: false,
    hasMore: false,
  );
  void switchChannel() => state = ChannelDetailState(
    channel: _channel(1002),
    isLoading: false,
    hasMore: false,
  );
  @override
  Future<bool> publishMessage({
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    String? expectedChannelId,
  }) {
    calls++;
    return result.future;
  }
}

class _MissingRecording extends Fake implements File {
  _MissingRecording([this.readGate]);

  final Future<void>? readGate;
  int reads = 0;

  @override
  Future<Uint8List> readAsBytes() async {
    reads++;
    await readGate;
    throw const FileSystemException('recording unavailable');
  }
}

void main() {
  Future<void> mount(
    WidgetTester tester,
    String uid, {
    _Publisher? publisher,
  }) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await StorageService.to.setString(Keys.currentUid, uid);
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          channelDetailProvider.overrideWith(() => publisher ?? _Publisher()),
        ],
        child: TranslationProvider(
          child: MaterialApp(
            builder: AppLoading.init(),
            home: Scaffold(
              bottomNavigationBar: ChannelPublishBar(
                channelId: '1001',
                focusNode: focus,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  String text(WidgetTester tester) => tester
      .widget<TextField>(find.byKey(const Key('composer_text_field')))
      .controller!
      .text;
  Future<void> enter(WidgetTester tester, String value) async {
    await tester.enterText(find.byKey(const Key('composer_text_field')), value);
    await tester.pumpAndSettle();
  }

  setUp(() async => StorageService.to.clear());
  tearDown(() async => StorageService.to.clear());

  Future<void Function(AudioFile?)> openRecorder(
    WidgetTester tester,
    _Publisher publisher,
  ) async {
    final themeContainer = ProviderContainer();
    themeContainer.listen(themeProvider, (_, _) {});
    ThemeManager.instance.setProviderContainer(themeContainer);
    addTearDown(() {
      ThemeManager.instance.dispose();
      themeContainer.dispose();
    });
    await mount(tester, '101', publisher: publisher);
    await tester.tap(find.byKey(const Key('composer_text_field')));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.chat.voice));
    await tester.pumpAndSettle();
    return tester.widget<VoiceWidget>(find.byType(VoiceWidget)).stopRecord!;
  }

  AudioFile recordingFor(File file) => AudioFile(
    file: file,
    duration: const Duration(seconds: 1),
    mimeType: 'audio/mpeg',
    waveform: const [],
  );

  testWidgets(
    'failed recording read shows an error and permits another recording',
    (tester) async {
      final publisher = _Publisher();
      final stopRecord = await openRecorder(tester, publisher);
      final file = _MissingRecording();
      final recording = recordingFor(file);
      stopRecord(recording);
      await tester.pumpAndSettle();
      expect(find.text(t.common.fileOpenFailed), findsOneWidget);
      stopRecord(recording);
      await tester.pumpAndSettle();
      expect(file.reads, 2);
      expect(publisher.calls, 0);
      expect(tester.takeException(), isNull);
      await AppLoading.dismiss(animation: false);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('late recording failure keeps the next channel prompt', (
    tester,
  ) async {
    final publisher = _Publisher();
    final stopRecord = await openRecorder(tester, publisher);
    final readGate = Completer<void>();
    final file = _MissingRecording(readGate.future);
    stopRecord(recordingFor(file));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(file.reads, 1);
    expect(find.text(t.common.loading), findsOneWidget);

    publisher.switchChannel();
    const nextPrompt = 'new channel prompt';
    unawaited(AppLoading.showInfo(nextPrompt));
    await tester.pumpAndSettle();
    expect(find.text(nextPrompt), findsOneWidget);
    readGate.complete();
    await tester.pumpAndSettle();
    expect(find.text(nextPrompt), findsOneWidget);
    expect(find.text(t.common.fileOpenFailed), findsNothing);
    expect(publisher.calls, 0);
    expect(tester.takeException(), isNull);
    await AppLoading.dismiss(animation: false);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('same channel keeps separate account drafts', (tester) async {
    await mount(tester, 'A');
    await enter(tester, 'A draft');
    await mount(tester, 'B');
    expect(text(tester), isEmpty);
    await enter(tester, 'B draft');
    await mount(tester, 'A');
    expect(text(tester), 'A draft');
    await mount(tester, 'B');
    expect(text(tester), 'B draft');
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('legacy ownerless channel draft is ignored', (tester) async {
    await StorageService.to.setString('channel_draft_1001', 'ownerless');
    await mount(tester, 'A');
    expect(text(tester), isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
  });
  testWidgets('missing account never persists channel text', (tester) async {
    await mount(tester, '');
    await enter(tester, 'anonymous');
    await tester.pumpWidget(const SizedBox.shrink());
    expect(
      StorageService.to.getKeys().where((key) => key.contains('draft')),
      isEmpty,
    );
  });
  testWidgets('late publish after account switch cannot reset either account', (
    tester,
  ) async {
    final a = chatDraftKeys('A', 'channel-text', '1001')!.text;
    final b = chatDraftKeys('B', 'channel-text', '1002')!.text;
    await StorageService.to.setString(a, 'A draft');
    final publisher = _Publisher();
    await mount(tester, 'A', publisher: publisher);
    await enter(tester, 'sending A');
    await tester.tap(find.byTooltip(t.common.buttonSend));
    await tester.pump();
    await StorageService.to.setString(Keys.currentUid, 'B');
    await StorageService.to.setString(b, 'B draft');
    await StorageService.to.setString('channel_draft_1002', 'legacy B');
    publisher.switchChannel();
    await tester.pump();
    publisher.result.complete(true);
    await tester.pumpAndSettle();
    expect(StorageService.to.getString(a), 'A draft');
    expect(StorageService.to.getString(b), 'B draft');
    expect(StorageService.to.getString('channel_draft_1002'), 'legacy B');
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('dispose after cleanup cannot recreate A or change B draft', (
    tester,
  ) async {
    await mount(tester, 'A');
    await enter(tester, 'pending A');
    final owner = AccountLocalTaskOwner.capture();
    final a = chatDraftKeys('A', 'channel-text', '1001')!.text;
    final b = chatDraftKeys('B', 'channel-text', '1001')!.text;
    await StorageService.to.setString(Keys.currentUid, 'B');
    await StorageService.to.setString(b, 'B draft');
    final cleanup = AccountLocalTaskRegistry.instance.beginCleanup(owner);
    try {
      await cleanup.stopped;
      await StorageService.to.remove(a);
    } finally {
      cleanup.release();
    }
    await tester.pumpWidget(const SizedBox.shrink());
    expect(StorageService.to.getKeys(), isNot(contains(a)));
    expect(StorageService.to.getString(b), 'B draft');
    await mount(tester, 'A');
    expect(text(tester), isEmpty);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
