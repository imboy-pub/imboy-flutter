import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// Only uninterrupted exposure on the foreground route counts towards a read.
class VisibleReadDetector extends StatefulWidget {
  const VisibleReadDetector({
    super.key,
    required this.messageId,
    required this.threshold,
    required this.delay,
    required this.onVisibility,
    required this.onRead,
    required this.child,
  });

  final String messageId;
  final double threshold;
  final Duration delay;
  final ValueChanged<double> onVisibility;
  final Future<bool> Function()? onRead;
  final Widget child;

  @override
  State<VisibleReadDetector> createState() => _VisibleReadDetectorState();
}

class _VisibleReadDetectorState extends State<VisibleReadDetector>
    with WidgetsBindingObserver {
  Timer? _timer;
  double _fraction = 0;
  bool _current = false;
  bool _reading = false;
  bool _committed = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _current = ModalRoute.isCurrentOf(context) ?? true;
    _update();
  }

  @override
  void didUpdateWidget(VisibleReadDetector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.messageId != widget.messageId) {
      _fraction = 0;
      _committed = false;
    }
    if (oldWidget.delay != widget.delay ||
        oldWidget.threshold != widget.threshold ||
        oldWidget.messageId != widget.messageId ||
        (oldWidget.onRead == null) != (widget.onRead == null)) {
      _timer?.cancel();
      _timer = null;
      _update();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) => _update();

  bool get _eligible =>
      mounted &&
      _current &&
      widget.onRead != null &&
      WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed &&
      _fraction >= widget.threshold;

  void _update() {
    if (!_eligible) {
      _timer?.cancel();
      _timer = null;
    } else if (!_reading && !_committed) {
      _timer ??= Timer(widget.delay, _commit);
    }
  }

  Future<void> _commit() async {
    _timer = null;
    if (!_eligible) return;
    _reading = true;
    try {
      final id = widget.messageId;
      final success = await widget.onRead!();
      if (mounted && widget.messageId == id) _committed = success;
    } finally {
      _reading = false;
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => VisibilityDetector(
    key: Key('msg_vis_${widget.messageId}'),
    onVisibilityChanged: (info) {
      if (!mounted) return;
      _fraction = info.visibleFraction;
      widget.onVisibility(_fraction);
      _update();
    },
    child: widget.child,
  );
}
