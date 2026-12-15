import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/http/http_client.dart';
import 'package:imboy/component/http/http_response.dart';
import 'package:imboy/component/http/http_transformer.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/enterprise_announcements/announcement_native_reminders.dart';
import 'package:imboy/modules/enterprise_announcements/enterprise_announcement_api.dart';
import 'package:imboy/modules/enterprise_announcements/enterprise_announcements_page.dart';
import 'package:imboy/modules/organization/presentation/organization_routes.dart';
import 'package:imboy/service/notification.dart';
import 'package:imboy/service/notification_payload_rules.dart';
import 'package:imboy/service/notification_provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart'
    show Mock, any, registerFallbackValue, verify, verifyNever, when;

import '../../page/workspace_shell/enterprise_shell_test_fixtures.dart';

const _scope = (accountKey: '7', organizationId: '41');
const _endpoint = '/api/v1/organizations/41/announcements';
const _id = '9223372036854775807';

Map<String, dynamic> _item({
  String messageId = _id,
  String title = 'Maintenance window',
  String url = 'https://oa.example/maintenance',
  bool read = true,
}) => {
  'message_id': messageId,
  'announcement_id': 'maintenance-1',
  'title': title,
  'body': 'Maintenance starts at 20:00.',
  'url': url,
  'sender_display_name': 'Facilities OA',
  'important': true,
  'delivered_at': '2026-12-15T11:00:00Z',
  'read': read,
};

class _Transport extends Fake implements HttpClient {
  _Transport(this.respond, {this.onPost});

  final FutureOr<IMBoyHttpResponse> Function(
    String path,
    Map<String, dynamic>? query,
  )
  respond;

  final FutureOr<IMBoyHttpResponse> Function(String path, Object? body)? onPost;

  @override
  Future<IMBoyHttpResponse> post(
    String uri, {
    Object? data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
    HttpTransformer? httpTransformer,
  }) async => onPost!(uri, data);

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

class _Notifications extends NotificationService {
  final cleared = <String>[];

  @override
  Future<void> cancelOrganizationAnnouncement(
    NotificationAnnouncementRoute announcement,
  ) async {
    cleared.add(announcement.toRoutePath());
  }
}

class _NativeReminders extends Mock implements AnnouncementNativeReminders {}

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
  bool fromNotification = false,
  _Notifications? notifications,
  _NativeReminders? nativeReminders,
}) => tester.pumpWidget(
  TranslationProvider(
    child: ProviderScope(
      overrides: [
        if (nativeReminders != null)
          announcementNativeRemindersProvider.overrideWithValue(
            nativeReminders,
          ),
        notificationServiceProvider.overrideWith(
          (_) => notifications ?? _Notifications(),
        ),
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
            fromNotification: fromNotification,
          ),
        ),
      ),
    ),
  ),
);

