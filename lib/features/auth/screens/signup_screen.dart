import 'package:flutter/material.dart';
import 'package:novox_admin/core/theme.dart';
import 'package:novox_admin/features/auth/screens/login_screen.dart';
import 'package:novox_admin/features/auth/widgets/auth_appbar.dart';
import 'package:novox_admin/features/auth/widgets/button.dart';
import 'package:novox_admin/features/auth/widgets/input_field.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AuthAppbar(),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Create Admin\nAccount',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              Text(
                'Manage attendance and student records',
                style: spadeTextTheme,
              ),
              SizedBox(height: 20),
              AuthInputField(
                title: 'Full Name',
                hintText: 'Enter Your Full Name',
                icon: Icons.email_outlined,
              ),
              AuthInputField(
                title: 'Email Address',
                hintText: 'Enter Your Full Name',
                icon: Icons.email_outlined,
              ),
              AuthInputField(
                title: 'Password',
                hintText: '*****************',
                icon: Icons.lock_outlined,
                suffixIcon: Icons.remove_red_eye_outlined,
              ),
              AuthInputField(
                title: 'Confirm Password',
                hintText: '*****************',
                icon: Icons.lock_outlined,
                suffixIcon: Icons.remove_red_eye_outlined,
              ),
              SizedBox(height: 6),
              AuthConfirmButton(text: 'Sighn Up'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Already have an account?'),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (c) => const LoginScreen()),
                      );
                    },
                    child: Text('Login'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
