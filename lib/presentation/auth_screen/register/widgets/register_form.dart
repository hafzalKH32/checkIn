import 'package:Checkby/presentation/auth_screen/register/widgets/pass_fields.dart';
import 'package:Checkby/presentation/auth_screen/register/widgets/pass_requirements.dart';
import 'package:flutter/material.dart';
import 'name_field.dart';
import 'email_field.dart';

import 'register_button.dart';

class RegisterForm extends StatelessWidget {
  final bool isDark;
  final Color primaryColor;
  final Color secondaryColor;
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool obscure;
  final VoidCallback onToggleObscure;

  const RegisterForm({
    super.key,
    required this.isDark,
    required this.primaryColor,
    required this.secondaryColor,
    required this.formKey,
    required this.nameController,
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
            // Name Field
            NameField(
              controller: nameController,
              isDark: isDark,
              primaryColor: primaryColor,
            ),

            const SizedBox(height: 20),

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

            PasswordRequirements(
              isDark: isDark,
              password: passwordController.text,
            ),

            const SizedBox(height: 20),

            RegisterButton(
              isDark: isDark,
              primaryColor: primaryColor,
              secondaryColor: secondaryColor,
              formKey: formKey,
              nameController: nameController,
              emailController: emailController,
              passwordController: passwordController,
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Already have an account? ",
                  style: TextStyle(
                    color: isDark ? Colors.grey.shade400 : Colors.grey.shade600,
                    fontSize: 14,
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Login",
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
