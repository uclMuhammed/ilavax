import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/views/home/home.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_provider.g.dart';

@Riverpod(keepAlive: true)
class PlanStream extends _$PlanStream {
  @override
  Stream<List<UserPlanSummary>> build(PlanFilter filter) {
    return ref.watch(plansRepoProvider.notifier).plansStream(filter);
  }
}

class HomeProvider extends Home {
  const HomeProvider({super.key});

  static PlanFilter filter = PlanFilter.all;

  static final selectedPlansProvider = StateProvider<Set<UserPlanSummary>>((ref) => {});

  static final gridCount = StateProvider<int>((ref) => 2);

  static double gridHeight(int gridCount, int itemCount, BuildContext context) {
    if (itemCount == 0) return 0;
    double itemHeight = MediaQuery.of(context).size.height * 0.22; // Her öğenin yüksekliği
    const double spacing = 10;
    final rows = (itemCount / gridCount).ceil();
    return (rows * itemHeight) + ((rows - 1) * spacing) + AppConstants.largePadding * 3;
  }
}

class HomeReorderFunctions extends Home {
  const HomeReorderFunctions({super.key, required this.context});

  final BuildContext context;

  /// Seçili planları kontrol eder, varsa kaldırır yoksa ekler.
  static void toggleSelection(UserPlanSummary planSummary, WidgetRef ref) {
    final selectionNotifier = ref.read(HomeProvider.selectedPlansProvider.notifier);
    final currentSelection = selectionNotifier.state;

    selectionNotifier.state = currentSelection.contains(planSummary)
        ? currentSelection.where((p) => p.planId != planSummary.planId).toSet()
        : {...currentSelection, planSummary};

    if (currentSelection.any((p) => p.planId == planSummary.planId)) {
      selectionNotifier.state = currentSelection.where((p) => p.planId != planSummary.planId).toSet();
    } else {
      selectionNotifier.state = {...currentSelection, planSummary};
    }
  }

  /// Plan sırasını yeniden düzenler ve sunucuya bildirir.
  static Future<void> handleReorder(
    List<UserPlanSummary> plans,
    int oldIndex,
    int newIndex,
    WidgetRef ref,
  ) async {
    if (oldIndex == newIndex) return;

    final firestore = ref.watch(firebaseFirestoreProvider);
    final uid = ref.read(firebaseAuthProvider).currentUser?.uid;
    if (uid == null) return;

    final planA = plans[oldIndex];
    final planB = plans[newIndex];

    final docRefA = firestore.collection('plans').doc(planA.planId).collection('userPlanSummary').doc(planA.id);

    final docRefB = firestore.collection('plans').doc(planB.planId).collection('userPlanSummary').doc(planB.id);

    final batch = firestore.batch();

    batch.update(docRefA, {'order': planB.order});
    batch.update(docRefB, {'order': planA.order});

    await batch.commit();
  }
}
