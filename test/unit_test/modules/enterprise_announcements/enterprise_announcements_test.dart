import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_transformer.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/enterprise_announcements/enterprise_announcement_api.dart';
import 'package:imboy/modules/enterprise_announcements/enterprise_announcements_page.dart';
import 'package:material_ui/material_ui.dart';

import '../../page/workspace_shell/enterprise_shell_test_fixtures.dart';

const _scope = (accountKey: '7', organizationId: '41');
const _endpoint = '/api/v1/organizations/41/announcements';
const _id = '9223372036854775807';

Map<String, dynamic> _item({
  String messageId = _id,
  String title = 'Maintenance window',
  String url = 'https://oa.example/maintenance',
}) => {
  'message_id': messageId,
  'announcement_id': 'maintenance-1',
  'title': title,
  'body': 'Maintenance starts at 20:00.',
  'url': url,
  'sender_display_name': 'Facilities OA',
  'important': true,
  'delivered_at': '2026-12-15T11:00:00Z',
  'read': false,
};

class _Transport extends Fake implements HttpClient {
  _Transport(this.respond);

  final FutureOr<IMBoyHttpResponse> Function(
    String path,
    Map<String, dynamic>? query,
  )
  respond;

  @override
  Future<IMBoyHttpResponse> get(
    String uri, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    HttpTransformer? httpTransformer,
  }) async => respond(uri, queryParameters);
}

final _activeScope = NotifierProvider<_ActiveScope, AnnouncementScope>(
  _ActiveScope.new,
);

class _ActiveScope extends Notifier<AnnouncementScope> {
  @override
  AnnouncementScope build() => _scope;

  void change(AnnouncementScope next) => state = next;
}

Future<void> _open(
  WidgetTester tester,
  _Transport transport, {
  String? messageId,
}) => tester.pumpWidget(
  TranslationProvider(
    child: ProviderScope(
      overrides: [
        announcementScopeProvider.overrideWith(
          (ref) => ref.watch(_activeScope),
        ),
        enterpriseAnnouncementApiProvider.overrideWithValue(
          EnterpriseAnnouncementApi(transport),
        ),
      ],
      child: MaterialApp(
        home: Scaffold(
          body: EnterpriseAnnouncementsPage(
            scope: _scope,
            messageId: messageId,
          ),
        ),
      ),
    ),
  ),
);

void main() {
  registerEnterpriseShellFixture();

  testWidgets('workbench exposes announcements without a workspace', (
    tester,
  ) async {
    await pumpEnterpriseShell(tester, EnterpriseOaApi(), emptyMode: 'empty');
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.enterpriseOa.workbenchTitle));
    await tester.pumpAndSettle();
    expect(find.text(t.enterpriseAnnouncements.title), findsOneWidget);
  });

  test(
    'rejects invalid IDs before requesting or displaying announcements',
    () async {
      var calls = 0;
      final api = EnterpriseAnnouncementApi(
        _Transport((_, _) {
          calls++;
          return IMBoyHttpResponse.success(_item(messageId: '1'));
        }),
      );
      await expectLater(api.list('../42'), throwsArgumentError);
      await expectLater(api.detail('41', '0007'), throwsFormatException);
      expect(calls, 0);
      await expectLater(api.detail('41', _id), throwsFormatException);
      expect(calls, 1);
    },
  );

  testWidgets('uses organization list, opaque cursor and fresh detail', (
    tester,
  ) async {
    final calls = <String>[];
    await _open(
      tester,
      _Transport((path, query) {
        calls.add(path);
        if (path == '$_endpoint/$_id') {
          return IMBoyHttpResponse.success(_item());
        }
        expect(path, _endpoint);
        expect(query?['limit'], 20);
        if (query?['cursor'] == null) {
          return IMBoyHttpResponse.success({
            'items': [_item(title: 'Previous announcement')],
            'next_cursor': 'legacy=?+/cursor',
          });
        }
        expect(query?['cursor'], 'legacy=?+/cursor');
        return IMBoyHttpResponse.success({
          'items': [_item()],
          'next_cursor': null,
        });
      }),
    );
    await tester.pumpAndSettle();
    expect(find.text('Previous announcement'), findsOneWidget);
    expect(find.text('Facilities OA'), findsOneWidget);
    await tester.tap(find.text(t.enterpriseAnnouncements.nextPage));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Maintenance window'));
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsOneWidget);
    expect(calls, [_endpoint, _endpoint, '$_endpoint/$_id']);
  });

  testWidgets('denied detail never displays content and can retry', (
    tester,
  ) async {
    var denied = true;
    await _open(
      tester,
      _Transport(
        (path, _) => denied
            ? IMBoyHttpResponse.failure(errCode: 403)
            : IMBoyHttpResponse.success(_item(url: 'javascript:alert(1)')),
      ),
      messageId: _id,
    );
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsNothing);
    denied = false;
    await tester.tap(find.text(t.common.buttonRetry));
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsOneWidget);
    expect(find.text(t.organization.members.viewDetail), findsNothing);
  });

  testWidgets('rechecks a displayed announcement on app resume', (
    tester,
  ) async {
    var active = true;
    var calls = 0;
    await _open(
      tester,
      _Transport((path, _) {
        calls++;
        expect(path, '$_endpoint/$_id');
        return active
            ? IMBoyHttpResponse.success(_item())
            : IMBoyHttpResponse.failure(errCode: 403);
      }),
      messageId: _id,
    );
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsOneWidget);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    active = false;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsNothing);
    expect(find.text(t.common.buttonRetry), findsOneWidget);
    expect(calls, 2);
  });

  testWidgets('discards late detail after account or organization changes', (
    tester,
  ) async {
    final pending = Completer<IMBoyHttpResponse>();
    await _open(tester, _Transport((_, _) => pending.future), messageId: _id);
    await tester.pump();
    final context = tester.element(find.byType(EnterpriseAnnouncementsPage));
    ProviderScope.containerOf(context)
        .read(_activeScope.notifier)
        .change((accountKey: '7', organizationId: '42'));
    await tester.pump();
    pending.complete(IMBoyHttpResponse.success(_item()));
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsNothing);
  });
}
