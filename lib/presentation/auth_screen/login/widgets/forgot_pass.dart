import 'package:flutter/material.dart';

class ForgotPassword extends StatelessWidget {
  final Color primaryColor;
  final VoidCallback onPressed;

  const ForgotPassword({
    super.key,
    required this.primaryColor,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
        ),
        child: const Text(
          "Forgot Password?",
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}