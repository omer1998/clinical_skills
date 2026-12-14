import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/system_catalogue.dart';
import 'package:clinical_examination/features/examination_library/domain/usecases/get_system_catalogue.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SystemDetailCubit extends Cubit<ViewState<SystemCatalogue>> {
  SystemDetailCubit(this._getSystemCatalogue) : super(const ViewLoading());

  final GetSystemCatalogue _getSystemCatalogue;

  Future<void> load(String systemId) async {
    emit(const ViewLoading());
    final result = await _getSystemCatalogue(systemId);
    emit(result.toViewState());
  }
}

