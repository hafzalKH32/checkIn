import 'package:Checkby/presentation/profile_screen/widgets/roll_badge.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import 'profile_avatar.dart';
import 'employee_id.dart';

class ProfileHeader extends StatelessWidget {
  final bool isDark;
  final String name;
  final String role;
  final String userId;

  const ProfileHeader({
    super.key,
    required this.isDark,
    required this.name,
    required this.role,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [Colors.purple.shade800, Colors.purple.shade900]
              : [BlueTheme.primaryBlue, BlueTheme.secondaryBlue],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.purple.shade800 : BlueTheme.primaryBlue).withOpacity(0.3),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          ProfileAvatar(isDark: isDark),

          const SizedBox(height: 15),

          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 8),

          RoleBadge(role: role),

          const SizedBox(height: 15),

          EmployeeId(userId: userId),
        ],
      ),
    );
  }
}