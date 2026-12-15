import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPageRoute;
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/ui/legacy_material_bridge.dart';
import 'package:imboy/component/web_view.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/channel/widgets/channel_markdown.dart';
import 'package:material_ui/material_ui.dart';

class _ArticleRoutes extends NavigatorObserver {
  final pushed = <Route<dynamic>>[];

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    pushed.add(route);
  }
}

void main() {
  testWidgets('system channel article opens the OA URL through SafeLauncher', (
    tester,
  ) async {
    const url = 'https://oa.example.test/notice/release';
    final observer = _ArticleRoutes();
    late BuildContext articleContext;

    await tester.pumpWidget(
      TranslationProvider(
        child: MaterialApp(
          navigatorObservers: [observer],
          builder: (context, child) =>
              LegacyMaterialBridge(child: child ?? const SizedBox.shrink()),
          home: Scaffold(
            body: Builder(
              builder: (context) {
                articleContext = context;
                return channelMarkdownBody(
                  context,
                  'Maintenance notice\n\nScheduled service update\n\n<$url>',
                  selectable: true,
                );
              },
            ),
          ),
        ),
      ),
    );

    expect(find.text('Maintenance notice', findRichText: true), findsOneWidget);
    expect(
      find.text('Scheduled service update', findRichText: true),
      findsOneWidget,
    );
    final link = find.text(url, findRichText: true);
    expect(link, findsOneWidget);
    final pushedBeforeTap = observer.pushed.length;
    await tester.tapAt(tester.getTopLeft(link) + const Offset(8, 8));
    expect(observer.pushed, hasLength(pushedBeforeTap + 1));
    final route = observer.pushed.last as CupertinoPageRoute<void>;
    final detail = route.builder(articleContext) as WebViewPage;
    expect(detail.url, url);
    expect(detail.allowOaDevicePermissions, isFalse);
    // Remove the route before the synthetic URL can make a platform request.
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
