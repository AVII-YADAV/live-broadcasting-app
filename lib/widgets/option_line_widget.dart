import 'package:flutter/material.dart';

class OptionalFieldWidget extends StatelessWidget {
  const OptionalFieldWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        const Expanded(
          child: Divider(
            thickness: 1,
            color: Color(0xFFB9A773), // golden shade
            endIndent: 10,
          ),
        ),
        Text(
          '*Optional Field',
          style: TextStyle(
            fontWeight: FontWeight.w500,
            color: Color(0xFFB9A773), // golden shade
            fontSize: 16,
          ),
        ),
        const Expanded(
          child: Divider(
            thickness: 1,
            color: Color(0xFFB9A773), // golden shade
            indent: 10,
          ),
        ),
      ],
    );
  }
}
