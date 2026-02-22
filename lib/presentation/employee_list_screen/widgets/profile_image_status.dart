import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class ProfileImageWithStatus extends StatelessWidget {
  final bool isDark;
  final bool isCheckedIn;

  const ProfileImageWithStatus({
    super.key,
    required this.isDark,
    required this.isCheckedIn,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [Colors.purple.shade400.withOpacity(0.7), Colors.purple.shade600]
                  : [BlueTheme.primaryBlue.withOpacity(0.7), BlueTheme.secondaryBlue],
            ),
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: (isDark ? Colors.purple.shade400 : BlueTheme.primaryBlue).withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.person,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
        Positioned(
          bottom: 2,
          right: 2,
          child: Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isCheckedIn ? Colors.green : Colors.orange,
              border: Border.all(
                color: Colors.white,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: isCheckedIn ? Colors.green : Colors.orange,
                  blurRadius: 4,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}