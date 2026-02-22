import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'stat_card.dart';

class StatsRow extends StatelessWidget {
  final bool isDark;

  const StatsRow({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: StatCard(
            isDark: isDark,
            label: "Projects",
            value: "24",
            icon: Icons.folder_outlined,
            color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            isDark: isDark,
            label: "Hours",
            value: "1,240",
            icon: Icons.timer_outlined,
            color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: StatCard(
            isDark: isDark,
            label: "Tasks",
            value: "156",
            icon: Icons.task_outlined,
            color: isDark ? Colors.purple.shade500 : BlueTheme.darkBlue,
          ),
        ),
      ],
    );
  }
}
