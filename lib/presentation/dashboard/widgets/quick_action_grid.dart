import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'quick_action_button.dart';

class QuickActionsGrid extends StatelessWidget {
  final bool isDark;

  const QuickActionsGrid({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: QuickActionButton(
                isDark: isDark,
                title: "Add Employee",
                icon: Icons.person_add_outlined,
                color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
                onTap: () {
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: QuickActionButton(
                isDark: isDark,
                title: "View Reports",
                icon: Icons.bar_chart_outlined,
                color: isDark ? Colors.purple.shade400 : BlueTheme.secondaryBlue,
                onTap: () {
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: QuickActionButton(
                isDark: isDark,
                title: "Settings",
                icon: Icons.settings_outlined,
                color: isDark ? Colors.purple.shade500 : BlueTheme.darkBlue,
                onTap: () {
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: QuickActionButton(
                isDark: isDark,
                title: "Export Data",
                icon: Icons.download_outlined,
                color: Colors.purple,
                onTap: () {
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}