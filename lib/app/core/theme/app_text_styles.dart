import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Typography for SplitSmart, built on the Inter font.
abstract final class AppTextStyles {
  static const _tabular = [FontFeature.tabularFigures()];

  /// Full Material 3 text theme, tinted with [color] (usually onSurface).
  static TextTheme textTheme(Color color) {
    final base = TextTheme(
      displayLarge: const TextStyle(
        fontSize: 57,
        height: 1.12,
        fontWeight: FontWeight.w400,
        letterSpacing: -0.25,
      ),
      displayMedium: const TextStyle(
        fontSize: 45,
        height: 1.16,
        fontWeight: FontWeight.w400,
      ),
      displaySmall: const TextStyle(
        fontSize: 36,
        height: 1.22,
        fontWeight: FontWeight.w400,
      ),
      headlineLarge: const TextStyle(
        fontSize: 32,
        height: 1.25,
        fontWeight: FontWeight.w700,
      ),
      headlineMedium: const TextStyle(
        fontSize: 28,
        height: 1.29,
        fontWeight: FontWeight.w700,
      ),
      headlineSmall: const TextStyle(
        fontSize: 24,
        height: 1.33,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: const TextStyle(
        fontSize: 22,
        height: 1.27,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: const TextStyle(
        fontSize: 16,
        height: 1.5,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.15,
      ),
      titleSmall: const TextStyle(
        fontSize: 14,
        height: 1.43,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      bodyLarge: const TextStyle(
        fontSize: 16,
        height: 1.5,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.15,
      ),
      bodyMedium: const TextStyle(
        fontSize: 14,
        height: 1.43,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.25,
      ),
      bodySmall: const TextStyle(
        fontSize: 12,
        height: 1.33,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.4,
      ),
      labelLarge: const TextStyle(
        fontSize: 14,
        height: 1.43,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
      labelMedium: const TextStyle(
        fontSize: 12,
        height: 1.33,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
      labelSmall: const TextStyle(
        fontSize: 11,
        height: 1.45,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
      ),
    ).apply(bodyColor: color, displayColor: color);

    return GoogleFonts.interTextTheme(base);
  }

  // ── Money amounts (tabular figures so digits line up) ────────────────
  static TextStyle get amountLarge => GoogleFonts.inter(
    fontSize: 32,
    height: 1.2,
    fontWeight: FontWeight.w700,
    fontFeatures: _tabular,
  );

  static TextStyle get amount => GoogleFonts.inter(
    fontSize: 18,
    height: 1.33,
    fontWeight: FontWeight.w600,
    fontFeatures: _tabular,
  );

  static TextStyle get amountSmall => GoogleFonts.inter(
    fontSize: 14,
    height: 1.43,
    fontWeight: FontWeight.w600,
    fontFeatures: _tabular,
  );
}
