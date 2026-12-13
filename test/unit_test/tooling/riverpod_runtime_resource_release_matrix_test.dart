import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:imboy/app_core/feature_flags/app_feature_registry.dart';
import 'package:imboy/app_core/feature_flags/feature_revision_provider.dart';
import 'package:imboy/page/moment/moment_notify/moment_notify_provider.dart';
import 'package:imboy/service/events/events.dart';
import 'package:imboy/service/websocket.dart';
import 'package:imboy/service/websocket_message_queue.dart';
import 'package:imboy/service/websocket_status_provider.dart';

/// APP-01 运行时资源释放扩面矩阵（issue #189）。
///
/// 在 riverpod_runtime_resource_release_test.dart（Timer/StreamSubscription
/// 受控 oracle）基础上，为 3 个真实生产 Provider 补可执行 dispose 证据，
/// 每个都带「若泄漏则必失败」的迟到写入负例：
///
/// - webSocketStatusProvider（StreamProvider）：持有 AppEventBus 订阅 +
///   非 broadcast StreamController；dispose 后 controller 必须关闭、
///   总线事件不得再投递（泄漏时向已关闭 controller add 会抛 StateError）。
/// - momentNotifyProvider（Notifier）：持有未读数事件订阅；dispose 后
///   事件不得再写入已析构 notifier（泄漏时 `state=` 会抛 StateError）。
/// - featureRevisionProvider（autoDispose Provider）：持有
///   AppFeatureRegistry.revision（ValueNotifier）监听；dispose 后
///   revision 变更不得触发已析构 ref 的 invalidateSelf（泄漏时会抛
///   UnmountedRefException）。
void main() {
  // webSocketStatusProvider 的 onListen 会首次构造 WebSocketService.to，
  // 其字段初始化会启动 PersistentMessageQueue 周期 Timer —— 测试结束必须拆掉。
  tearDown(() async {
    WebSocketService.instanceOrNull?.dispose();
    WebSocketService.resetForTest();
    PersistentMessageQueue.to.dispose();
    await pumpEventQueue();
  });

  group('APP-01 runtime release matrix (production providers)', () {
    test('webSocketStatusProvider closes its controller and stops bus delivery '
        'on container dispose', () async {
      final container = ProviderContainer();
      final received = <WebSocketConnectionState>[];
      final subscription = container.listen(webSocketStatusProvider, (_, next) {
        next.whenData(received.add);
      });

      // onListen 初始状态：测试 zone 里 WebSocketService.to 初始为
      // disconnected（不触发任何连接）。
      await pumpEventQueue();
      expect(received, isNotEmpty);
      expect(received.first, WebSocketConnectionState.disconnected);

      AppEventBus.fire(const WebSocketStatusChangedEvent(status: 'connected'));
      await pumpEventQueue();
      expect(received.last, WebSocketConnectionState.connected);

      subscription.close();
      container.dispose();
      await pumpEventQueue();

      // 迟到投递负例：dispose 后总线事件不得再到达。若订阅泄漏，
      // 回调会向已关闭的 controller add（StateError → 未捕获异步异常）。
      AppEventBus.fire(
        const WebSocketStatusChangedEvent(status: 'disconnected'),
      );
      await pumpEventQueue();
      expect(
        received.last,
        WebSocketConnectionState.connected,
        reason: 'a disposed provider must not receive late bus events',
      );
    });

    test(
      'momentNotifyProvider cancels its unread subscription and rejects late '
      'state writes on container dispose',
      () async {
        final container = ProviderContainer();
        final subscription = container.listen(momentNotifyProvider, (_, _) {});
        AppEventBus.fire(
          const MomentNotifyUnreadChangedEvent(
            unreadCount: 7,
            trigger: 'runtime_matrix',
          ),
        );
        await pumpEventQueue();
        expect(container.read(momentNotifyProvider).unreadCount, 7);

        subscription.close();
        container.dispose();
        await pumpEventQueue();

        // 迟到写入负例：泄漏的订阅回调会对已析构 notifier 执行 state=
        // （Riverpod 抛 StateError → 未捕获异步异常 → 本测试失败）。
        AppEventBus.fire(
          const MomentNotifyUnreadChangedEvent(
            unreadCount: 9,
            trigger: 'runtime_matrix',
          ),
        );
        await pumpEventQueue();
      },
    );

    test(
      'featureRevisionProvider removes its ValueNotifier listener on container '
      'dispose and ignores late revision bumps',
      () async {
        final container = ProviderContainer();
        final subscription = container.listen(
          featureRevisionProvider,
          (_, _) {},
        );
        final initial = container.read(featureRevisionProvider);

        // 存活期：revision 变更必须触发重建（监听器在位）。
        AppFeatureRegistry.revision.value++;
        await pumpEventQueue();
        expect(container.read(featureRevisionProvider), initial + 1);

        subscription.close();
        container.dispose();
        await pumpEventQueue();

        // 迟到失效负例：泄漏的监听器会对已析构 ref 调 invalidateSelf
        // （UnmountedRefException → 未捕获异步异常 → 本测试失败）。
        AppFeatureRegistry.revision.value++;
        await pumpEventQueue();
      },
    );
  });
}
