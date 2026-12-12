import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart';
import 'package:imboy/modules/moment_social/public.dart';
import 'package:imboy/page/moment/widgets/moment_detail_state_view.dart';
import 'package:imboy/service/account_preferences.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/moment_feed_refresh.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/api/moment_api.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../integration/moment/support/moment_feed_fixture.dart';

class _Feed extends FakeMomentApi {
  bool offline = false;
  bool projected = false;

  @override
  Future<MomentPageResult<Map<String, dynamic>>> getFeedPage({
    String? cursor,
    int limit = 20,
  }) async {
    if (offline) throw Exception('offline');
    return MomentPageResult(
      list: [
        if (!projected)
          MockMomentData.createMoment(
            id: '17',
            authorUid: '',
            content: 'removed',
          ),
        MockMomentData.createMoment(id: '18', authorUid: '', content: 'kept'),
      ],
      nextCursor: null,
      hasMore: false,
    );
  }
}

void main() {
  test('a malformed feed must not be accepted as a successful empty page', () {
    for (final bad in [
      null,
      <String, dynamic>{},
      {'list': 7},
      {
        'list': [false],
      },
      {
        'list': [<String, dynamic>{}],
      },
    ]) {
      expect(
        () => MomentPageResult.fromFeedPayload(bad, limit: 20),
        throwsFormatException,
      );
    }
    expect(
      MomentPageResult.fromFeedPayload({'list': <dynamic>[]}, limit: 20).list,
      isEmpty,
    );
  });

  testWidgets('WAL deletion stays hidden offline and through stale refresh', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({Keys.currentUid: '7'});
    await StorageService.init();
    final owner = AccountPreferences.capture();
    final api = _Feed();
    await tester.pumpWidget(
      MomentTestWrapper(
        child: MomentFeedPage(facade: MomentFacade(api: api)),
      ),
    );
    await tester.pump();
    expect(find.text('removed'), findsOneWidget);
    api.offline = true;
    const id = 's2cnotice:delete-17';
    await MomentFeedRefresh.record(owner, id, deletedId: '17');
    AppEventBus.fire(
      const MomentTimelineChangedEvent(
        action: 'moment_deleted',
        momentId: '17',
        payload: {'moment_id': '17', 'deleted_by': '0'},
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('removed'), findsNothing);
    expect(find.text('kept'), findsOneWidget);
    expect(MomentFeedRefresh.pending(owner), id);
    api.offline = false;
    await tester.pump(const Duration(seconds: 16));
    await tester.pump();
    expect(find.text('removed'), findsNothing);
    expect(MomentFeedRefresh.pending(owner), id);
    api.projected = true;
    await tester.pump(const Duration(seconds: 16));
    await tester.pump();
    expect(MomentFeedRefresh.pending(owner), isNull);
    await StorageService.to.reload();
    await tester.pumpWidget(
      const MomentTestWrapper(child: MomentDetailPage(momentId: '17')),
    );
    await tester.pump();
    expect(find.byType(MomentDetailStateView), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await StorageService.to.setString(Keys.currentUid, '8');
    expect(MomentFeedRefresh.deletedIds(AccountPreferences.capture()), isEmpty);
  });
}
