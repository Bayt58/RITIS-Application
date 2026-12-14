import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const primary = Color(0xFF60C3AD);
  static const primaryDark = Color(0xFF1F7A68);
  static const background = Color(0xFFF4F7F6);
  static const surface = Colors.white;
  static const text = Color(0xFF141414);
  static const muted = Color(0xFF8A9592);
  static const border = Color(0xFFE3E9E7);
  static const urgent = Color(0xFFE46A4B);
  static const pending = Color(0xFFF2A93B);
}

class AppTheme {
  static ThemeData get light {
    final base = ThemeData(useMaterial3: true, colorSchemeSeed: AppColors.primary);
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      textTheme: GoogleFonts.robotoTextTheme(base.textTheme).copyWith(
        headlineSmall: GoogleFonts.prata(fontSize: 22, color: AppColors.text),
        titleLarge: GoogleFonts.prata(fontSize: 18, color: AppColors.text),
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background, elevation: 0,
        foregroundColor: AppColors.text, surfaceTintColor: Colors.transparent),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: AppColors.surface,
        hintStyle: const TextStyle(color: AppColors.muted, fontSize: 13),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark, foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48), elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryDark, minimumSize: const Size.fromHeight(46),
          side: const BorderSide(color: AppColors.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)))),
    );
  }
}
