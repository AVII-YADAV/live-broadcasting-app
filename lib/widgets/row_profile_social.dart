import 'package:flutter/material.dart';

// ignore: must_be_immutable
class RowProfileSocial extends StatelessWidget {
  String imagePath, name;

  RowProfileSocial({super.key, required this.imagePath, required this.name});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(imagePath, width: 30),
        SizedBox(width: 5),
        Text(name , style: TextStyle(color: Colors.white, fontSize: 18)),
      ],
    );
  }
}
