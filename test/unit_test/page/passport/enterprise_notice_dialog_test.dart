import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/passport/enterprise_notice_host.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('display and route removal never confirm', (tester) async {
    var confirmations = 0;
    final navigator = await _show(tester, () async => confirmations++);
    expect(find.text('Organization linked'), findsOneWidget);
    expect(confirmations, 0);
    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    expect(find.text('Organization linked'), findsNothing);
    expect(confirmations, 0);
  });

  testWidgets('confirmation waits for the write and blocks double taps', (
    tester,
  ) async {
    final written = Completer<void>();
    var confirmations = 0;
    await _show(tester, () {
      confirmations++;
      return written.future;
    });
    final confirm = find.text(t.common.buttonOk);
    await tester.tap(confirm);
    await tester.pump();
    await tester.tap(confirm);
    expect(confirmations, 1);
    expect(find.text('Organization linked'), findsOneWidget);
    written.complete();
    await tester.pumpAndSettle();
    expect(find.text('Organization linked'), findsNothing);
  });
}

Future<GlobalKey<NavigatorState>> _show(
  WidgetTester tester,
  Future<void> Function() acknowledge,
) async {
  final navigator = GlobalKey<NavigatorState>();
  await tester.pumpWidget(
    MaterialApp(navigatorKey: navigator, home: const Scaffold()),
  );
  unawaited(
    navigator.currentState!.push(
      DialogRoute<void>(
        context: navigator.currentContext!,
        builder: (_) => EnterpriseNoticeDialog(
          notice: (id: '1', title: 'Organization', body: 'Organization linked'),
          acknowledge: acknowledge,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return navigator;
}
