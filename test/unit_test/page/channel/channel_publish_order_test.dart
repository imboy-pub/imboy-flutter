import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/page/channel/channel_di_provider.dart';
import 'package:imboy/page/channel/channel_provider.dart';
import 'package:imboy/service/channel_service.dart';
import 'package:imboy/service/event_bus.dart';
import 'package:imboy/service/events/common_events.dart';
import 'package:imboy/store/api/channel_api.dart';
import 'package:imboy/store/model/attachment_recovery_origin.dart';
import 'package:imboy/store/model/channel_message_model.dart';

class _Publisher extends Fake implements ChannelService {
  var result = Completer<ChannelMessageModel?>();
  @override
  Future<ChannelMessageModel?> publishMessage({
    required String channelId,
    required String content,
    required String msgType,
    Map<String, dynamic>? payload,
    String? requestId,
  }) => result.future;

  @override
  Future<ChannelMessageModel?> publishRecoveredMessage({
    required String channelId,
    required String content,
    required String msgType,
    required Map<String, dynamic>? payload,
    required bool Function() isTargetCurrent,
    required ReserveAttachmentRecoveryDispatch reserve,
  }) => result.future;
}

class _PageApi extends ChannelApi {
  final page = Completer<ChannelPageResult<ChannelMessageModel>>();
  @override
  Future<ChannelPageResult<ChannelMessageModel>> getMessagesPage({
    required String channelId,
    String? cursor,
    int limit = 20,
  }) => page.future;
}

void main() {
  test('旧频道失效清除标记，旧发布完成不清新频道的删除记录', () async {
    final publisher = _Publisher();
    final scope = ProviderContainer(
      overrides: [channelServiceProvider.overrideWithValue(publisher)],
    );
    addTearDown(scope.dispose);
    final listener = scope.listen(channelDetailProvider, (_, _) {});
    addTearDown(listener.close);
    final detail = scope.read(channelDetailProvider.notifier);
    detail.debugSetChannelId('41');
    final first = publisher.result;
    final old = detail.publishMessage(content: 'old', msgType: 'channel_text');
    detail.removeMessageLocally('12');
    AppEventBus.fire(
      const ChannelStateChangedEvent(
        channelId: '41',
        action: 'channel_deleted',
        payload: {},
      ),
    );
    await Future<void>.delayed(Duration.zero);
    expect(scope.read(channelDetailProvider).isPublishing, isFalse);
    detail.debugSetChannelId('42');
    final post = ChannelMessageModel(
      id: 12,
      channelId: 42,
      content: 'new',
      msgType: 'channel_text',
      createdAt: DateTime.utc(2026),
    );
    AppEventBus.fire(
      ChannelNewMessageEvent(channelId: '42', message: post.toJson()),
    );
    await Future<void>.delayed(Duration.zero);
    expect(scope.read(channelDetailProvider).messages.single.id, '12');
    publisher.result = Completer<ChannelMessageModel?>();
    final current = detail.publishMessage(
      content: 'new',
      msgType: 'channel_text',
    );
    detail.removeMessageLocally('12');
    first.complete(null);
    expect(await old, isFalse);
    expect(scope.read(channelDetailProvider).isPublishing, isTrue);
    AppEventBus.fire(
      ChannelNewMessageEvent(channelId: '42', message: post.toJson()),
    );
    await Future<void>.delayed(Duration.zero);
    expect(scope.read(channelDetailProvider).messages, isEmpty);
    publisher.result.complete(post);
    expect(await current, isTrue);
    expect(scope.read(channelDetailProvider).messages, isEmpty);
  });

  for (final order in ['before', 'after']) {
    test(
      'deleted item stays hidden when a stale page arrives $order publish completes',
      () async {
        final api = _PageApi();
        final publisher = _Publisher();
        final scope = ProviderContainer(
          overrides: [
            channelServiceProvider.overrideWithValue(publisher),
            channelApiProvider.overrideWithValue(api),
          ],
        );
        addTearDown(scope.dispose);
        final listener = scope.listen(channelDetailProvider, (_, _) {});
        addTearDown(listener.close);
        final detail = scope.read(channelDetailProvider.notifier);
        detail.debugSetChannelId('41');
        final result = detail.publishMessage(
          content: 'post',
          msgType: 'channel_text',
        );
        final loading = detail.loadMessages('41');
        final msg = ChannelMessageModel(
          id: 12,
          channelId: 41,
          content: 'post',
          msgType: 'channel_text',
          createdAt: DateTime.utc(2026),
        );
        detail.handleMessageDeletedEvent(
          const ChannelMessageDeletedEvent(
            channelId: '41',
            messageId: '12',
            reason: 'deleted',
          ),
        );
        if (order == 'after') {
          publisher.result.complete(msg);
          expect(await result, isTrue);
        }
        api.page.complete(
          ChannelPageResult(list: [msg], nextCursor: null, hasMore: false),
        );
        await loading;
        if (order == 'before') {
          publisher.result.complete(msg);
          expect(await result, isTrue);
        }
        expect(scope.read(channelDetailProvider).messages, isEmpty);
      },
    );
  }

  for (final recovery in [false, true]) {
    for (final action in ['echo', 'delete', 'other']) {
      test(
        'publish recovery=$recovery, $action before REST response',
        () async {
          final publisher = _Publisher();
          final scope = ProviderContainer(
            overrides: [channelServiceProvider.overrideWithValue(publisher)],
          );
          addTearDown(scope.dispose);
          final listener = scope.listen(channelDetailProvider, (_, _) {});
          addTearDown(listener.close);
          final detail = scope.read(channelDetailProvider.notifier);
          detail.debugSetChannelId('41');
          final result = recovery
              ? detail.publishRecoveredMessage(
                  content: 'post',
                  msgType: 'channel_text',
                  reserve: (_, _) async => ({required bool submitted}) async {},
                )
              : detail.publishMessage(content: 'post', msgType: 'channel_text');
          final post = ChannelMessageModel(
            id: '9007199254740993',
            channelId: 41,
            content: 'post',
            msgType: 'channel_text',
            createdAt: DateTime.utc(2026),
          );
          if (action == 'echo') {
            AppEventBus.fire(
              ChannelNewMessageEvent(
                channelId: '41',
                message: {...post.toJson(), 'content': 'newer'},
              ),
            );
            await Future<void>.delayed(Duration.zero);
            expect(
              scope.read(channelDetailProvider).messages.single.content,
              'newer',
            );
          } else {
            detail.handleMessageDeletedEvent(
              ChannelMessageDeletedEvent(
                channelId: action == 'other' ? '42' : '41',
                messageId: post.id,
                reason: 'deleted',
              ),
            );
          }
          publisher.result.complete(post);
          expect(await result, isTrue);
          final state = scope.read(channelDetailProvider);
          expect(state.isPublishing, isFalse);
          expect(
            state.messages.map((m) => m.content),
            action == 'delete'
                ? <String>[]
                : [action == 'echo' ? 'newer' : 'post'],
          );
        },
      );
    }
  }
}
