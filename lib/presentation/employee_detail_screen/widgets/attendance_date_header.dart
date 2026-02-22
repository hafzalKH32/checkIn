import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class AttendanceDateHeader extends StatelessWidget {
  final bool isDark;
  final String date;

  const AttendanceDateHeader({
    super.key,
    required this.isDark,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [Colors.purple.shade900.withOpacity(0.2), Colors.purple.shade800.withOpacity(0.2)]
              : [BlueTheme.primaryBlue.withOpacity(0.1), BlueTheme.secondaryBlue.withOpacity(0.1)],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isDark ? Colors.purple.shade700.withOpacity(0.3) : BlueTheme.primaryBlue.withOpacity(0.2),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.calendar_month,
            color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            date,
            style: TextStyle(
              color: isDark ? Colors.white : BlueTheme.darkBlue,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}