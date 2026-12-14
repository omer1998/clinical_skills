import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/examination_detail/domain/entities/examination_detail.dart';
import 'package:clinical_examination/features/examination_detail/domain/repositories/examination_detail_repository.dart';
import 'package:clinical_examination/features/progress/domain/repositories/progress_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExaminationDetailCubit extends Cubit<ViewState<ExaminationDetail>> {
  ExaminationDetailCubit({
    required this._detailRepository,
    required this._progressRepository,
  }) : super(const ViewLoading());

  final ExaminationDetailRepository _detailRepository;
  final ProgressRepository _progressRepository;

  Future<void> load(String examinationId) async {
    emit(const ViewLoading());
    final result = await _detailRepository.getExaminationDetail(examinationId);
    emit(result.toViewState());

    if (result.fold(onSuccess: (_) => true, onFailure: (_) => false)) {
      await _progressRepository.recordExaminationVisit(examinationId);
    }
  }
}
