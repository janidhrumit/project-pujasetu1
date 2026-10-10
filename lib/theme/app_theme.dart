import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// ================= APP COLORS =================
/// Design System: Soft UI Evolution applied on top of
/// PujaSetu's original Saffron + Gold + Maroon spiritual palette.
/// Skill principles applied: better contrast, soft shadows, WCAG AA, 44px+ targets.
class AppColors {
  // ── Original Spiritual Palette (PRIMARY identity) ─────────────────────
  /// Saffron — the primary brand colour of PujaSetu
  static const saffron = Color(0xFFF4A300);

  /// Gold — secondary warm accent
  static const gold = Color(0xFFE0B21A);

  /// Deep red for gradients, icons, accents
  static const deepRed = Color(0xFF8B1A1A);

  /// Deep maroon for role-card gradients
  static const deepMaroon = Color(0xFF800000);

  // ── Background Surfaces ────────────────────────────────────────────────
  /// Main scaffold background — deep warm maroon-dark
  static const backgroundDark = Color(0xFF1A0F0A);

  /// Card surface — slightly lighter warm dark
  static const cardDark = Color(0xFF26140E);

  /// Slightly elevated card (modals, panels)
  static const cardElevated = Color(0xFF301A10);

  // ── Text Colors (improved contrast vs original) ───────────────────────
  /// Primary text — WCAG AA on dark backgrounds (≥4.5:1)
  /// Changed from Colors.white70 (contrast ~3.6:1) to white87 (~5.7:1)
  static const textPrimary = Color(0xFFEEEEEE);

  /// Secondary text — warm off-white, readable on cardDark
  static const textSecondary = Color(0xFFD4C5A9);

  /// Hint / placeholder text — meets 3:1 for large text
  static const textHint = Color(0xFF9C8875);

  // ── Design System Tokens (from MASTER.md — applied as accents) ────────
  /// Warm gold CTA — per skill's Accent/CTA recommendation (WCAG 3:1 on dark)
  static const accent = saffron; // saffron IS the warm-gold CTA for this app

  /// Focus ring / highlight — saffron glow
  static const ring = saffron;

  /// Destructive/error state
  static const destructive = Color(0xFFEF4444);

  // ── Semantic Aliases ──────────────────────────────────────────────────
  static const primary = saffron;       // for Material3 ColorScheme
  static const onPrimary = Colors.black; // text on saffron buttons
  static const secondary = gold;
  static const muted = cardDark;
  static const border = Color(0xFF3E2010); // warm dark border
  static const dashboardNumber = gold;
  static const dashboardLabel = textSecondary;
}

/// ================= SHADOW TOKENS =================
/// Per MASTER.md: "Improved shadows (softer than flat, clearer than neumorphism)"
/// Using warm-tinted shadows that match the saffron/maroon palette.
class AppShadows {
  /// Subtle lift — used on small chips/badges
  static List<BoxShadow> get sm => [
        BoxShadow(
          color: AppColors.saffron.withValues(alpha: 0.08),
          blurRadius: 4,
          offset: const Offset(0, 1),
        ),
      ];

  /// Cards, buttons — soft warm glow
  static List<BoxShadow> get md => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.30),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
        BoxShadow(
          color: AppColors.saffron.withValues(alpha: 0.06),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  /// Modals, dropdowns — deeper with saffron warm glow
  static List<BoxShadow> get lg => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.40),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
        BoxShadow(
          color: AppColors.saffron.withValues(alpha: 0.10),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];

  /// Hero images / featured elements
  static List<BoxShadow> get xl => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.50),
          blurRadius: 40,
          offset: const Offset(0, 16),
        ),
        BoxShadow(
          color: AppColors.saffron.withValues(alpha: 0.14),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];
}

