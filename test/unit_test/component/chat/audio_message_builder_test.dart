// AudioMessageBuilder 双路径接管测试（A03 工作包）。
//
// 覆盖：
//   1. AudioMessageViewModel 适配层：Core AudioMessage / 旧 CustomMessage
//      字段映射与脏数据容错；
//   2. 双路径渲染：下载失败占位（两条路径同构）；
//   3. 失败占位点击重试（回到加载态）；
//   4. 加载成功后播放回调携带真实消息 ID（core / custom 两条路径）；
//   5. 波形插件不可用时降级为简化波形（无 AudioFileWaveforms）；
//   6. dispose：AnimationController/PlayerController 释放无异常，
//      卸载后在途异步任务不再 setState；
//   7. 未读/已播提示与播放进度时长显示。
//
// 注：下载链路使用 s3:// 触发 IMBoyCacheManager scheme 白名单拦截
//（SSRF 防护，确定性快速失败）；成功链路经 loadAudioOverride（
// @visibleForTesting 注入点）绕过网络，给本地真实文件。

import 'dart:async';
import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/component/chat/audio_message_adapter.dart';
import 'package:imboy/component/chat/message_audio_builder_mobile.dart'
    as owned_audio
    show AudioMessageBuilder;
import 'package:shared_preferences/shared_preferences.dart';

/// 测试用户（当前登录者 id == authorId 时视为自己发送）
const testUserId = 'current_user_id';

AudioMessage buildCoreMessage({
  String id = 'core_msg_real_id',
  String authorId = testUserId,
  String source = 's3://local-test/voice_core.ogg',
  Duration duration = const Duration(milliseconds: 2600),
  Map<String, dynamic>? metadata,
  List<double>? waveform,
}) {
  return AudioMessage(
    id: id,
    authorId: authorId,
    createdAt: DateTime.fromMillisecondsSinceEpoch(1735600000000, isUtc: true),
    source: source,
    duration: duration,
    text: '',
    size: 2048,
    waveform: waveform,
    metadata:
        metadata ??
        {
          'msg_type': 'voice',
          'played': true, // 跳过已读标记的 SQLite 写入（单测无库）
        },
  );
}

CustomMessage buildCustomMessage({
  String id = 'custom_msg_real_id',
  String authorId = testUserId,
  Map<String, dynamic>? metadata,
}) {
  return CustomMessage(
    id: id,
    authorId: authorId,
    createdAt: DateTime.fromMillisecondsSinceEpoch(1735600000000, isUtc: true),
    metadata:
        metadata ??
        {
          'msg_type': 'voice',
          'uri': 's3://local-test/voice_custom.ogg',
          'duration_ms': 2600,
          'played': true, // 跳过已读标记的 SQLite 写入（单测无库）
        },
  );
}

/// 成功路径注入点用的本地真实文件（2048 字节伪数据）
File createDummyAudioFile(Directory dir) {
  final file = File('${dir.path}/dummy_voice.ogg');
  file.writeAsBytesSync(List<int>.generate(2048, (i) => i % 256));
  return file;
}

Widget wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

