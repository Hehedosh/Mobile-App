import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final String labelText; 
  final bool isObscure;  

  const CustomTextField({
    super.key,
    required this.labelText,
    this.isObscure = false, 
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isObscure, 
      style: const TextStyle(
        color: Color(0xFF000000), 
        fontWeight: FontWeight.normal, 
      ),
      decoration: InputDecoration(
        labelText: labelText, 
        labelStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xD8D65858), width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xFFD65858), width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}