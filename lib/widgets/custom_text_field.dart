import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final String assetPath;
  final TextInputType? keyboardType;
  final int? maxLength;
  final bool obscureText;

  const CustomTextField({
    super.key,
    required this.hintText,
    required this.assetPath,
    this.keyboardType,
    this.maxLength,
    this.obscureText = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _isObscure = false;

  @override
  void initState() {
    super.initState();
    _isObscure = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: const Color(0xFF2D2D2D),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Center(
        child: TextField(
          style: const TextStyle(color: Colors.white, fontSize: 20),
          keyboardType: widget.keyboardType,
          maxLength: widget.maxLength,
          obscureText: _isObscure,
          decoration: InputDecoration(
            counterText: "",
            icon: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Image.asset(widget.assetPath, width: 35, height: 35),
            ),
            hintText: widget.hintText,
            hintStyle: const TextStyle(color: Colors.white70, fontSize: 20),
            border: InputBorder.none,
            suffixIcon:
                widget.obscureText
                    ? IconButton(
                      icon: Icon(
                        _isObscure ? Icons.visibility_off : Icons.visibility,
                        color: Colors.white70,
                      ),
                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure;
                        });
                      },
                    )
                    : null,
          ),
          cursorColor: Colors.white,
        ),
      ),
    );
  }
}
