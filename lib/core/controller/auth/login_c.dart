import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/repo/auth/auth_repo.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../state/auth/login_state.dart';

part 'login_c.g.dart';

@riverpod
class LoginC extends _$LoginC {
  late final AuthRepo _authRepo;

  @override
  LoginState build() {
    _authRepo = ref.watch(authRepoProvider);
    return const LoginState.initial();
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    state = const LoginState.loading();
    try {
      final user = await _authRepo.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final token = await user?.getIdToken();
      if (token != null && token.isNotEmpty) {
        state = LoginState.success(user!);
      }
    } on FirebaseAuthException catch (e) {
      state = LoginState.error(e);
    }
  }
}

@riverpod
Stream<User?> loginStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
