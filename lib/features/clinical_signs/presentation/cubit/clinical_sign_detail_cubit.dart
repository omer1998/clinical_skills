import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/clinical_signs/domain/entities/clinical_sign.dart';
import 'package:clinical_examination/features/clinical_signs/domain/repositories/clinical_signs_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClinicalSignDetailCubit extends Cubit<ViewState<ClinicalSignDetail>> {
  ClinicalSignDetailCubit(this._repository) : super(const ViewLoading());

  final ClinicalSignsRepository _repository;

  Future<void> load(String signId) async {
    emit(const ViewLoading());
    final result = await _repository.getSignDetail(signId);
    emit(result.toViewState());
  }
}
