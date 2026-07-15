import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ──────────────────────────────────────────────
//  SECOND LIFE — DESIGN TOKENS
// ──────────────────────────────────────────────

/// Centralized color palette used throughout the app.
/// Usage: `AppColors.primary` or `AppColors.textPrimary`.
class AppColors {
  AppColors._();

  // ── Brand ──
  static const Color primary = Color(0xFFC9A96E);       // Gold / accent
  static const Color primaryDark = Color(0xFF8B6B42);    // Dark brown
  static const Color primaryLight = Color(0xFFE8B85C);   // Light gold
  static const Color secondary = Color(0xFF6B4C3A);      // Deep brown

  // ── Backgrounds ──
  static const Color scaffoldLight = Color(0xFFF9F9F9);
  static const Color scaffoldWarm = Color(0xFFF3EBE1);   // Auth screens
  static const Color surfaceLight = Color(0xFFF9F5F0);   // Cards / inputs
  static const Color surfaceBeige = Color(0xFFF9F6F0);   // Seller screens
  static const Color surfaceGrey = Color(0xFFF0F0F0);    // Toggles / chips
  static const Color surfaceMuted = Color(0xFFF5F5F5);
  static const Color cardBackground = Color(0xFFF7F5F2);
  static const Color highlightBeige = Color(0xFFEDE5DA);
  static const Color highlightWarm = Color(0xFFEBE3D9);

  // ── Text ──
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF2D2D2D);
  static const Color textMuted = Color(0xFF8A8A8A);
  static const Color textHint = Color(0xFFB5ADA3);
  static const Color textSubtle = Color(0xFF6B6B6B);

  // ── Borders ──
  static const Color borderLight = Color(0xFFE8E0D5);
  static const Color borderMedium = Color(0xFFD5CBBF);
  static const Color borderFaint = Color(0xFFF0F0F0);
  static const Color divider = Color(0xFFE5E5E5);

  // ── Feedback ──
  static const Color error = Color(0xFFE53935);
  static const Color errorBackground = Color(0xFFFFF0EE);
  static const Color errorBorder = Color(0xFFFFCDD2);
  static const Color success = Color(0xFF4CAF50);
  static const Color successBackground = Color(0xFFE8F5E9);
  static const Color warningBackground = Color(0xFFFFECCC);

  // ── Rating ──
  static const Color starFilled = Color(0xFFE8B85C);
  static const Color starGold = Color(0xFFDEC386);
}

/// Common spacing & radius values.
class AppSizes {
  AppSizes._();

  // ── Padding ──
  static const double paddingXS = 4.0;
  static const double paddingSM = 8.0;
  static const double paddingMD = 16.0;
  static const double paddingLG = 24.0;
  static const double paddingXL = 28.0;
  static const double paddingXXL = 32.0;

  // ── Border Radius ──
  static const double radiusXS = 4.0;
  static const double radiusSM = 8.0;
  static const double radiusMD = 12.0;
  static const double radiusLG = 14.0;
  static const double radiusXL = 20.0;
  static const double radiusRound = 30.0;

  // ── Icon sizes ──
  static const double iconSM = 18.0;
  static const double iconMD = 22.0;
  static const double iconLG = 24.0;
}

/// Pre-built text styles following the app's DM Sans typography.
/// Usage: `AppTextStyles.heading1` or `AppTextStyles.bodyMuted`.
class AppTextStyles {
  AppTextStyles._();

  // ── Headings ──
  static TextStyle heading1 = GoogleFonts.dmSans(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static TextStyle heading2 = GoogleFonts.dmSans(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle heading3 = GoogleFonts.dmSans(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static TextStyle heading4 = GoogleFonts.dmSans(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  // ── Body ──
  static TextStyle bodyLarge = GoogleFonts.dmSans(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
  );

  static TextStyle bodyRegular = GoogleFonts.dmSans(
    fontSize: 14,
    color: AppColors.textSecondary,
  );

  static TextStyle bodySmall = GoogleFonts.dmSans(
    fontSize: 13,
    color: AppColors.textMuted,
  );

  static TextStyle bodyMuted = GoogleFonts.dmSans(
    fontSize: 14,
    color: AppColors.textMuted,
  );

  // ── Captions ──
  static TextStyle caption = GoogleFonts.dmSans(
    fontSize: 12,
    color: AppColors.textMuted,
  );

  static TextStyle captionBold = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  // ── Labels ──
  static TextStyle label = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
  );

  static TextStyle buttonText = GoogleFonts.dmSans(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static TextStyle linkText = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );
}

// ──────────────────────────────────────────────
//  FLUTTER THEME DATA
// ──────────────────────────────────────────────

/// Returns the full [ThemeData] consumed by [MaterialApp].
/// Access tokens at runtime via `Theme.of(context)`.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,

      // ── Color Scheme ──
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.primaryDark,
        error: AppColors.error,
        surface: AppColors.surfaceLight,
      ),

      scaffoldBackgroundColor: AppColors.scaffoldLight,

      // ── Typography ──
      textTheme: GoogleFonts.dmSansTextTheme(),

      // ── AppBar ──
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: GoogleFonts.dmSans(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),
      ),

      // ── Elevated Button (Primary CTA) ──
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusRound),
          ),
          textStyle: GoogleFonts.dmSans(
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ── Outlined Button (Secondary CTA) ──
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.borderLight, width: 1.5),
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          ),
          textStyle: GoogleFonts.dmSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ── Input Decoration ──
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLight,
        hintStyle: GoogleFonts.dmSans(
          fontSize: 15,
          color: AppColors.textHint,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          borderSide: const BorderSide(color: AppColors.borderLight),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusLG),
          borderSide: const BorderSide(color: AppColors.error),
        ),
      ),

      // ── Checkbox ──
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primary;
          }
          return Colors.transparent;
        }),
        side: const BorderSide(color: AppColors.borderMedium, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusXS),
        ),
      ),

      // ── Divider ──
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),

      // ── Bottom Nav ──
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.textPrimary,
        unselectedItemColor: AppColors.textMuted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
    );
  }
}
