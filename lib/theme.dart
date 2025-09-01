import 'package:flutter/material.dart';

final ThemeData weddingTheme = ThemeData(
  primaryColor: const Color(0xFFE91E63),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE91E63),
    secondary: const Color(0xFFFFC107),
  ),
  scaffoldBackgroundColor: const Color(0xFFFFF8F9),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFE91E63),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFFE91E63),
  ),
);
