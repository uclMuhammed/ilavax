import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../repo/auth/auth_repo.dart';
import '../../state/auth/logout_state.dart';

part 'logout_c.g.dart';

@riverpod
class LogoutC extends _$LogoutC {
  late final AuthRepo _authRepo;

  @override
  LogoutState build() {
    _authRepo = ref.watch(authRepoProvider);
    return const LogoutState.initial();
  }

  Future<void> logout() async {
    state = const LogoutState.loading();
    try {
      await _authRepo.signOut();
      state = const LogoutState.success();
    } on FirebaseAuthException catch (e) {
      state = LogoutState.error(e);
    }
  }
}

@riverpod
Stream<User?> logoutStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
