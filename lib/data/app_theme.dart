import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  /// Warm editorial palette
  static const cream = Color(0xFFFAF6F0);
  static const warmWhite = Color(0xFFFFFDF9);
  static const deepBrown = Color(0xFF2C1A0E);
  static const mediumBrown = Color(0xFF6B3F20);
  static const terracotta = Color(0xFFD4652A);
  static const terracottaLight = Color(0xFFEA8A57);
  static const sage = Color(0xFF7A9E7E);
  static const softGold = Color(0xFFE8C547);
  static const lightBrown = Color(0xFFF0E4D4);
  static const cardShadow = Color(0x1A6B3F20);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.light(
        primary: terracotta,
        secondary: sage,
        surface: warmWhite,
        onPrimary: warmWhite,
        onSurface: deepBrown,
      ),
      textTheme: GoogleFonts.loraTextTheme().copyWith(
        displayLarge: GoogleFonts.playfairDisplay(
          fontSize: 36, fontWeight: FontWeight.w700, color: deepBrown,
        ),
        displayMedium: GoogleFonts.playfairDisplay(
          fontSize: 28, fontWeight: FontWeight.w700, color: deepBrown,
        ),
        displaySmall: GoogleFonts.playfairDisplay(
          fontSize: 22, fontWeight: FontWeight.w600, color: deepBrown,
        ),
        headlineMedium: GoogleFonts.playfairDisplay(
          fontSize: 20, fontWeight: FontWeight.w600, color: deepBrown,
        ),
        bodyLarge: GoogleFonts.lora(
          fontSize: 16, color: deepBrown,
        ),
        bodyMedium: GoogleFonts.lora(
          fontSize: 14, color: mediumBrown,
        ),
        labelLarge: GoogleFonts.inter(
          fontSize: 14, fontWeight: FontWeight.w600, color: warmWhite, letterSpacing: 0.5,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: deepBrown),
        titleTextStyle: GoogleFonts.playfairDisplay(
          fontSize: 24, fontWeight: FontWeight.w700, color: deepBrown,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: warmWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: terracotta, width: 1.5),
        ),
        hintStyle: GoogleFonts.lora(color: Color(0xFFAA8870), fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: terracotta,
        foregroundColor: warmWhite,
        elevation: 4,
      ),
    );
  }
}
