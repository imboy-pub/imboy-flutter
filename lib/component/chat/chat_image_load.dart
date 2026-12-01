import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_chat_core/flutter_chat_core.dart'
    show Message, MessageStatus;

import 'package:imboy/component/extension/imboy_cache_manager.dart';
import 'package:imboy/service/account_local_task_registry.dart';
import 'package:imboy/service/auth_session_scope.dart';
import 'package:imboy/service/e2ee/attachment_opener.dart';

/// Reloads a failed outgoing preview once after trusted send confirmation.
/// The caller keys this widget by message and image source; a retry resets only
/// the image subtree, preserving the single-image or multi-image presentation.
class ChatImageLoad extends StatefulWidget {
  const ChatImageLoad({
    super.key,
    required this.message,
    required this.imageProviderFactory,
    required this.errorBuilder,
    required this.builder,
  });

  final Message message;
  final ImageProvider<Object> Function() imageProviderFactory;
  final ImageErrorWidgetBuilder errorBuilder;
  final Widget Function(ImageProvider<Object>, ImageErrorWidgetBuilder) builder;

  @override
  State<ChatImageLoad> createState() => _ChatImageLoadState();
}

class _ChatImageLoadState extends State<ChatImageLoad> {
  late final AccountLocalTaskOwner _owner;
  late final AuthSessionScope _session;
  late final int _cacheGeneration;
  late ImageProvider<Object> _provider;
  bool _failed = false;
  bool _retryConsumed = false;
  int _retryEpoch = 0;

  @override
  void initState() {
    super.initState();
    _owner = AccountLocalTaskOwner.capture();
    _session = authSessionReader.current;
    _cacheGeneration = IMBoyCacheManager().generationFor(_owner);
    _provider = widget.imageProviderFactory();
  }

  bool get _confirmed => const {
    MessageStatus.sent,
    MessageStatus.delivered,
    MessageStatus.seen,
  }.contains(widget.message.status);

  bool get _current =>
      mounted &&
      authSessionReader.isCurrent(_session) &&
      AccountLocalTaskOwner.capture() == _owner &&
      IMBoyCacheManager().generationFor(_owner) == _cacheGeneration &&
      widget.message.authorId == _owner.uid;

  @override
  void didUpdateWidget(ChatImageLoad oldWidget) {
    super.didUpdateWidget(oldWidget);
    _retryAfterConfirmation();
  }

  void _retryAfterConfirmation() {
    if (!_failed || !_confirmed || _retryConsumed || !_current) {
      return;
    }
    _retryConsumed = true;
    // The first grant can precede the group message's server anchor. Either
    // the failure or the trusted ACK can arrive first. A remounted bubble may
    // only see the ACK while inheriting that pending image stream. Reloading
    // the failed preview never sends another message.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(_reloadConfirmedImage());
    });
  }

  Future<void> _reloadConfirmedImage() async {
    if (!_current || !_confirmed) return;
    try {
      await _provider.evict();
      if (!_current || !_confirmed) return;
      setState(() {
        _failed = false;
        _retryEpoch++;
        _provider = widget.imageProviderFactory();
      });
    } on Object {
      // Keep the explicit error placeholder if cache eviction is unavailable.
    }
  }

  Widget _errorBuilder(
    BuildContext context,
    Object error,
    StackTrace? stackTrace,
  ) {
    _failed =
        error is! AttachmentOpenException &&
        error is! AccountLocalTaskCancelledException &&
        error is! MediaCacheCleanupException;
    _retryAfterConfirmation();
    return widget.errorBuilder(context, error, stackTrace);
  }

  @override
  Widget build(BuildContext context) => KeyedSubtree(
    key: ValueKey(_retryEpoch),
    child: widget.builder(_provider, _errorBuilder),
  );
}
