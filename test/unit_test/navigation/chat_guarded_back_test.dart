import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/image_gallery/image_gallery.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/chat/chat_back_handler.dart';
import 'package:imboy/page/chat/widget/chat_input.dart';
import 'package:imboy/page/chat/widget/chat_input_height_listener.dart';
import 'package:imboy/page/chat/widget/chat_input_types.dart';

class _ChatHost extends StatefulWidget {
  const _ChatHost({super.key, this.gallery = false, this.multiSelect = false});
  final bool gallery;
  final bool multiSelect;
  @override
  State<_ChatHost> createState() => _ChatHostState();
}

class _ChatHostState extends State<_ChatHost> {
  final _images = PageController();
  late bool gallery = widget.gallery;
  late bool multiSelect = widget.multiSelect;
  var panels = true;
  var hides = 0;
  var closes = 0;
  var exits = 0;
  @override
  void dispose() {
    _images.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ChatBackScope(
    inputLayerExpanded: panels,
    galleryVisible: gallery,
    multiSelectActive: multiSelect,
    hidePanels: () => setState(() {
      hides++;
      panels = false;
    }),
    exitMultiSelect: () => setState(() {
      exits++;
      multiSelect = false;
    }),
    child: Scaffold(
      body: Stack(
        children: [
          const Center(child: Text('chat host')),
          if (gallery)
            IMBoyImageGallery(
              images: const [PreviewImage(id: 'one', uri: '')],
              pageController: _images,
              onClosePressed: () => setState(() {
                gallery = false;
                closes++;
              }),
            ),
        ],
      ),
    ),
  );
}

/// Use the actual composer and production back scope. Its measured height stays
/// above the old 52px threshold even when no keyboard or extra panel is open.
class _ComposerChatHost extends StatefulWidget {
  const _ComposerChatHost({super.key});
  @override
  State<_ComposerChatHost> createState() => _ComposerChatHostState();
}

class _ComposerChatHostState extends State<_ComposerChatHost> {
  final inputKey = GlobalKey<ChatInputState>();
  final measuredHeight = ValueNotifier<double>(52);
  bool expanded = false;
  var hides = 0;

  @override
  void dispose() {
    measuredHeight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ChatBackScope(
    inputLayerExpanded: expanded,
    galleryVisible: false,
    multiSelectActive: false,
    hidePanels: () {
      hides++;
      inputKey.currentState!.hideAllPanel();
    },
    exitMultiSelect: () {},
    child: Scaffold(
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          const Expanded(child: Center(child: Text('composer chat'))),
          ChatInputHeightListener(
            composerHeight: measuredHeight,
            animationDuration: Duration.zero,
            child: ChatInput(
              key: inputKey,
              type: 'C2C',
              peerId: 'synthetic-back-peer',
              onSendPressed: (_) async => const ComposerSendReceipt(true),
              composerHeight: measuredHeight,
              onInputLayerExpandedChanged: (value) {
                if (mounted && value != expanded) {
                  setState(() => expanded = value);
                }
              },
              // A quote, a multiline draft and safe areas must not be mistaken
              // for an open keyboard or attachment panel.
              quoteTipsWidget: const SizedBox(height: 40),
              extraWidget: const Center(child: Text('attachment panel')),
            ),
          ),
        ],
      ),
    ),
  );
}

Future<GlobalKey<NavigatorState>> _open(
  WidgetTester tester,
  Widget child,
) async {
  final navigator = GlobalKey<NavigatorState>();
  final router = GoRouter(
    navigatorKey: navigator,
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const PopScope(
          canPop: false,
          child: Scaffold(body: Text('previous page')),
        ),
      ),
      GoRoute(
        path: '/chat',
        pageBuilder: (_, state) =>
            CupertinoPage<void>(key: state.pageKey, child: child),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      child: TranslationProvider(
        child: MaterialApp.router(
          routerConfig: router,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(padding: const EdgeInsets.only(bottom: 34)),
            child: child!,
          ),
        ),
      ),
    ),
  );
  router.push('/chat');
  await tester.pumpAndSettle();
  return navigator;
}

Future<void> _back(WidgetTester tester, {required bool edge}) async {
  if (edge) {
    await tester.dragFrom(const Offset(3, 300), const Offset(400, 0));
  } else {
    await tester.binding.handlePopRoute();
  }
  await tester.pumpAndSettle();
}

