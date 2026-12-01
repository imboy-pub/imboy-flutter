import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/config/routes.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/chat/legacy_upload_recovery.dart';
import 'package:imboy/store/repository/attachment_upload_task_repo_sqlite.dart';

AttachmentUploadTask task(String error) => AttachmentUploadTask(
  id: 'old-id',
  userId: '101',
  scope: 'private',
  scopeRef: null,
  fileName: 'original.png',
  mime: 'image/png',
  plainSize: 3,
  plainSha256: 'hash',
  objectKey: 'old-key',
  stage: AttachmentUploadStage.putDone,
  cipher: 'AES-256-GCM',
  bindingHash: 'hash',
  keyRef: 'old-id',
  ciphertextSha256: null,
  anchorMsgId: 'anchor',
  lastError: error,
  createdAt: 1,
  updatedAt: 1,
);

void main() {
  test('重新选择的文件必须与旧任务大小和摘要均一致', () {
    final bytes = Uint8List.fromList([1, 2, 3]);
    final original = task('legacy_reselect');
    final matching = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'plain_sha256': sha256.convert(bytes).toString(),
    });
    expect(matchesLegacyUpload(matching, bytes), isTrue);
    expect(
      matchesLegacyUpload(matching, Uint8List.fromList([1, 2, 4])),
      isFalse,
    );
    expect(matchesLegacyUpload(matching, Uint8List.fromList([1, 2])), isFalse);
  });

  test('单聊任务保留原会话与消息定位参数', () {
    final original = task('legacy_reselect');
    final row = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'business_intent': jsonEncode({
        'peer_id': '2002',
        'chat_type': 'c2c',
        'message_id': 'anchor',
      }),
    });
    final entry = legacyUploadRecoveryEntryFor(row);
    expect(entry.kind, LegacyUploadRecoveryKind.directChat);
    expect(entry.route, '/chat/2002?type=C2C&msg_id=anchor');
  });

  test('群聊任务按群会话类型定位原消息', () {
    final original = task('legacy_reselect');
    final row = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'business_intent': jsonEncode({
        'peer_id': '3003',
        'chat_type': 'c2g',
        'message_id': 'group-anchor',
      }),
    });
    final entry = legacyUploadRecoveryEntryFor(row);
    expect(entry.kind, LegacyUploadRecoveryKind.groupChat);
    expect(entry.route, '/chat/3003?type=C2G&msg_id=group-anchor');
  });

  test('频道与朋友圈任务定位到各自业务页面', () {
    final original = task('legacy_return_page');
    final channel = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'scope': 'channel',
      'scope_ref': 'channel-77',
    });
    final moment = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'scope': 'moment',
      'scope_ref': null,
    });
    expect(
      legacyUploadRecoveryEntryFor(channel).route,
      '/channel/channel-77',
    );
    expect(
      legacyUploadRecoveryEntryFor(moment).route,
      AppRoutes.momentCreate,
    );
  });

  test('缺少来源身份的 private 上传不伪造定位目标', () {
    final entry = legacyUploadRecoveryEntryFor(task('legacy_return_page'));
    expect(entry.kind, LegacyUploadRecoveryKind.unknown);
    expect(entry.route, isNull);
  });

  testWidgets('失败附件列表显示来源并定位到原单聊消息', (tester) async {
    final original = task('legacy_reselect');
    final row = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'id': 'chat-inbox-id',
      'business_intent': jsonEncode({
        'peer_id': '2002',
        'chat_type': 'c2c',
        'message_id': 'anchor',
      }),
    });
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: TextButton(
              onPressed: () => showLegacyUploadRecoveryInbox(context, [row]),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: '/chat/:peerId',
          builder: (context, state) => Scaffold(
            body: Text(
              '${state.pathParameters['peerId']}|'
              '${state.uri.queryParameters['msg_id']}',
            ),
          ),
        ),
      ],
    );
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.textContaining('2002'), findsOneWidget);
    expect(find.textContaining('original.png'), findsOneWidget);
    await tester.tap(find.text(t.common.details));
    await tester.pumpAndSettle();
    expect(find.text('2002|anchor'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    router.dispose();
  });

  testWidgets('用户核对后可主动选择文件发送新消息', (tester) async {
    var chosen = false;
    await tester.pumpWidget(
      MaterialApp(
        builder: AppLoading.init(),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showLegacyUploadRecovery(
              context,
              task('legacy_reselect'),
              outboxMayExist: false,
              selectAndSend: () async {
                chosen = true;
              },
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.textContaining('original.png'), findsOneWidget);
    expect(find.textContaining('新消息'), findsWidgets);
    await tester.tap(find.text(t.common.legacyUploadSelectOriginal));
    await tester.pumpAndSettle();
    expect(chosen, isTrue);
  });

  testWidgets('已有 outbox 的记录只提示核对，不提供再次上传', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      MaterialApp(
        builder: AppLoading.init(),
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showLegacyUploadRecovery(
              context,
              task('legacy_outbox_check'),
              outboxMayExist: true,
              selectAndSend: () async {
                retried = true;
              },
            ),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text(t.common.legacyUploadOutboxCheck), findsOneWidget);
    expect(find.text(t.common.legacyUploadSelectOriginal), findsNothing);
    expect(retried, isFalse);
  });
}
