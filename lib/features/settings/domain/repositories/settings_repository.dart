import 'package:clinical_examination/core/errors/result.dart';
import 'package:flutter/material.dart';

abstract interface class SettingsRepository {
  Future<Result<ThemeMode>> getThemeMode();

  Future<Result<void>> setThemeMode(ThemeMode mode);
}
