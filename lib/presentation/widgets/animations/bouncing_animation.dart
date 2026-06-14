import 'package:flutter/material.dart';

class BouncingAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Tween<double>? tween;

  const BouncingAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(seconds: 1),
    this.tween,
  });

  @override
  State<BouncingAnimation> createState() => _BouncingAnimationState();
}

class _BouncingAnimationState extends State<BouncingAnimation> with TickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;
  late Tween<double> tweenValues;

  @override
  void initState() {
    super.initState();
    tweenValues = widget.tween ?? Tween<double>(begin: 0, end: -8);
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    animation = tweenValues.animate(CurvedAnimation(parent: animationController, curve: Curves.ease));
    animationController.repeat(reverse: true);
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, animation.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}
