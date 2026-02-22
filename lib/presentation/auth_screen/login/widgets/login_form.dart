import 'package:flutter/material.dart';

import '../../register/widgets/email_field.dart';
import '../../register/widgets/pass_fields.dart';
import 'forgot_pass.dart';
import 'login_button.dart';
import 'register_link.dart';

class LoginForm extends StatelessWidget {
  final bool isDark;
  final Color primaryColor;
  final Color secondaryColor;
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscure;
  final VoidCallback onToggleObscure;

  const LoginForm({
    super.key,
    required this.isDark,
    required this.primaryColor,
    required this.secondaryColor,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.obscure,
    required this.onToggleObscure,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E2E) : Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.purple.shade900 : Colors.black).withOpacity(
              0.1,
            ),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      padding: const EdgeInsets.all(30),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            EmailField(
              controller: emailController,
              isDark: isDark,
              primaryColor: primaryColor,
            ),

            const SizedBox(height: 20),

            PasswordField(
              controller: passwordController,
              isDark: isDark,
              primaryColor: primaryColor,
              obscure: obscure,
              onToggleObscure: onToggleObscure,
            ),

            const SizedBox(height: 15),

            ForgotPassword(primaryColor: primaryColor, onPressed: () {}),

            const SizedBox(height: 20),

            LoginButton(
              primaryColor: primaryColor,
              secondaryColor: secondaryColor,
              formKey: formKey,
              emailController: emailController,
              passwordController: passwordController,
            ),

            const SizedBox(height: 20),

            RegisterLink(isDark: isDark, primaryColor: primaryColor),
          ],
        ),
      ),
    );
  }
}
