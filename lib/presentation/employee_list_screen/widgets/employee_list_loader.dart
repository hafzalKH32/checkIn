import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class EmployeeListLoader extends StatelessWidget {
  final bool isDark;

  const EmployeeListLoader({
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