import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography system for مستأجر.
/// Uses the Cairo Google Font for RTL Arabic text.
abstract class AppTextStyles {
  // --- Display / Headings ---
  static TextStyle get displayLarge => GoogleFonts.cairo(
        fontSize: 42,
        fontWeight: FontWeight.w800,
        color: AppColors.primary,
        height: 1.2,
      );

  static TextStyle get headingXL => GoogleFonts.cairo(
        fontSize: 34,
        fontWeight: FontWeight.w800,
        color: AppColors.textDark,
        height: 1.25,
      );

  static TextStyle get headingLG => GoogleFonts.cairo(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
        height: 1.3,
      );

  static TextStyle get headingMD => GoogleFonts.cairo(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
      );

  // --- Body ---
  static TextStyle get bodyLG => GoogleFonts.cairo(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: AppColors.textGrey,
        height: 1.6,
      );

  static TextStyle get bodyMD => GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: AppColors.textGrey,
        height: 1.5,
      );

  static TextStyle get bodySM => GoogleFonts.cairo(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textGrey,
      );

  // --- Labels / Buttons ---
  static TextStyle get buttonLabel => GoogleFonts.cairo(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      );

  static TextStyle get labelMD => GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      );

  static TextStyle get labelSM => GoogleFonts.cairo(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: AppColors.textGrey,
        letterSpacing: 0.5,
      );

  // --- Logo ---
  static TextStyle get logoText => GoogleFonts.cairo(
        fontSize: 38,
        fontWeight: FontWeight.w800,
        color: AppColors.primary,
      );

  static TextStyle get logoTextSM => GoogleFonts.cairo(
        fontSize: 22,
        fontWeight: FontWeight.w800,
        color: AppColors.primary,
      );

  // --- Links ---
  static TextStyle get link => GoogleFonts.cairo(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.primary,
        decoration: TextDecoration.none,
      );
}
