import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class ProfileLoader extends StatelessWidget {
  final bool isDark;

  const ProfileLoader({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CircularProgressIndicator(
        valueColor: AlwaysStoppedAnimation<Color>(
            isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue
        ),
      ),
    );
  }
}