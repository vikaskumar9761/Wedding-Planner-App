import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ThemeData weddingTheme = ThemeData(
  primaryColor: const Color(0xFFE91E63),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE91E63),
    secondary: const Color(0xFFFFC107),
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
//   cardTheme: CardTheme(
//     elevation: 4,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//     margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//   ),
 );
