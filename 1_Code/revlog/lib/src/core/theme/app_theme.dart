import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppColors {
  static const primary = Color(0xFF2E5BFF);
  static const primaryPress = Color(0xFF1437B8);
  static const primarySoft = Color(0xFFEBF0FF);
  static const primaryBorder = Color(0xFFD6E0FF);

  static const ink = Color(0xFF13171F);
  static const graphite = Color(0xFF3D4554);
  static const muted = Color(0xFF6E7687);
  static const subtle = Color(0xFF8E96A8);
  static const border = Color(0xFFE7EAF0);
  static const surface = Color(0xFFF6F7FA);
  static const panel = Color(0xFFF8F9FC);
  static const white = Color(0xFFFFFFFF);

  static const success = Color(0xFF0FAE6E);
  static const successSoft = Color(0xFFE6FAF3);
  static const warning = Color(0xFFF2730D);
  static const warningSoft = Color(0xFFFFF3E9);
  static const error = Color(0xFFE5483C);
  static const errorSoft = Color(0xFFFFECEB);
  static const gold = Color(0xFFE8A93B);

  static const darkBg = Color(0xFF0E1117);
  static const darkHero = Color(0xFF13171F);
  static const darkSurface = Color(0xFF171B23);
  static const darkCard = Color(0xFF1E2330);
  static const darkBorder = Color(0xFF2A3142);
  static const darkMuted = Color(0xFF8E96A8);
  static const darkSubtle = Color(0xFF4D5568);

  static const subjectColors = [
    Color(0xFF2E5BFF),
    Color(0xFF0FAE6E),
    Color(0xFFF2730D),
    Color(0xFFAB47BC),
    Color(0xFF26C6DA),
    Color(0xFFFF7043),
    Color(0xFF66BB6A),
    Color(0xFFEF5350),
  ];
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 22.0;
  static const xxl = 32.0;
  static const xxxl = 48.0;
}

abstract final class AppRadius {
  static const chip = Radius.circular(99);
  static const button = Radius.circular(14);
  static const card = Radius.circular(14);
  static const cardLarge = Radius.circular(20);
  static const hero = Radius.circular(22);

  static final chipBR = BorderRadius.circular(99);
  static final buttonBR = BorderRadius.circular(14);
  static final cardBR = BorderRadius.circular(14);
  static final cardLargeBR = BorderRadius.circular(20);
  static final heroBR = BorderRadius.circular(22);
}

class AppTheme {
  static TextTheme _buildTextTheme(Color color) {
    final base = GoogleFonts.notoSansKrTextTheme();
    return base.copyWith(
      displayLarge: GoogleFonts.notoSansKr(
        fontSize: 30, fontWeight: FontWeight.w900, color: color, height: 1.2,
      ),
      displayMedium: GoogleFonts.notoSansKr(
        fontSize: 23, fontWeight: FontWeight.w900, color: color, height: 1.2,
      ),
      titleLarge: GoogleFonts.notoSansKr(
        fontSize: 19, fontWeight: FontWeight.w800, color: color, height: 1.3,
      ),
      titleMedium: GoogleFonts.notoSansKr(
        fontSize: 16, fontWeight: FontWeight.w800, color: color, height: 1.3,
      ),
      titleSmall: GoogleFonts.notoSansKr(
        fontSize: 14, fontWeight: FontWeight.w700, color: color, height: 1.3,
      ),
      bodyLarge: GoogleFonts.notoSansKr(
        fontSize: 15, fontWeight: FontWeight.w600, color: color, height: 1.5,
      ),
      bodyMedium: GoogleFonts.notoSansKr(
        fontSize: 13, fontWeight: FontWeight.w500, color: color, height: 1.5,
      ),
      bodySmall: GoogleFonts.notoSansKr(
        fontSize: 12, fontWeight: FontWeight.w500, color: color, height: 1.5,
      ),
      labelLarge: GoogleFonts.notoSansKr(
        fontSize: 14, fontWeight: FontWeight.w800, color: color, height: 1.2,
      ),
      labelMedium: GoogleFonts.notoSansKr(
        fontSize: 12, fontWeight: FontWeight.w800, color: color, height: 1.2,
      ),
      labelSmall: GoogleFonts.notoSansKr(
        fontSize: 10, fontWeight: FontWeight.w700, color: color, height: 1.2,
      ),
    );
  }

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        secondary: AppColors.primarySoft,
        onSecondary: AppColors.primary,
        surface: AppColors.white,
        onSurface: AppColors.ink,
        surfaceContainerHighest: AppColors.surface,
        outline: AppColors.border,
        error: AppColors.error,
      ),
      textTheme: _buildTextTheme(AppColors.ink),
      scaffoldBackgroundColor: AppColors.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.notoSansKr(
          fontSize: 19,
          fontWeight: FontWeight.w800,
          color: AppColors.ink,
        ),
        iconTheme: const IconThemeData(color: AppColors.ink),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.muted,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
        unselectedLabelStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.lg),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBR),
          textStyle: GoogleFonts.notoSansKr(fontSize: 15, fontWeight: FontWeight.w800),
          minimumSize: const Size(double.infinity, 52),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.lg),
          shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonBR),
          textStyle: GoogleFonts.notoSansKr(fontSize: 15, fontWeight: FontWeight.w800),
          minimumSize: const Size(double.infinity, 52),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.panel,
        border: OutlineInputBorder(
          borderRadius: AppRadius.cardBR,
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppRadius.cardBR,
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppRadius.cardBR,
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        hintStyle: GoogleFonts.notoSansKr(color: AppColors.subtle, fontSize: 14),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.border, thickness: 1, space: 0),
      cardTheme: CardThemeData(
        elevation: 0,
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardBR,
          side: const BorderSide(color: AppColors.border),
        ),
        margin: EdgeInsets.zero,
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        brightness: Brightness.dark,
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        onPrimary: AppColors.white,
        surface: AppColors.darkSurface,
        onSurface: AppColors.white,
        outline: AppColors.darkBorder,
      ),
      textTheme: _buildTextTheme(AppColors.white),
      scaffoldBackgroundColor: AppColors.darkBg,
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleTextStyle: GoogleFonts.notoSansKr(
          fontSize: 19,
          fontWeight: FontWeight.w800,
          color: AppColors.white,
        ),
        iconTheme: const IconThemeData(color: AppColors.white),
      ),
    );
  }
}