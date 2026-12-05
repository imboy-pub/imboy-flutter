import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/upload/business_attachment_recovery_button.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/channel_compose_page.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/utils/chat_draft_keys.dart';
import 'package:imboy/store/model/channel_model.dart';

class _PendingPublisher extends ChannelDetailNotifier {
  final result = Completer<bool>();
  int calls = 0;
  void switchChannel() => state = ChannelDetailState(
    channel: ChannelModel(
      id: 995502,
      name: 'other',
      creatorId: 1,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    ),
  );
  @override
  ChannelDetailState build() => ChannelDetailState(
    channel: ChannelModel(
      id: 995501,
      name: 'test',
      creatorId: 1,
      createdAt: DateTime.utc(2026),
      updatedAt: DateTime.utc(2026),
    ),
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

class _ColdChannel extends _PendingPublisher {
  _ColdChannel(this.role);
  final ChannelUserRole role;
  final requested = <String>[];

  @override
  ChannelDetailState build() => const ChannelDetailState();

  @override
  Future<void> loadChannel(String channelId) async {
    requested.add(channelId);
    final detail = super.build();
    state = detail.copyWith(channel: detail.channel!.copyWith(userRole: role));
  }
}

void main() {
  Future<void> mount(
    WidgetTester tester,
    String uid, {
    _PendingPublisher? publisher,
    String composeLocation = '/compose',
  }) async {
    await tester.pumpWidget(const SizedBox.shrink());
    await StorageService.to.setString(Keys.currentUid, uid);
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => const Scaffold()),
        GoRoute(
          path: '/compose',
          builder: (_, _) => const ChannelComposePage(channelId: '995501'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          if (publisher != null)
            channelDetailProvider.overrideWith(() => publisher),
        ],
        child: TranslationProvider(
          child: MaterialApp.router(
            routerConfig: router,
            builder: AppLoading.init(),
          ),
        ),
      ),
    );
    router.push<void>(composeLocation);
    await tester.pumpAndSettle();
  }

  Future<void> enter(WidgetTester tester, String title, String body) async {
    await tester.enterText(find.byType(TextField).first, title);
    await tester.enterText(find.byType(TextField).last, body);
    await tester.pump();
  }

  List<String> text(WidgetTester tester) => tester
      .widgetList<TextField>(find.byType(TextField))
      .map((field) => field.controller!.text)
      .toList();

  setUp(() async => StorageService.to.clear());
  tearDown(() async => StorageService.to.clear());

  for (final role in [ChannelUserRole.creator, ChannelUserRole.none]) {
    testWidgets('cold recovery loads route channel and checks $role', (
      tester,
    ) async {
      final publisher = _ColdChannel(role);
      await mount(
        tester,
        '1001',
        publisher: publisher,
        composeLocation: '/compose?upload_recovery_task=owned-task',
      );
      expect(publisher.requested, ['995501']);
      final button = tester.widget<BusinessAttachmentRecoveryButton>(
        find.byType(BusinessAttachmentRecoveryButton),
      );
      expect(button.scopeRef, '995501');
      expect(button.enabled, role.canPublish);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }

  testWidgets('same channel preserves separate account titles and bodies', (
    tester,
  ) async {
    await mount(tester, '1001');
    await enter(tester, 'A title', 'A body');
    await mount(tester, '1002');
    expect(text(tester), ['', '']);
    await enter(tester, 'B title', 'B body');
    await mount(tester, '1001');
    expect(text(tester), ['A title', 'A body']);
    await mount(tester, '1002');
    expect(text(tester), ['B title', 'B body']);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('legacy ownerless article is not restored', (tester) async {
    await StorageService.to.setString(
      'channel_compose_draft_995501',
      'ownerless',
    );
    await mount(tester, '1001');
    expect(text(tester), ['', '']);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('missing UID never persists article text', (tester) async {
    await mount(tester, '');
    await enter(tester, 'anonymous title', 'anonymous body');
    await tester.pumpWidget(const SizedBox.shrink());
    expect(
      StorageService.to.getKeys().where((key) => key.contains('draft')),
      isEmpty,
    );
  });

  testWidgets(
    'dispose after account cleanup cannot recreate the article draft',
    (tester) async {
      await mount(tester, '1001');
      await enter(tester, 'pending A title', 'pending A body');
      final owner = AccountLocalTaskOwner.capture();
      final a = chatDraftKeys('1001', 'channel-compose', '995501')!.text;
      final b = chatDraftKeys('1002', 'channel-compose', '995501')!.text;
      await StorageService.to.setString(Keys.currentUid, '1002');
      await StorageService.to.setString(
        b,
        '{"title":"B title","body":"B body"}',
      );
      final cleanup = AccountLocalTaskRegistry.instance.beginCleanup(owner);
      try {
        await cleanup.stopped;
        await StorageService.to.remove(a);
      } finally {
        cleanup.release();
      }
      await mount(tester, '1002');
      expect(text(tester), ['B title', 'B body']);
      expect(StorageService.to.getKeys(), isNot(contains(a)));
      await mount(tester, '1001');
      expect(text(tester), ['', '']);
      await tester.pumpWidget(const SizedBox.shrink());
    },
  );

  testWidgets('late publish after account switch cannot reset either account', (
    tester,
  ) async {
    final a = chatDraftKeys('1001', 'channel-compose', '995501')!.text;
    final b = chatDraftKeys('1002', 'channel-compose', '995501')!.text;
    await StorageService.to.setString(a, '{"title":"A title","body":"A body"}');
    final publisher = _PendingPublisher();
    await mount(tester, '1001', publisher: publisher);
    await enter(tester, 'A title', 'A body');
    await tester.tap(find.widgetWithText(CupertinoButton, t.channel.publish));
    await tester.pump();
    await StorageService.to.setString(Keys.currentUid, '1002');
    await StorageService.to.setString(b, '{"title":"B title","body":"B body"}');
    publisher.result.complete(true);
    await tester.pumpAndSettle();
    expect(StorageService.to.getString(a), contains('A body'));
    expect(StorageService.to.getString(b), contains('B body'));
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('共享详情切到其他频道时图文发布入口不可用', (tester) async {
    final publisher = _PendingPublisher();
    await mount(tester, '1001', publisher: publisher);
    await enter(tester, 'title', 'body');
    publisher.switchChannel();
    await tester.pump();
    final button = tester.widget<CupertinoButton>(
      find.widgetWithText(CupertinoButton, t.channel.publish),
    );
    expect(button.onPressed, isNull);
    expect(text(tester), ['title', 'body']);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('切换账号后相同频道的旧图文草稿不会发出', (tester) async {
    final publisher = _PendingPublisher();
    await mount(tester, '1001', publisher: publisher);
    await enter(tester, 'title', 'body');
    await StorageService.to.setString(Keys.currentUid, '1002');
    await tester.tap(find.widgetWithText(CupertinoButton, t.channel.publish));
    await tester.pump();
    expect(publisher.calls, 0);
    expect(text(tester), ['title', 'body']);
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
