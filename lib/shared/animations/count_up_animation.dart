import 'package:flutter/material.dart';

import '../../core/constants/app_text_styles.dart';

class CountUpAnimation extends StatefulWidget {
  final double end;
  final Duration duration;
  final TextStyle? style;
  final String? prefix;
  final String? suffix;

  const CountUpAnimation({
    super.key,
    required this.end,
    this.duration = const Duration(milliseconds: 1000),
    this.style,
    this.prefix,
    this.suffix,
  });

  @override
  State<CountUpAnimation> createState() => _CountUpAnimationState();
}

class _CountUpAnimationState extends State<CountUpAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _animation = Tween<double>(begin: 0, end: widget.end).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart),
    );
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant CountUpAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.end != oldWidget.end) {
      _animation = Tween<double>(begin: oldWidget.end, end: widget.end).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart),
      );
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        final String displayText = _animation.value.toStringAsFixed(
            0,); // Assuming integer for simplicity, can adjust for decimals later if needed
        return Text(
          '${widget.prefix ?? ""}$displayText${widget.suffix ?? ""}',
          style: widget.style ?? AppTextStyles.bodyLarge,
          textDirection:
              TextDirection.ltr, // Keep numbers LTR even in RTL context
        );
      },
    );
  }
}
