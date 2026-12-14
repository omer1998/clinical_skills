import 'package:flutter/material.dart';

/// Typographic hierarchy tuned for reading-heavy educational content.
abstract final class AppTypography {
  static TextTheme apply(TextTheme base, {required Color primary, required Color secondary}) {
    return base
        .copyWith(
          headlineMedium: base.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
          headlineSmall: base.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
          titleLarge: base.titleLarge?.copyWith(fontWeight: FontWeight.w600),
          titleMedium: base.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          titleSmall: base.titleSmall?.copyWith(fontWeight: FontWeight.w600),
          bodyLarge: base.bodyLarge?.copyWith(height: 1.55),
          bodyMedium: base.bodyMedium?.copyWith(height: 1.5, color: secondary),
          bodySmall: base.bodySmall?.copyWith(height: 1.4, color: secondary),
          labelLarge: base.labelLarge?.copyWith(fontWeight: FontWeight.w600),
          labelSmall: base.labelSmall?.copyWith(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.6,
          ),
        )
        .apply(displayColor: primary);
  }
}
