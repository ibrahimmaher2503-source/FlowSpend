import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottiePlayer extends StatelessWidget {
  final String assetPath;
  final double? width;
  final double? height;
  final bool repeat;
  final bool autoPlay;
  final VoidCallback? onComplete;

  const LottiePlayer({
    super.key,
    required this.assetPath,
    this.width,
    this.height,
    this.repeat = true,
    this.autoPlay = true,
    this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      assetPath,
      width: width,
      height: height,
      repeat: repeat,
      animate: autoPlay,
      fit: BoxFit.contain,
      onLoaded: (composition) {
        if (!repeat && onComplete != null) {
          Future.delayed(composition.duration, () {
            if (context.mounted) {
              onComplete!();
            }
          });
        }
      },
    );
  }
}
