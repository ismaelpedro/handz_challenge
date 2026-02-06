import 'package:flutter/material.dart';

import '../tokens/ds_radius.dart';
import 'ds_theme.dart';

abstract class DSThemeFactory {
  static ThemeData create({
    required DSTheme extension,
    Brightness brightness = Brightness.light,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      primaryColor: extension.primary,
      scaffoldBackgroundColor: extension.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: extension.primary,
        primary: extension.primary,
        secondary: extension.secondary,
        surface: extension.surface,
        error: extension.error,
        onPrimary: extension.onPrimary,
        onSecondary: extension.onSecondary,
        onSurface: extension.onSurface,
        onError: extension.onError,
        brightness: brightness,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: extension.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DSRadius.large),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DSRadius.large),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DSRadius.large),
          borderSide: BorderSide(color: extension.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(DSRadius.large),
          borderSide: BorderSide(color: extension.error, width: 2),
        ),
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: extension.primary,
        selectionColor: extension.primary.withValues(alpha: 0.3),
        selectionHandleColor: extension.primary,
      ),
      extensions: [extension],
    );
  }
}
