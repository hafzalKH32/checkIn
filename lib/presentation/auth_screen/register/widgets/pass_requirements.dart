import 'package:Checkby/presentation/auth_screen/register/widgets/pass_requirement_tile.dart';
import 'package:flutter/material.dart';

class PasswordRequirements extends StatelessWidget {
  final bool isDark;
  final String password;

  const PasswordRequirements({
    super.key,
    required this.isDark,
    required this.password,
  });

  bool _hasUpperCase(String password) {
    return RegExp(r'[A-Z]').hasMatch(password);
  }

  bool _hasNumber(String password) {
    return RegExp(r'[0-9]').hasMatch(password);
  }

  bool _hasMinLength(String password) {
    return password.length >= 6;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF2C2C3A).withOpacity(0.5)
            : Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          PasswordRequirementTile(
            isDark: isDark,
            text: "At least 6 characters",
            isMet: _hasMinLength(password),
          ),
          const SizedBox(height: 8),
          PasswordRequirementTile(
            isDark: isDark,
            text: "Contains uppercase letter",
            isMet: _hasUpperCase(password),
          ),
          const SizedBox(height: 8),
          PasswordRequirementTile(
            isDark: isDark,
            text: "Contains number",
            isMet: _hasNumber(password),
          ),
        ],
      ),
    );
  }
}