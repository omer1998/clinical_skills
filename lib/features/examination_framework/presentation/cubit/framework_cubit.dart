import 'dart:async';

import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/examination_framework/domain/entities/examination_framework.dart';
import 'package:clinical_examination/features/examination_framework/domain/repositories/framework_repository.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'framework_cubit.freezed.dart';

@freezed
abstract class FrameworkViewData with _$FrameworkViewData {
  const factory FrameworkViewData({
    required ExaminationFramework framework,
    required Set<String> completedStepIds,
  }) = _FrameworkViewData;
}

class FrameworkCubit extends Cubit<ViewState<FrameworkViewData>> {
  FrameworkCubit({
    required this._frameworkRepository,
    required this._progressRepository,
  }) : super(const ViewLoading());

  final FrameworkRepository _frameworkRepository;
  final ProgressRepository _progressRepository;

  StreamSubscription<Result<Set<String>>>? _completionsSub;
  ExaminationFramework? _framework;

  Future<void> load(String examinationId) async {
    emit(const ViewLoading());
    await _completionsSub?.cancel();

    final result = await _frameworkRepository.getFramework(examinationId);
    result.fold(
      onSuccess: (framework) {
        _framework = framework;
        if (framework.isEmpty) {
          emit(const ViewEmpty());
          return;
        }
        emit(
          ViewLoaded(
            FrameworkViewData(
              framework: framework,
              completedStepIds: const {},
            ),
          ),
        );
        _completionsSub = _progressRepository
            .watchCompletedStepIds(examinationId)
            .listen((completedResult) {
          final currentFramework = _framework;
          if (currentFramework == null) return;
          completedResult.fold(
            onSuccess: (completedIds) => emit(
              ViewLoaded(
                FrameworkViewData(
                  framework: currentFramework,
                  completedStepIds: completedIds,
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

  Future<void> toggleStep(String stepId) async {
    final framework = _framework;
    if (framework == null) return;
    await _progressRepository.toggleStepCompletion(
      examinationId: framework.examinationId,
      stepId: stepId,
    );
  }

  @override
  Future<void> close() async {
    await _completionsSub?.cancel();
    return super.close();
  }
}
