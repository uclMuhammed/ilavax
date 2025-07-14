import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:core/index.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'plans_repo.g.dart';

@riverpod
class PlansRepo extends _$PlansRepo {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseFunctions _firebaseFunctions = FirebaseFunctions.instance;

  @override
  PlansState build() => const PlansState.initial();

  CollectionReference<Map<String, dynamic>> get _baseNoteCollection => _firebaseFirestore.collection('plans');

  User? get _user => _firebaseAuth.currentUser;

  Future<List<String>?> syncUserPlanIds() async {
    try {
      final callable = _firebaseFunctions.httpsCallable('syncUserPlanIds');
      final result = await callable.call();
      return List<String>.from(result.data['planIds'] ?? []);
    } catch (e) {
      return null;
    }
  }

  // Get Base Notes
  Future<void> get() async {
    state = const PlansState.get(isLoading: true);
    try {
      final snapshot = await _baseNoteCollection
          .where('ownerId', isEqualTo: _user!.uid)
          .orderBy('createdAt', descending: true)
          .get();

      final data = snapshot.docs.map((doc) {
        final docData = doc.data();
        return Plans.fromJson({
          ...docData,
          'id': doc.id,
        });
      }).toList();

      state = PlansState.get(
        isLoading: false,
        isSuccess: true,
        data: data,
      );
    } on FirebaseException catch (e) {
      state = PlansState.get(
        isLoading: false,
        isError: e,
      );
    }
  }

  // Create Plan
  Future<Map<String, dynamic>?> create() async {
    state = const PlansState.create(isLoading: true);
    try {
      final callable = _firebaseFunctions.httpsCallable('createEmptyPlan');
      final result = await callable.call({'title': ''});
      debugPrint('Plan oluşturuldu: ${result.data}');
      return result.data;
    } on FirebaseFunctionsException catch (e) {
      state = PlansState.create(isLoading: false, isError: e);
      return null;
    }
  }

  // Plan Order Controller
  Future<bool> updatePlanOrder({
    required String planId,
    bool? pinned,
    bool? archived,
    bool? trashed,
  }) async {
    state = const PlansState.update(isLoading: true);
    try {
      final callable = _firebaseFunctions.httpsCallable('updatePlanOrder');
      final result = await callable.call({
        'planId': planId,
        'pinned': pinned,
        'archived': archived,
        'trashed': trashed,
      });

      state = PlansState.update(
        isLoading: false,
        isSuccess: true,
        data: state.data,
      );
      DevLog.debug(
        'Plan order updated: $planId, pinned: $pinned, archived: $archived, trashed: $trashed',
        'PlansRepo',
      );
      DevLog.debug('Result: ${result.data}', 'PlansRepo');
      return result.data['success'] ?? false;
    } on FirebaseFunctionsException catch (e) {
      state = PlansState.update(
        isLoading: false,
        isError: e,
      );
      return false;
    }
  }

  // Update Base Note
  Future<void> update(Plans baseNote) async {
    state = const PlansState.update(isLoading: true);
    try {
      final updatedNote = baseNote.copyWith(
        updatedAt: DateTime.now(),
      );

      final firestoreData = updatedNote.toFirestore();
      await _baseNoteCollection.doc(baseNote.id).update(firestoreData);

      final currentData = state.data;
      final updatedData = currentData.map((note) {
        return note.id == baseNote.id ? updatedNote : note;
      }).toList();

      state = PlansState.update(
        isLoading: false,
        isSuccess: true,
        data: updatedData,
      );
    } on FirebaseException catch (e) {
      state = PlansState.update(
        isLoading: false,
        isError: e,
      );
    }
  }

  // Delete Base Note
  Future<void> delete(String noteId) async {
    state = const PlansState.delete(isLoading: true);
    try {
      final membersSnap = await _baseNoteCollection.doc(noteId).collection('members').get();
      for (final doc in membersSnap.docs) {
        await doc.reference.delete();
      }
      await _baseNoteCollection.doc(noteId).delete();

      final currentData = state.data;
      final updatedData = currentData.where((note) => note.id != noteId).toList();

      state = PlansState.delete(
        isLoading: false,
        isSuccess: true,
        data: updatedData,
      );
    } on FirebaseException catch (e) {
      state = PlansState.delete(
        isLoading: false,
        isError: e,
      );
    }
  }
}
