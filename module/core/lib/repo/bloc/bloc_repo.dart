import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:core/state/app/bloc/bloc_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../models/bloc/bloc_model.dart';

part 'bloc_repo.g.dart';

@riverpod
class BlocRepo extends _$BlocRepo {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  BlocState build() => const BlocState.initial();

  CollectionReference<Map<String, dynamic>> get _plansCollectionRef => _firebaseFirestore.collection('plans');

  User? get _user => _firebaseAuth.currentUser;

  // Get bloc
  Future<void> get(String docId) async {
    state = const BlocState.get(isLoading: true);
    try {
      final snapshot = await _plansCollectionRef
          .doc(docId)
          .collection('blocs')
          .where('ownerId', isEqualTo: _user!.uid)
          .orderBy('createdAt', descending: true)
          .get();

      final bloc = snapshot.docs.map((doc) {
        final docbloc = doc.data();
        return Bloc.fromJson({
          ...docbloc,
          'id': doc.id,
        });
      }).toList();

      state = BlocState.get(
        isLoading: false,
        isSuccess: true,
        bloc: bloc,
      );
    } on FirebaseException catch (e) {
      state = BlocState.get(
        isLoading: false,
        isError: e,
      );
    }
  }

  // Get bloc by ID
  Future<void> getById(String baseDocId, String blocDocId) async {
    state = const BlocState.getById(isLoading: true);
    try {
      final snapshot =
          await _plansCollectionRef.doc(baseDocId).collection('bloc').where('id', isEqualTo: blocDocId).get();

      final bloc = snapshot.docs.map((doc) {
        final docbloc = doc.data();
        return Bloc.fromJson({
          ...docbloc,
          'id': doc.id,
        });
      }).toList();

      state = BlocState.getById(
        isLoading: false,
        isSuccess: true,
        bloc: bloc,
      );
    } on FirebaseException catch (e) {
      state = BlocState.getById(
        isLoading: false,
        isError: e,
      );
    }
  }

  // Create bloc
  Future<void> create(String docId, Bloc bloc) async {
    state = const BlocState.create(isLoading: true);
    try {
      final docRef = _plansCollectionRef.doc(docId).collection('bloc').doc();

      final newbloc = bloc.copyWith(
        id: docRef.id,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await docRef.set(newbloc.toFirestore());

      final currentbloc = state.bloc;

      state = BlocState.create(
        isLoading: false,
        isSuccess: true,
        bloc: [newbloc, ...currentbloc],
      );
    } on FirebaseException catch (e) {
      state = BlocState.create(
        isLoading: false,
        isError: e,
      );
    }
  }
}
