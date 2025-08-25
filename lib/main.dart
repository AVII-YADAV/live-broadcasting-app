import 'package:flutter/material.dart';
import 'package:live_broadcasting_app/screens/auth/onboarding_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final seedColor = const Color.fromARGB(255, 201, 185, 38);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ASPIRE',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: seedColor),
        scaffoldBackgroundColor: Colors.black,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: seedColor,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: OnboardingScreen(),
    );
  }
}
