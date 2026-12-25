import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Displays the Clinical Skills brand logo, automatically switching between
/// light-background and dark-background SVG variants based on theme brightness.
class AppLogo extends StatelessWidget {
  const AppLogo.horizontal({super.key, this.height = 30})
      : _variant = _LogoVariant.horizontal;

  const AppLogo.icon({super.key, this.height = 28})
      : _variant = _LogoVariant.icon;

  const AppLogo.stacked({super.key, this.height = 120})
      : _variant = _LogoVariant.stacked;

  final double height;
  final _LogoVariant _variant;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final asset = switch (_variant) {
      _LogoVariant.horizontal => isDark
          ? 'assets/branding/clinical_skills_logo_horizontal_on_dark.svg'
          : 'assets/branding/clinical_skills_logo_horizontal.svg',
      _LogoVariant.icon => 'assets/branding/clinical_skills_icon.svg',
      _LogoVariant.stacked => 'assets/branding/clinical_skills_logo_stacked.svg',
    };

    return SvgPicture.asset(
      asset,
      height: height,
      fit: BoxFit.contain,
      semanticsLabel: 'Clinical Skills',
    );
  }
}

enum _LogoVariant { horizontal, icon, stacked }
