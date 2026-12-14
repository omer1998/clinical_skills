import 'package:flutter/material.dart';

/// Restrained medical/academic palette: navy and teal accents on neutrals.
abstract final class AppColors {
  // Brand accents
  static const Color navy = Color(0xFF1B2A4A);
  static const Color navySoft = Color(0xFF8FA6D6);
  static const Color teal = Color(0xFF0F8B8D);
  static const Color tealSoft = Color(0xFF5CC3C4);

  // Light neutrals
  static const Color lightBackground = Color(0xFFF6F7F9);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFEEF1F5);
  static const Color lightOutline = Color(0xFFE1E5EB);
  static const Color lightTextPrimary = Color(0xFF1A2233);
  static const Color lightTextSecondary = Color(0xFF5B6475);

  // Dark neutrals
  static const Color darkBackground = Color(0xFF0F1420);
  static const Color darkSurface = Color(0xFF171E2C);
  static const Color darkSurfaceMuted = Color(0xFF1F2838);
  static const Color darkOutline = Color(0xFF2A3345);
  static const Color darkTextPrimary = Color(0xFFE7EAF0);
  static const Color darkTextSecondary = Color(0xFFA3ABBA);

  // Semantic
  static const Color success = Color(0xFF2F855A);
  static const Color warning = Color(0xFFB7791F);
  static const Color error = Color(0xFFC0392B);

  /// Colours used to identify top-level examination sections consistently in
  /// the framework, quick revision and step screens.
  static const List<Color> sectionPalette = [
    Color(0xFF3B5B92),
    Color(0xFF0F8B8D),
    Color(0xFF7A5C99),
    Color(0xFFB7791F),
    Color(0xFF2F855A),
    Color(0xFFA0475B),
  ];

  static Color sectionColor(int sectionIndex) =>
      sectionPalette[sectionIndex % sectionPalette.length];
}
