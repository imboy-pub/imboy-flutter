import 'dart:async';

import 'package:flutter_chat_core/flutter_chat_core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/config/const.dart' show Keys;
import 'package:imboy/page/chat/chat/chat_provider.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/storage.dart';
import 'package:imboy/store/model/conversation_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _DeferredGroupDelete extends ChatNotifier {
  final entered = Completer<void>();
  final sent = Completer<bool>();
  final removed = <String>[];

  @override
  Future<bool> sendMessage(Map<String, dynamic> msg) {
    entered.complete();
    return sent.future;
  }

  @override
  Future<bool> removeMessage(
    ConversationModel cm,
    Message msg, {
    bool forMe = false,
    bool Function()? isCurrent,
  }) async {
    expect(forMe, isTrue);
    expect(isCurrent?.call(), isTrue);
    removed.add(msg.id);
    return true;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final switchAccount in [false, true]) {
    test(switchAccount ? '群发送期间切换账号，原请求不进入本机删除' : '同账号完成群发送后保留本机删除', () async {
      SharedPreferences.setMockInitialValues({Keys.currentUid: '1001'});
      await StorageService.init();
      final chat = _DeferredGroupDelete();
      final container = ProviderContainer(
        overrides: [chatProvider.overrideWith(() => chat)],
      );
      addTearDown(container.dispose);
      container.listen(chatProvider, (_, _) {});
      final owner = authSessionReader.current;
      final conversation = ConversationModel(
        id: 1,
        peerId: '2002',
        title: '合成测试群',
        subtitle: '',
        avatar: '',
        type: 'C2G',
        msgType: 'text',
        unreadNum: 0,
      );
      final pending = chat.removeMessageForMe(
        conversation,
        const TextMessage(id: 'synthetic-message', authorId: '1001', text: ''),
        isCurrent: () => authSessionReader.isCurrent(owner),
        groupSignal: {'type': 'S2C'},
      );
      await chat.entered.future;
      if (switchAccount) {
        await StorageService.to.setString(Keys.currentUid, '1002');
      }
      chat.sent.complete(true);
      expect(await pending, !switchAccount);
      expect(chat.removed, switchAccount ? isEmpty : ['synthetic-message']);
    });
  }
}
