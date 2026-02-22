import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class RecentActivityTitle extends StatelessWidget {
  final bool isDark;

  const RecentActivityTitle({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.history_outlined,
          color: isDark ? Colors.white : BlueTheme.primaryBlue,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          "Recent Activity",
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