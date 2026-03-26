import 'package:flutter/material.dart';
import 'package:novox_admin/core/theme.dart';

class AuthInputField extends StatefulWidget {
  const AuthInputField({
    super.key,
    required this.title,
    required this.hintText,
    required this.icon,
    this.suffixIcon,
  });
  final String title;
  final String hintText;
  final IconData icon;
  final IconData? suffixIcon;
  @override
  State<AuthInputField> createState() => _AuthInputFieldState();
}

class _AuthInputFieldState extends State<AuthInputField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        TextFormField(
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            prefixIcon: Icon(widget.icon),
            prefixIconColor: inputBorder,
            suffixIconColor: inputBorder,
            suffixIcon: Icon(widget.suffixIcon),
            fillColor: const Color.fromARGB(255, 63, 65, 72),
            // focusColor: inputBackground,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: inputBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: inputBorder),
            ),
            hintText: widget.hintText,
            hintStyle: hintTextTheme,
            border: OutlineInputBorder(
              borderSide: BorderSide(color: inputBorder),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
