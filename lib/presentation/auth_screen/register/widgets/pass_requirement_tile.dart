import 'package:flutter/material.dart';

class PasswordRequirementTile extends StatelessWidget {
  final bool isDark;
  final String text;
  final bool isMet;

  const PasswordRequirementTile({
    super.key,
    required this.isDark,
    required this.text,
    required this.isMet,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          isMet ? Icons.check_circle : Icons.circle_outlined,
          size: 16,
          color: isMet
              ? Colors.green
              : (isDark ? Colors.grey.shade600 : Colors.grey.shade400),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(
            fontSize: 12,
            color: isMet
                ? Colors.green
                : (isDark ? Colors.grey.shade400 : Colors.grey.shade600),
            fontWeight: isMet ? FontWeight.w500 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}