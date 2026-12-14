import 'dart:async';

import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/clinical_signs/domain/entities/clinical_sign.dart';
import 'package:clinical_examination/features/clinical_signs/domain/repositories/clinical_signs_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'clinical_signs_cubit.freezed.dart';

@freezed
abstract class ClinicalSignsListData with _$ClinicalSignsListData {
  const factory ClinicalSignsListData({
    required List<ClinicalSignSummary> signs,
    required String searchQuery,
  }) = _ClinicalSignsListData;
}

class ClinicalSignsCubit extends Cubit<ViewState<ClinicalSignsListData>> {
  ClinicalSignsCubit(this._repository, {Stream<int>? contentUpdates})
      : super(const ViewLoading()) {
    _syncSub = contentUpdates?.listen((_) => _fetch());
  }

  final ClinicalSignsRepository _repository;
  StreamSubscription<int>? _syncSub;
  String _searchQuery = '';

  @override
  Future<void> close() async {
    await _syncSub?.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(const ViewLoading());
    await _fetch();
  }

  Future<void> updateSearch(String query) {
    _searchQuery = query;
    return _fetch();
  }

  Future<void> _fetch() async {
    final result = await _repository.getSigns(searchQuery: _searchQuery);
    result.fold(
      onSuccess: (signs) {
        if (signs.isEmpty && _searchQuery.trim().isEmpty) {
          emit(const ViewEmpty());
        } else {
          emit(
            ViewLoaded(
              ClinicalSignsListData(signs: signs, searchQuery: _searchQuery),
            ),
          );
        }
      },
      onFailure: (failure) => emit(ViewFailure(failure.message)),
    );
  }
}
