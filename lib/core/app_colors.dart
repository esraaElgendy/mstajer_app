import 'package:flutter/material.dart';

/// Centralized color palette for the مستأجر design system.
/// All colors are extracted from the screenshot analysis.
abstract class AppColors {
  // --- Primary Brand ---
  static const Color primary = Color(0xFF1A56DB); // Buttons, active elements
  static const Color primaryDark = Color(0xFF1544B8); // Pressed state
  static const Color accentBlue = Color(0xFF1E6EFF); // Highlighted title words

  // --- Text ---
  static const Color textDark = Color(0xFF1B2B6B); // Headings / dark navy
  static const Color textBody = Color(0xFF3D4566); // Body text
  static const Color textGrey = Color(0xFF8C8FA3); // Subtitles / placeholders

  // --- Backgrounds ---
  static const Color background = Color(0xFFF4F6FB); // App scaffold
  static const Color cardWhite = Color(0xFFFFFFFF); // Cards
  static const Color inputFill = Color(0xFFF0F2F8); // Input field background

  // --- Accents ---
  static const Color teal = Color(0xFF0F9688); // Premium badge icon
  static const Color tealLight = Color(0xFFE6F4F3); // Teal badge background
  static const Color green = Color(0xFF2ECC71); // Active indicator dot
  static const Color amber = Color(0xFFFFC107); // Appointment card

  // --- UI ---
  static const Color divider = Color(0xFFE2E8F0);
  static const Color border = Color(0xFFDDE3F0);
  static const Color shadowBlue = Color(0x1A1A56DB); // Blue-tinted shadow
}
