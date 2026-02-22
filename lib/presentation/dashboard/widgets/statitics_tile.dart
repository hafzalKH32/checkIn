import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class StatisticsTitle extends StatelessWidget {
  final bool isDark;

  const StatisticsTitle({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.bar_chart_rounded,
          color: isDark ? Colors.white : BlueTheme.primaryBlue,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          "Employee Statistics",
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