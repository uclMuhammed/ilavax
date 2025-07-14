import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../state/auth/auth_state.dart';

part 'auth_repo.g.dart';

@riverpod
class AuthRepo extends _$AuthRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;

  @override
  AuthState build() => const AuthState.initial();

  User? get currentUser => _firebaseAuth.currentUser;

  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  Future<void> login({
    required String email,
    required String password,
  }) async {
    // Loading state
    state = const AuthState.signIn(isLoading: true);

    try {
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      // Success state
      state = AuthState.signIn(
        isLoading: false,
        user: userCredential.user,
        isSuccess: true,
      );
    } on FirebaseAuthException catch (e) {
      // Error state
      state = AuthState.signIn(
        isLoading: false,
        isSuccess: false,
        error: e,
      );
    }
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    // Loading state
    state = const AuthState.signUp(isLoading: true);

    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final userData = {
        'uid': userCredential.user?.uid,
        'email': email,
        'displayName': name,
        'photoURL': '',
        'createdAt': FieldValue.serverTimestamp(),
        'lastLogin': FieldValue.serverTimestamp(),
      };

      await userCredential.user?.updateDisplayName(name);

      await _firebaseFirestore.collection('users').doc(userCredential.user?.uid).set(userData);

      // Success state
      state = AuthState.signUp(
        isLoading: false,
        user: userCredential.user,
        isSuccess: true,
      );
    } on FirebaseAuthException catch (e) {
      // Error state
      state = AuthState.signUp(
        isLoading: false,
        error: e,
        isSuccess: false,
      );
    }
  }

  Future<void> signOut() async {
    // Loading state
    state = const AuthState.signOut(isLoading: true);

    try {
      await _firebaseAuth.signOut();

      // Success state
      state = const AuthState.signOut(
        isLoading: false,
        user: null,
        isSuccess: true,
      );
    } on FirebaseAuthException catch (e) {
      // Error state
      state = AuthState.signOut(
        isLoading: false,
        error: e,
        isSuccess: false,
      );
    }
  }

  Future<void> verifyEmail() async {
    // Loading state
    state = AuthState.verify(
      isLoading: true,
      user: _firebaseAuth.currentUser,
    );

    try {
      await _firebaseAuth.currentUser?.sendEmailVerification();

      // Success state
      state = AuthState.verify(
        isLoading: false,
        user: _firebaseAuth.currentUser,
        isSuccess: true,
      );
    } on FirebaseAuthException catch (e) {
      // Error state
      state = AuthState.verify(
        isLoading: false,
        error: e,
        user: _firebaseAuth.currentUser,
        isSuccess: false,
      );
    }
  }

  Future<void> resetPassword({required String email}) async {
    // Loading state
    state = const AuthState.reset(isLoading: true);

    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);

      // Success state
      state = const AuthState.reset(isLoading: false, isSuccess: true);
    } on FirebaseAuthException catch (e) {
      // Error state
      state = AuthState.reset(
        isLoading: false,
        error: e,
        isSuccess: false,
      );
    }
  }

  Future<void> reloadUser() async {
    if (_firebaseAuth.currentUser == null) return;

    // Loading state
    state = AuthState.reload(
      isLoading: true,
      user: _firebaseAuth.currentUser,
    );

    try {
      await _firebaseAuth.currentUser!.reload();
      final updatedUser = _firebaseAuth.currentUser;

      // Success state
      state = AuthState.reload(
        isLoading: false,
        user: updatedUser,
        isSuccess: true,
      );
    } on FirebaseAuthException catch (e) {
      // Error state
      state = AuthState.reload(
        isLoading: false,
        error: e,
        isSuccess: false,
      );
    }
  }

  void resetToInitial() {
    state = AuthState.initial(user: _firebaseAuth.currentUser);
  }
}
