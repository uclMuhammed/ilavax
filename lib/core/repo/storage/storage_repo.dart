import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/providers/firebase_p.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'storage_repo.g.dart';

class StorageRepo {
  final FirebaseStorage _storage;

  StorageRepo({required FirebaseStorage storage}) : _storage = storage;

  Future<String> uploadImage(File file, String userId) async {
    final storageRef = _storage
        .ref()
        .child('profile_images/')
        .child(userId)
        .child('profile.jpg');

    final metaData = SettableMetadata(
      contentType: 'image/jpeg',
      customMetadata: {
        'userId': userId,
        'createdAt': DateTime.now().toIso8601String()
      },
    );

    final snapshot = await storageRef.putFile(file, metaData);
    final downloadUrl = await snapshot.ref.getDownloadURL();

    return downloadUrl;
  }
}

@riverpod
StorageRepo storageRepo(Ref ref) {
  return StorageRepo(storage: ref.watch(firebaseStorageProvider));
}
