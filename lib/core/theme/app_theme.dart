// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  // ── Dark Palette ──────────────────────────
  static const Color darkBackground = Color(0xFF0A0E1A);
  static const Color darkSurface = Color(0xFF111827);
  static const Color darkCard = Color(0xFF1A2235);
  static const Color darkCardBorder = Color(0xFF253048);

  static const Color accentCyan = Color(0xFF38BDF8);
  static const Color accentBlue = Color(0xFF6366F1);
  static const Color accentPurple = Color(0xFFA78BFA);
  static const Color accentAmber = Color(0xFFFBBF24);
  static const Color accentGreen = Color(0xFF34D399);

  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF475569);

  // ── Light Palette ─────────────────────────
  static const Color lightBackground = Color(0xFFF0F4FF);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightCardBorder = Color(0xFFE2E8F0);

  static const Color lightTextPrimary = Color(0xFF0F172A);
  static const Color lightTextSecondary = Color(0xFF475569);

  // ── Gradients ─────────────────────────────
  static const LinearGradient darkBgGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0A0E1A), Color(0xFF0D1528), Color(0xFF0A0E1A)],
  );

  static const LinearGradient clearSkyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1E3A5F), Color(0xFF2D6A9F), Color(0xFF38BDF8)],
  );

  static const LinearGradient cloudyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A2235), Color(0xFF2D3748), Color(0xFF4A5568)],
  );

  static const LinearGradient rainyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A2035), Color(0xFF2C3E50), Color(0xFF34495E)],
  );

  static const LinearGradient sunnyGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A2035), Color(0xFF2D4A1E), Color(0xFF4A7C3F)],
  );
}

class AppTheme {
  AppTheme._();

  static TextTheme _buildTextTheme({required bool dark}) {
    final Color primary   = dark ? AppColors.textPrimary   : AppColors.lightTextPrimary;
    final Color secondary = dark ? AppColors.textSecondary : AppColors.lightTextSecondary;

    // خط Cairo يدعم العربية بشكل ممتاز مع أوزان متعددة
    return TextTheme(
      // Display — لأرقام درجة الحرارة الكبيرة
      displayLarge: GoogleFonts.cairo(
        fontSize: 96,
        fontWeight: FontWeight.w800,
        color: primary,
        height: 1.0,
      ),
      displayMedium: GoogleFonts.cairo(
        fontSize: 60,
        fontWeight: FontWeight.w800,
        color: primary,
        height: 1.0,
      ),
      displaySmall: GoogleFonts.cairo(
        fontSize: 36,
        fontWeight: FontWeight.w700,
        color: primary,
        height: 1.1,
      ),
      // Headlines
      headlineLarge: GoogleFonts.cairo(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: primary,
      ),
      headlineMedium: GoogleFonts.cairo(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: primary,
      ),
      headlineSmall: GoogleFonts.cairo(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: primary,
      ),
      // Body
      bodyLarge: GoogleFonts.cairo(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: primary,
      ),
      bodyMedium: GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: secondary,
      ),
      bodySmall: GoogleFonts.cairo(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: secondary,
      ),
      labelLarge: GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: primary,
      ),
      labelMedium: GoogleFonts.cairo(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: secondary,
      ),
      labelSmall: GoogleFonts.cairo(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: secondary,
        letterSpacing: 0.5,
      ),
    );
  }

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accentCyan,
      secondary: AppColors.accentBlue,
      tertiary: AppColors.accentPurple,
      surface: AppColors.darkSurface,
      onPrimary: AppColors.darkBackground,
      onSecondary: AppColors.textPrimary,
      onSurface: AppColors.textPrimary,
    ),
    textTheme: _buildTextTheme(dark: true),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkCard,
      hintStyle: GoogleFonts.cairo(
        color: AppColors.textMuted,
        fontSize: 15,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.darkCardBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.darkCardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.accentCyan, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    extensions: const [AppThemeExtension.dark],
  );

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    colorScheme: const ColorScheme.light(
      primary: AppColors.accentBlue,
      secondary: AppColors.accentCyan,
      surface: AppColors.lightSurface,
      onPrimary: Colors.white,
      onSecondary: AppColors.lightTextPrimary,
      onSurface: AppColors.lightTextPrimary,
    ),
    textTheme: _buildTextTheme(dark: false),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightSurface,
      hintStyle: GoogleFonts.cairo(
        color: AppColors.lightTextSecondary,
        fontSize: 15,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.lightCardBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.lightCardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.accentBlue, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    extensions: const [AppThemeExtension.light],
  );
}

// ── Theme Extension for custom tokens ────────────────────────────────────────
@immutable
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  const AppThemeExtension({
    required this.cardColor,
    required this.cardBorderColor,
    required this.textMuted,
    required this.accentCyan,
    required this.accentAmber,
    required this.accentGreen,
  });

  final Color cardColor;
  final Color cardBorderColor;
  final Color textMuted;
  final Color accentCyan;
  final Color accentAmber;
  final Color accentGreen;

  static const dark = AppThemeExtension(
    cardColor: AppColors.darkCard,
    cardBorderColor: AppColors.darkCardBorder,
    textMuted: AppColors.textMuted,
    accentCyan: AppColors.accentCyan,
    accentAmber: AppColors.accentAmber,
    accentGreen: AppColors.accentGreen,
  );

  static const light = AppThemeExtension(
    cardColor: AppColors.lightCard,
    cardBorderColor: AppColors.lightCardBorder,
    textMuted: AppColors.lightTextSecondary,
    accentCyan: AppColors.accentBlue,
    accentAmber: AppColors.accentAmber,
    accentGreen: AppColors.accentGreen,
  );

  @override
  AppThemeExtension copyWith({
    Color? cardColor,
    Color? cardBorderColor,
    Color? textMuted,
    Color? accentCyan,
    Color? accentAmber,
    Color? accentGreen,
  }) {
    return AppThemeExtension(
      cardColor: cardColor ?? this.cardColor,
      cardBorderColor: cardBorderColor ?? this.cardBorderColor,
      textMuted: textMuted ?? this.textMuted,
      accentCyan: accentCyan ?? this.accentCyan,
      accentAmber: accentAmber ?? this.accentAmber,
      accentGreen: accentGreen ?? this.accentGreen,
    );
  }

  @override
  AppThemeExtension lerp(AppThemeExtension? other, double t) {
    if (other is! AppThemeExtension) return this;
    return AppThemeExtension(
      cardColor: Color.lerp(cardColor, other.cardColor, t)!,
      cardBorderColor: Color.lerp(cardBorderColor, other.cardBorderColor, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accentCyan: Color.lerp(accentCyan, other.accentCyan, t)!,
      accentAmber: Color.lerp(accentAmber, other.accentAmber, t)!,
      accentGreen: Color.lerp(accentGreen, other.accentGreen, t)!,
    );
  }
}