void main() {
  for (final edge in [false, true]) {
    final input = edge ? 'edge' : 'system';

    testWidgets('$input returns with a tall, collapsed real composer', (
      tester,
    ) async {
      final host = GlobalKey<_ComposerChatHostState>();
      final navigator = await _open(tester, _ComposerChatHost(key: host));
      await tester.enterText(
        find.byKey(const Key('chat_message_input')),
        'line one\nline two\nline three',
      );
      host.currentState!.inputKey.currentState!.hideAllPanel();
      await tester.pumpAndSettle();
      expect(host.currentState!.measuredHeight.value, greaterThan(52));
      expect(host.currentState!.expanded, isFalse);
      expect(
        ModalRoute.of(host.currentContext!)!.popDisposition,
        RoutePopDisposition.pop,
        reason: 'layout height is not an input-layer visibility signal',
      );

      await _back(tester, edge: edge);
      expect(find.text('previous page'), findsOneWidget);
      expect(navigator.currentState!.canPop(), isFalse);
    });

    testWidgets('$input closes keyboard before leaving with retained focus', (
      tester,
    ) async {
      addTearDown(tester.view.reset);
      final host = GlobalKey<_ComposerChatHostState>();
      final navigator = await _open(tester, _ComposerChatHost(key: host));
      await tester.showKeyboard(find.byKey(const Key('chat_message_input')));
      tester.view.viewInsets = FakeViewPadding(
        bottom: 240 * tester.view.devicePixelRatio,
      );
      await tester.pumpAndSettle();
      final focus = host.currentState!.inputKey.currentState!.inputFocusNode;
      expect(focus.hasFocus, isTrue);
      expect(host.currentState!.expanded, isTrue);
      expect(
        ModalRoute.of(host.currentContext!)!.popDisposition,
        RoutePopDisposition.doNotPop,
      );

      await _back(tester, edge: edge);
      expect(host.currentState!.hides, 1);
      expect(focus.hasFocus, isFalse);
      expect(tester.testTextInput.isVisible, isFalse);
      expect(find.text('composer chat'), findsOneWidget);
      expect(navigator.currentState!.canPop(), isTrue);

      // The test keyboard does not update native metrics when it is hidden.
      // Restore focus before closing those metrics to reproduce an IME that
      // leaves the field focused after the soft keyboard disappears.
      focus.requestFocus();
      await tester.pump();
      tester.view.viewInsets = const FakeViewPadding();
      await tester.pumpAndSettle();
      expect(focus.hasFocus, isTrue);
      expect(host.currentState!.expanded, isFalse);
      expect(host.currentState!.measuredHeight.value, greaterThan(52));
      expect(
        ModalRoute.of(host.currentContext!)!.popDisposition,
        RoutePopDisposition.pop,
      );

      await _back(tester, edge: edge);
      expect(find.text('previous page'), findsOneWidget);
      expect(navigator.currentState!.canPop(), isFalse);
    });

    testWidgets('$input closes a real attachment panel before leaving chat', (
      tester,
    ) async {
      final host = GlobalKey<_ComposerChatHostState>();
      final navigator = await _open(tester, _ComposerChatHost(key: host));
      await host.currentState!.inputKey.currentState!.updateState(
        InputType.extra,
      );
      await tester.pumpAndSettle();
      expect(host.currentState!.expanded, isTrue);
      expect(find.text('attachment panel'), findsOneWidget);

      await _back(tester, edge: edge);
      expect(find.text('composer chat'), findsOneWidget);
      expect(find.text('attachment panel'), findsNothing);
      expect(host.currentState!.expanded, isFalse);
      expect(host.currentState!.measuredHeight.value, greaterThan(52));
      expect(navigator.currentState!.canPop(), isTrue);

      await _back(tester, edge: edge);
      expect(find.text('previous page'), findsOneWidget);
      expect(navigator.currentState!.canPop(), isFalse);
    });

    testWidgets(
      '$input closes the gallery without hiding panels or popping chat',
      (tester) async {
        final host = GlobalKey<_ChatHostState>();
        final navigator = await _open(
          tester,
          _ChatHost(key: host, gallery: true),
        );
        await _back(tester, edge: edge);
        expect(host.currentState!.closes, 1);
        expect(host.currentState!.hides, 0);
        expect(find.byType(IMBoyImageGallery), findsNothing);
        expect(find.text('chat host'), findsOneWidget);
        expect(navigator.currentState!.canPop(), isTrue);
      },
    );

    testWidgets('$input exits multi-select before hiding panels', (
      tester,
    ) async {
      final host = GlobalKey<_ChatHostState>();
      final navigator = await _open(
        tester,
        _ChatHost(key: host, multiSelect: true),
      );
      await _back(tester, edge: edge);
      expect(host.currentState!.exits, 1);
      expect(host.currentState!.hides, 0);
      expect(find.text('chat host'), findsOneWidget);
      expect(navigator.currentState!.canPop(), isTrue);
    });
  }

  testWidgets('closing a panel never schedules a later pop over a new dialog', (
    tester,
  ) async {
    final host = GlobalKey<_ChatHostState>();
    await _open(tester, _ChatHost(key: host));
    await tester.binding.handlePopRoute();
    showDialog<void>(
      context: host.currentContext!,
      builder: (_) => const AlertDialog(title: Text('new dialog')),
    );
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pumpAndSettle();
    expect(find.text('new dialog'), findsOneWidget);
    expect(find.text('chat host'), findsOneWidget);
    expect(host.currentState!.hides, 1);
  });
}
