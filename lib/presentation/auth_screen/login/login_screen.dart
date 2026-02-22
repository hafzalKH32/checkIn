import 'package:Checkby/presentation/auth_screen/login/widgets/login_animation.dart';
import 'package:Checkby/presentation/auth_screen/login/widgets/login_form.dart';
import 'package:Checkby/presentation/auth_screen/login/widgets/terms_and_pvcy.dart';
import 'package:Checkby/presentation/home_screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../bloc/auth_bloc/auth_bloc.dart';
import '../../../bloc/auth_bloc/auth_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/theme/theme_provider.dart';
import '../register/widgets/auth_error_handler.dart';
import '../register/widgets/auth_logo.dart';
import '../register/widgets/welcome_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _obscure = true;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeOutCubic,
          ),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _toggleObscure() {
    setState(() {
      _obscure = !_obscure;
    });
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final primaryColor = isDark
        ? Colors.purple.shade300
        : BlueTheme.primaryBlue;
    final secondaryColor = isDark
        ? Colors.purple.shade400
        : BlueTheme.secondaryBlue;

    return Scaffold(
      body: AuthErrorHandler(
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthAuthenticated) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
              );
            }
          },
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: isDark
                    ? [const Color(0xFF16213E), const Color(0xFF0F3460)]
                    : [BlueTheme.primaryBlue, BlueTheme.darkBlue],
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: SlideTransition(
                      position: _slideAnimation,
                      child: LoginAnimations(
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 400),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AuthLogo(
                                primaryColor: primaryColor,
                                secondaryColor: secondaryColor,
                              ),

                              const SizedBox(height: 30),

                              WelcomeText(
                                isDark: isDark,
                                title: "Welcome Back!",
                                subtitle: "Sign in to continue",
                              ),

                              const SizedBox(height: 40),

                              LoginForm(
                                isDark: isDark,
                                primaryColor: primaryColor,
                                secondaryColor: secondaryColor,
                                formKey: _formKey,
                                emailController: _emailController,
                                passwordController: _passwordController,
                                obscure: _obscure,
                                onToggleObscure: _toggleObscure,
                              ),

                              const SizedBox(height: 30),

                              TermsPrivacy(isDark: isDark),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
