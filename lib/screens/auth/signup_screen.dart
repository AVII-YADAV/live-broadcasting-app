import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:live_broadcasting_app/screens/auth/login_screen.dart';
import 'package:live_broadcasting_app/screens/auth/registration_screen.dart';
import 'package:live_broadcasting_app/widgets/custom_text_field.dart';
import 'package:live_broadcasting_app/widgets/gradient_button.dart';
import 'package:live_broadcasting_app/widgets/social_login_options_widget.dart';
import 'package:live_broadcasting_app/widgets/text_with_underline.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          width: size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                child: Column(
                  children: [
                    Image.asset('assets/images/main_logo.png', width: 150),
                    SizedBox(height: size.height * 0.065),
                    AuthTextWithUnderline(text: 'Sign up'),
                    SizedBox(height: size.height * 0.065),
                    CustomTextField(
                      hintText: 'Enter Your E-mail',
                      assetPath: 'assets/images/message_image.png',
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: size.height * 0.025),
                    CustomTextField(
                      hintText: 'Enter Your Password',
                      assetPath: 'assets/images/lock_image.png',
                      obscureText: true,
                      keyboardType: TextInputType.text,
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Column(
                  children: [
                    GradientButton(
                      text: 'Next',
                      fontSize: 24,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RegistrationScreen(),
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
                    SizedBox(height: size.height * 0.025),
                    SocialLoginOptions(),
                    SizedBox(height: size.height * 0.05),

                    Center(
                      child: RichText(
                        text: TextSpan(
                          text: "Already have an have an account? ",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                          children: [
                            TextSpan(
                              text: 'Sign in',
                              style: const TextStyle(
                                color: Color(0xFFD9B95B), // gold-like color
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              recognizer:
                                  TapGestureRecognizer()
                                    ..onTap = () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => LoginScreen(),
                                        ),
                                      );
                                    },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
