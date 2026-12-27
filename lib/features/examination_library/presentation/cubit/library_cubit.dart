import 'dart:async';

import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/clinical_system.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_query.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/examination_summary.dart';
import 'package:clinical_examination/features/examination_library/domain/repositories/library_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'library_cubit.freezed.dart';

@freezed
abstract class LibraryData with _$LibraryData {
  const factory LibraryData({
    required List<ClinicalSystem> systems,
    required List<ExaminationSummary> searchResults,
    required ExaminationQuery query,
  }) = _LibraryData;
}

class LibraryCubit extends Cubit<ViewState<LibraryData>> {
  LibraryCubit(this._repository, {Stream<int>? contentUpdates})
      : super(const ViewLoading()) {
    _syncSub = contentUpdates?.listen((_) => _refreshAfterSync());
  }

  final LibraryRepository _repository;
  StreamSubscription<int>? _syncSub;

  List<ClinicalSystem> _cachedSystems = const [];
  ExaminationQuery _query = const ExaminationQuery();

  Future<void> _refreshAfterSync() async {
    final systemsResult = await _repository.getClinicalSystems();
    if (isClosed) return;
    systemsResult.fold(
      onSuccess: (systems) {
        _cachedSystems = systems;
        if (systems.isEmpty) {
          emit(const ViewEmpty());
        } else if (_query.isActive) {
          _applyQuery();
        } else {
          emit(
            ViewLoaded(
              LibraryData(
                systems: systems,
                searchResults: const [],
                query: _query,
              ),
            ),
          );
        }
      },
      onFailure: (_) {},
    );
  }

  @override
  Future<void> close() async {
    await _syncSub?.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(const ViewLoading());
    final systemsResult = await _repository.getClinicalSystems();
    systemsResult.fold(
      onSuccess: (systems) {
        _cachedSystems = systems;
        if (systems.isEmpty) {
          emit(const ViewEmpty());
        } else {
          emit(
            ViewLoaded(
              LibraryData(
                systems: systems,
                searchResults: const [],
                query: _query,
              ),
            ),
          );
        }
      },
      onFailure: (failure) => emit(ViewFailure(failure.message)),
    );
  }

  Future<void> updateSearchText(String text) {
    _query = _query.copyWith(text: text);
    return _applyQuery();
  }

  Future<void> updateScope(ExaminationScope scope) {
    _query = _query.copyWith(scope: scope);
    return _applyQuery();
  }

  Future<void> clearQuery() {
    _query = const ExaminationQuery();
    return _applyQuery();
  }

  Future<void> _applyQuery() async {
    if (!_query.isActive) {
      emit(
        ViewLoaded(
          LibraryData(
            systems: _cachedSystems,
            searchResults: const [],
            query: _query,
          ),
        ),
      );
      return;
    }

    final result = await _repository.searchExaminations(_query);
    result.fold(
      onSuccess: (results) => emit(
        ViewLoaded(
          LibraryData(
            systems: _cachedSystems,
            searchResults: results,
            query: _query,
          ),
        ),
      ),
      onFailure: (failure) => emit(ViewFailure(failure.message)),
    );
  }
}
