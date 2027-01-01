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
import 'package:flutter_chat_core/flutter_chat_core.dart'
    show FileMessage, ImageMessage;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/config/const.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/organization/domain/organization_direct_conversation.dart'
    show
        OrganizationDirectHistoryMessage,
        OrganizationDirectHistoryPage,
        OrganizationDirectReadResult,
        organizationDirectUk3;
import 'package:imboy/modules/organization/infrastructure/organization_direct_conversation_api.dart';
import 'package:imboy/modules/organization/infrastructure/organization_direct_message_service.dart';
import 'package:imboy/modules/organization/presentation/organization_direct_composer.dart';
import 'package:imboy/modules/organization/presentation/organization_direct_conversation_provider.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/page/chat/chat/services/chat_network_service.dart';
import 'package:imboy/store/model/message_model.dart';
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

class _LocalMessageService extends OrganizationDirectMessageService {
  final rows = <MessageModel>[];

  @override
  Future<List<MessageModel>> localMessages(String conversationUk3) async =>
      rows.where((row) => row.conversationUk3 == conversationUk3).toList();
}

class _HistoryApi extends OrganizationDirectConversationApi {
  final rows = <OrganizationDirectHistoryMessage>[];
  int? deniedCode;

  @override
  Future<OrganizationDirectHistoryPage> history(
    String organizationId,
    String conversationId, {
    int afterSeq = 0,
    int limit = 50,
  }) async {
    if (deniedCode case final code?) {
      throw OrganizationDirectApiException(code, 'denied');
    }
    return OrganizationDirectHistoryPage(messages: List.of(rows));
  }

  @override
  Future<OrganizationDirectReadResult> markRead(
    String organizationId,
    String conversationId,
    List<String> msgIds,
  ) async => OrganizationDirectReadResult(
    organizationId: organizationId,
    conversationId: conversationId,
    msgIds: msgIds,
    readAt: 1,
  );
}

MessageModel _localAttachment(
  String id,
  String name,
  String type, {
  String? uri,
}) => MessageModel(
  id,
  autoId: 1,
  type: 'C2C',
  status: IMBoyMessageStatus.delivered,
  fromId: _peerId,
  toId: _uid,
  payload: <String, dynamic>{
    'name': name,
    'uri': uri ?? 'file_1700000000000_abcd/$name',
  },
  isAuthor: 0,
  conversationUk3: organizationDirectUk3(_orgId, _convId),
  createdAt: 1700000001000,
  msgType: type,
  convSeq: 1,
);

