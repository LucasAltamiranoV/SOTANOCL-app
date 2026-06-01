import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        surface: AppColors.background,
        primary: AppColors.starkWhite,
        onPrimary: AppColors.inkBlack,
        onSurface: AppColors.onSurface,
        outline: AppColors.outline,
        error: AppColors.error,
      ),
      textTheme: GoogleFonts.hankenGroteskTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.ebGaramond(
          color: AppColors.onSurface,
          fontSize: 64,
          fontWeight: FontWeight.w500,
          height: 1.1,
          letterSpacing: -1.0,
        ),
        displayMedium: GoogleFonts.ebGaramond(
          color: AppColors.onSurface,
          fontSize: 40,
          fontWeight: FontWeight.w500,
          height: 1.1,
        ),
        headlineLarge: GoogleFonts.ebGaramond(
          color: AppColors.onSurface,
          fontSize: 32,
          fontWeight: FontWeight.w500,
          height: 1.2,
        ),
        headlineMedium: GoogleFonts.ebGaramond(
          color: AppColors.onSurface,
          fontSize: 24,
          fontWeight: FontWeight.w500,
          height: 1.2,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.outline),
        ),
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.outlineVariant),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.starkWhite, width: 1),
        ),
        labelStyle: GoogleFonts.hankenGrotesk(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 2.0,
          color: AppColors.onSurfaceVariant,
        ),
        hintStyle: GoogleFonts.hankenGrotesk(
          fontSize: 16,
          color: AppColors.outline,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.outlineVariant,
        thickness: 1,
      ),
      checkboxTheme: CheckboxThemeData(
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        side: const BorderSide(color: AppColors.outline, width: 1),
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.starkWhite;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(AppColors.inkBlack),
      ),
    );
  }
}
