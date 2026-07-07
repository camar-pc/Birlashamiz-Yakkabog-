import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Ilovaning tipografiya tizimi — Google Fonts (Outfit + Inter)
class AppTextStyles {
  AppTextStyles._();

  // ── Display / Hero matnlar ─────────────────────────────────────────────
  static TextStyle displayLarge(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: _textColor(context),
      );

  static TextStyle displayMedium(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 26,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: _textColor(context),
      );

  // ── Sarlavhalar ────────────────────────────────────────────────────────
  static TextStyle headlineLarge(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: _textColor(context),
      );

  static TextStyle headlineMedium(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: _textColor(context),
      );

  static TextStyle headlineSmall(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: _textColor(context),
      );

  // ── Body / Asosiy matn ────────────────────────────────────────────────
  static TextStyle bodyLarge(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: _textColor(context),
        height: 1.5,
      );

  static TextStyle bodyMedium(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: _textColor(context),
        height: 1.5,
      );

  static TextStyle bodySmall(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: _textColorSecondary(context),
        height: 1.4,
      );

  // ── Label / Tag ───────────────────────────────────────────────────────
  static TextStyle labelLarge(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: _textColor(context),
      );

  static TextStyle labelMedium(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: _textColorSecondary(context),
      );

  static TextStyle labelSmall(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: _textColorSecondary(context),
        letterSpacing: 0.5,
      );

  // ── Tugma matnlari ────────────────────────────────────────────────────
  static TextStyle buttonLarge(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: Colors.white,
      );

  static TextStyle buttonMedium(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
        color: Colors.white,
      );

  // ── Narx / Badge ──────────────────────────────────────────────────────
  static TextStyle price(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: _primaryColor(context),
      );

  static TextStyle discount(BuildContext context) =>
      GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        color: AppColors.promo,
      );

  // ── Hint ──────────────────────────────────────────────────────────────
  static TextStyle hint(BuildContext context) =>
      GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: _textHintColor(context),
      );

  // ── Helpers ───────────────────────────────────────────────────────────
  static Color _textColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkText
        : AppColors.lightText;
  }

  static Color _textColorSecondary(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkTextSecondary
        : AppColors.lightTextSecondary;
  }

  static Color _textHintColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkTextHint
        : AppColors.lightTextHint;
  }

  static Color _primaryColor(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark
        ? AppColors.darkPrimary
        : AppColors.lightPrimary;
  }
}
