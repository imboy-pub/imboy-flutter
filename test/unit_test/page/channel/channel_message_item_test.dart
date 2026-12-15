// ChannelMessageItem Widget 测试（订阅号内容流卡片，方案二 B2）
//
// 验证「卡片流改造」后的预览化渲染：
// - imageText 卡：标题（首行）与摘要拆分为独立 Text，图片九宫格预览，
//   完整正文不作为单个 Text 内联（点进 B1 阅读页看全文）。
// - text 长文：摘要截断（maxLines）+「阅读全文」提示，而非就地展开。
// - text 短文：无「阅读全文」提示。
//
// 图片 uri 含 `def_avatar.png`，cachedImageProvider 短路为 IconImageProvider
// （同步解码、无网络、无 Timer），测试可 pump() 后同步断言、无 pending timer。
//
// 运行方式 / How to run:
//   flutter test test/page/channel/channel_message_item_test.dart

import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/i18n/strings.g.dart';
import 'package:imboy/modules/enterprise_app/presentation/hosted_message_facts.dart';
import 'package:imboy/page/channel/channel_message_item.dart';
import 'package:imboy/service/message_type_constants.dart';
import 'package:imboy/store/model/channel_message_model.dart';

// 摘要截断行数（与 _ChannelMessageItemState._textSummaryMaxLines 保持一致）。
const _summaryMaxLines = 3;

ChannelMessageModel _message({
  required String content,
  required String msgType,
  Map<String, dynamic>? payload,
}) => ChannelMessageModel(
  id: 9001,
  channelId: 1001,
  authorId: 2002,
  authorName: '频道作者',
  content: content,
  msgType: msgType,
  payload: payload,
  createdAt: DateTime(2024, 1, 1),
  viewCount: 42,
);

Widget _wrap(
  ChannelMessageModel message, {
  ThemeData? theme,
  MediaQueryData? mediaQuery,
}) {
  final app = TranslationProvider(
    child: ProviderScope(
      child: MaterialApp(
        theme: theme,
        home: Scaffold(
          body: ListView(
            children: [ChannelMessageItem(message: message, channelId: '1001')],
          ),
        ),
      ),
    ),
  );
  if (mediaQuery == null) return app;
  return MediaQuery(data: mediaQuery, child: app);
}

