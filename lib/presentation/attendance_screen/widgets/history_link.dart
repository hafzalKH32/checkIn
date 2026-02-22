import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class HistoryLink extends StatelessWidget {
  final bool isDark;

  const HistoryLink({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton(
        onPressed: () {
          // Navigate to history screen
        },
        style: TextButton.styleFrom(
          foregroundColor: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'View Attendance History',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.arrow_forward_rounded,
              size: 16,
              color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
            ),
          ],
        ),
      ),
    );
  }
}