/*
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/repo/auth/auth_repo.dart';
import 'package:ilavax/core/state/auth_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_c.g.dart';

@riverpod
class AuthC extends _$AuthC {
  late final AuthRepo _authRepo;

  @override
  AuthState build() {
    _authRepo = ref.watch(authRepoProvider);
    return const AuthState.initial();
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const AuthState.loading();
    try {
      final user = await _authRepo.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final token = await user?.getIdToken();
      if (token != null && token.isNotEmpty) {
        state = AuthState.login(user!);
      }
    } on FirebaseAuthException catch (e) {
      state = AuthState.error(e);
    }
  }

  Future<void> register({
    required String email,
    required String password,
  }) async {
    state = const AuthState.loading();
    try {
      final user = await _authRepo.signUpWithEmailAndPassword(
        email: email,
        password: password,
      );
      final token = await user?.getIdToken();
      if (token != null && token.isNotEmpty) {
        state = AuthState.register(user!);
      }
    } on FirebaseAuthException catch (e) {
      state = AuthState.error(e);
    }
  }

  Future<void> logout() async {
    await _authRepo.signOut();
    state = const AuthState.logout();
  }

  Future<void> sendEmailVerification() async {
    state = const AuthState.loading();
    try {
      final user = _authRepo.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        state = const AuthState.success();
      } else {
        state = AuthState.error(
          FirebaseAuthException(
            code: 'email-verified',
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      state = AuthState.error(e);
    }
  }

  Future<void> checkEmailVerification() async {
    state = const AuthState.loading();
    try {
      final user = _authRepo.currentUser;
      if (user != null && user.emailVerified) {
        state = const AuthState.success();
        state = AuthState.login(user);
      }
    } on FirebaseAuthException catch (e) {
      state = AuthState.error(e);
    }
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    state = const AuthState.loading();
    try {
      await _authRepo.sendPasswordResetEmail(email: email);
      state = const AuthState.success();
    } on FirebaseAuthException catch (e) {
      state = AuthState.error(e);
    }
  }
}

@riverpod
Stream<User?> authStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
*/
