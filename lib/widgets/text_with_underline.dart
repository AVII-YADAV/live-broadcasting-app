import 'package:flutter/material.dart';

// ignore: must_be_immutable
class AuthTextWithUnderline extends StatelessWidget {
  String text;
  double? width;
  AuthTextWithUnderline({super.key, required this.text, this.width});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: TextStyle(
              fontSize: 28,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          // Custom angled underline using Transform
          Transform(
            alignment: Alignment.center,
            transform: Matrix4.skewX(-0.3), // slanted look
            child: Container(
              height: 4,
              width: width ?? 120,
              color: const Color(0xFFD8C58F), // light gold
            ),
          ),
        ],
      ),
    );
  }
}
