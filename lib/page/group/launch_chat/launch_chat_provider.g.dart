// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'launch_chat_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// 发起聊天 Notifier

@ProviderFor(LaunchChatNotifier)
final launchChatProvider = LaunchChatNotifierProvider._();

/// 发起聊天 Notifier
final class LaunchChatNotifierProvider
    extends $NotifierProvider<LaunchChatNotifier, LaunchChatState> {
  /// 发起聊天 Notifier
  LaunchChatNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'launchChatProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$launchChatNotifierHash();

  @$internal
  @override
  LaunchChatNotifier create() => LaunchChatNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LaunchChatState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LaunchChatState>(value),
    );
  }
}

String _$launchChatNotifierHash() =>
    r'67d0d64d6f202490ed0616c5d3dcc78c1548d0a4';

/// 发起聊天 Notifier

abstract class _$LaunchChatNotifier extends $Notifier<LaunchChatState> {
  LaunchChatState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<LaunchChatState, LaunchChatState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<LaunchChatState, LaunchChatState>,
              LaunchChatState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
