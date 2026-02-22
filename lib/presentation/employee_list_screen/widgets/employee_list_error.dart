import 'package:flutter/material.dart';

class EmployeeListError extends StatelessWidget {
  final bool isDark;

  const EmployeeListError({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 50, color: Colors.red[300]),
          const SizedBox(height: 10),
          Text(
            "Something went wrong",
            style: TextStyle(color: Colors.red[300]),
          ),
        ],
      ),
    );
  }
}