void main() {
  test('announcement parses the API wire timestamp in milliseconds', () async {
    final wireTime = DateTime.utc(2026, 12, 15, 17, 27, 44, 428);
    final item = {..._item(), 'delivered_at': wireTime.millisecondsSinceEpoch};
    final api = EnterpriseAnnouncementApi(
      _Transport(
        (path, _) => IMBoyHttpResponse.success(
          path == _endpoint
              ? {
                  'items': [item],
                  'next_cursor': null,
                }
              : item,
        ),
      ),
    );

    final page = await api.list(_scope.organizationId);
    final detail = await api.detail(_scope.organizationId, _id);

    expect(page.items.single.deliveredAt, wireTime);
    expect(detail.deliveredAt, wireTime);
  });

  registerEnterpriseShellFixture();

  testWidgets('notification opens a single detail for repeated taps', (
    tester,
  ) async {
    await seedLoggedInSessionFixture();
    const target = NotificationAnnouncementRoute(
      organizationId: '41',
      messageId: _id,
    );
    final organizationRouter = GoRouter(routes: organizationRoutes());
    addTearDown(organizationRouter.dispose);
    final route = organizationRouter.configuration.findMatch(
      Uri.parse(target.toRoutePath()),
    );
    expect(route.last.route.name, 'organization_announcement');

    var gets = 0;
    final navigator = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('Source page')),
        ),
        GoRoute(
          path: target.toRoutePath(),
          builder: (_, _) => const EnterpriseAnnouncementDetailRoute(
            accountKey: '7',
            organizationId: '41',
            messageId: _id,
          ),
        ),
      ],
    );
    addTearDown(navigator.dispose);
    await tester.pumpWidget(
      TranslationProvider(
        child: ProviderScope(
          overrides: [
            announcementScopeProvider.overrideWithValue(_scope),
            notificationServiceProvider.overrideWith((_) => _Notifications()),
            enterpriseAnnouncementApiProvider.overrideWithValue(
              EnterpriseAnnouncementApi(
                _Transport((path, _) {
                  expect(path, '$_endpoint/$_id');
                  gets++;
                  return IMBoyHttpResponse.success(_item());
                }),
              ),
            ),
          ],
          child: MaterialApp.router(routerConfig: navigator),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final context = tester.element(find.text('Source page'));
    navigateToOrganizationAnnouncement(context, target);
    navigateToOrganizationAnnouncement(context, target);
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsOneWidget);
    final detail = tester.element(
      find.byType(EnterpriseAnnouncementDetailRoute),
    );
    navigateToOrganizationAnnouncement(detail, target);
    await tester.pumpAndSettle();
    expect(gets, 1);
  });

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

  testWidgets('read receipt clears only the exact announcement after success', (
    tester,
  ) async {
    final notifications = _Notifications();
    final nativeReminders = _NativeReminders();
    registerFallbackValue(
      const NotificationAnnouncementRoute(organizationId: '41', messageId: _id),
    );
    when(() => nativeReminders.clearRead(any(), any()))
        .thenAnswer((_) async {});
    final ack = Completer<IMBoyHttpResponse>();
    var posts = 0;
    await _open(
      tester,
      _Transport(
        (_, _) => IMBoyHttpResponse.success(_item(read: false)),
        onPost: (path, body) {
          expect(path, '$_endpoint/$_id/read');
          expect(body, isNull);
          posts++;
          return ack.future;
        },
      ),
      messageId: _id,
      fromNotification: true,
      notifications: notifications,
      nativeReminders: nativeReminders,
    );
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsOneWidget);
    expect(notifications.cleared, isEmpty);
    verifyNever(() => nativeReminders.clearRead(any(), any()));
    ack.complete(IMBoyHttpResponse.success({'read': true}));
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(posts, 1);
    expect(notifications.cleared, ['/organization/41/announcements/$_id']);
    verify(() => nativeReminders.clearRead('7', any())).called(1);
  });

  testWidgets('failed read confirmation leaves the native reminder intact', (
    tester,
  ) async {
    final nativeReminders = _NativeReminders();
    final notifications = _Notifications();
    registerFallbackValue(
      const NotificationAnnouncementRoute(organizationId: '41', messageId: _id),
    );
    await _open(
      tester,
      _Transport(
        (_, _) => IMBoyHttpResponse.success(_item(read: false)),
        onPost: (_, _) async => throw Exception('read fixture failure'),
      ),
      messageId: _id,
      fromNotification: true,
      notifications: notifications,
      nativeReminders: nativeReminders,
    );
    await tester.pumpAndSettle();
    expect(notifications.cleared, isEmpty);
    verifyNever(() => nativeReminders.clearRead(any(), any()));
  });

  testWidgets('notification route reads target org using the current account', (
    tester,
  ) async {
    final notifications = _Notifications();
    final pending = Completer<IMBoyHttpResponse>();
    var gets = 0;
    await _open(
      tester,
      _Transport((path, _) {
        expect(path, '$_endpoint/$_id');
        gets++;
        return pending.future;
      }),
      messageId: _id,
      fromNotification: true,
      notifications: notifications,
    );
    await tester.pump();
    final context = tester.element(find.byType(EnterpriseAnnouncementsPage));
    final active = ProviderScope.containerOf(context)
        .read(_activeScope.notifier);
    active.change((accountKey: '7', organizationId: '42'));
    await tester.pump();
    expect(gets, 1);
    active.change((accountKey: '8', organizationId: '42'));
    await tester.pump();
    pending.complete(IMBoyHttpResponse.success(_item()));
    await tester.pumpAndSettle();
    expect(find.text('Maintenance starts at 20:00.'), findsNothing);
    expect(notifications.cleared, isEmpty);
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
