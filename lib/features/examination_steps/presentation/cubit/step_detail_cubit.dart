import 'dart:async';

import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/examination_steps/domain/entities/examination_step.dart';
import 'package:clinical_examination/features/examination_steps/domain/repositories/step_repository.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'step_detail_cubit.freezed.dart';

@freezed
abstract class StepDetailData with _$StepDetailData {
  const factory StepDetailData({
    required ExaminationStep step,
    required bool isCompleted,
  }) = _StepDetailData;
}

class StepDetailCubit extends Cubit<ViewState<StepDetailData>> {
  StepDetailCubit({
    required this._stepRepository,
    required this._progressRepository,
  }) : super(const ViewLoading());

  final StepRepository _stepRepository;
  final ProgressRepository _progressRepository;

  StreamSubscription<Result<Set<String>>>? _completionsSub;
  ExaminationStep? _currentStep;

  Future<void> load({
    required String examinationId,
    required String stepId,
  }) async {
    emit(const ViewLoading());
    await _completionsSub?.cancel();

    final result = await _stepRepository.getStep(
      examinationId: examinationId,
      stepId: stepId,
    );
    result.fold(
      onSuccess: (step) {
        _currentStep = step;
        emit(ViewLoaded(StepDetailData(step: step, isCompleted: false)));
        _completionsSub = _progressRepository
            .watchCompletedStepIds(examinationId)
            .listen((completedResult) {
          final current = _currentStep;
          if (current == null) return;
          completedResult.fold(
            onSuccess: (ids) => emit(
              ViewLoaded(
                StepDetailData(
                  step: current,
                  isCompleted: ids.contains(current.id),
                ),
              ),
            ),
            onFailure: (_) {},
          );
        });
      },
      onFailure: (failure) => emit(ViewFailure(failure.message)),
    );
  }

  Future<void> toggleCompletion() async {
    final step = _currentStep;
    if (step == null) return;
    await _progressRepository.toggleStepCompletion(
      examinationId: step.examinationId,
      stepId: step.id,
    );
  }

  /// Marks the current step completed if it is not already completed.
  Future<void> markCompletedIfNeeded() async {
    final currentState = state;
    if (currentState is ViewLoaded<StepDetailData> &&
        !currentState.data.isCompleted) {
      await toggleCompletion();
    }
  }

  @override
  Future<void> close() async {
    await _completionsSub?.cancel();
    return super.close();
  }
}
