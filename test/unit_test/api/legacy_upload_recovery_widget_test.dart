import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';
import 'package:imboy/component/ui/app_loading.dart';
import 'package:imboy/component/upload/business_attachment_recovery_button.dart';
import 'package:imboy/config/routes.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/page/chat/chat/chat_header_actions.dart';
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
  testWidgets('聊天头部保留设置入口，失效账号不能打开失败附件列表', (tester) async {
    var openedSettings = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          appBar: AppBar(
            actions: buildChatHeaderActions(
              ownerGeneration: 1,
              isCurrent: () => false,
              onSettings: () => openedSettings = true,
              color: Colors.blue,
            ),
          ),
        ),
      ),
    );
    expect(find.byTooltip(t.common.legacyUploadRecoveryTitle), findsOneWidget);
    await tester.tap(find.byTooltip(t.common.chatSettings));
    expect(openedSettings, isTrue);
    await tester.tap(find.byTooltip(t.common.legacyUploadRecoveryTitle));
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(tester.takeException(), isNull);
  });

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

  test('匹配重选沿用原消息锚点，不铸造新消息标识', () {
    final original = task('legacy_reselect');
    // UP-02：同一重选上下文解析结果稳定，提交身份唯一。
    expect(legacyReselectMessageId(original), 'anchor');
    expect(
      legacyReselectMessageId(original),
      legacyReselectMessageId(original),
    );
    final anchorless = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'anchor_msg_id': null,
    });
    expect(legacyReselectMessageId(anchorless), isNull);
    expect(legacyReselectMessageId(null), isNull);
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

  test('完整旧私聊来源只打开选中附件的发送确认入口', () {
    final original = task('legacy_reselect');
    final uid = original.userId;
    final intent = {
      'author_id': uid,
      'peer_id': '2002',
      'chat_type': 'c2c',
      'message_id': 'anchor',
      'state': 'uploading',
      'conversation_uk3': 'C2C_${uid}_2002',
    };
    final row = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'scope': 'c2c',
      'scope_ref': 'c2c:$uid:2002',
      'business_intent': jsonEncode(intent),
    });
    expect(row.hasVerifiedLegacyDirectChatIdentity, isTrue);
    final route = Uri.parse(legacyUploadRecoveryEntryFor(row).route!);
    expect(route.path, '/chat/2002');
    expect(route.queryParameters['upload_recovery_task'], original.id);
    expect(route.queryParameters['msg_id'], isNull);
    for (final field in [
      'author_id',
      'peer_id',
      'message_id',
      'conversation_uk3',
    ]) {
      final corrupt = AttachmentUploadTask.fromMap({
        ...row.toMap(),
        'business_intent': jsonEncode({...intent, field: 'different'}),
      });
      expect(corrupt.hasVerifiedLegacyDirectChatIdentity, isFalse);
    }
  });

  test('可信新旧群任务打开选中上传，归属不一致时不提供恢复入口', () {
    const intent = {
      'author_id': '101',
      'peer_id': '77',
      'chat_type': 'c2g',
      'message_id': 'anchor',
      'conversation_uk3': 'C2G_101_77',
      'state': 'uploading',
    };
    for (final origin in [
      null,
      const AttachmentRecoveryOrigin(AttachmentRecoverySurface.groupChat)
          .encode(),
    ]) {
      final row = AttachmentUploadTask.fromMap({
        ...task('legacy_reselect').toMap(),
        'scope': 'group',
        'scope_ref': '77',
        'business_intent': jsonEncode(intent),
        'recovery_origin': origin,
      });
      final entry = legacyUploadRecoveryEntryFor(row);
      final route = Uri.parse(entry.route!);
      expect(entry.kind, LegacyUploadRecoveryKind.groupChat);
      expect(route.path, '/chat/77');
      expect(route.queryParameters, {
        'type': 'C2G',
        'upload_recovery_task': row.id,
      });
      for (final mismatched in [
        {'scope_ref': '78'},
        {'user_id': '202'},
        {'anchor_msg_id': 'different-anchor'},
        {
          'business_intent': jsonEncode({
            ...intent,
            'conversation_uk3': 'C2G_77_101',
          }),
        },
      ]) {
        final foreign = AttachmentUploadTask.fromMap({
          ...row.toMap(),
          ...mismatched,
        });
        expect(foreign.hasVerifiedChatRecoveryIdentity, isFalse);
        expect(
          Uri.parse(legacyUploadRecoveryEntryFor(foreign).route!)
              .queryParameters['upload_recovery_task'],
          isNull,
        );
      }
    }
  });

  test('群聊任务按群会话类型定位原消息', () {
    final original = task('legacy_reselect');
    final row = AttachmentUploadTask.fromMap({
      ...original.toMap(),
      'anchor_msg_id': 'group-anchor',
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

  test('消息定位优先使用已保存的锚点，缺少锚点时使用业务消息 ID', () {
    for (final anchor in <String?>['saved-anchor', '', null]) {
      final row = AttachmentUploadTask.fromMap({
        ...task('legacy_reselect').toMap(),
        'anchor_msg_id': anchor,
        'business_intent': jsonEncode({
          'peer_id': '3003',
          'chat_type': 'c2g',
          'message_id': 'intent-anchor',
        }),
      });
      final messageId = anchor == 'saved-anchor'
          ? 'saved-anchor'
          : 'intent-anchor';
      expect(
        legacyUploadRecoveryEntryFor(row).route,
        '/chat/3003?type=C2G&msg_id=$messageId',
      );
    }
  });

  test('旧频道和朋友圈记录保留但不猜测来源', () {
    for (final scope in ['channel', 'moment']) {
      final row = AttachmentUploadTask.fromMap({
        ...task('legacy_return_page').toMap(),
        'scope': scope,
        'scope_ref': scope == 'channel' ? '77' : null,
      });
      expect(legacyUploadRecoveryEntryFor(row).route, isNull);
    }
  });

  test('按持久化来源将所选任务交给正确业务页面', () {
    const destinations = {
      AttachmentRecoverySurface.channelCompose: '/channel/77/compose',
      AttachmentRecoverySurface.channelEdit: '/channel/77/edit',
      AttachmentRecoverySurface.channelPublish: '/channel/77',
      AttachmentRecoverySurface.momentCreate: AppRoutes.momentCreate,
    };
    for (final item in destinations.entries) {
      final row = AttachmentUploadTask.fromMap({
        ...task('legacy_return_page').toMap(),
        'scope': item.key.scope,
        'scope_ref': item.key.scope == 'channel' ? '77' : null,
        'recovery_origin': AttachmentRecoveryOrigin(item.key).encode(),
      });
      final route = Uri.parse(legacyUploadRecoveryEntryFor(row).route!);
      expect(route.path, item.value);
      expect(route.queryParameters['upload_recovery_task'], row.id);
    }
  });

  test('资料恢复路由携带原任务，头像和背景各自有明确来源', () {
    for (final surface in [
      AttachmentRecoverySurface.profileAvatar,
      AttachmentRecoverySurface.profileBackground,
    ]) {
      final profile = AttachmentUploadTask.fromMap({
        ...task('generic failure').toMap(),
        'scope': 'public',
        'recovery_origin': AttachmentRecoveryOrigin(surface).encode(),
      });
      final route = Uri.parse(legacyUploadRecoveryEntryFor(profile).route!);
      expect(route.path, '/personal_info/profile');
      expect(route.queryParameters['upload_recovery_task'], profile.id);
      expect(route.queryParameters['upload_recovery_surface'], surface.name);
    }
  });

  testWidgets('从清单返回可信来源重选，已有提交则进入业务页面核对', (tester) async {
    final row = AttachmentUploadTask.fromMap({
      ...task('attachment intent rejected').toMap(),
      'scope': 'moment',
      'stage': AttachmentUploadStage.abandoned.value,
      'recovery_origin': const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.momentCreate,
      ).encode(),
    });
    final submitting = AttachmentUploadTask.fromMap({
      ...row.toMap(),
      'stage': AttachmentUploadStage.confirmed.value,
      'last_error': attachmentRecoveryDispatching,
    });
    expect(
      legacyUploadRecoveryEntryFor(submitting).route,
      AppRoutes.momentFeed,
    );
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: TextButton(
              onPressed: () => showLegacyUploadRecoveryInbox(context, [
                row,
              ], onlyUnseen: false),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.momentCreate,
          builder: (context, state) =>
              Scaffold(body: Text(state.uri.toString())),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.textContaining(t.common.attachmentRecoveryReselect));
    await tester.pumpAndSettle();
    expect(find.text(AppRoutes.momentCreate), findsOneWidget);
  });

  test('缺少来源身份的 private 上传不伪造定位目标', () {
    final entry = legacyUploadRecoveryEntryFor(task('legacy_return_page'));
    expect(entry.kind, LegacyUploadRecoveryKind.unknown);
    expect(entry.route, isNull);
  });

  testWidgets('频道旧任务缺少频道 ID 时提示先核对发布状态', (tester) async {
    final row = AttachmentUploadTask.fromMap({
      ...task('legacy_return_page').toMap(),
      'scope': 'channel',
      'recovery_origin': const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.channelPublish,
      ).encode(),
    });
    expect(legacyUploadRecoveryEntryFor(row).route, isNull);
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showLegacyUploadRecoveryInbox(context, [
              row,
            ], onlyUnseen: false),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining(t.common.attachmentRecoveryUnavailable),
      findsOneWidget,
    );
    expect(
      find.textContaining(t.common.attachmentRecoveryCheckSubmission),
      findsOneWidget,
    );
    expect(
      find.textContaining(t.common.attachmentRecoveryReselect),
      findsOneWidget,
    );
    expect(find.text(t.common.details), findsNothing);
  });

  testWidgets('关闭失败附件列表后仍可手动打开并定位同一条未处理记录', (tester) async {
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
            body: Column(
              children: [
                TextButton(
                  onPressed: () =>
                      showLegacyUploadRecoveryInbox(context, [row]),
                  child: const Text('open'),
                ),
                TextButton(
                  onPressed: () => showLegacyUploadRecoveryInbox(context, [
                    row,
                  ], onlyUnseen: false),
                  child: const Text('manual'),
                ),
              ],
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
    await tester.tap(find.text(t.common.cancel));
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.textContaining('original.png'), findsNothing);
    await tester.tap(find.text('manual'));
    await tester.pumpAndSettle();
    expect(find.textContaining('original.png'), findsOneWidget);
    await tester.tap(find.text(t.common.details));
    await tester.pumpAndSettle();
    expect(find.text('2002|anchor'), findsOneWidget);
    router.pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('manual'));
    await tester.pumpAndSettle();
    expect(find.textContaining('original.png'), findsOneWidget);
    await tester.tap(find.text(t.common.details));
    await tester.pumpAndSettle();
    expect(find.text('2002|anchor'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    router.dispose();
  });

  testWidgets('朋友圈失败清单打开原创建入口，不自动续传或发布', (tester) async {
    final row = AttachmentUploadTask.fromMap({
      ...task('legacy_return_page').toMap(),
      'id': 'moment-recovery-handoff',
      'scope': 'moment',
      'scope_ref': null,
      'recovery_origin': const AttachmentRecoveryOrigin(
        AttachmentRecoverySurface.momentCreate,
      ).encode(),
    });
    String? openedTask;
    var applied = false;
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => Scaffold(
            body: TextButton(
              onPressed: () => showLegacyUploadRecoveryInbox(context, [
                row,
              ], onlyUnseen: false),
              child: const Text('open'),
            ),
          ),
        ),
        GoRoute(
          path: AppRoutes.momentCreate,
          builder: (context, state) {
            openedTask = state.uri.queryParameters['upload_recovery_task'];
            return Scaffold(
              body: BusinessAttachmentRecoveryButton(
                surface: AttachmentRecoverySurface.momentCreate,
                onRecovered: (_) => applied = true,
              ),
            );
          },
        ),
      ],
    );
    await tester.pumpWidget(
      TranslationProvider(child: MaterialApp.router(routerConfig: router)),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(t.common.details));
    await tester.pumpAndSettle();
    expect(openedTask, row.id);
    expect(find.text(t.common.attachmentRecoveryContinue), findsOneWidget);
    expect(applied, isFalse);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    router.dispose();
  });

  testWidgets('手动打开空列表显示空状态', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => showLegacyUploadRecoveryInbox(
              context,
              const [],
              onlyUnseen: false,
            ),
            child: const Text('manual'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('manual'));
    await tester.pumpAndSettle();
    expect(find.text(t.common.noData), findsOneWidget);
    expect(find.text(t.common.details), findsNothing);
    expect(find.text(t.common.legacyUploadReturnToOriginalPage), findsNothing);
  });

  testWidgets('列表展示后切换账号不再跳转到旧账号的原消息', (tester) async {
    var current = true;
    bool? navigated;
    final row = AttachmentUploadTask.fromMap({
      ...task('legacy_reselect').toMap(),
      'id': 'session-inbox-id',
      'business_intent': jsonEncode({
        'peer_id': '2002',
        'chat_type': 'c2c',
        'message_id': 'anchor',
      }),
    });
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              navigated = await showLegacyUploadRecoveryInbox(
                context,
                [row],
                isCurrent: () => current,
                onlyUnseen: false,
              );
            },
            child: const Text('manual'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('manual'));
    await tester.pumpAndSettle();
    expect(find.textContaining('original.png'), findsOneWidget);
    current = false;
    await tester.tap(find.text(t.common.details));
    await tester.pumpAndSettle();
    expect(navigated, isFalse);
    expect(find.text('manual'), findsOneWidget);
    expect(tester.takeException(), isNull);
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
