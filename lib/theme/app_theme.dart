import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ================= APP COLORS =================
class AppColors {
  // Primary spiritual colors
  static const saffron = Color(0xFFF4A300);
  static const gold = Color(0xFFE0B21A);
  static const deepRed = Color(0xFF8B1A1A);
  static const deepMaroon = Color(0xFF800000);


  // Backgrounds
  static const backgroundDark = Color(0xFF1A0F0A);
  static const cardDark = Color(0xFF26140E);
  // static const backgroundDark = Colors.white70;

  // Text colors
  static const textPrimary = Colors.white70;
  static const textSecondary = Colors.white70;
  static const textHint = Colors.white60;

  // Dashboard specific
  static const dashboardNumber = gold;
  static const dashboardLabel = textSecondary;
}

/// ================= APP THEME =================
ThemeData buildAppTheme() {
  final base = ThemeData.dark();

  final textTheme = GoogleFonts.manropeTextTheme(base.textTheme).copyWith(
    headlineSmall: GoogleFonts.manrope(
      fontSize: 26,
      fontWeight: FontWeight.w700,
      color: AppColors.textSecondary,
    ),
    titleMedium: GoogleFonts.manrope(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: AppColors.textSecondary,
    ),
    bodyMedium: GoogleFonts.manrope(
      fontSize: 14,
      color: AppColors.textSecondary,
    ),
    bodySmall: GoogleFonts.manrope(
      fontSize: 12,
      color: AppColors.textSecondary,
    ),
  );

  return base.copyWith(
    useMaterial3: false,

    scaffoldBackgroundColor: AppColors.backgroundDark,

    colorScheme: base.colorScheme.copyWith(
      primary: AppColors.saffron,
      secondary: AppColors.gold,
      background: AppColors.backgroundDark,
      surface: AppColors.cardDark,
    ),

    textTheme: textTheme,

    /// ================= APP BAR =================
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: textTheme.titleMedium,
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
      ),
    ),

    /// ================= CARD =================
    cardTheme: CardThemeData(
      color: AppColors.cardDark.withOpacity(0.95),
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      shadowColor: AppColors.deepRed.withOpacity(0.5),
    ),

    /// ================= BUTTON =================
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.saffron,
        foregroundColor: Colors.black,
        elevation: 4,
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        textStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
        ),
      ),
    ),

    /// ================= INPUT =================
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.cardDark.withOpacity(0.85),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide:
        BorderSide(color: Colors.white.withOpacity(0.12)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide:
        BorderSide(color: Colors.white.withOpacity(0.12)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: AppColors.saffron,
          width: 1.6,
        ),
      ),
      labelStyle: TextStyle(
        color: AppColors.textSecondary,
      ),
      hintStyle: TextStyle(
        color: AppColors.textHint,
      ),
    ),
  );
}
