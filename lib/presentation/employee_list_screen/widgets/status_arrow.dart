import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

class StatusAndArrow extends StatelessWidget {
  final bool isDark;
  final bool isCheckedIn;

  const StatusAndArrow({
    super.key,
    required this.isDark,
    required this.isCheckedIn,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          isCheckedIn ? "Active" : "Inactive",
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: isCheckedIn ? Colors.green : Colors.orange,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: (isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.arrow_forward_rounded,
            color: isDark ? Colors.purple.shade300 : BlueTheme.primaryBlue,
            size: 16,
          ),
        ),
      ],
    );
  }
}