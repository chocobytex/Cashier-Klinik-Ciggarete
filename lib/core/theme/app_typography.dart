import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const List<FontFeature> _tabular = [FontFeature.tabularFigures()];

  static final TextStyle display46 = GoogleFonts.spaceGrotesk(
    fontSize: 46,
    fontWeight: FontWeight.w700,
    height: 60 / 46,
    letterSpacing: -2,
    color: AppColors.inkPrimary,
  );

  static final TextStyle title24 = GoogleFonts.spaceGrotesk(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    height: 32 / 24,
    letterSpacing: -0.5,
    color: AppColors.inkPrimary,
  );

  static final TextStyle heading20 = GoogleFonts.spaceGrotesk(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 26 / 20,
    color: AppColors.inkPrimary,
  );

  static final TextStyle subtitle18 = GoogleFonts.spaceGrotesk(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    height: 24 / 18,
    letterSpacing: -0.2,
    color: AppColors.inkPrimary,
  );

  static final TextStyle sectionTitle16 = GoogleFonts.spaceGrotesk(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 22 / 16,
    color: AppColors.inkPrimary,
  );

  static final TextStyle amount32 = GoogleFonts.inter(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    height: 42 / 32,
    letterSpacing: -0.35,
    fontFeatures: _tabular,
    color: AppColors.inkPrimary,
  );

  static final TextStyle amount26 = GoogleFonts.inter(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 35 / 26,
    letterSpacing: -0.2,
    fontFeatures: _tabular,
    color: AppColors.inkPrimary,
  );

  static final TextStyle amount21 = GoogleFonts.inter(
    fontSize: 21,
    fontWeight: FontWeight.w700,
    height: 26 / 21,
    fontFeatures: _tabular,
    color: AppColors.inkPrimary,
  );

  static final TextStyle amount16 = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 22 / 16,
    fontFeatures: _tabular,
    color: AppColors.inkPrimary,
  );

  static final TextStyle button14 = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 20 / 14,
    color: AppColors.inkInverse,
  );

  static final TextStyle bodyBold14 = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    height: 20 / 14,
    fontFeatures: _tabular,
    color: AppColors.inkPrimary,
  );

  static final TextStyle body14 = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    height: 20 / 14,
    fontFeatures: _tabular,
    color: AppColors.inkPrimary,
  );

  static final TextStyle label13 = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    height: 18 / 13,
    color: AppColors.inkPrimary,
  );

  static final TextStyle caption13 = GoogleFonts.inter(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 19 / 13,
    color: AppColors.inkMuted,
  );

  static final TextStyle helper12 = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    fontFeatures: _tabular,
    color: AppColors.inkSecondary,
  );

  static final TextStyle meta11 = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    height: 15 / 11,
    fontFeatures: _tabular,
    color: AppColors.inkSecondary,
  );
}
