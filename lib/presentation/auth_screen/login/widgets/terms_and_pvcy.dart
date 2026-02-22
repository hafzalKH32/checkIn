import 'package:flutter/material.dart';

class TermsPrivacy extends StatelessWidget {
  final bool isDark;

  const TermsPrivacy({
    super.key,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "By continuing, you agree to our",
          style: TextStyle(
            fontSize: 12,
            color: isDark ? Colors.grey.shade500 : Colors.white.withOpacity(0.8),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Terms of Service",
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.purple.shade300 : Colors.white,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
            Text(
              " and ",
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.grey.shade500 : Colors.white.withOpacity(0.8),
              ),
            ),
            Text(
              "Privacy Policy",
              style: TextStyle(
                fontSize: 12,
                color: isDark ? Colors.purple.shade300 : Colors.white,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
          ],
        ),
      ],
    );
  }
}