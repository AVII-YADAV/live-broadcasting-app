import 'package:flutter/material.dart';

class SocialLoginOptions extends StatelessWidget {
  const SocialLoginOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Expanded(child: Divider(thickness: 1, color: Colors.grey)),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.0),
              child: Text("Or", style: TextStyle(color: Colors.white)),
            ),
            const Expanded(child: Divider(thickness: 1, color: Colors.grey)),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Google Button
            GestureDetector(
              onTap: () {
                // Add your Google login logic here
              },
              child: const CircleAvatar(
                radius: 25,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 23,
                  backgroundColor: Colors.red,
                  child: Icon(
                    Icons.g_mobiledata,
                    size: 30,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 30),
            // Facebook Button
            GestureDetector(
              onTap: () {
                // Add your Facebook login logic here
              },
              child: const CircleAvatar(
                radius: 25,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: 23,
                  backgroundColor: Color(0xFF1877F2),
                  child: Icon(Icons.facebook, size: 28, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
