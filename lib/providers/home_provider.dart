import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/views/home/home.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_provider.g.dart';

@riverpod
class PlanStream extends _$PlanStream {
  @override
  Stream<List<UserPlanSummary>> build(PlanFilter filter) {
    return ref.read(plansRepoProvider.notifier).plansStream(filter);
  }
}

class HomeProvider extends Home {
  const HomeProvider({super.key});

  static final filter = StateProvider<PlanFilter>((ref) => PlanFilter.all);

  static final selectedPlansProvider =
      StateProvider<Set<UserPlanSummary>>((ref) => {});

  /// Holds the currently selected tags for filtering.
  static final selectedTagsProvider =
      StateProvider<Set<TagsModel>>((ref) => {});

  /// Holds the current text from the search bar.
  static final searchQueryProvider = StateProvider<String>((ref) => '');

  static final gridCount = StateProvider<int>((ref) => 2);

  static double gridHeight(int gridCount, int itemCount, BuildContext context) {
    if (itemCount == 0) return 0;
    double itemHeight =
        MediaQuery.of(context).size.height * 0.22; // Her öğenin yüksekliği
    const double spacing = 10;
    final rows = (itemCount / gridCount).ceil();
    return (rows * itemHeight) +
        ((rows - 1) * spacing) +
        AppConstants.largePadding * 3;
  }
}

class HomeReorderFunctions extends Home {
  const HomeReorderFunctions({super.key, required this.context});

  /// Toggles the selection of a tag for filtering.
  static void toggleTagSelection(TagsModel tag, WidgetRef ref) {
    final selectionNotifier =
        ref.read(HomeProvider.selectedTagsProvider.notifier);
    final currentSelection = selectionNotifier.state;

    if (currentSelection.contains(tag)) {
      selectionNotifier.state =
          currentSelection.where((t) => t.id != tag.id).toSet();
    } else {
      selectionNotifier.state = {...currentSelection, tag};
    }
  }

  final BuildContext context;

  /// Seçili planları kontrol eder, varsa kaldırır yoksa ekler.
  static void toggleSelection(UserPlanSummary planSummary, WidgetRef ref) {
    final selectionNotifier =
        ref.read(HomeProvider.selectedPlansProvider.notifier);
    final currentSelection = selectionNotifier.state;

    // Check if a plan with the same ID is already in the set.
    // Using .any() is safer than .contains() if the object identity might differ.
    final isAlreadySelected =
        currentSelection.any((p) => p.planId == planSummary.planId);

    if (isAlreadySelected) {
      selectionNotifier.state =
          currentSelection.where((p) => p.planId != planSummary.planId).toSet();
    } else {
      selectionNotifier.state = {...currentSelection, planSummary};
    }
  }

  /// Handles reordering of plans from the `ReorderableStaggeredView`.
  ///
  /// This function is called with the full list of items in their new visual order.
  /// It assigns a new `order` value to each item based on its position, ensuring
  /// that the backend data reflects the user's manual sorting.
  static Future<void> handleReorder(
    List<UserPlanSummary> reorderedItems,
    WidgetRef ref,
  ) async {
    // If the list is empty or has only one item, there's nothing to reorder.
    if (reorderedItems.length < 2) return;

    final uid = ref.read(firebaseAuthProvider).currentUser?.uid;
    if (uid == null) return;

    final firestore = ref.read(firebaseFirestoreProvider);
    final batch = firestore.batch();

    // Generate new, descending order values based on a timestamp.
    // The first item in the list gets the highest value, so it appears at the top.
    final now = DateTime.now().millisecondsSinceEpoch;

    for (int i = 0; i < reorderedItems.length; i++) {
      final item = reorderedItems[i];
      final newOrder = now - i; // Decrement for subsequent items.

      final docRef = firestore
          .collection('plans')
          .doc(item.planId)
          .collection('userPlanSummary')
          .doc(item.id);
      batch.update(docRef, {'order': newOrder});
    }

    await batch.commit().catchError((e) {
      DevLog.error('Failed to reorder plans: $e', 'HomeReorderFunctions');
    });
  }
}
