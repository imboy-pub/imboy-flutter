// test/unit_test/page/chat/widget/chat_ui_double_tap_test.dart
//
// A4（FCH-20261130-V3）双击回调迁移回归：
// Vendor fork 曾给 Chat 构造器加 onMessageDoubleTap 参数；hosted
// flutter_chat_ui 2.12.0 的 Chat 构造器没有该参数，但 ChatMessage.build
// 已从 provider 读取 `OnMessageDoubleTapCallback`。生产接线
// （chat_page.dart chatAnimatedListBuilder）在 Chat 子树内注入
// `Provider<OnMessageDoubleTapCallback?>.value`。
//
// 本测试用真实 flutter_chat_ui.Chat + InMemoryChatController + 与生产同构的
// chatAnimatedListBuilder 注入，验证文本/图片/文件三类消息的完整链路：
//   ChatMessage.build 经 context.read 拿到注入回调
//     → GestureDetector.onDoubleTap 被赋值（DoubleTapGestureRecognizer 注册）
//     → hosted ChatMessage 的 onDoubleTap 闭包以 (message, index) 回调注入
//       handler（用真实闭包直调验证参数路由）。
// 物理双击手势 arena（pointer 序列 → DoubleTapGestureRecognizer）是 Flutter
// 框架自身覆盖面；本文件针对 A4 的注入接线与 hosted ChatMessage 端读值契约。
// 注：测试环境下 Sliver item 的 geometry.visible 与 hit-test 存在已知口径差
// （Viewport.debugVisitOnstageChildren 按 geometry.visible 剪枝，hit test 按
// paint bounds），故用闭包直调而非合成 pointer 序列。
// 桌面次级交互不回退：onMessageSecondaryTap 参数在 hosted Chat 构造器上
// 原样存在，由同构 Chat 显式传入编译期证明。

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart' as flutter_chat_ui;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart' as flutter_provider;

