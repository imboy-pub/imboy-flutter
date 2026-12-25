/// GAP-13⑤：详情加载 404（无权限/不存在统一 404，BACKEND-API §11.3）
/// 必须显示通用失效视图 [TalkRecordInvalidView]，而不是可重试的「加载
/// 失败」——后者会暗示记录存在且可重试，并允许用户反复探测。
///
/// 纪律：fixture 注入（零网络零平台通道）；组件行为验证。
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:imboy/config/error_code.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/talk_record/presentation/detail/talk_record_detail_page.dart';
import 'package:imboy/modules/talk_record/presentation/detail/talk_record_detail_providers.dart';
import 'package:imboy/modules/talk_record/presentation/detail/talk_record_fixture_service.dart';
import 'package:imboy/modules/talk_record/talk_record_error.dart';
import 'package:imboy/store/api/talk_record_api.dart' show TalkRecordFetched;
import 'package:imboy/store/model/talk_record/talk_record_cursor_page.dart';
import 'package:imboy/store/model/talk_record/talk_record_mark_model.dart';
import 'package:imboy/store/model/talk_record/talk_record_model.dart';
import 'package:imboy/store/model/talk_record/talk_record_summary_model.dart';
import 'package:imboy/store/model/workspace_model.dart' show EntityId;

import 'talk_record_detail_test_helpers.dart';

/// 可切换撤权状态的 fixture 服务：record() 在 revoked 后返回 404。
class _RevokingDetailService extends FixtureTalkRecordDetailService {
  _RevokingDetailService()
    : super(TalkRecordFixtureScenarios.transcribedWithSummary().entries);

  bool revoked = false;

  @override
  Future<TalkRecordFetched<TalkRecordModel>> record(EntityId id) async {
    if (revoked) {
      throw const TalkRecordApiException(ErrorCode.NOT_FOUND, 'revoked');
    }
    return super.record(id);
  }
}

/// 始终抛出指定错误的详情服务（验证非 404 失败仍走可重试失败态）。
class _ThrowingDetailService extends FixtureTalkRecordDetailService {
  _ThrowingDetailService(this.error) : super(const []);

  final Object error;

  @override
  Future<TalkRecordFetched<TalkRecordModel>> record(EntityId id) async {
    throw error;
  }
}

void main() {
  setUpAll(() async {
    await useZhCn();
  });

  testWidgets('详情 404（无权限/不存在）显示通用失效视图，不显示重试', (tester) async {
    final harness = T16Harness(
      service: FixtureTalkRecordDetailService(const []),
    );
    await pumpDetailPage(tester, harness);
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('talk_record_invalid_view')),
      findsOneWidget,
    );
    expect(find.text(t.talkRecord.invalidBody), findsOneWidget);
    expect(
      find.byKey(const ValueKey('talk_record_invalid_back')),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('talk_record_detail_retry')),
      findsNothing,
    );
    expect(find.text(t.talkRecord.loadFailedTitle), findsNothing);
    expect(find.byKey(const ValueKey('talk_record_player_bar')), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final entry in <String, Object>{
    '5xx 业务异常': const TalkRecordApiException(
      ErrorCode.INTERNAL_SERVER_ERROR,
      'boom',
    ),
    '未知异常': StateError('network down'),
  }.entries) {
    testWidgets('非 404 加载失败（${entry.key}）仍显示加载失败与重试', (tester) async {
      final harness = T16Harness(service: _ThrowingDetailService(entry.value));
      await pumpDetailPage(tester, harness);
      await tester.pumpAndSettle();

      expect(find.text(t.talkRecord.loadFailedTitle), findsOneWidget);
      expect(
        find.byKey(const ValueKey('talk_record_detail_retry')),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey('talk_record_invalid_view')),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('已加载后撤权（reload 返回 404）：切换通用失效视图且不泄露旧记录', (tester) async {
    final service = _RevokingDetailService();
    final harness = T16Harness(service: service);
    await pumpDetailPage(tester, harness);
    await tester.pumpAndSettle();

    expect(find.text(t.talkRecord.summarySectionTitle), findsOneWidget);
    final recordTitle = service.entries.first.record.title;
    expect(recordTitle, isNotEmpty);
    expect(find.text(recordTitle), findsOneWidget);

    service.revoked = true;
    final container = ProviderScope.containerOf(
      tester.element(find.byType(TalkRecordDetailPage)),
    );
    await container.read(talkRecordDetailProvider.notifier).reload();
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('talk_record_invalid_view')),
      findsOneWidget,
    );
    expect(find.text(t.talkRecord.invalidBody), findsOneWidget);
    expect(find.text(t.talkRecord.summarySectionTitle), findsNothing);
    expect(find.text(recordTitle), findsNothing);
    expect(find.byKey(const ValueKey('talk_record_player_bar')), findsNothing);
    expect(
      find.byKey(const ValueKey('talk_record_detail_retry')),
      findsNothing,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('删除后返回详情（服务端白名单 deleted_at）：通用失效视图，不残留正文', (tester) async {
    final service = _DeletedDetailService();
    final harness = T16Harness(service: service);
    await pumpDetailPage(tester, harness);
    await tester.pumpAndSettle();
    expect(find.text(t.talkRecord.summarySectionTitle), findsOneWidget);

    // 模拟 cleanup 页删除成功后返回详情触发 reload：服务端仅返回白名单。
    service.deleted = true;
    final container = ProviderScope.containerOf(
      tester.element(find.byType(TalkRecordDetailPage)),
    );
    await container.read(talkRecordDetailProvider.notifier).reload();
    await tester.pumpAndSettle();

    expect(
      find.byKey(const ValueKey('talk_record_invalid_view')),
      findsOneWidget,
    );
    expect(find.text(t.talkRecord.summarySectionTitle), findsNothing);
    expect(find.byKey(const ValueKey('talk_record_player_bar')), findsNothing);
    expect(
      find.byKey(const ValueKey('talk_record_detail_retry')),
      findsNothing,
    );
    expect(tester.takeException(), isNull);
  });
}

/// 删除后模拟服务端 §11.3 白名单响应（无标题/摘要；summary/marks 不应被请求）。
class _DeletedDetailService extends FixtureTalkRecordDetailService {
  _DeletedDetailService()
    : super(TalkRecordFixtureScenarios.transcribedWithSummary().entries);

  bool deleted = false;

  @override
  Future<TalkRecordFetched<TalkRecordModel>> record(EntityId id) async {
    if (!deleted) return super.record(id);
    return TalkRecordFetched(
      TalkRecordModel.fromJson({
        'id': id,
        'logical_deleted': true,
        'deleted_at': '2026-12-25T06:00:00Z',
        'cleanup_status': 'pending',
        'revision': 3,
        'capabilities_for_actor': {
          'edit': false,
          'share': false,
          'export': false,
          'can_delete': false,
          'playback': false,
        },
      }),
      etag: '"3"',
    );
  }

  @override
  Future<TalkRecordFetched<TalkRecordSummaryModel>> summary(EntityId id) {
    if (deleted) {
      throw StateError('deleted record must not request summary');
    }
    return super.summary(id);
  }

  @override
  Future<TalkRecordCursorPage<TalkRecordMarkModel>> marks(
    EntityId id, {
    String cursor = '',
    int? limit,
  }) {
    if (deleted) {
      throw StateError('deleted record must not request marks');
    }
    return super.marks(id, cursor: cursor, limit: limit);
  }
}
