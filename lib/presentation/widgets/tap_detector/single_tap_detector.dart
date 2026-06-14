import 'package:flutter/material.dart';

class SingleTapDetector extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final int delayTimeInMillisecond;

  const SingleTapDetector({
    super.key,
    required this.child,
    this.onTap,
    this.delayTimeInMillisecond = 1000,
  });

  @override
  State<SingleTapDetector> createState() => _SingleTapDetectorState();
}

class _SingleTapDetectorState extends State<SingleTapDetector> {
  int _lastTapTime = 0;

  void _handleTap() {
    final currentTime = DateTime.now().millisecondsSinceEpoch;
    if (currentTime - _lastTapTime > widget.delayTimeInMillisecond) {
      widget.onTap?.call();
      _lastTapTime = currentTime;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _handleTap,
      child: widget.child,
    );
  }
}
