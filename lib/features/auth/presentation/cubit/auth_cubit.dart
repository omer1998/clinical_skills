import 'dart:async';

import 'package:clinical_examination/features/auth/domain/entities/app_user.dart';
import 'package:clinical_examination/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthViewState {
  const AuthViewState({
    required this.isRemoteEnabled,
    this.user,
    this.isBusy = false,
    this.errorMessage,
  });

  final bool isRemoteEnabled;
  final AppUser? user;
  final bool isBusy;
  final String? errorMessage;

  bool get isSignedIn => user != null;
  bool get isStaff => user?.isStaff ?? false;

  AuthViewState copyWith({
    AppUser? user,
    bool clearUser = false,
    bool? isBusy,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthViewState(
      isRemoteEnabled: isRemoteEnabled,
      user: clearUser ? null : (user ?? this.user),
      isBusy: isBusy ?? this.isBusy,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class AuthCubit extends Cubit<AuthViewState> {
  AuthCubit(this._repository)
      : super(
          AuthViewState(
            isRemoteEnabled: _repository.isRemoteEnabled,
            user: _repository.currentUser,
          ),
        ) {
    _sub = _repository.watchAuthState().listen((user) {
      emit(
        state.copyWith(
          user: user,
          clearUser: user == null,
          isBusy: false,
        ),
      );
    });
  }

  final AuthRepository _repository;
  StreamSubscription<AppUser?>? _sub;

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    emit(state.copyWith(isBusy: true, clearError: true));
    final result = await _repository.signIn(email: email, password: password);
    return result.fold(
      onSuccess: (user) {
        emit(state.copyWith(user: user, isBusy: false, clearError: true));
        return true;
      },
      onFailure: (failure) {
        emit(state.copyWith(isBusy: false, errorMessage: failure.message));
        return false;
      },
    );
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    emit(state.copyWith(isBusy: true, clearError: true));
    final result = await _repository.signUp(
      email: email,
      password: password,
      displayName: displayName,
    );
    return result.fold(
      onSuccess: (user) {
        emit(state.copyWith(user: user, isBusy: false, clearError: true));
        return true;
      },
      onFailure: (failure) {
        emit(state.copyWith(isBusy: false, errorMessage: failure.message));
        return false;
      },
    );
  }

  Future<void> signOut() async {
    emit(state.copyWith(isBusy: true, clearError: true));
    await _repository.signOut();
    emit(state.copyWith(clearUser: true, isBusy: false, clearError: true));
  }

  @override
  Future<void> close() async {
    await _sub?.cancel();
    return super.close();
  }
}
