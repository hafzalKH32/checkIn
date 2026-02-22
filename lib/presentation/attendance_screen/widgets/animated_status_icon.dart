import 'package:flutter/material.dart';

class AnimatedStatusIcon extends StatelessWidget {
  final bool isCheckedIn;

  const AnimatedStatusIcon({
    super.key,
    required this.isCheckedIn,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0.8, end: 1.0),
      duration: const Duration(milliseconds: 1000),
      curve: Curves.easeInOut,
      builder: (context, double scale, child) {
        return Transform.scale(
          scale: scale,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(0.2),
            ),
            child: Icon(
              isCheckedIn
                  ? Icons.check_circle_outline
                  : Icons.access_time_outlined,
              size: 60,
              color: Colors.white,
            ),
          ),
        );
      },
    );
  }
}