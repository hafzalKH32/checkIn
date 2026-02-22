import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'activity_tile.dart';

class ActivityList extends StatelessWidget {
  final bool isDark;

  const ActivityList({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ActivityTile(
          isDark: isDark,
          icon: Icons.login_outlined,
          title: "John Doe checked in",
          time: "2 minutes ago",
          color: Colors.green,
        ),
        ActivityTile(
          isDark: isDark,
          icon: Icons.logout_outlined,
          title: "Sarah Smith checked out",
          time: "15 minutes ago",
          color: Colors.orange,
        ),
        ActivityTile(
          isDark: isDark,
          icon: Icons.person_add_outlined,
          title: "New employee added",
          time: "1 hour ago",
          color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
        ),
        ActivityTile(
          isDark: isDark,
          icon: Icons.edit_calendar_outlined,
          title: "Schedule updated",
          time: "3 hours ago",
          color: Colors.purple,
        ),
      ],
    );
  }
}