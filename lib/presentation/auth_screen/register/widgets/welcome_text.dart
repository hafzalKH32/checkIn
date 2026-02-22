import 'package:flutter/material.dart';

class WelcomeText extends StatelessWidget {
  final bool isDark;
  final String title;
  final String subtitle;

  const WelcomeText({
    super.key,
    required this.isDark,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 16,
            color: isDark
                ? Colors.grey.shade400
                : Colors.white.withOpacity(0.9),
          ),
        ),
      ],
    );
  }
}
