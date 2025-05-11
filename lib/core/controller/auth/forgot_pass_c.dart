import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/state/auth/forgot_pass_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../repo/auth/auth_repo.dart';

part 'forgot_pass_c.g.dart';

@riverpod
class ForgotPassC extends _$ForgotPassC {
  late final AuthRepo _authRepo;

  @override
  SendResetPasswordState build() {
    _authRepo = ref.watch(authRepoProvider);
    return const SendResetPasswordState.initial();
  }

  Future<void> forgotPass({required String email}) async {
    state = const SendResetPasswordState.loading();
    try {
      await _authRepo.sendPasswordResetEmail(email: email);
      state = const SendResetPasswordState.success();
    } on FirebaseAuthException catch (e) {
      state = SendResetPasswordState.error(e);
    }
  }
}

@riverpod
Stream<User?> forgotPassStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
