import 'package:flutter/material.dart';
import 'ds_theme.dart';

extension DSThemeContext on BuildContext {
  DSTheme get dsTheme => Theme.of(this).extension<DSTheme>() ?? _defaultTheme;

  static const DSTheme _defaultTheme = DSTheme(
    primary: Colors.blue,
    secondary: Colors.blueAccent,
    background: Colors.white,
    surface: Colors.white,
    error: Colors.red,
    success: Colors.green,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onBackground: Colors.black,
    onSurface: Colors.black,
    onError: Colors.white,
  );
}
