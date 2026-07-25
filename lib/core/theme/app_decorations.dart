import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppDecorations {
  AppDecorations._();

  // Subtle saffron-to-cream diagonal gradient background
  static BoxDecoration get pageBackground => const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0x0DFF6B00), // 5% saffron
            Color(0x00FFF8F0), // 0% cream
            Color(0x08D4A017), // 3% gold
          ],
          stops: [0.0, 0.5, 1.0],
        ),
      );

  static BoxDecoration get darkPageBackground => const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.4,
          colors: [
            Color(0xFF1C1309), // Warm golden-saffron ember glow
            Color(0xFF0A0A0A), // Main dark background
            Color(0xFF050505),
          ],
          stops: [0.0, 0.7, 1.0],
        ),
      );

  // Warm cream card with gold border
  static BoxDecoration get card => BoxDecoration(
        color: AppColors.creamWhite,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder, width: 1),
      );

  static BoxDecoration get darkCard => BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardBorder, width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      );

  // Daily sloka card — redesigned as premium gold-bordered card
  static BoxDecoration get dailySlokaCard => BoxDecoration(
        color: AppColors.darkElevated,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.35), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.06),
            blurRadius: 12,
            spreadRadius: 2,
          ),
        ],
      );

  // Sacred Parchment Designs for Slokas
  static BoxDecoration get parchmentCard => BoxDecoration(
        color: const Color(0xFFFAF6EE),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFDFCDA7), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A402000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      );

  static BoxDecoration get darkParchmentCard => BoxDecoration(
        color: const Color(0xFF14120F),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gold.withOpacity(0.4), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.08),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ],
      );

  // Hero gradient overlay on temple images
  static BoxDecoration get heroImageOverlay => BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.85),
          ],
        ),
      );

  // Gold gradient for FAB / special buttons
  static BoxDecoration get goldGradient => BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.goldLight, AppColors.gold],
        ),
        borderRadius: BorderRadius.circular(32),
      );

  // Saffron pill chip
  static BoxDecoration get saffronPill => BoxDecoration(
        color: AppColors.accent.withAlpha(26),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.accent.withAlpha(77)),
      );

  // Bottom sheet handle
  static BoxDecoration get bottomSheetHandle => BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(4),
      );

  // Share card (for WhatsApp sharing)
  static BoxDecoration get shareCard => const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.darkBg, Color(0xFF231C13)],
        ),
      );
}
