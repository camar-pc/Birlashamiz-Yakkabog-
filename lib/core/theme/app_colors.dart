import 'package:flutter/material.dart';

/// Ilovaning barcha rang tokenlari — Light va Dark mode uchun
class AppColors {
  AppColors._();

  // ── Light Mode Palette ──────────────────────────────────────────────────
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSurface = Color(0xFFF1F5F9);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightPrimary = Color(0xFF10B981);      // Neon Emerald
  static const Color lightPrimaryDark = Color(0xFF059669);
  static const Color lightPrimaryLight = Color(0xFF34D399);
  static const Color lightSecondary = Color(0xFF3B82F6);    // Blue accent
  static const Color lightText = Color(0xFF1F2937);         // Deep Slate
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightTextHint = Color(0xFF9CA3AF);
  static const Color lightBorder = Color(0xFFE5E7EB);
  static const Color lightDivider = Color(0xFFF3F4F6);
  static const Color lightError = Color(0xFFEF4444);
  static const Color lightWarning = Color(0xFFF59E0B);
  static const Color lightSuccess = Color(0xFF10B981);
  static const Color lightShadow = Color(0x1A000000);
  static const Color lightShimmerBase = Color(0xFFE2E8F0);
  static const Color lightShimmerHighlight = Color(0xFFF8FAFC);

  // ── Dark Mode Palette ───────────────────────────────────────────────────
  static const Color darkBackground = Color(0xFF0F172A);    // True Dark
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkCard = Color(0xFF1E293B);
  static const Color darkPrimary = Color(0xFF34D399);       // Vivid Mint
  static const Color darkPrimaryDark = Color(0xFF10B981);
  static const Color darkPrimaryLight = Color(0xFF6EE7B7);
  static const Color darkSecondary = Color(0xFF60A5FA);
  static const Color darkText = Color(0xFFF8FAFC);          // Ice White
  static const Color darkTextSecondary = Color(0xFFCBD5E1);
  static const Color darkTextHint = Color(0xFF64748B);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkDivider = Color(0xFF1E293B);
  static const Color darkError = Color(0xFFF87171);
  static const Color darkWarning = Color(0xFFFBBF24);
  static const Color darkSuccess = Color(0xFF34D399);
  static const Color darkShadow = Color(0x40000000);
  static const Color darkShimmerBase = Color(0xFF1E293B);
  static const Color darkShimmerHighlight = Color(0xFF334155);

  // ── Semantik ranglar (mode-agnostic) ──────────────────────────────────
  static const Color freight = Color(0xFFF59E0B);   // Yuk tashish sariq
  static const Color promo = Color(0xFFEC4899);     // Arzon-Bor pushti
  static const Color call = Color(0xFF22C55E);      // Qo'ng'iroq yashil
  static const Color overlay = Color(0x80000000);

  // ── Gradient to'plamlari ───────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF10B981), Color(0xFF059669)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkPrimaryGradient = LinearGradient(
    colors: [Color(0xFF34D399), Color(0xFF10B981)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient promoGradient = LinearGradient(
    colors: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient freightGradient = LinearGradient(
    colors: [Color(0xFFF59E0B), Color(0xFFEF4444)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFF0F172A), Color(0xFF1E293B), Color(0xFF0F172A)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
