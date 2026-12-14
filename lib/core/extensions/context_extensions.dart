import 'package:clinical_examination/core/constants/app_spacing.dart';
import 'package:flutter/material.dart';

extension ContextThemeX on BuildContext {
  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => Theme.of(this).textTheme;

  ColorScheme get colors => Theme.of(this).colorScheme;

  bool get isWideLayout =>
      MediaQuery.sizeOf(this).width >= AppLayout.wideBreakpoint;
}
