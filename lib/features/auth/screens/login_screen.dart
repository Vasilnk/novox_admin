import 'package:flutter/material.dart';
import 'package:novox_admin/core/theme.dart';
import 'package:novox_admin/features/auth/screens/signup_screen.dart';
import 'package:novox_admin/features/auth/widgets/auth_appbar.dart';
import 'package:novox_admin/features/auth/widgets/button.dart';
import 'package:novox_admin/features/auth/widgets/input_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isSelected = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AuthAppbar(),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: MediaQuery.of(context).size.width,
        child: Column(
          spacing: 15,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(),
            Image.asset('assets/images/login_top_img.png'),
            Text(
              'Admin Login',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              'Manage attendance and student records',
              style: spadeTextTheme,
            ),
            AuthInputField(
              title: 'Email Address',
              hintText: 'admin@institution.edu',
              icon: Icons.email_outlined,
            ),
            AuthInputField(
              title: 'Password',
              hintText: '***********',
              icon: Icons.lock_outlined,
              suffixIcon: Icons.remove_red_eye_outlined,
            ),
            Row(
              children: [
                Checkbox(
                  shape: RoundedRectangleBorder(
                    side: BorderSide.none,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  value: isSelected,
                  onChanged: (val) {
                    setState(() {
                      isSelected = !isSelected;
                    });
                  },
                  fillColor: MaterialStateProperty.all(inputBackground),
                ),
                Text('Keep me logged in', style: spadeTextTheme),
              ],
            ),
            AuthConfirmButton(text: 'Login'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Don\'t have an account?'),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (c) => const SignupScreen()),
                    );
                  },
                  child: Text('Create Admin Account'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
