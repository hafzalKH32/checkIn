import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'enhanced_stat_card.dart';

class StatsGrid extends StatelessWidget {
  final bool isDark;
  final int total;
  final int active;
  final int inactive;
  final int late;

  const StatsGrid({
    super.key,
    required this.isDark,
    required this.total,
    required this.active,
    required this.inactive,
    required this.late,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.2,
      children: [
        EnhancedStatCard(
          isDark: isDark,
          title: "Total Employees",
          value: total.toString(),
          icon: Icons.people_alt_outlined,
          gradientColors: isDark
              ? [Colors.purple.shade400, Colors.purple.shade600]
              : [BlueTheme.primaryBlue, BlueTheme.secondaryBlue],
          percentage: "+12%",
        ),
        EnhancedStatCard(
          isDark: isDark,
          title: "Active Now",
          value: active.toString(),
          icon: Icons.check_circle_outline,
          gradientColors: [Colors.green, Colors.green.shade300],
          percentage: "$active active",
        ),
        EnhancedStatCard(
          isDark: isDark,
          title: "Inactive",
          value: inactive.toString(),
          icon: Icons.pause_circle_outline,
          gradientColors: [Colors.orange, Colors.orange.shade300],
          percentage: "$inactive offline",
        ),
        EnhancedStatCard(
          isDark: isDark,
          title: "Late Today",
          value: late.toString(),
          icon: Icons.warning_amber_outlined,
          gradientColors: [Colors.red, Colors.red.shade300],
          percentage: "Need attention",
        ),
      ],
    );
  }
}