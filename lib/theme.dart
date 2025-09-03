import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// 🌸 Light Wedding Theme
final ThemeData weddingTheme = ThemeData(
  primaryColor: const Color(0xFFE91E63), // Pink
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE91E63),
    secondary: const Color(0xFFFFC107), // Gold
    primary: const Color(0xFFE91E63),   // Pink
    error: const Color(0xFFEF5350),     // 🔴 Red
    tertiary: const Color(0xFF42A5F5),  // 🔵 Blue
    surfaceTint: const Color(0xFF4CAF50), // 🟢 Green
    brightness: Brightness.light,
  ),
  scaffoldBackgroundColor: const Color(0xFFFFF8F9),
  textTheme: GoogleFonts.poppinsTextTheme(),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFE91E63),
    foregroundColor: Colors.white,
    centerTitle: true,
    elevation: 2,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFFE91E63),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    filled: true,
    fillColor: Colors.white,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFE91E63),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      elevation: 2,
    ),
  ),
);

/// 🌙 Dark Wedding Theme
final ThemeData weddingDarkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: const Color(0xFFE91E63), // Pink
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE91E63),
    secondary: const Color(0xFFFFC107), // Gold
    primary: const Color(0xFFE91E63),   // Pink
    error: const Color(0xFFEF9A9A),     // 🔴 Soft Red (dark mode)
    tertiary: const Color(0xFF90CAF9),  // 🔵 Soft Blue
    surfaceTint: const Color(0xFF81C784), // 🟢 Soft Green
    brightness: Brightness.dark,
  ),
  scaffoldBackgroundColor: const Color(0xFF121212),
  textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1F1B1C), // slightly dark pink tone
    foregroundColor: Colors.white,
    centerTitle: true,
    elevation: 2,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFFE91E63),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    filled: true,
    fillColor: Color(0xFF1E1E1E), // darker text fields
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFE91E63),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      elevation: 2,
    ),
  ),
);
