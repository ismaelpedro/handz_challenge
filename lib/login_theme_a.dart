import 'package:flutter/material.dart';
import 'package:handz_ds/handz_ds.dart';
import 'src/views/login_view.dart';

void main() {
  runApp(const AppThemeA());
}

class AppThemeA extends StatelessWidget {
  const AppThemeA({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Handz - Brand A',
      theme: DSThemeFactory.create(extension: brandATheme),
      home: const LoginView(
        title: 'Welcome Back',
        subtitle: 'Sign in to your account',
      ),
    );
  }
}
