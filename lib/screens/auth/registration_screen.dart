import 'package:flutter/material.dart';
import 'package:live_broadcasting_app/screens/tabs_screen/tabs_screen.dart';
import 'package:live_broadcasting_app/widgets/custom_text_field.dart';
import 'package:live_broadcasting_app/widgets/gradient_button.dart';
import 'package:live_broadcasting_app/widgets/option_line_widget.dart';

class RegistrationScreen extends StatelessWidget {
  const RegistrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          width: size.width,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Column(
                    children: [
                      SizedBox(height: size.height * 0.025),
                      Image.asset('assets/icons/upload.png', width: 150),
                      SizedBox(height: size.height * 0.035),
                      CustomTextField(
                        hintText: 'Enter Full name',
                        assetPath: 'assets/icons/profile.png',
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(height: size.height * 0.025),
                      CustomTextField(
                        hintText: 'Enter Username',
                        assetPath: 'assets/icons/email.png',
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(height: size.height * 0.025),
                      CustomTextField(
                        hintText: 'User Bio/Hashtages',
                        assetPath: 'assets/icons/bio.png',
                        keyboardType: TextInputType.text,
                        maxLength: 180,
                      ),
                      SizedBox(height: size.height * 0.025),
                      CustomTextField(
                        hintText: 'Enter Location',
                        assetPath: 'assets/icons/location.png',
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(height: size.height * 0.025),
                      CustomTextField(
                        hintText: 'Enter Birthdate',
                        assetPath: 'assets/icons/calendar.png',
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(height: size.height * 0.025),
                      OptionalFieldWidget(),
                      SizedBox(height: size.height * 0.025),

                      CustomTextField(
                        hintText: 'Enter Instagram url*',
                        assetPath: 'assets/icons/instagram.png',
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(height: size.height * 0.025),
                      CustomTextField(
                        hintText: 'Enter Twitter url*',
                        assetPath: 'assets/icons/twitter.png',
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(height: size.height * 0.025),
                      CustomTextField(
                        hintText: 'Enter Linkedin url*',
                        assetPath: 'assets/icons/linkedin.png',
                        keyboardType: TextInputType.text,
                      ),
                      SizedBox(height: size.height * 0.025),
                    ],
                  ),
                ),
                SizedBox(
                  child: Column(
                    children: [
                      GradientButton(
                        text: 'Sign up',
                        fontSize: 24,
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => TabsScreen(),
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
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
