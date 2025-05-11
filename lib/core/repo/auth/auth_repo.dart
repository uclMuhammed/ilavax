import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/core/providers/firebase_p.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'auth_repo.g.dart';

class AuthRepo {
  final FirebaseAuth _auth;

  AuthRepo({required FirebaseAuth auth}) : _auth = auth;

  User? _convertUser(UserCredential userCredential) => userCredential.user;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _convertUser(user);
  }

  Future<User?> signUpWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final user = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    return _convertUser(user);
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<void> updateUserDisplayName({required String name}) async {
    await _auth.currentUser?.updateDisplayName(name);
  }

  Future<void> sendEmailVerification() async {
    await _auth.currentUser?.sendEmailVerification();
  }

  Future<void> checkEmailVerification() async {
    await _auth.currentUser?.reload();
  }

  Future<void> reloadUser() async {
    await _auth.currentUser?.reload();
  }

  Future<void> sendPasswordResetEmail({required String email}) async {
    await _auth.sendPasswordResetEmail(email: email);
  }
}

@riverpod
AuthRepo authRepo(Ref ref) {
  return AuthRepo(auth: ref.watch(firebaseAuthProvider));
}

@riverpod
Stream<User?> authStateChanges(Ref ref) {
  return ref.watch(authRepoProvider).authStateChanges;
}
