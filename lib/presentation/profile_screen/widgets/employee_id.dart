import 'package:flutter/material.dart';

class EmployeeId extends StatelessWidget {
  final String userId;

  const EmployeeId({
    super.key,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.badge_outlined,
          color: Colors.white70,
          size: 16,
        ),
        const SizedBox(width: 5),
        Text(
          "ID: ${userId.substring(0, 8).toUpperCase()}",
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}