import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/state/auth/verify_email_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../repo/auth/auth_repo.dart';

part 'send_email_verification_c.g.dart';

@riverpod
class SendEmailVerificationC extends _$SendEmailVerificationC {
  late final AuthRepo _authRepo;

  @override
  VerifyEmailState build() {
    _authRepo = ref.watch(authRepoProvider);
    return const VerifyEmailState.initial();
  }

  Future<void> sendEmailVerification() async {
    state = const VerifyEmailState.loading();
    try {
      final user = _authRepo.currentUser;
      if (user != null && !user.emailVerified) {
        await user.sendEmailVerification();
        state = const VerifyEmailState.success();
      }
    } on FirebaseAuthException catch (e) {
      state = VerifyEmailState.error(e);
    }
  }
}

@riverpod
Stream<User?> sendEmailVerificationStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
