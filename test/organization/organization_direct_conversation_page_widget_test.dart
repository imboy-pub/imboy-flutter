/// T23 organization direct conversation page: the message list opens at and
/// follows the newest row.
///
/// Device-window finding (T22, step 2): the list opened on the oldest row and
/// never moved when a message arrived, so new messages were off-screen.
///
/// The page's mark-read retry is covered by the OrganizationDirectReadRetry
/// unit tests: the widget host clears a session that has no valid credential
/// at bootstrap, so the read path cannot be driven from a widget test.
library;

import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoAlertDialog;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart'
    show OrganizationDirectHistoryMessage;
import 'package:imboy/modules/organization/presentation/organization_direct_conversation_page.dart';
import 'package:imboy/service/event_bus.dart';

import '../ux_matrix/ux_harness.dart';

const _orgId = '900';
const _convId = '901';
const _peerId = '7266418340025468931';
const _uid = '7266418340025468932';

Map<String, dynamic> _row(int n) => {
  'id': 'm$n',
  'conversation_id': _convId,
  'conversation_kind': 'organization_direct',
  'from': _peerId,
  'to': _uid,
  'msg_type': 'text',
  'payload': {'text': 'row $n'},
  'created_at': 1700000000000 + n * 1000,
  'conv_seq': n,
};

Map<String, dynamic> _history(List<Map<String, dynamic>> rows) =>
    uxEnvelope(payload: {'messages': rows, 'next_seq': 0, 'has_more': false});

void _fireRealtime(int n) => AppEventBus.fireData(
  OrganizationDirectHistoryMessage(
    msgId: 'm$n',
    conversationId: _convId,
    from: _peerId,
    to: _uid,
    payload: {'text': 'row $n'},
    createdAt: 1700000000000 + n * 1000,
    convSeq: n,
  ),
  'OrganizationDirectHistoryMessage',
);

Future<void> _pumpPage(
  WidgetTester tester, {
  List<Map<String, dynamic>>? rows,
}) async {
  uxInstallStub(
    RouteStubAdapter([
      (
        '/direct-conversations/$_convId/messages',
        [
          (200, _history(rows ?? [for (var n = 1; n <= 30; n++) _row(n)])),
        ],
      ),
    ]),
  );
  await pumpUxCombo(
    tester,
    const ProviderScope(
      child: OrganizationDirectConversationPage(
        organizationId: _orgId,
        conversationId: _convId,
      ),
    ),
    const UxCombo(kUxSmallViewport),
  );
}

Finder _visible(String text) => find.text(text).hitTestable();

void main() {
  setUp(initUxHarness);
  tearDown(teardownUxHarness);

  testWidgets('an empty conversation can display its first realtime message', (
    tester,
  ) async {
    await _pumpPage(tester, rows: []);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    _fireRealtime(1);
    await pumpUntilUxFound(tester, find.text('row 1'));
    expect(_visible('row 1'), findsOneWidget);
  });

  testWidgets('opens the file confirmation only for an object reference', (
    tester,
  ) async {
    await _pumpPage(
      tester,
      rows: [
        {
          ..._row(1),
          'msg_type': 'file',
          'payload': {
            'name': 'report.pdf',
            'uri': 'file_1700000000000_abcd/report.pdf',
          },
        },
        {
          ..._row(2),
          'msg_type': 'file',
          'payload': {'name': 'raw.pdf', 'uri': 'https://example.test/raw.pdf'},
        },
      ],
    );
    await pumpUntilUxFound(tester, find.text('report.pdf'));
    await tester.tap(find.text('raw.pdf'));
    await tester.pump();
    expect(find.byType(CupertinoAlertDialog), findsNothing);
    await tester.tap(find.text('report.pdf'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
  });

  testWidgets('opens on the newest row and follows a realtime row', (
    tester,
  ) async {
    await _pumpPage(tester);
    await pumpUntilUxFound(tester, find.text('row 30'));

    expect(_visible('row 30'), findsOneWidget);
    expect(_visible('row 1'), findsNothing);

    _fireRealtime(31);
    await pumpUntilUxFound(tester, find.text('row 31'));
    await tester.pump(const Duration(milliseconds: 100));

    expect(_visible('row 31'), findsOneWidget);
  });

  testWidgets('a reader higher up keeps the position when a row arrives', (
    tester,
  ) async {
    await _pumpPage(tester);
    await pumpUntilUxFound(tester, find.text('row 30'));
    expect(_visible('row 30'), findsOneWidget);

    // Drag down until the oldest rows are on screen.
    await tester.drag(find.byType(ListView), const Offset(0, 6000));
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(_visible('row 30'), findsNothing);

    _fireRealtime(31);
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }

    expect(_visible('row 31'), findsNothing);
    expect(_visible('row 30'), findsNothing);
  });
}
