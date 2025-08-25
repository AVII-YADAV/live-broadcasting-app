import 'package:flutter/material.dart';

Widget buildStatItem(String iconPath, String count, String label, void Function()? onTap) {
  return GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Image.asset(iconPath, width: 30, height: 30, color: Colors.white),
        SizedBox(height: 5),
        Text(count, style: TextStyle(color: Colors.white, fontSize: 16)),
        Text(label, style: TextStyle(color: Colors.grey, fontSize: 14)),
      ],
    ),
  );
}

