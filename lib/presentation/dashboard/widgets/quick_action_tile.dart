import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class QuickActionsTitle extends StatelessWidget {
  final bool isDark;

  const QuickActionsTitle({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          Icons.flash_on_rounded,
          color: isDark ? Colors.white : BlueTheme.primaryBlue,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          "Quick Actions",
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