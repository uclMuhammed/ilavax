import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/state/auth/register_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../repo/auth/auth_repo.dart';

part 'register_c.g.dart';

@riverpod
class RegisterC extends _$RegisterC {
  late final AuthRepo _authRepo;

  @override
  RegisterState build() {
    _authRepo = ref.watch(authRepoProvider);
    return const RegisterState.initial();
  }

  Future<void> register({
    required String name,
    required String email,
    required String password,
  }) async {
    state = const RegisterState.loading();
    try {
      final user = await _authRepo.signUpWithEmailAndPassword(
        email: email,
        password: password,
      );
      final token = await user?.getIdToken();
      if (token != null && token.isNotEmpty) {
        await _authRepo.updateUserDisplayName(name: name);
        state = RegisterState.success(user!);
      }
    } on FirebaseAuthException catch (e) {
      state = RegisterState.error(e);
    }
  }
}

@riverpod
Stream<User?> registerStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
