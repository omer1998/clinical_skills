import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/auth/domain/entities/app_user.dart';

abstract interface class AuthRepository {
  /// Whether a Supabase backend is configured for this build.
  bool get isRemoteEnabled;

  AppUser? get currentUser;

  Stream<AppUser?> watchAuthState();

  Future<Result<AppUser>> signIn({
    required String email,
    required String password,
  });

  Future<Result<AppUser>> signUp({
    required String email,
    required String password,
    required String displayName,
  });

  Future<Result<void>> signOut();
}
