import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

extension StringExtensions on String {
  String get capitalize =>
      isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';

  String localized(String langCode, Map<String, String>? map) {
    if (map == null) return this;
    return map[langCode] ?? map['en'] ?? this;
  }
}

extension MapLocalizationExtension on Map<String, dynamic>? {
  String localizedValue(String langCode) {
    if (this == null) return '';
    final map = this!;
    return (map[langCode] ?? map['en'] ?? '').toString();
  }
}

extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Size get screenSize => MediaQuery.of(this).size;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  EdgeInsets get padding => MediaQuery.of(this).padding;
}

extension ColorExtensions on String {
  Color get deityColor => AppColors.deityColor(this);
}

extension DateExtensions on DateTime {
  String get formattedDate =>
      '${day.toString().padLeft(2, '0')}/${month.toString().padLeft(2, '0')}/$year';

  bool get isToday {
    final now = DateTime.now();
    return day == now.day && month == now.month && year == now.year;
  }
}
