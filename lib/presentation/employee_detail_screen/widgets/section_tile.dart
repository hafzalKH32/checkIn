import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class SectionTitle extends StatelessWidget {
  final bool isDark;
  final IconData icon;
  final String title;

  const SectionTitle({
    super.key,
    required this.isDark,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: isDark ? Colors.white : BlueTheme.primaryBlue,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : BlueTheme.darkBlue,
          ),
        ),
      ],
    );
  }
}