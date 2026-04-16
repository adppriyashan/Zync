import 'package:flutter/material.dart';

class AppTypography {
  static const String fontFamily = 'Outfit';

  static TextStyle get h1 => const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      );

  static TextStyle get h2 => const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      );

  static TextStyle get bodyLarge => const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w500,
      );

  static TextStyle get bodyMedium => const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      );

  static TextStyle get label => const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        textBaseline: TextBaseline.alphabetic,
      );
}

// Extension to easily access typography from context
extension TypographyExtension on BuildContext {
  TextTheme get textTheme => Theme.of(this).textTheme;
}
