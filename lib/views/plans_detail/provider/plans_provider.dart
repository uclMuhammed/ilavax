import 'package:core/core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

final plansStreamProvider = StreamProvider.family<Plans, String>((ref, planId) {
  final firestore = ref.watch(firebaseFirestoreProvider);
  return firestore.collection('plans').doc(planId).snapshots().map((s) => Plans.fromJson(s.data()!));
});

final blocStreamProvider = StreamProvider.family<List<Bloc>, String>((ref, planId) {
  final firestore = ref.watch(firebaseFirestoreProvider);

  return firestore
      .collection('plans')
      .doc(planId)
      .collection('bloc')
      .snapshots()
      .map((s) => s.docs.map((e) => Bloc.fromJson(e.data())).toList());
});
