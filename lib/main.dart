import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/auth/signin_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/dashboard/dashboard_screen.dart';
import 'constants/app_colors.dart';

// Global theme notifier for real-time switching
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.dark);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          title: 'Local Gems',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode,
          builder: (context, child) {
            final double width = MediaQuery.of(context).size.width;
            final double scale = width < 400 ? 0.8 : (width < 600 ? 0.9 : 1.0);
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(scale),
              ),
              child: child!,
            );
          },
          // Dark Theme Configuration
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primaryColor: AppColors.primaryGreen,
            scaffoldBackgroundColor: AppColors.darkBackground,
            textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
            colorScheme: const ColorScheme.dark(
              primary: AppColors.primaryGreen,
              secondary: AppColors.accentGreen,
              surface: AppColors.darkSurface,
              background: AppColors.darkBackground,
            ),
            useMaterial3: true,
          ),
          // Light Theme Configuration
          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: AppColors.primaryGreen,
            scaffoldBackgroundColor: AppColors.lightBackground,
            textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme),
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryGreen,
              secondary: AppColors.accentGreen,
              surface: AppColors.lightSurface,
              background: AppColors.lightBackground,
            ),
            useMaterial3: true,
          ),
          initialRoute: '/signin',
          routes: {
            '/signin': (context) => const SignInScreen(),
            '/signup': (context) => const SignUpScreen(),
            '/dashboard': (context) => const DashboardScreen(),
          },
        );
      },
    );
  }
}
