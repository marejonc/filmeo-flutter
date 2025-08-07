import 'package:flutter/material.dart';

/// App color constants organized by theme and usage
abstract final class AppColors {
  // Light theme colors
  static const Color lightBackground = Color(0xFFFFFFFF);
  static const Color lightSecondaryBackground = Color(0xFFF2F3F7);
  static const Color lightDivider = Color(0xFFD4D4D5);
  static const Color lightSecondaryElements = Color(0xFF939396);
  static const Color lightTypo = Color(0xFF27272E);
  static const Color lightTag = Color(0xCCF2F3F7);
  static const Color lightButtonInactive = Color(0xFFFFD1B3);
  static const Color lightButtonText = Color(0xFFFFFFFF);
  static const Color lightInactiveLink = Color(0xFFFFC199);
  static const Color lightRatingsBackground = Color(0xFFFFFFFF);
  static const Color lightActiveLink = Color(0xFFFF6500);

  // Dark theme colors
  static const Color darkBackground = Color(0xFF27272E);
  static const Color darkSecondaryBackground = Color(0xFF3D3D43);
  static const Color darkDivider = Color(0xFF3D3D43);
  static const Color darkSecondaryElements = Color(0xFF939396);
  static const Color darkTypo = Color(0xFFFFFFFF);
  static const Color darkTag = Color(0xCC3D3D43);
  static const Color darkButtonInactive = Color(0xFF3D3D43);
  static const Color darkButtonText = Color(0xFF525258);
  static const Color darkInactiveLink = Color(0xFF68686D);
  static const Color darkRatingsBackground = Color(0xFF3D3D43);
  static const Color darkActiveLink = Color(0xFFFFFFFF);

  // Universal colors (same across themes)
  static const Color primaryColor = Color(0xFFFF6500);
  static const Color error = Color(0xFFEF404A);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black100 = Color(0xFF27272E);
  static const Color black30 = Color(0xFFBEBEC0);
  static const Color tertiary = Color(0xFF68686D);
  static const Color movieActorOverlay = Color(0x333D3D43);
  static const Color backgroundBlur = Color(0xCC27272E);
}
