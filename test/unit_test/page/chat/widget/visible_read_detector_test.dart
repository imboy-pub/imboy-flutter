import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/chat/chat/visible_read_detector.dart';
import 'package:visibility_detector/visibility_detector.dart';

void main() {
  const delay = Duration(milliseconds: 500);
  late int reads;
  late Duration interval;

  setUp(() {
    reads = 0;
    interval = VisibilityDetectorController.instance.updateInterval;
    VisibilityDetectorController.instance.updateInterval = Duration.zero;
  });

  tearDown(() {
    VisibilityDetectorController.instance.updateInterval = interval;
  });

  Widget bubble() => VisibleReadDetector(
    messageId: 'qa',
    threshold: .6,
    delay: delay,
    onVisibility: (_) {},
    onRead: () async {
      reads++;
      return true;
    },
    child: const SizedBox.expand(),
  );

  Future<void> show(WidgetTester tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    addTearDown(() {
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    });
    await tester.pumpWidget(
      ProviderScope(
        child: WidgetsApp(
          color: const Color(0xFFFFFFFF),
          home: bubble(),
          pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
            settings: settings,
            pageBuilder: (context, _, _) => builder(context),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('失焦中止计时，恢复后必须重新连续可见', (tester) async {
    await show(tester);
    await tester.pump(const Duration(milliseconds: 350));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pump(delay);
    expect(reads, 0);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(const Duration(milliseconds: 499));
    expect(reads, 0);
    await tester.pump(const Duration(milliseconds: 1));
    expect(reads, 1);
  });

  testWidgets('失焦时进入视口不触发已读，移除后不再补报', (tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    addTearDown(
      () => tester.binding.handleAppLifecycleStateChanged(
        AppLifecycleState.resumed,
      ),
    );
    await tester.pumpWidget(ProviderScope(child: bubble()));
    await tester.pump(delay);
    expect(reads, 0);
    await tester.pumpWidget(const SizedBox.shrink());
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(delay);
    expect(reads, 0);
  });

  testWidgets('透明路由覆盖时即使几何可见也不提交', (tester) async {
    await show(tester);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push<void>(
      PageRouteBuilder<void>(
        opaque: false,
        pageBuilder: (_, _, _) => const SizedBox.shrink(),
      ),
    );
    await tester.pump();
    await tester.pump(delay);
    expect(reads, 0);
    navigator.pop();
    await tester.pumpAndSettle();
    await tester.pump(delay);
    expect(reads, 1);
  });

  testWidgets('卸载取消计时', (tester) async {
    await show(tester);
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(delay);
    expect(reads, 0);
  });
  testWidgets('前后台切换不会重复上报已提交的已读', (tester) async {
    await show(tester);
    await tester.pump(delay);
    expect(reads, 1);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump(delay);
    expect(reads, 1);
  });

  testWidgets('仍挂载的消息滚出视口后停止计时', (tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      ProviderScope(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: SingleChildScrollView(
            controller: controller,
            child: Column(
              children: [
                SizedBox(height: 100, child: bubble()),
                const SizedBox(height: 2000),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 250));
    controller.jumpTo(300);
    await tester.pump();
    expect(find.byType(VisibleReadDetector), findsOneWidget);
    await tester.pump(delay);
    expect(reads, 0);
    controller.jumpTo(0);
    await tester.pump();
    await tester.pump(delay);
    expect(reads, 1);
  });
}
