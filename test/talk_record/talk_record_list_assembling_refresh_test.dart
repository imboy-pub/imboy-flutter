/// GAP-13④：上传完成后列表停在「音频合成中」。
///
/// 服务端 complete 受理时记录常为 `assembling`，装配完成由后台任务异步推进
/// 到 `available`。列表在存在 assembling 记录时应做有界后台刷新，直到状态
/// 离开 assembling 或达到上限；刷新失败不得覆盖已加载列表，页面销毁/账号
/// 切换后必须停止轮询。
library;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/talk_record/presentation/talk_record_entry_context.dart';
import 'package:imboy/store/model/talk_record/talk_record_model.dart';

import 'talk_record_list_page_test.dart' show FakeListService, pumpList;

TalkRecordModel _record({String media = 'assembling'}) {
  return TalkRecordModel.fromJson({
    'id': 101,
    'title': '上传记录',
    'media_status': media,
    'capture_status': 'ended',
    'duration_ms': 88_000,
    'processing_mode': 'record_only',
    'transcript_status': 'not_requested',
    'visibility': 'owner_only',
  });
}

void main() {
  setUpAll(() async {
    await LocaleSettings.setLocale(AppLocale.zhCn);
  });

  testWidgets('assembling 记录自动刷新到 available 后停止轮询', (tester) async {
    final service = FakeListService(records: [_record()]);
    await pumpList(
      tester,
      entryContext: const TalkRecordEntryContext.personal(),
      service: service,
    );
    await tester.pump();
    await tester.pump();

    expect(service.pageCalls, hasLength(1));
    expect(find.text(t.talkRecord.statusAssembling), findsOneWidget);

    service.records = [_record(media: 'available')];
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(service.pageCalls, hasLength(2));
    expect(find.text(t.talkRecord.statusAssembling), findsNothing);
    expect(find.text(t.talkRecord.statusRecordOnly), findsOneWidget);

    await tester.pump(const Duration(seconds: 10));
    expect(service.pageCalls, hasLength(2));

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('后台刷新失败保留已加载列表并在下个周期重试', (tester) async {
    final service = FakeListService(records: [_record()]);
    await pumpList(
      tester,
      entryContext: const TalkRecordEntryContext.personal(),
      service: service,
    );
    await tester.pump();
    await tester.pump();
    expect(service.pageCalls, hasLength(1));

    service.error = StateError('temporary network failure');
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(service.pageCalls, hasLength(2));
    expect(find.text(t.talkRecord.statusAssembling), findsOneWidget);
    expect(find.text(t.talkRecord.loadFailedTitle), findsNothing);

    service.error = null;
    service.records = [_record(media: 'available')];
    await tester.pump(const Duration(seconds: 2));
    await tester.pump();

    expect(service.pageCalls, hasLength(3));
    expect(find.text(t.talkRecord.statusAssembling), findsNothing);
    expect(find.text(t.talkRecord.statusRecordOnly), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('页面销毁后取消待执行的自动刷新', (tester) async {
    final service = FakeListService(records: [_record()]);
    await pumpList(
      tester,
      entryContext: const TalkRecordEntryContext.personal(),
      service: service,
    );
    await tester.pump();
    await tester.pump();
    expect(service.pageCalls, hasLength(1));

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 10));

    expect(service.pageCalls, hasLength(1));
  });
}
