import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'stat_card.dart';

class StatsRow extends StatelessWidget {
  final bool isDark;

  const StatsRow({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            isDark: isDark,
            label: 'This Week',
            value: '42h',
            icon: Icons.weekend,
            color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: StatCard(
            isDark: isDark,
            label: 'This Month',
            value: '168h',
            icon: Icons.calendar_month,
            color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
          ),
        ),
      ],
    );
  }
}