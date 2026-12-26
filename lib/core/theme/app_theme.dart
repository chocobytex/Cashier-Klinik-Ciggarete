import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    final baseTextTheme = GoogleFonts.interTextTheme();
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.surfaceCanvas,
      splashFactory: NoSplash.splashFactory,
      colorScheme: const ColorScheme.light(
        primary: AppColors.actionPrimary,
        onPrimary: AppColors.inkInverse,
        surface: AppColors.surfaceCanvas,
        onSurface: AppColors.inkPrimary,
        outline: AppColors.borderDefault,
        outlineVariant: AppColors.borderDivider,
        error: AppColors.inkAccent,
        onError: AppColors.inkInverse,
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderDivider,
        thickness: 1,
        space: 1,
      ),
      textTheme: baseTextTheme.copyWith(
        displayLarge: AppTypography.display46,
        headlineSmall: AppTypography.title24,
        titleLarge: AppTypography.subtitle18,
        titleMedium: AppTypography.sectionTitle16,
        bodyMedium: AppTypography.body14,
        labelLarge: AppTypography.button14,
        labelMedium: AppTypography.label13,
        bodySmall: AppTypography.helper12,
      ),
    );
  }
}
