import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

class AppTextStyles {
  // Bold headings
  static TextStyle get titleBold => GoogleFonts.chakraPetch(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      );

  static TextStyle get headerBold => GoogleFonts.chakraPetch(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      );

  static TextStyle get cardTitleBold => GoogleFonts.chakraPetch(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColors.textDark,
      );

  // Semibold text
  static TextStyle get subHeaderSemiBold => GoogleFonts.chakraPetch(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      );

  static TextStyle get bodySemiBold => GoogleFonts.chakraPetch(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textDark,
      );

  // Regular body text
  static TextStyle get bodyRegular => GoogleFonts.chakraPetch(
        fontSize: 13,
        fontWeight: FontWeight.normal,
        color: AppColors.textSecondary,
      );

  static TextStyle get captionRegular => GoogleFonts.chakraPetch(
        fontSize: 11,
        fontWeight: FontWeight.normal,
        color: AppColors.textSecondary,
      );

  static TextStyle get captionBold => GoogleFonts.chakraPetch(
        fontSize: 11,
        fontWeight: FontWeight.bold,
        color: AppColors.textDark,
      );

  // Custom text styles
  static TextStyle get referralCodeText => GoogleFonts.chakraPetch(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.memberOrange,
      );

  static TextStyle get bannerTitle => GoogleFonts.chakraPetch(
        fontSize: 18,
        fontWeight: FontWeight.w900,
        color: AppColors.textLight,
        letterSpacing: 0.5,
      );

  static TextStyle get bannerBody => GoogleFonts.chakraPetch(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        color: AppColors.textLight.withOpacity(0.9),
        height: 1.4,
      );
}
