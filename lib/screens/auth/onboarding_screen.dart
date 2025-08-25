import 'package:flutter/material.dart';
import 'package:live_broadcasting_app/screens/auth/login_screen.dart';
import 'package:live_broadcasting_app/screens/auth/signup_screen.dart';
import 'package:live_broadcasting_app/widgets/gradient_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Image.asset('assets/images/background.png'),
          Positioned(
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 100, horizontal: 30),
              width: size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Image.asset('assets/images/main_logo.png', width: 150),
                  SizedBox(
                    child: Column(
                      children: [
                        GradientButton(
                          text: 'Log in',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LoginScreen(),
                              ),
                            );
                          },
                          gradient: const LinearGradient(
                            colors: [Colors.grey, Colors.white],
                          ),
                        ),
                        const SizedBox(height: 20),
                        GradientButton(
                          text: 'Sign up',
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignUpScreen(),
                              ),
                            );
                          },
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFb59f5b),
                              Color(0xFFdfc889),
                            ], // gold tones
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
