import 'package:clinical_examination/core/errors/guard.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/settings/data/datasources/settings_local_datasource.dart';
import 'package:clinical_examination/features/settings/domain/repositories/settings_repository.dart';
import 'package:flutter/material.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._datasource);

  final SettingsLocalDatasource _datasource;

  @override
  Future<Result<ThemeMode>> getThemeMode() =>
      guardLocal(_datasource.fetchThemeMode);

  @override
  Future<Result<void>> setThemeMode(ThemeMode mode) =>
      guardLocal(() => _datasource.saveThemeMode(mode));
}
