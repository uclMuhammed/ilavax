import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../repo/storage/storage_repo.dart';
import '../../state/app/storage/profile_image_state.dart';

part 'profile_image_c.g.dart';

@riverpod
class ProfileImageC extends _$ProfileImageC {
  late final StorageRepo _storageRepo;
  @override
  ProfileImageState build() {
    _storageRepo = ref.watch(storageRepoProvider);
    return const ProfileImageState.initial();
  }

  Future<String?> uploadProfileImage(File file) async {
    try {
      state = const ProfileImageState.loading();
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        state = ProfileImageState.error(
          FirebaseException(
            code: 'user-not-found',
            plugin: 'storage',
          ),
        );
        return null;
      }

      final photoUrl = await _storageRepo.uploadImage(file, userId);
      state = const ProfileImageState.success();
      return photoUrl;
    } on FirebaseException catch (e) {
      state = ProfileImageState.error(e);
      return null;
    }
  }
}