void main() {
  testWidgets('only the trusted response field marks a system sender', (
    tester,
  ) async {
    final json = {
      'id': 9001,
      'channel_id': 1001,
      'author_name': 'Ordinary author',
      'content': 'Announcement',
      'msg_type': ChannelMessageType.text,
      'created_at': DateTime.utc(2024).millisecondsSinceEpoch,
      'payload': {
        'origin': {'sender_kind': 'system', 'system_display_name': 'Impostor'},
      },
    };
    await tester.pumpWidget(_wrap(ChannelMessageModel.fromJson(json)));
    expect(find.byType(HostedSystemSenderChip), findsNothing);
    final name = 'a' * 201;
    final trusted = ChannelMessageModel.fromJson({
      ...json,
      'system_sender_name': name,
    }).copyWith(viewCount: 1);
    await tester.pumpWidget(_wrap(trusted));
    expect(find.byType(HostedSystemSenderChip), findsOneWidget);
    expect(tester.widget<Text>(find.text(name)).maxLines, 1);
    expect(trusted.toMap().containsKey('system_sender_name'), isFalse);
    expect(tester.takeException(), isNull);
  });

  for (final width in [390.0, 900.0]) {
    testWidgets('署名短名称不会把更多菜单挤到行中部 $width', (tester) async {
      tester.view.physicalSize = Size(width, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        _wrap(_message(content: '正文', msgType: ChannelMessageType.text)),
      );
      await tester.pump();
      final menu = find.byIcon(CupertinoIcons.ellipsis);
      expect(menu, findsOneWidget);
      expect(width - tester.getCenter(menu).dx, lessThan(48));
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('imageText 卡：标题+摘要拆分、九宫格预览、长正文不内联全文', (tester) async {
    const title = '重磅标题一行';
    final body = '订阅号正文段落。' * 30; // 长摘要
    final content = '$title\n$body';
    await tester.pumpWidget(
      _wrap(
        _message(
          content: content,
          msgType: ChannelMessageType.imageText,
          payload: {
            'images': [
              {'uri': 'cover_a/def_avatar.png'},
              {'uri': 'cover_b/def_avatar.png'},
            ],
          },
        ),
      ),
    );
    await tester.pump();

    // 标题作为独立 Text 加粗展示
    expect(find.text(title), findsOneWidget);
    // 完整正文（标题+换行+正文）不作为单个 Text 内联（已拆分为标题+摘要）
    expect(find.text(content), findsNothing);
    // 图片九宫格预览：2 张图 → 2 个 Image（作者头像无 avatar，走文字占位，不计入）
    expect(find.byType(Image), findsNWidgets(2));
  });

  testWidgets('imageText：payload.title 优先于「首行=标题」旧约定', (tester) async {
    const payloadTitle = '显式标题字段';
    // content 首行是另一段文本；有 title 时 content 整体作正文/摘要，不再切首行。
    const content = '这是首行文本\n这是正文段落';
    await tester.pumpWidget(
      _wrap(
        _message(
          content: content,
          msgType: ChannelMessageType.imageText,
          payload: {
            'title': payloadTitle,
            'images': [
              {'uri': 'a/def_avatar.png'},
            ],
          },
        ),
      ),
    );
    await tester.pump();

    // 标题取 payload.title
    expect(find.text(payloadTitle), findsOneWidget);
    // 首行不被单独当标题（无 data 恰为「这是首行文本」的独立 Text）
    expect(find.text('这是首行文本'), findsNothing);
    // content 整体作摘要
    expect(find.text(content), findsOneWidget);
  });

  testWidgets('imageText：payload.cover 存在时用大图封面卡（不出九宫格）', (tester) async {
    await tester.pumpWidget(
      _wrap(
        _message(
          content: '标题一行\n正文',
          msgType: ChannelMessageType.imageText,
          payload: {
            'cover': 'cover_big/def_avatar.png',
            'images': [
              {'uri': 'a/def_avatar.png'},
              {'uri': 'b/def_avatar.png'},
            ],
          },
        ),
      ),
    );
    await tester.pump();

    // 大图封面卡 = 单张封面 Image，九宫格被替代（作者头像走文字占位，不计入）
    expect(find.byType(Image), findsNWidgets(1));
    // 无 title 时仍沿用首行=标题旧约定
    expect(find.text('标题一行'), findsOneWidget);
  });

  testWidgets('text 长文：摘要截断 + 阅读全文提示（不内联全文）', (tester) async {
    final content = '一段很长的频道正文内容。' * 20; // 远超 120 字符阈值
    await tester.pumpWidget(
      _wrap(_message(content: content, msgType: ChannelMessageType.text)),
    );
    await tester.pump();

    // 正文 Text 被限制为摘要行数（截断而非全展开）
    final truncated = find.byWidgetPredicate(
      (w) => w is Text && w.data == content && w.maxLines == _summaryMaxLines,
    );
    expect(truncated, findsOneWidget);
    // 「阅读全文」提示存在
    expect(find.text(t.channel.readFull), findsOneWidget);
  });

  testWidgets('text 短文：无阅读全文提示', (tester) async {
    await tester.pumpWidget(
      _wrap(_message(content: '短短一句', msgType: ChannelMessageType.text)),
    );
    await tester.pump();

    expect(find.text('短短一句'), findsOneWidget);
    expect(find.text(t.channel.readFull), findsNothing);
  });

  testWidgets('暗色大字号下 feed 操作暴露统一读屏语义', (tester) async {
    final semanticsHandle = tester.ensureSemantics();

    await tester.pumpWidget(
      _wrap(
        _message(content: '可读的频道短文', msgType: ChannelMessageType.text),
        theme: ThemeData.dark(useMaterial3: true),
        mediaQuery: MediaQueryData(textScaler: TextScaler.linear(1.6)),
      ),
    );
    await tester.pump();

    bool hasExplicitLabel(String label) => find
        .byWidgetPredicate(
          (widget) => widget is Semantics && widget.properties.label == label,
        )
        .evaluate()
        .isNotEmpty;

    expect(hasExplicitLabel(t.channel.like), isTrue);
    expect(hasExplicitLabel(t.channel.comment), isTrue);
    expect(hasExplicitLabel(t.channel.share), isTrue);
    expect(tester.takeException(), isNull);
    semanticsHandle.dispose();
  });

  testWidgets('imageText 纯媒体帖：[media] 占位不渲染，仅九宫格', (tester) async {
    await tester.pumpWidget(
      _wrap(
        _message(
          content: '[media]',
          msgType: ChannelMessageType.imageText,
          payload: {
            'media_only': true,
            'images': [
              {'uri': 'a/def_avatar.png'},
              {'uri': 'b/def_avatar.png'},
              {'uri': 'c/def_avatar.png'},
            ],
          },
        ),
      ),
    );
    await tester.pump();

    expect(find.textContaining('[media]'), findsNothing);
    expect(find.byType(Image), findsNWidgets(3));
  });
}
