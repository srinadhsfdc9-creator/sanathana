import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary — Gold
  static const Color primary = Color(0xFFD4AF37); // Temple Gold (#D4AF37)
  static const Color primaryLight =
      Color(0xFFE6C76A); // Secondary Gold (#E6C76A)
  static const Color primaryDark = Color(0xFFB3922E);

  // Secondary — Temple Gold
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFE6C76A);
  static const Color goldDark = Color(0xFFB3922E);

  // Accent — Saffron (Kumkum / Agni)
  static const Color accent = Color(0xFFFF7A00);
  static const Color accentLight = Color(0xFFFF9D42);

  // Spiritual Neutrals
  static const Color creamWhite = Color(0xFFFFF8F0);
  static const Color creamSurface = Color(0xFFFFF3E4);
  static const Color warmGray = Color(0xFFB8B8B8); // Text Secondary (#B8B8B8)
  static const Color deepBrown = Color(0xFF2E1C0C);

  // Dark Theme Base (Kailasa Night)
  static const Color darkBg = Color(0xFF000000); // Deep AMOLED Black (#000000)
  static const Color darkSurface = Color(0xFF141414); // Rich Charcoal (#141414)
  static const Color darkCard = Color(0xFF141414); // Rich Charcoal (#141414)
  static const Color darkElevated = Color(0xFF1F1F1F);

  // Deity Category Colors (complementary to the theme)
  static const Color shivaColor = Color(0xFF3E4E56);
  static const Color vishnuColor = Color(0xFF255828);
  static const Color deviColor = Color(0xFF6B1D40);
  static const Color ganeshColor = Color(0xFFBF5215);
  static const Color muruganColor = Color(0xFF18585C);
  static const Color hanumanColor = Color(0xFF9E361B);

  // Semantic
  static const Color success = Color(0xFFE8B84A); // Success Color (#E8B84A)
  static const Color error = Color(0xFFB71C1C);
  static const Color info = Color(0xFF01579B);

  // Text
  static const Color textPrimary = Color(0xFF1A0F00);
  static const Color textSecondary =
      Color(0xFFB8B8B8); // Text Secondary (#B8B8B8)
  static const Color textHint = Color(0xFF9E8070);
  static const Color textOnDark = Color(0xFFF8F6F0); // Text Primary (#F8F6F0)
  static const Color textOnPrimary =
      Color(0xFF0A0A0A); // Dark text on gold buttons

  // Gold border for cards
  static const Color cardBorder = Color(0xFF3A2D16); // Border Color (#3A2D16)

  static Color deityColor(String category) {
    switch (category.toLowerCase()) {
      case 'shiva':
        return shivaColor;
      case 'vishnu':
        return vishnuColor;
      case 'devi':
      case 'shakti':
        return deviColor;
      case 'ganesh':
        return ganeshColor;
      case 'murugan':
        return muruganColor;
      case 'hanuman':
        return hanumanColor;
      default:
        return primary;
    }
  }
}
