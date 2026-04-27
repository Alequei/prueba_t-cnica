import 'package:example_solier/core/theme/color_palette.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final dark = ThemeData(
    scaffoldBackgroundColor: Colors.black,
    colorScheme: const ColorScheme.dark().copyWith(
      primary: ColorPalette.primaryLight,
      secondary: ColorPalette.accent,
      surface: ColorPalette.paperSoft,
      error: ColorPalette.danger,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
    ),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: Colors.white),
      bodyLarge: TextStyle(color: Colors.white),
      bodySmall: TextStyle(color: ColorPalette.muted),
    ),
    dividerColor: ColorPalette.inkSoft,
  );
}
