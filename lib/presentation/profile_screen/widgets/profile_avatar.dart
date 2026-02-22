import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class ProfileAvatar extends StatelessWidget {
  final bool isDark;

  const ProfileAvatar({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.white.withOpacity(0.3),
            blurRadius: 20,
            spreadRadius: 2,
          ),
        ],
      ),
      child: CircleAvatar(
        radius: 50,
        backgroundColor: Colors.white,
        child: Icon(
          Icons.person,
          size: 50,
          color: isDark ? Colors.purple.shade700 : BlueTheme.primaryBlue,
        ),
      ),
    );
  }
}