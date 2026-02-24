import 'dart:ui';
import 'package:flutter/material.dart';

class PrivacyBlur extends StatefulWidget {
  final Widget child;
  final bool isBlurred;

  const PrivacyBlur({
    super.key,
    required this.child,
    required this.isBlurred,
  });

  @override
  State<PrivacyBlur> createState() => _PrivacyBlurState();
}

class _PrivacyBlurState extends State<PrivacyBlur> {
  bool _isTemporarilyRevealed = false;

  @override
  void didUpdateWidget(covariant PrivacyBlur oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.isBlurred) {
      _isTemporarilyRevealed = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final shouldBlur = widget.isBlurred && !_isTemporarilyRevealed;

    return GestureDetector(
      onTap: widget.isBlurred
          ? () {
              setState(() {
                _isTemporarilyRevealed = !_isTemporarilyRevealed;
              });

              // Auto re-blur after 3 seconds
              if (_isTemporarilyRevealed) {
                Future.delayed(const Duration(seconds: 3), () {
                  if (mounted && _isTemporarilyRevealed) {
                    setState(() {
                      _isTemporarilyRevealed = false;
                    });
                  }
                });
              }
            }
          : null,
      child: Stack(
        fit: StackFit.loose,
        children: [
          widget.child,
          if (shouldBlur)
            Positioned.fill(
              child: ClipRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                  child: Container(
                    color: Colors.black.withValues(alpha: 0.1),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