void _fireLocal(MessageModel row) => AppEventBus.fireData({
  'organization_id': _orgId,
  'conversation_id': _convId,
  'msg_id': row.id,
}, 'OrganizationDirectSaved');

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

  test(
    'local attachment projection only admits scoped, delivered plaintext',
    () {
      OrganizationDirectHistoryMessage? project(MessageModel row) =>
          OrganizationDirectMessageService.localPlainAttachmentHistory(
            row,
            uid: _uid,
            organizationId: _orgId,
            conversationId: _convId,
          );
      MessageModel row() => _localAttachment('live', 'live.pdf', 'file');
      expect(project(row())?.msgId, 'live');
      expect(project(row()..conversationUk3 = 'C2C:other'), isNull);
      expect(project(row()..toId = _peerId), isNull);
      expect(project(row()..isAuthor = 1), isNull);
      expect(project(row()..status = IMBoyMessageStatus.sending), isNull);
      expect(project(row()..convSeq = null), isNull);
      expect(project(row()..e2ee = {'encrypted': true}), isNull);
      expect(project(row()..payload = {'_e2ee_failed': true}), isNull);
      expect(project(row()..payload = {'uri': 42}), isNull);
      expect(project(row()..msgType = 'text'), isNull);
      expect(project(row()..action = 'e2ee_room_key'), isNull);
      expect(project(row()..fromId = _uid), isNull);
      expect(
        project(row()..payload = {'uri': 'https://example.test/a'}),
        isNull,
      );
    },
  );

  testWidgets('live local file/image opens before history and deduplicates', (
    tester,
  ) async {
    await StorageService.to.setString(Keys.currentUid, _uid);
    final service = _LocalMessageService();
    final api = _HistoryApi();
    await pumpUxCombo(
      tester,
      ProviderScope(
        overrides: [
          organizationDirectMessageServiceProvider.overrideWithValue(service),
          organizationDirectConversationApiProvider.overrideWithValue(api),
        ],
        child: const OrganizationDirectConversationPage(
          organizationId: _orgId,
          conversationId: _convId,
          peerUserId: _peerId,
        ),
      ),
      const UxCombo(kUxSmallViewport),
    );
    // The fake API deliberately has no corresponding history rows yet.
    final file = _localAttachment('local-file', 'live.pdf', 'file');
    final image = _localAttachment('local-image', 'live.png', 'image');
    final invalid = _localAttachment(
      'local-invalid',
      'raw.pdf',
      'file',
      uri: 'https://example.test/raw.pdf',
    );
    final invalidDescriptor = _localAttachment(
      'local-descriptor',
      'bad.pdf',
      'file',
    );
    (invalidDescriptor.payload as Map)['attachment_descriptor'] = {
      'object_key': 'file_1700000000000_abcd/other.pdf',
    };
    for (final row in [file, image, invalid, invalidDescriptor]) {
      service.rows.add(row);
      _fireLocal(row);
      await pumpUntilUxFound(
        tester,
        find.byKey(ValueKey('org-direct-msg-${row.id}')),
      );
    }
    expect(api.rows, isEmpty);
    for (final name in ['live.pdf', 'live.png']) {
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();
      expect(find.byType(CupertinoAlertDialog), findsOneWidget);
      await tester.tap(find.text(t.common.buttonCancel));
      await tester.pumpAndSettle();
    }
    for (final name in ['raw.pdf', 'bad.pdf']) {
      await tester.tap(find.text(name));
      await tester.pump();
      expect(find.byType(CupertinoAlertDialog), findsNothing);
    }

    api.rows.add(
      OrganizationDirectHistoryMessage(
        msgId: file.id,
        conversationId: _convId,
        from: _peerId,
        to: _uid,
        msgType: 'file',
        payload: file.payload,
        createdAt: file.createdAt,
        convSeq: 1,
      ),
    );
    await tester.tap(find.byKey(const ValueKey('org-direct-refresh')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('org-direct-msg-local-file')),
      findsOneWidget,
    );
    await tester.tap(find.text('live.pdf'));
    await tester.pumpAndSettle();
    expect(find.byType(CupertinoAlertDialog), findsOneWidget);
    await tester.tap(find.text(t.common.buttonCancel));
    await tester.pumpAndSettle();

    for (final code in [401, 403]) {
      api.deniedCode = code;
      await tester.tap(find.byKey(const ValueKey('org-direct-refresh')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('live.png'));
      await tester.pump();
      expect(find.byType(CupertinoAlertDialog), findsNothing);
      api.deniedCode = null;
      await tester.tap(find.byKey(const ValueKey('org-direct-refresh')));
      await tester.pumpAndSettle();
    }

    // A visible bubble cannot reuse a formerly valid payload or old account.
    final validPayload = image.payload;
    image.payload = {'name': 'live.png', 'uri': 'https://example.test/stale'};
    await tester.tap(find.text('live.png'));
    await tester.pump();
    expect(find.byType(CupertinoAlertDialog), findsNothing);
    image.payload = validPayload;
    await StorageService.to.setString(Keys.currentUid, _peerId);
    await tester.tap(find.text('live.png'));
    await tester.pump();
    expect(find.byType(CupertinoAlertDialog), findsNothing);
  });

  test('existing network conversion preserves typed org image and file', () {
    const network = ChatNetworkService();
    final uk3 = organizationDirectUk3(_orgId, _convId);
    final time = DateTime.fromMillisecondsSinceEpoch(1700000000000);
    const uri = 'file_1700000000000_abcd/shared.png';
    final image = network.getMsgFromTMsg(
      'C2C',
      uk3,
      ImageMessage(
        id: 'image-id',
        authorId: _uid,
        createdAt: time,
        text: 'shared.png',
        source: uri,
        height: 1,
        width: 1,
        size: 4,
        metadata: {'peer_id': _peerId},
      ),
    );
    final file = network.getMsgFromTMsg(
      'C2C',
      uk3,
      FileMessage(
        id: 'file-id',
        authorId: _uid,
        createdAt: time,
        name: 'shared.png',
        source: uri,
        size: 4,
        mimeType: 'image/png',
        metadata: {'peer_id': _peerId},
      ),
    );
    expect(image.msgType, 'image');
    expect(file.msgType, 'file');
    for (final row in [image, file]) {
      expect(row.conversationUk3, uk3);
      expect(row.toId, _peerId);
      expect(row.payload['uri'], uri);
    }
  });

  testWidgets('organization composer keeps image and file actions distinct', (
    tester,
  ) async {
    final input = TextEditingController();
    addTearDown(input.dispose);
    int files = 0;
    int images = 0;
    await pumpUxCombo(
      tester,
      Scaffold(
        body: OrganizationDirectComposer(
          input: input,
          sending: false,
          onAttach: () => files++,
          onImage: () => images++,
          onSend: () {},
        ),
      ),
      const UxCombo(kUxSmallViewport),
    );
    await tester.tap(find.byKey(const ValueKey('org-direct-image')));
    expect((files, images), (0, 1));
    await tester.tap(find.byKey(const ValueKey('org-direct-attach')));
    expect((files, images), (1, 1));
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
