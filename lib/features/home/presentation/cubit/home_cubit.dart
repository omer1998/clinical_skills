import 'dart:async';

import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/home/domain/entities/home_dashboard.dart';
import 'package:clinical_examination/features/home/domain/usecases/get_home_dashboard.dart';
import 'package:clinical_examination/features/progress/domain/entities/study_progress.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<ViewState<HomeDashboard>> {
  HomeCubit({
    required this._getHomeDashboard,
    required this._progressRepository,
    Stream<int>? contentUpdates,
  }) : super(const ViewLoading()) {
    _syncSub = contentUpdates?.listen((_) => refresh());
  }

  final GetHomeDashboard _getHomeDashboard;
  final ProgressRepository _progressRepository;

  StreamSubscription<Result<OverallProgress>>? _progressSub;
  StreamSubscription<int>? _syncSub;
  HomeDashboard? _latestDashboard;

  Future<void> load() async {
    emit(const ViewLoading());
    await _progressSub?.cancel();

    final result = await _getHomeDashboard();
    result.fold(
      onSuccess: (dashboard) {
        _latestDashboard = dashboard;
        emit(ViewLoaded(dashboard));
        _progressSub = _progressRepository.watchOverallProgress().listen(
          (progressResult) {
            final current = _latestDashboard;
            if (current == null) return;
            progressResult.fold(
              onSuccess: (progress) {
                final updated = current.copyWith(progress: progress);
                _latestDashboard = updated;
                emit(ViewLoaded(updated));
              },
              onFailure: (_) {},
            );
          },
        );
      },
      onFailure: (failure) => emit(ViewFailure(failure.message)),
    );
  }

  /// Refreshes dashboard data in place without emitting [ViewLoading], so
  /// [RefreshIndicator] stays mounted and dismisses cleanly when finished.
  Future<void> refresh() async {
    final result = await _getHomeDashboard();
    if (isClosed) return;
    result.fold(
      onSuccess: (dashboard) {
        _latestDashboard = dashboard;
        emit(ViewLoaded(dashboard));
      },
      onFailure: (failure) {
        if (_latestDashboard == null) {
          emit(ViewFailure(failure.message));
        }
      },
    );
  }

  @override
  Future<void> close() async {
    await _progressSub?.cancel();
    await _syncSub?.cancel();
    return super.close();
  }
}