/// ================= APP THEME =================
ThemeData buildAppTheme() {
  // Material3 ColorScheme staying within the saffron/warm-dark palette
  const colorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: AppColors.saffron,
    onPrimary: Colors.black,
    secondary: AppColors.gold,
    onSecondary: Colors.black,
    error: AppColors.destructive,
    onError: Colors.white,
    surface: AppColors.cardDark,
    onSurface: AppColors.textPrimary,
  );

  final textTheme = GoogleFonts.manropeTextTheme(
    ThemeData.dark().textTheme,
  ).copyWith(
    displayLarge: GoogleFonts.manrope(
      fontSize: 57,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    ),
    headlineLarge: GoogleFonts.manrope(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    ),
    headlineMedium: GoogleFonts.manrope(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    ),
    // headlineSmall used for greeting / page titles
    headlineSmall: GoogleFonts.manrope(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      color: AppColors.gold,  // warm gold — matches original dashboardNumber
    ),
    titleLarge: GoogleFonts.manrope(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
    ),
    // titleMedium used for section labels
    titleMedium: GoogleFonts.manrope(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: AppColors.saffron,  // original: saffron for section headings
      letterSpacing: 0.15,
    ),
    titleSmall: GoogleFonts.manrope(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    ),
    bodyLarge: GoogleFonts.manrope(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,
    ),
    // bodyMedium used for body/descriptions
    bodyMedium: GoogleFonts.manrope(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.textPrimary,   // improved: was white70, now textPrimary
    ),
    bodySmall: GoogleFonts.manrope(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: AppColors.textSecondary,
    ),
    labelLarge: GoogleFonts.manrope(
      fontSize: 14,
      fontWeight: FontWeight.w700,
      color: Colors.black,  // text on saffron button
      letterSpacing: 0.1,
    ),
    labelSmall: GoogleFonts.manrope(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: AppColors.textSecondary,
    ),
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    textTheme: textTheme,

    /// ── APP BAR ────────────────────────────────────────────────────────
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.manrope(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        letterSpacing: 0.5,
      ),
      iconTheme: const IconThemeData(
        color: AppColors.textPrimary,
        size: 22,
      ),
      actionsIconTheme: const IconThemeData(
        color: AppColors.textSecondary,
        size: 22,
      ),
    ),

    /// ── CARD ───────────────────────────────────────────────────────────
    /// Soft UI Evolution: border + subtle warm shadow instead of flat/plain
    cardTheme: CardThemeData(
      color: AppColors.cardDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: AppColors.border.withValues(alpha: 0.8),
          width: 1,
        ),
      ),
      shadowColor: Colors.transparent,
      margin: EdgeInsets.zero,
    ),

    /// ── ELEVATED BUTTON ───────────────────────────────────────────────
    /// Saffron CTA — warm gold per original + skill's warm-gold accent
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.saffron,
        foregroundColor: Colors.black,
        disabledBackgroundColor: AppColors.cardDark,
        disabledForegroundColor: AppColors.textHint,
        elevation: 0,
        shadowColor: Colors.transparent,
        minimumSize: const Size(64, 52), // 44px+ touch target
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: GoogleFonts.manrope(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
      ),
    ),

    /// ── OUTLINED BUTTON ────────────────────────────────────────────────
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.saffron,
        side: const BorderSide(color: AppColors.saffron, width: 1.5),
        minimumSize: const Size(64, 52),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: GoogleFonts.manrope(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    /// ── TEXT BUTTON ────────────────────────────────────────────────────
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.saffron,
        textStyle: GoogleFonts.manrope(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      ),
    ),

    /// ── INPUT DECORATION ──────────────────────────────────────────────
    /// Focus ring: saffron (matches brand) per MASTER.md focus ring guideline
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.cardDark.withValues(alpha: 0.85),
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: Colors.white.withValues(alpha: 0.12),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: Colors.white.withValues(alpha: 0.12),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: AppColors.saffron,
          width: 1.8,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.destructive),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide:
            const BorderSide(color: AppColors.destructive, width: 1.8),
      ),
      labelStyle: GoogleFonts.manrope(
        color: AppColors.textSecondary,
        fontSize: 14,
      ),
      hintStyle: GoogleFonts.manrope(
        color: AppColors.textHint,
        fontSize: 14,
      ),
      prefixIconColor: AppColors.saffron,
      suffixIconColor: AppColors.textSecondary,
      floatingLabelStyle: GoogleFonts.manrope(
        color: AppColors.saffron,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),

    /// ── ICON ──────────────────────────────────────────────────────────
    iconTheme: const IconThemeData(
      color: AppColors.textSecondary,
      size: 22,
    ),

    /// ── DIVIDER ───────────────────────────────────────────────────────
    dividerTheme: const DividerThemeData(
      color: Color(0x1AFFFFFF),  // white 10% — subtle on dark
      thickness: 1,
      space: 1,
    ),

    /// ── PROGRESS INDICATOR ────────────────────────────────────────────
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.saffron,
      circularTrackColor: AppColors.cardDark,
    ),

    /// ── SNACK BAR ─────────────────────────────────────────────────────
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.cardElevated,
      contentTextStyle: GoogleFonts.manrope(
        color: AppColors.textPrimary,
        fontSize: 13,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      behavior: SnackBarBehavior.floating,
      actionTextColor: AppColors.saffron,
    ),

    /// ── CHIP ──────────────────────────────────────────────────────────
    chipTheme: ChipThemeData(
      backgroundColor: AppColors.cardDark,
      selectedColor: AppColors.saffron.withValues(alpha: 0.25),
      disabledColor: AppColors.cardDark,
      labelStyle: GoogleFonts.manrope(
        color: AppColors.textPrimary,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      side: BorderSide(
        color: Colors.white.withValues(alpha: 0.12),
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    ),

    /// ── BOTTOM NAV BAR ────────────────────────────────────────────────
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: AppColors.cardDark,
      selectedItemColor: AppColors.saffron,
      unselectedItemColor: AppColors.textHint,
      elevation: 0,
      type: BottomNavigationBarType.fixed,
    ),
  );
}
