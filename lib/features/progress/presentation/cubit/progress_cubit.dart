import 'dart:async';

import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProgressCubit extends Cubit<ViewState<OverallProgress>> {
  ProgressCubit(this._repository) : super(const ViewLoading());

  final ProgressRepository _repository;
  StreamSubscription<Result<OverallProgress>>? _subscription;

  Future<void> load() async {
    emit(const ViewLoading());
    await _subscription?.cancel();
    _subscription = _repository.watchOverallProgress().listen(
      (result) => emit(result.toViewState()),
    );
  }

  /// Refreshes progress in place without emitting [ViewLoading] or restarting
  /// the reactive stream, so [RefreshIndicator] dismisses cleanly.
  Future<void> refresh() async {
    final result = await _repository.getOverallProgress();
    if (!isClosed) {
      emit(result.toViewState());
    }
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
