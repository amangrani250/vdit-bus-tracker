import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FadeInAnimation extends StatelessWidget {
  final Widget child;
  final Duration delay;

  const FadeInAnimation({
    super.key,
    required this.child,
    this.delay = Duration.zero,
  });

  @override
  Widget build(BuildContext context) {
    return child
        .animate()
        .fadeIn(duration: 500.ms, delay: delay, curve: Curves.easeOut)
        .slideY(begin: 0.1, end: 0, duration: 500.ms, delay: delay, curve: Curves.easeOut);
  }
}
