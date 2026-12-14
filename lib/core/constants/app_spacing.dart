/// Spacing scale used throughout the app.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
}

/// Layout breakpoints and content constraints.
abstract final class AppLayout {
  /// Readable maximum width for long-form educational content on tablets.
  static const double maxContentWidth = 760;

  /// Width at which the bottom navigation switches to a navigation rail.
  static const double wideBreakpoint = 840;
}
