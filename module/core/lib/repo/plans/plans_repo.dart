import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:core/index.dart';
import 'package:flutter/cupertino.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'plans_repo.g.dart';

@Riverpod(keepAlive: true)
class PlansRepo extends _$PlansRepo {
  FirebaseFirestore get _firestore => ref.watch(firebaseFirestoreProvider);
  FirebaseFunctions get _functions => ref.watch(firebaseFunctionsProvider);

  @override
  PlansState build() => const PlansState.initial();

  String get _userId {
    final user = ref.read(firebaseAuthProvider).currentUser;
    if (user == null) {
      throw Exception('Authentication Error: User is not logged in.');
    }
    return user.uid;
  }

  CollectionReference<Map<String, dynamic>> get _baseNoteCollection =>
      _firestore.collection('plans');

  Stream<List<UserPlanSummary>> plansStream(PlanFilter filter) {
    if (_userId.isEmpty) return Stream.value([]);

    Query<Map<String, dynamic>> baseQuery = _firestore
        .collectionGroup('userPlanSummary')
        .where('userId', isEqualTo: _userId);

    switch (filter) {
      case PlanFilter.pinned:
        baseQuery = baseQuery
            .where('pinned', isEqualTo: true)
            .orderBy('order', descending: true);
        break;
      case PlanFilter.trashed:
        baseQuery = baseQuery
            .where('trashed', isEqualTo: true)
            .orderBy('order', descending: true);
        break;
      case PlanFilter.archived:
        baseQuery = baseQuery
            .where('archived', isEqualTo: true)
            .orderBy('order', descending: true);
        break;
      case PlanFilter.all:
        baseQuery = baseQuery
            .where('pinned', isEqualTo: false)
            .where('trashed', isEqualTo: false)
            .where('archived', isEqualTo: false)
            .orderBy('order', descending: true);
        break;
    }

    return baseQuery.snapshots().map((s) {
      final docs = s.docs.toList();
      return docs.map((d) => UserPlanSummary.fromJson(d.data())).toList();
    });
  }

  Future<List<String>?> syncUserPlanIds() async {
    try {
      final callable = _functions.httpsCallable('syncUserPlanIds');
      final result = await callable.call();
      return List<String>.from(result.data['planIds'] ?? []);
    } catch (e) {
      return null;
    }
  }

  // Create Plan
  Future<Map<String, dynamic>?> create() async {
    state = const PlansState.create(isLoading: true);
    try {
      final callable = _functions.httpsCallable('createEmptyPlan');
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
    required List<Map<String, dynamic>> planStates,
  }) async {
    state = const PlansState.update(isLoading: true);
    try {
      final callable = _functions.httpsCallable('updatePlanOrder');
      final result = await callable.call({
        'planStates': planStates, // <-- tek bir parametre
      });

      state = PlansState.update(
        isLoading: false,
        isSuccess: true,
        data: state.data,
      );
      DevLog.debug('Plan order updated: $planStates', 'PlansRepo');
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

  Future<void> updatePlanTags({
    required List<String> planIds,
    required List<String> tagIds,
  }) async {
    state = const PlansState.update(isLoading: true);
    try {
      final function = _functions.httpsCallable('updatePlanTags');
      final response = await function.call({
        'planIds': planIds,
        'tagIds': tagIds,
      });
      state = PlansState.update(
        isSuccess: true,
        isLoading: false,
        data: state.data,
      );
      DevLog.debug('Tags updated: ${response.data}', 'PlansRepo');
    } on FirebaseFunctionsException catch (e, st) {
      // Hata durumunu ayarla (listener bunu yakalayacak)
      state = const PlansState.update(isLoading: true);
      DevLog.error(e.message.toString(), 'PlansRepo - updatePlanTags',
          error: e, stackTrace: st);
    }
  }

  // Update Base Note
  Future<void> update(PlansModel baseNote) async {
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

  Future<void> managePlanUser(
      List<String> planId, String targetUserEmail, String action) async {
    state = const PlansState.managePlanUser(isLoading: true);
    try {
      DevLog.debug('Target User Email: $targetUserEmail', 'ManagePlanUser');

      final callable = _functions.httpsCallable('managePlanUser');
      final result = await callable.call(<String, dynamic>{
        'planIds': planId,
        'targetUserEmail': targetUserEmail,
        'action': action,
      });

      DevLog.debug('Manage Plan User Result: ${result.data} || ${state.data} ',
          'ManagePlanUser');

      state = PlansState.managePlanUser(
        isLoading: false,
        isSuccess: result.data['success'] == true ? true : false,
        data: state.data,
      );
    } on FirebaseException catch (e) {
      DevLog.error('Cloud function hatası: ${e.code} - ${e.message}',
          'PlansRepo => managePlanUser');
      state = PlansState.managePlanUser(
        isLoading: false,
        isError: e,
      );
    }
  }

  Future<void> deleteOrLeave(List<String> planIds) async {
    state = const PlansState.delete();
    try {
      final callable = _functions.httpsCallable('handlePlanAction');
      await callable.call({'planIds': planIds});
    } on FirebaseException catch (e) {
      state = PlansState.delete(
        isLoading: false,
        isError: e,
      );
    }
  }

  // Delete Base Note
  Future<void> delete(String noteId) async {
    state = const PlansState.delete(isLoading: true);
    try {
      final membersSnap =
          await _baseNoteCollection.doc(noteId).collection('members').get();
      for (final doc in membersSnap.docs) {
        await doc.reference.delete();
      }
      await _baseNoteCollection.doc(noteId).delete();

      final currentData = state.data;
      final updatedData =
          currentData.where((note) => note.id != noteId).toList();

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