/// 在 FakeAsync 之外等待真实 IO/平台通道完成，再回填一帧
Future<void> settleRealIo(WidgetTester tester, {int rounds = 4}) async {
  await tester.runAsync(() async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
  });
  await tester.pump();
  for (var i = 1; i < rounds; i++) {
    if (find.text('点击重试').evaluate().isNotEmpty &&
        find.byType(CupertinoActivityIndicator).evaluate().isEmpty) {
      break;
    }
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 120));
    });
    await tester.pump();
  }
}

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
  });

  group('AudioMessageViewModel 适配层（双路径字段映射）', () {
    test('fromCore 映射 id/authorId/source/waveform/metadata', () {
      final vm = AudioMessageViewModel.fromCore(
        buildCoreMessage(
          waveform: const [0.1, 0.5, 0.9],
          metadata: {'msg_type': 'voice', 'played': true, 'duration_ms': 2600},
        ),
      );

      expect(vm.messageId, 'core_msg_real_id');
      expect(vm.authorId, testUserId);
      expect(vm.sourceUri, 's3://local-test/voice_core.ogg');
      expect(vm.durationMs, 2600);
      expect(vm.waveform, [0.1, 0.5, 0.9]);
      expect(vm.played, isTrue);
    });

    test('fromCore duration_ms 缺失时回退 core duration', () {
      final vm = AudioMessageViewModel.fromCore(
        buildCoreMessage(metadata: const {'msg_type': 'voice', 'played': true}),
      );
      expect(vm.durationMs, 2600);
    });

    test('fromCore duration_ms 脏数据（字符串）可解析', () {
      final vm = AudioMessageViewModel.fromCore(
        buildCoreMessage(
          metadata: {
            'msg_type': 'voice',
            'played': true,
            'duration_ms': '3100',
          },
        ),
      );
      expect(vm.durationMs, 3100);
    });

    test('fromCustom 映射 metadata.uri/duration_ms/waveform', () {
      final vm = AudioMessageViewModel.fromCustom(
        buildCustomMessage(
          metadata: {
            'msg_type': 'voice',
            'uri': 'https://files.example.com/a.mp3',
            'duration_ms': 1800,
            'waveform': <dynamic>[0.2, 0.4, 0.8],
            'played': false,
          },
        ),
      );

      expect(vm.messageId, 'custom_msg_real_id');
      expect(vm.authorId, testUserId);
      expect(vm.sourceUri, 'https://files.example.com/a.mp3');
      expect(vm.durationMs, 1800);
      expect(vm.waveform, [0.2, 0.4, 0.8]);
      expect(vm.played, isFalse);
    });

    test('fromCustom uri 缺失时 sourceUri 为空串（进入错误占位）', () {
      final vm = AudioMessageViewModel.fromCustom(
        buildCustomMessage(metadata: const {'msg_type': 'voice'}),
      );
      expect(vm.sourceUri, isEmpty);
    });

    test('tryFromMessage 按运行时类型分发，其余类型返回 null', () {
      expect(
        AudioMessageViewModel.tryFromMessage(buildCoreMessage()),
        isNotNull,
      );
      expect(
        AudioMessageViewModel.tryFromMessage(buildCustomMessage()),
        isNotNull,
      );
      expect(
        AudioMessageViewModel.tryFromMessage(
          TextMessage(
            id: 't1',
            authorId: testUserId,
            createdAt: DateTime.now(),
            text: 'hello',
          ),
        ),
        isNull,
      );
    });
  });

  group('AudioMessageBuilder 正式 AudioMessage 渲染路径', () {
    late Directory tmpDir;

    setUp(() {
      tmpDir = Directory.systemTemp.createTempSync('audio_builder_test');
    });

    tearDown(() {
      tmpDir.deleteSync(recursive: true);
    });

    testWidgets('下载失败（s3:// scheme 拦截）→ 失败占位，不泄露 URI', (tester) async {
      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(metadata: null),
          ),
        ),
      );
      await settleRealIo(tester);

      expect(find.text('点击重试'), findsOneWidget);
      // 占位 UI 不渲染消息内容/资源地址
      expect(find.textContaining('s3://'), findsNothing);
      expect(find.byType(CupertinoActivityIndicator), findsNothing);
    });

    testWidgets('下载失败占位点击重试 → 回到加载态（受控延迟失败观察）', (tester) async {
      // 第 1 次加载立即失败；重试走受控延迟失败，加载态才可观察
      //（s3:// 白名单拦截在微任务内即失败，瞬态加载帧无法断言）
      var attempt = 0;
      final delayedFail = Completer<File>();
      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(metadata: null),
            loadAudioOverride: (_) {
              attempt += 1;
              if (attempt == 1) {
                return Future<File>.error(Exception('first fail'));
              }
              return delayedFail.future;
            },
          ),
        ),
      );
      await settleRealIo(tester);
      expect(find.text('点击重试'), findsOneWidget);

      // 点占位文案（GestureDetector 内）触发重试
      await tester.tap(find.text('点击重试'));
      await tester.pump();
      await tester.pump();

      // 重试已发起：受控失败挂起 → 加载态可观察
      expect(attempt, 2, reason: '点击重试应再次发起下载');
      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);

      // 第二次失败完成 → 回到失败占位（重试闭环）
      await tester.runAsync(() async {
        delayedFail.completeError(Exception('retry fail'));
        await Future<void>.delayed(const Duration(milliseconds: 120));
      });
      await tester.pump();
      expect(find.text('点击重试'), findsOneWidget);
      expect(find.byType(CupertinoActivityIndicator), findsNothing);
    });

    testWidgets('加载成功 → 播放 UI 渲染 + onPlayPauseCore 携带真实消息 ID', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);
      String? capturedId;
      String? capturedPath;

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(),
            loadAudioOverride: (_) async => dummyFile,
            onPlayPauseCore: (path, msg, totalDuration) {
              capturedId = msg.id;
              capturedPath = path;
            },
          ),
        ),
      );
      await settleRealIo(tester);

      // 加载成功：无占位、无 loading
      expect(find.text('点击重试'), findsNothing);
      expect(find.byType(CupertinoActivityIndicator), findsNothing);

      // 点击播放
      await tester.tap(find.byType(owned_audio.AudioMessageBuilder));
      await tester.pump();

      expect(capturedId, 'core_msg_real_id', reason: '播放回调必须携带真实消息 ID');
      expect(capturedPath, dummyFile.path);
    });

    testWidgets('加载成功 → 波形插件不可用降级为简化波形', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(),
            loadAudioOverride: (_) async => dummyFile,
          ),
        ),
      );
      await settleRealIo(tester, rounds: 6);

      // 测试环境无 audio_waveforms 平台通道 → preparePlayer 失败 → 降级
      expect(find.byType(AudioFileWaveforms), findsNothing);
      final simplePainters = tester.widgetList<CustomPaint>(
        find.byWidgetPredicate(
          (w) => w is CustomPaint && w.painter != null && w.child == null,
        ),
      );
      expect(simplePainters, isNotEmpty, reason: '应渲染简化波形 CustomPaint');
    });

    testWidgets('dispose 释放无异常，卸载后在途异步任务不再 setState', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);
      final completer = Completer<File>();

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(),
            loadAudioOverride: (_) => completer.future,
          ),
        ),
      );
      // 处于加载态
      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);

      // 卸载（AnimationController / PlayerController dispose）
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));

      // 卸载后异步任务才完成 → 不允许 setState / 异常
      await tester.runAsync(() async {
        completer.complete(dummyFile);
        await Future<void>.delayed(const Duration(milliseconds: 120));
      });
      await tester.pump();

      expect(tester.takeException(), isNull);
    });

    testWidgets('播放回调抛出异常 → Builder 捕获不崩溃（toast 呈现路径）', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);
      var playRequests = 0;

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(),
            loadAudioOverride: (_) async => dummyFile,
            onPlayPauseCore: (path, msg, totalDuration) {
              playRequests++;
              throw StateError('synthetic playback failure');
            },
          ),
        ),
      );
      await settleRealIo(tester);

      await tester.tap(find.byType(owned_audio.AudioMessageBuilder));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      // 回调已被调用且抛出；异常由 Builder 捕获（错误经 AppLoading toast
      // 呈现，不依赖 TranslationProvider inherited widget），不得冒泡崩溃
      expect(playRequests, 1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('未读提示：非作者且未播放时显示红点，已播后消失', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);

      // 未播放（peer 发送）
      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(
              authorId: 'peer_user_id',
              metadata: {'msg_type': 'voice', 'played': false},
            ),
            loadAudioOverride: (_) async => dummyFile,
          ),
        ),
      );
      await settleRealIo(tester);
      expect(
        find.byKey(const ValueKey('voice_unread_indicator')),
        findsOneWidget,
      );

      // 已播放
      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(
              authorId: 'peer_user_id',
              metadata: {'msg_type': 'voice', 'played': true},
            ),
            loadAudioOverride: (_) async => dummyFile,
          ),
        ),
      );
      await settleRealIo(tester);
      expect(
        find.byKey(const ValueKey('voice_unread_indicator')),
        findsNothing,
      );
    });

    testWidgets('播放中显示 当前位置/总时长', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            audioMessage: buildCoreMessage(
              duration: const Duration(milliseconds: 2600),
            ),
            loadAudioOverride: (_) async => dummyFile,
            isPlaying: true,
            isPaused: false,
            currentPositionMs: 0,
            currentDurationMs: 3000,
          ),
        ),
      );
      await settleRealIo(tester);

      expect(find.textContaining('00:03'), findsOneWidget);
    });
  });

  group('AudioMessageBuilder 旧 CustomMessage 兼容路径', () {
    late Directory tmpDir;

    setUp(() {
      tmpDir = Directory.systemTemp.createTempSync('audio_builder_test');
    });

    tearDown(() {
      tmpDir.deleteSync(recursive: true);
    });

    testWidgets('下载失败 → 失败占位（与 core 路径同构）', (tester) async {
      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            message: buildCustomMessage(
              metadata: {
                'msg_type': 'voice',
                'uri': 's3://local-test/voice_custom.ogg',
                'duration_ms': 2600,
              },
            ),
          ),
        ),
      );
      await settleRealIo(tester);

      expect(find.text('点击重试'), findsOneWidget);
      expect(find.textContaining('s3://'), findsNothing);
    });

    testWidgets('加载成功 → onPlayPause 携带真实消息 ID', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);
      String? capturedId;

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            message: buildCustomMessage(),
            loadAudioOverride: (_) async => dummyFile,
            onPlayPause: (path, msg, totalDuration) {
              capturedId = msg.id;
            },
          ),
        ),
      );
      await settleRealIo(tester);

      expect(find.text('点击重试'), findsNothing);
      await tester.tap(find.byType(owned_audio.AudioMessageBuilder));
      await tester.pump();

      expect(capturedId, 'custom_msg_real_id', reason: '旧路径回调同样携带真实消息 ID');
    });

    testWidgets('加载成功 → 波形插件不可用降级为简化波形（CustomMessage 同构）', (tester) async {
      final dummyFile = createDummyAudioFile(tmpDir);

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            message: buildCustomMessage(),
            loadAudioOverride: (_) async => dummyFile,
          ),
        ),
      );
      await settleRealIo(tester, rounds: 6);

      expect(find.byType(AudioFileWaveforms), findsNothing);
      final simplePainters = tester.widgetList<CustomPaint>(
        find.byWidgetPredicate(
          (w) => w is CustomPaint && w.painter != null && w.child == null,
        ),
      );
      expect(simplePainters, isNotEmpty);
    });

    testWidgets('成功加载后 dispose 无异常（AnimationController/PlayerController）', (
      tester,
    ) async {
      final dummyFile = createDummyAudioFile(tmpDir);

      await tester.pumpWidget(
        wrap(
          owned_audio.AudioMessageBuilder(
            type: 'C2C',
            user: User(id: testUserId, name: 'tester', imageSource: null),
            message: buildCustomMessage(),
            loadAudioOverride: (_) async => dummyFile,
          ),
        ),
      );
      await settleRealIo(tester);

      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      await tester.pump();

      expect(tester.takeException(), isNull);
    });
  });
}
