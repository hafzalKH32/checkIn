import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'activity_tile.dart';

class ActivityList extends StatelessWidget {
  final bool isDark;

  const ActivityList({super.key, required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ActivityTile(
          isDark: isDark,
          title: "Checked in",
          time: "Today, 09:30 AM",
          icon: Icons.login_outlined,
          color: Colors.green,
        ),
        ActivityTile(
          isDark: isDark,
          title: "Completed task",
          time: "Yesterday, 04:15 PM",
          icon: Icons.task_alt_outlined,
          color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
        ),
        ActivityTile(
          isDark: isDark,
          title: "Updated profile",
          time: "2 days ago",
          icon: Icons.edit_outlined,
          color: Colors.orange,
        ),
      ],
    );
  }
}
