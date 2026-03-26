import 'package:flutter/material.dart';
import 'package:novox_admin/core/theme.dart';
import 'package:novox_admin/features/dashboard/screens/dashboard_screen.dart';

class AuthConfirmButton extends StatefulWidget {
  const AuthConfirmButton({super.key, required this.text, this.onPressed});
  final String text;
  final Function()? onPressed;
  @override
  State<AuthConfirmButton> createState() => _AuthConfirmButtonState();
}

class _AuthConfirmButtonState extends State<AuthConfirmButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (c) => DashboardScreen()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 18),
        child: Row(
          spacing: 10,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.text,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Icon(Icons.login_outlined, size: 24, color: Colors.white),
          ],
        ),
      ),
    );
  }
}
