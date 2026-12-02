import 'package:flutter/material.dart';

/// FinTech-inspired design token color palette.
/// Features high-contrast emerald/teal accents, deep navy dark surfaces,
/// and crisp light mode backgrounds.
abstract final class AppColors {
  // Brand & Accent Colors
  static const Color primary = Color(0xFF00A884); // FinTech Emerald
  static const Color primaryDark = Color(0xFF0D9488); // Deep Teal
  static const Color primaryLight = Color(0xFF14B8A6);
  static const Color primaryMuted = Color(0xFF0F766E);
  static const Color primaryContainer = Color(0xFFE6F7F3);
  static const Color primaryContainerDark = Color(0xFF134E48);

  static const Color secondary = Color(0xFF3B82F6); // Blue Accent
  static const Color secondaryDark = Color(0xFF2563EB);
  static const Color secondaryContainer = Color(0xFFEFF6FF);

  // Light Mode Surfaces & Canvas
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightDivider = Color(0xFFEEF2F6);

  // Dark Mode Surfaces & Canvas
  static const Color darkBackground = Color(0xFF0F172A); // Deep Navy Slate
  static const Color darkSurface = Color(0xFF1E293B); // Dark Slate Card
  static const Color darkCard = Color(0xFF1E293B);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkDivider = Color(0xFF1E293B);

  // Text Colors (Light Mode)
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textTertiaryLight = Color(0xFF94A3B8);

  // Text Colors (Dark Mode)
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color textTertiaryDark = Color(0xFF64748B);

  // Semantic Status Badges & Alerts
  static const Color success = Color(0xFF10B981);
  static const Color successBgLight = Color(0xFFECFDF5);
  static const Color successBgDark = Color(0xFF064E3B);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningBgLight = Color(0xFFFFFBEB);
  static const Color warningBgDark = Color(0xFF78350F);

  static const Color error = Color(0xFFEF4444);
  static const Color errorBgLight = Color(0xFFFEF2F2);
  static const Color errorBgDark = Color(0xFF7F1D1D);

  static const Color info = Color(0xFF0EA5E9);
  static const Color infoBgLight = Color(0xFFF0F9FF);
  static const Color infoBgDark = Color(0xFF0C4A6E);

  // Payment Method Accents
  static const Color chequeAccent = Color(0xFF8B5CF6);
  static const Color bankTransferAccent = Color(0xFF06B6D4);
  static const Color cashAccent = Color(0xFF10B981);

  // Gradients
  static const LinearGradient executiveGradient = LinearGradient(
    colors: [Color(0xFF00A884), Color(0xFF0F766E), Color(0xFF115E59)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkCardGradient = LinearGradient(
    colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
