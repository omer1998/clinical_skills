import 'dart:async';

import 'package:clinical_examination/core/errors/failure.dart';
import 'package:clinical_examination/core/errors/result.dart';
import 'package:clinical_examination/features/auth/domain/entities/app_user.dart';
import 'package:clinical_examination/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Supabase-backed implementation of [AuthRepository].
///
/// When [client] is `null` (offline-only build without Supabase credentials),
/// every method behaves cleanly as unauthenticated without throwing.
class SupabaseAuthRepository implements AuthRepository {
  SupabaseAuthRepository(this._client) {
    final client = _client;
    if (client != null) {
      _authSub = client.auth.onAuthStateChange.listen((_) {
        _refreshCurrentUser();
      });
      _refreshCurrentUser();
    }
  }

  final SupabaseClient? _client;
  final StreamController<AppUser?> _controller =
      StreamController<AppUser?>.broadcast();
  StreamSubscription<AuthState>? _authSub;
  AppUser? _currentUser;

  @override
  bool get isRemoteEnabled => _client != null;

  @override
  AppUser? get currentUser => _currentUser;

  @override
  Stream<AppUser?> watchAuthState() => _controller.stream;

  Future<void> _refreshCurrentUser() async {
    final client = _client;
    final authUser = client?.auth.currentUser;
    if (client == null || authUser == null) {
      _setCurrentUser(null);
      return;
    }

    try {
      final profile = await client
          .from('user_profiles')
          .select('email, display_name, role')
          .eq('id', authUser.id)
          .maybeSingle();

      _setCurrentUser(
        AppUser(
          id: authUser.id,
          email: (profile?['email'] as String?) ?? authUser.email ?? '',
          displayName:
              (profile?['display_name'] as String?) ??
              authUser.email?.split('@').first ??
              'User',
          role: UserRole.fromWire(profile?['role'] as String?),
        ),
      );
    } catch (error) {
      debugPrint('Failed to load user profile: $error');
      _setCurrentUser(
        AppUser(
          id: authUser.id,
          email: authUser.email ?? '',
          displayName: authUser.email?.split('@').first ?? 'User',
          role: UserRole.student,
        ),
      );
    }
  }

  void _setCurrentUser(AppUser? user) {
    _currentUser = user;
    if (!_controller.isClosed) {
      _controller.add(user);
    }
  }

  @override
  Future<Result<AppUser>> signIn({
    required String email,
    required String password,
  }) async {
    final client = _client;
    if (client == null) {
      return const Failed(
        AuthFailure(
          'Remote backend is not configured. Run with SUPABASE_URL and SUPABASE_ANON_KEY.',
        ),
      );
    }
    try {
      await client.auth.signInWithPassword(email: email, password: password);
      await _refreshCurrentUser();
      final user = _currentUser;
      if (user == null) {
        return const Failed(AuthFailure('Sign in succeeded but no session found.'));
      }
      return Success(user);
    } on AuthException catch (e) {
      return Failed(AuthFailure(e.message));
    } catch (e) {
      return Failed(AuthFailure('Could not sign in: $e'));
    }
  }

  @override
  Future<Result<AppUser>> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final client = _client;
    if (client == null) {
      return const Failed(
        AuthFailure(
          'Remote backend is not configured. Run with SUPABASE_URL and SUPABASE_ANON_KEY.',
        ),
      );
    }
    try {
      final response = await client.auth.signUp(
        email: email,
        password: password,
        data: {'display_name': displayName},
      );
      if (response.session == null) {
        return const Failed(
          AuthFailure(
            'Account created. Check your email to confirm your address before signing in.',
          ),
        );
      }
      await _refreshCurrentUser();
      final user = _currentUser;
      if (user == null) {
        return const Failed(AuthFailure('Account created but session unavailable.'));
      }
      return Success(user);
    } on AuthException catch (e) {
      return Failed(AuthFailure(e.message));
    } catch (e) {
      return Failed(AuthFailure('Could not create account: $e'));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    final client = _client;
    if (client == null) return const Success(null);
    try {
      await client.auth.signOut();
      _setCurrentUser(null);
      return const Success(null);
    } catch (e) {
      return Failed(AuthFailure('Could not sign out: $e'));
    }
  }

  Future<void> dispose() async {
    await _authSub?.cancel();
    await _controller.close();
  }
}
