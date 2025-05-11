import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/repo/auth/auth_repo.dart';
import 'package:ilavax/core/state/auth/change_name_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'change_name_c.g.dart';

@riverpod
class ChangeNameC extends _$ChangeNameC {
  late final AuthRepo _authRepo;

  @override
  ChangeNameState build() {
    _authRepo = ref.watch(authRepoProvider);
    return const ChangeNameState.initial();
  }

  Future<void> changeName({required String name}) async {
    state = const ChangeNameState.loading();
    try {
      await _authRepo.updateUserDisplayName(name: name);
      state = const ChangeNameState.success();
    } on FirebaseAuthException catch (e) {
      state = ChangeNameState.error(e);
    }
  }
}

@riverpod
Stream<User?> changeNameStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
