import 'dart:async';

import 'package:clinical_examination/core/state/view_state.dart';
import 'package:clinical_examination/features/examination_library/domain/entities/system_catalogue.dart';
import 'package:clinical_examination/features/examination_library/domain/usecases/get_system_catalogue.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SystemDetailCubit extends Cubit<ViewState<SystemCatalogue>> {
  SystemDetailCubit(this._getSystemCatalogue, {Stream<int>? contentUpdates})
      : super(const ViewLoading()) {
    _syncSub = contentUpdates?.listen((_) {
      final id = _currentSystemId;
      if (id != null) load(id);
    });
  }

  final GetSystemCatalogue _getSystemCatalogue;
  StreamSubscription<int>? _syncSub;
  String? _currentSystemId;

  Future<void> load(String systemId) async {
    _currentSystemId = systemId;
    emit(const ViewLoading());
    final result = await _getSystemCatalogue(systemId);
    emit(result.toViewState());
  }

  @override
  Future<void> close() async {
    await _syncSub?.cancel();
    return super.close();
  }
}
