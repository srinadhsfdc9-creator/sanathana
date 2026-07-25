import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static TextTheme get lightTextTheme => _buildTextTheme(AppColors.textPrimary);
  static TextTheme get darkTextTheme => _buildTextTheme(AppColors.textOnDark);

  static TextTheme _buildTextTheme(Color baseColor) {
    return TextTheme(
      displayLarge: GoogleFonts.philosopher(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: baseColor,
        letterSpacing: -0.5,
      ),
      displayMedium: GoogleFonts.philosopher(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: baseColor,
      ),
      displaySmall: GoogleFonts.philosopher(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: baseColor,
      ),
      headlineLarge: GoogleFonts.philosopher(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: baseColor,
        letterSpacing: 0.5,
      ),
      headlineMedium: GoogleFonts.philosopher(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: baseColor,
      ),
      headlineSmall: GoogleFonts.philosopher(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: baseColor,
      ),
      titleLarge: GoogleFonts.philosopher(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: baseColor,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: baseColor,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: baseColor,
      ),
      bodyLarge: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: baseColor,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: baseColor,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: baseColor,
        height: 1.4,
      ),
      labelLarge: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: baseColor,
        letterSpacing: 0.5,
      ),
      labelMedium: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: baseColor,
      ),
      labelSmall: GoogleFonts.poppins(
        fontSize: 11,
        fontWeight: FontWeight.w400,
        color: baseColor,
      ),
    );
  }

  // Sanskrit / Devanagari text styles
  static TextStyle sanskritLarge = const TextStyle(
    fontFamily: 'NotoSerifDevanagari',
    fontSize: 20,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.5,
    height: 1.8,
    color: AppColors.textPrimary,
  );

  static TextStyle sanskritMedium = const TextStyle(
    fontFamily: 'NotoSerifDevanagari',
    fontSize: 16,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.5,
    height: 1.8,
    color: AppColors.textPrimary,
  );

  static TextStyle sanskritSmall = const TextStyle(
    fontFamily: 'NotoSerifDevanagari',
    fontSize: 14,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.5,
    height: 1.8,
    color: AppColors.textPrimary,
  );

  static TextStyle sanskritOnDark = const TextStyle(
    fontFamily: 'NotoSerifDevanagari',
    fontSize: 18,
    fontWeight: FontWeight.normal,
    letterSpacing: 0.5,
    height: 2.0,
    color: AppColors.textOnDark,
  );
}
