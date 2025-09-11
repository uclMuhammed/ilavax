import 'package:core/core.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

final plansProvider = StreamProvider.family<PlansModel, String>((ref, planId) {
  final firestore = ref.watch(firebaseFirestoreProvider);
  return firestore
      .collection('plans')
      .doc(planId)
      .snapshots()
      .map((s) => PlansModel.fromJson(s.data()!));
});

final blocProvider = StreamProvider.family<List<Bloc>, String>((ref, planId) {
  final firestore = ref.watch(firebaseFirestoreProvider);

  return firestore
      .collection('plans')
      .doc(planId)
      .collection('bloc')
      .snapshots()
      .map((s) => s.docs.map((e) => Bloc.fromJson(e.data())).toList());
});
