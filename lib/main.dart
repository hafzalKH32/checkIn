// lib/main.dart
import 'package:Checkby/presentation/home_screen.dart';
import 'package:Checkby/presentation/login_screen.dart';
import 'package:Checkby/presentation/register_screen.dart';
import 'package:Checkby/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Add this import
import 'bloc/auth_bloc/auth_bloc.dart';
import 'core/theme/theme_provider.dart';
// Import your auth bloc
// Or if using cubit:
// import 'cubit/auth_cubit.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Add your existing providers
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        // Add AuthBloc provider here
        BlocProvider<AuthBloc>(
          create: (context) => AuthBloc(), // Initialize your AuthBloc
        ),
        // If using Cubit:
        // BlocProvider<AuthCubit>(
        //   create: (context) => AuthCubit(),
        // ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            title: 'Checkby',
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData(
              brightness: Brightness.light,
              fontFamily: 'Poppins',
              useMaterial3: true,
              colorScheme: ColorScheme.light(
                primary: ThemeProvider.lightPrimaryBlue,
                secondary: ThemeProvider.lightSecondaryBlue,
                surface: Colors.white,
                background: ThemeProvider.lightBackgroundBlue,
              ),
              appBarTheme: const AppBarTheme(
                elevation: 0,
                centerTitle: true,
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              cardTheme: CardThemeData(
                color: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            darkTheme: ThemeData(
              brightness: Brightness.dark,
              fontFamily: 'Poppins',
              useMaterial3: true,
              colorScheme: ColorScheme.dark(
                primary: ThemeProvider.darkPrimaryBlue,
                secondary: ThemeProvider.darkSecondaryBlue,
                surface: ThemeProvider.darkSurface,
                background: ThemeProvider.darkBackground,
              ),
              appBarTheme: AppBarTheme(
                elevation: 0,
                centerTitle: true,
                backgroundColor: ThemeProvider.darkSurface,
                titleTextStyle: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              cardTheme: CardThemeData(
                color: ThemeProvider.darkCard,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
            initialRoute: '/login',
            routes: {

              '/login': (context) => const LoginScreen(),
              '/signup': (context) => const RegisterScreen(),
              '/home': (context) => const HomeScreen(),
            },
          );
        },
      ),
    );
  }
}