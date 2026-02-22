import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class AttendanceLoader extends StatelessWidget {
  final bool isDark;

  const AttendanceLoader({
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