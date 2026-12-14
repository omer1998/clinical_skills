import 'package:clinical_examination/features/settings/domain/repositories/settings_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Holds the active [ThemeMode]; defaults to light mode per specification.
class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit(this._repository) : super(ThemeMode.light);

  final SettingsRepository _repository;

  Future<void> load() async {
    final result = await _repository.getThemeMode();
    result.fold(onSuccess: emit, onFailure: (_) {});
  }

  Future<void> updateThemeMode(ThemeMode mode) async {
    emit(mode);
    await _repository.setThemeMode(mode);
  }
}
