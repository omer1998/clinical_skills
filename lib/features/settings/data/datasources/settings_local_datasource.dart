import 'package:clinical_examination/core/database/app_database.dart';
import 'package:flutter/material.dart';

class SettingsLocalDatasource {
  const SettingsLocalDatasource(this._db);

  final AppDatabase _db;

  static const String _themeModeKey = 'theme_mode';

  Future<ThemeMode> fetchThemeMode() async {
    final row = await (_db.select(_db.appSettings)
          ..where((setting) => setting.settingKey.equals(_themeModeKey)))
        .getSingleOrNull();

    return switch (row?.settingValue) {
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => ThemeMode.light,
    };
  }

  Future<void> saveThemeMode(ThemeMode mode) {
    return _db.into(_db.appSettings).insertOnConflictUpdate(
          AppSettingsCompanion.insert(
            settingKey: _themeModeKey,
            settingValue: mode.name,
          ),
        );
  }
}
