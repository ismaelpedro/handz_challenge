import 'package:flutter/material.dart';
import 'package:handz_ds/handz_ds.dart';
import 'src/views/login_view.dart';

void main() {
  runApp(const AppThemeB());
}

class AppThemeB extends StatelessWidget {
  const AppThemeB({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Handz - Brand B',
      theme: DSThemeFactory.create(extension: brandBTheme),
      home: const LoginView(
        title: 'Brand New Day',
        subtitle: 'Enter your details to explore',
      ),
    );
  }
}
