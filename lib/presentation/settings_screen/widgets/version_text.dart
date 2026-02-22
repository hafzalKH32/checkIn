import 'package:flutter/material.dart';

class VersionText extends StatelessWidget {
  final bool isDarkMode;

  const VersionText({
    super.key,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Version 1.0.0",
        style: TextStyle(
          color: isDarkMode ? Colors.grey.shade500 : Colors.grey.shade400,
          fontSize: 12,
        ),
      ),
    );
  }
}