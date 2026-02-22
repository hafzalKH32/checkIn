import 'package:flutter/material.dart';

class VersionText extends StatelessWidget {
  final bool isDark;

  const VersionText({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Version 1.0.0",
      style: TextStyle(
        color: isDark ? Colors.grey.shade500 : Colors.grey.shade400,
        fontSize: 12,
      ),
    );
  }
}
