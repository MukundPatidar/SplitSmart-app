import 'package:flutter/material.dart';

/// Raw colour palette for SplitSmart.
///
/// Widgets should NOT use these directly — read colours from the theme
/// (`context.colors`, `context.semantic`) so light/dark mode works.
/// This file is the single place to tweak brand colours.
abstract final class AppColors {
  // ── Brand ────────────────────────────────────────────────────────────
  static const primary = Color(0xFF0F9D8A); // teal / emerald
  static const primaryLight = Color(0xFF5ED3C0);
  static const primaryDark = Color(0xFF0A6E61);
  static const primaryContainer = Color(0xFFCCF3EC);
  static const primaryContainerDark = Color(0xFF0B4A42);

  static const secondary = Color(0xFF3D4DB7); // indigo
  static const secondaryLight = Color(0xFF9DA8F0);
  static const secondaryContainer = Color(0xFFDDE1FF);
  static const secondaryContainerDark = Color(0xFF26317A);

  static const tertiary = Color(0xFFF5A524); // amber
  static const tertiaryLight = Color(0xFFFFC966);
  static const tertiaryContainer = Color(0xFFFFEBC7);
  static const tertiaryContainerDark = Color(0xFF6B4500);

  // ── Neutrals ─────────────────────────────────────────────────────────
  static const white = Color(0xFFFFFFFF);
  static const black = Color(0xFF000000);
  static const neutral50 = Color(0xFFF8FAFC);
  static const neutral100 = Color(0xFFF1F5F9);
  static const neutral200 = Color(0xFFE2E8F0);
  static const neutral300 = Color(0xFFCBD5E1);
  static const neutral400 = Color(0xFF94A3B8);
  static const neutral500 = Color(0xFF64748B);
  static const neutral600 = Color(0xFF475569);
  static const neutral700 = Color(0xFF334155);
  static const neutral800 = Color(0xFF1E293B);
  static const neutral850 = Color(0xFF172033);
  static const neutral900 = Color(0xFF0F172A);
  static const neutral950 = Color(0xFF0A0F1C);

  // ── Semantic (money) ─────────────────────────────────────────────────
  /// "You are owed" / income / success.
  static const positive = Color(0xFF16A34A);
  static const positiveDark = Color(0xFF4ADE80);
  static const positiveContainer = Color(0xFFDCFCE7);
  static const positiveContainerDark = Color(0xFF14532D);

  /// "You owe" / expense / error.
  static const negative = Color(0xFFDC2626);
  static const negativeDark = Color(0xFFF87171);
  static const negativeContainer = Color(0xFFFEE2E2);
  static const negativeContainerDark = Color(0xFF7F1D1D);

  static const warning = Color(0xFFD97706);
  static const warningDark = Color(0xFFFBBF24);
  static const warningContainer = Color(0xFFFEF3C7);
  static const warningContainerDark = Color(0xFF78350F);

  static const info = Color(0xFF2563EB);
  static const infoDark = Color(0xFF60A5FA);
  static const infoContainer = Color(0xFFDBEAFE);
  static const infoContainerDark = Color(0xFF1E3A8A);

  /// Settled up / zero balance.
  static const settled = neutral500;
  static const settledDark = neutral400;
}
