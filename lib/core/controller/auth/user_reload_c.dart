import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod/riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../repo/auth/auth_repo.dart';
import '../../state/auth/user_reload_state.dart';

part 'user_reload_c.g.dart';

@riverpod
class UserReloadC extends _$UserReloadC {
  late final AuthRepo _authRepo;

  @override
  UserReloadState build() {
    return const UserReloadState.initial();
  }

  Future<void> reloadUser() async {
    state = const UserReloadState.loading();
    try {
      await _authRepo.reloadUser();
      state = const UserReloadState.success();
    } on FirebaseAuthException catch (e) {
      state = UserReloadState.error(e);
    }
  }
}

@riverpod
Stream<User?> userReloadStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