void main() {
  Future<(flutter_chat_ui.Chat, List<String>)> buildChat() async {
    final doubleTapped = <String>[];
    void handler(BuildContext context, Message message, {required int index}) {
      doubleTapped.add('${message.id}:$index');
    }

    final chat = flutter_chat_ui.Chat(
      currentUserId: 'me',
      chatController: InMemoryChatController(
        messages: [
          const TextMessage(id: 'msg-text', authorId: 'peer', text: '你好'),
          const ImageMessage(
            id: 'msg-image',
            authorId: 'peer',
            source: 'chat/2026/11/a.img',
            width: 100,
            height: 80,
          ),
          const FileMessage(
            id: 'msg-file',
            authorId: 'peer',
            name: 'report.pdf',
            source: 'chat/2026/11/report.pdf',
            size: 1024,
          ),
        ],
      ),
      resolveUser: (id) => Future.value(User(id: id, name: 'user-$id')),
      // 桌面次级交互（右键）在 hosted 构造器上原样存在：一并接线，迁移不回退。
      onMessageSecondaryTap: (
        context,
        message, {
        required int index,
        TapUpDetails? details,
      }) {},
      builders: Builders(
        // 与生产同构的注入点：Chat 子树内、消息列表之上。
        chatAnimatedListBuilder: (context, ChatItem itemBuilder) =>
            flutter_provider.Provider<
              flutter_chat_ui.OnMessageDoubleTapCallback?
            >.value(
              value: handler,
              child: flutter_chat_ui.ChatAnimatedList(
                itemBuilder: itemBuilder,
                reversed: true,
              ),
            ),
        // 最小化渲染内容：双击命中发生在 ChatMessage 的 GestureDetector 层，
        // 消息体只需要可定位的 key。
        textMessageBuilder: (
          context,
          TextMessage message,
          index, {
          required bool isSentByMe,
          MessageGroupStatus? groupStatus,
        }) => SizedBox(key: ValueKey('body-${message.id}')),
        imageMessageBuilder: (
          context,
          ImageMessage message,
          index, {
          required bool isSentByMe,
          MessageGroupStatus? groupStatus,
        }) => SizedBox(key: ValueKey('body-${message.id}')),
        fileMessageBuilder: (
          context,
          FileMessage message,
          index, {
          required bool isSentByMe,
          MessageGroupStatus? groupStatus,
        }) => SizedBox(key: ValueKey('body-${message.id}')),
        composerBuilder: (context) => const SizedBox.shrink(),
      ),
    );
    return (chat, doubleTapped);
  }

  /// 在 ChatMessage 子树里读出注入回调（等价于 hosted ChatMessage.build 的
  /// 读值动作），并经其真实 onDoubleTap 闭包触发。
  (bool providerReadable, bool gestureWired) doubleTapViaChatMessageClosure(
    WidgetTester tester,
    Key bodyKey,
    List<String> sink,
    String expectedId,
    int expectedIndex,
  ) {
    final bodyEl = find.byKey(bodyKey, skipOffstage: false).evaluate().single;
    final resolved = bodyEl.read<flutter_chat_ui.OnMessageDoubleTapCallback?>();
    if (resolved == null) {
      return (false, false);
    }
    final gestureDetector = tester.widget<GestureDetector>(
      find.ancestor(
        of: find.byKey(bodyKey, skipOffstage: false),
        matching: find.byType(GestureDetector, skipOffstage: false),
      ),
    );
    final wired = gestureDetector.onDoubleTap != null;
    if (wired) {
      // hosted ChatMessage.onDoubleTap 闭包：() => cb.call(context, message, index: index)。
      gestureDetector.onDoubleTap!.call();
    }
    expect(sink, [
      '$expectedId:$expectedIndex',
    ], reason: '$expectedId 双击必须以 (message.id, index) 路由到注入 handler');
    return (true, wired);
  }

  void expectWired(bool providerReadable, bool gestureWired) {
    expect(providerReadable, isTrue, reason: '注入回调必须被 ChatMessage 读到');
    expect(
      gestureWired,
      isTrue,
      reason: 'ChatMessage GestureDetector 必须挂上 onDoubleTap',
    );
  }

  testWidgets('文本消息：注入回调可达、onDoubleTap 已接线并正确路由', (tester) async {
    final (chat, doubleTapped) = await buildChat();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: chat)));
    await tester.pumpAndSettle();

    final (readable, wired) = doubleTapViaChatMessageClosure(
      tester,
      const ValueKey('body-msg-text'),
      doubleTapped,
      'msg-text',
      0,
    );
    expectWired(readable, wired);
    expect(tester.takeException(), isNull);
  });

  testWidgets('图片消息：注入回调可达、onDoubleTap 已接线并正确路由', (tester) async {
    final (chat, doubleTapped) = await buildChat();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: chat)));
    await tester.pumpAndSettle();

    final (readable, wired) = doubleTapViaChatMessageClosure(
      tester,
      const ValueKey('body-msg-image'),
      doubleTapped,
      'msg-image',
      1,
    );
    expectWired(readable, wired);
    expect(tester.takeException(), isNull);
  });

  testWidgets('文件消息：注入回调可达、onDoubleTap 已接线并正确路由', (tester) async {
    final (chat, doubleTapped) = await buildChat();
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: chat)));
    await tester.pumpAndSettle();

    final (readable, wired) = doubleTapViaChatMessageClosure(
      tester,
      const ValueKey('body-msg-file'),
      doubleTapped,
      'msg-file',
      2,
    );
    expectWired(readable, wired);
    expect(tester.takeException(), isNull);
  });

  testWidgets('未注入 Provider 时 ChatMessage 读值为空且不挂 onDoubleTap（hosted 缺省路径）', (
    tester,
  ) async {
    final chat = flutter_chat_ui.Chat(
      currentUserId: 'me',
      chatController: InMemoryChatController(
        messages: const [
          TextMessage(id: 'msg-plain', authorId: 'peer', text: 'plain'),
        ],
      ),
      resolveUser: (id) => Future.value(User(id: id, name: 'user-$id')),
      builders: Builders(
        chatAnimatedListBuilder: (context, ChatItem itemBuilder) =>
            flutter_chat_ui.ChatAnimatedList(
              itemBuilder: itemBuilder,
              reversed: true,
            ),
        textMessageBuilder: (
          context,
          TextMessage message,
          index, {
          required bool isSentByMe,
          MessageGroupStatus? groupStatus,
        }) => SizedBox(key: ValueKey('body-${message.id}')),
        composerBuilder: (context) => const SizedBox.shrink(),
      ),
    );
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: chat)));
    await tester.pumpAndSettle();

    final bodyEl = find
        .byKey(const ValueKey('body-msg-plain'), skipOffstage: false)
        .evaluate()
        .single;
    expect(
      bodyEl.read<flutter_chat_ui.OnMessageDoubleTapCallback?>(),
      isNull,
      reason: '未注入时读值必须为 null（不崩、不误触）',
    );
    final gestureDetector = tester.widget<GestureDetector>(
      find.ancestor(
        of: find.byKey(const ValueKey('body-msg-plain'), skipOffstage: false),
        matching: find.byType(GestureDetector, skipOffstage: false),
      ),
    );
    expect(
      gestureDetector.onDoubleTap,
      isNull,
      reason: '缺省路径 GestureDetector 不挂 onDoubleTap（无害降级）',
    );
    expect(tester.takeException(), isNull);
  });
}
