import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'quick_stat_card.dart';

class QuickStatsRow extends StatelessWidget {
  final bool isDark;

  const QuickStatsRow({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: QuickStatCard(
            isDark: isDark,
            label: "Total Days",
            value: "24",
            icon: Icons.calendar_today,
            color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: QuickStatCard(
            isDark: isDark,
            label: "Present",
            value: "18",
            icon: Icons.check_circle,
            color: Colors.green,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: QuickStatCard(
            isDark: isDark,
            label: "Absent",
            value: "6",
            icon: Icons.cancel,
            color: Colors.orange,
          ),
        ),
      ],
    );
  }
}