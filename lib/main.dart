import 'package:flutter/material.dart';
import 'package:novox_admin/core/theme.dart';
import 'package:novox_admin/features/auth/screens/login_screen.dart';
import 'package:novox_admin/features/auth/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Novox Admin',
      theme: ThemeData(
        scaffoldBackgroundColor: appBackground,
        textTheme: TextTheme(bodyMedium: TextStyle(color: Colors.white)),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
      },
    );
  }
}
