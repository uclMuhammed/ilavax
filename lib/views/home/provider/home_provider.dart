import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/views/home/home.dart';
import 'package:theme/index.dart';

enum PlanFilter {
  all,
  pinned,
  trashed,
  archived,
}

class HomeProvider extends Home {
  const HomeProvider({super.key});

  static PlanFilter filter = PlanFilter.all;

  static final selectedPlansProvider = StateProvider<Set<UserPlanSummary>>((ref) => {});

  static final plansProvider = StreamProvider.family<List<UserPlanSummary>, PlanFilter>((ref, filter) {
    final firestore = ref.watch(firebaseFirestoreProvider);
    final auth = ref.watch(firebaseAuthProvider);
    final uid = auth.currentUser?.uid;

    if (uid == null) return const Stream.empty();

    // 1. 'userPlanSummary' üzerinde bir collectionGroup sorgusu oluşturun.
    Query<Map<String, dynamic>> query = firestore.collectionGroup('userPlanSummary').where('userId', isEqualTo: uid);

    switch (filter) {
      case PlanFilter.pinned:
        query = query.where('pinned', isEqualTo: true).orderBy('order', descending: true);
        break;
      case PlanFilter.trashed:
        query = query.where('trashed', isEqualTo: true).orderBy('order', descending: true);
        break;
      case PlanFilter.archived:
        query = query.where('archived', isEqualTo: true).orderBy('order', descending: true);
        break;
      case PlanFilter.all:
        query = query
            .where('pinned', isEqualTo: false)
            .where('trashed', isEqualTo: false)
            .where('archived', isEqualTo: false)
            .orderBy('order', descending: true);
        break;
    }

    // 3. Özetlerin stream'ini dinleyin.
    return query.snapshots().map((snapshot) {
      if (snapshot.docs.isEmpty) return <UserPlanSummary>[];
      DevLog.debug('Data: ${snapshot.docs.length} length => ${snapshot.docs.map((d) => d.data())}', 'HomeProvider');
      return snapshot.docs.map((doc) {
        DevLog.debug('Data: ${UserPlanSummary.fromJson(doc.data())}', 'HomeProvider');
        return UserPlanSummary.fromJson(doc.data());
        //{...doc.data(), 'userId': uid, 'planId': doc.reference.parent.parent!.id}
      }).toList();
    });
  });

  static double gridHeight(int itemCount, BuildContext context) {
    if (itemCount == 0) return 0;
    double itemHeight = MediaQuery.of(context).size.height * 0.22; // Her öğenin yüksekliği
    const int crossAxisCount = 2;
    const double spacing = 10;
    final rows = (itemCount / crossAxisCount).ceil();
    return (rows * itemHeight) + ((rows - 1) * spacing) + AppConstants.largePadding * 3;
  }
}

class HomeReorderFunctions extends Home {
  const HomeReorderFunctions({super.key, required this.context});

  final BuildContext context;
  static void toggleSelection(UserPlanSummary planSummary, WidgetRef ref) {
    final currentSelection = ref.read(HomeProvider.selectedPlansProvider.notifier).state;
    if (currentSelection.contains(planSummary)) {
      ref.read(HomeProvider.selectedPlansProvider.notifier).state =
          currentSelection.where((p) => p != planSummary).toSet();
    } else {
      ref.read(HomeProvider.selectedPlansProvider.notifier).state = {...currentSelection, planSummary};
    }
  }

  /// Planları yeniden sıralamak için optimize edilmiş fonksiyon.
  /// Firestore transaction yerine `reorderPlansInCategory` Cloud Function'ını çağırır.
  static Future<void> handleReorder(
    List<UserPlanSummary> plans,
    int oldIndex, // List<UserPlanSummary>
    int newIndex,
    PlanFilter filter, // Hangi kategorinin sıralandığını bilmek için bu parametre eklendi.
    WidgetRef ref,
    context,
  ) async {
    if (oldIndex == newIndex) return;

    // UI'da anlık güncelleme için listeyi yeniden sıralayın
    final reorderedPlans = List<UserPlanSummary>.from(plans); // List<UserPlanSummary>

    final movedItem = reorderedPlans.removeAt(oldIndex);
    reorderedPlans.insert(newIndex, movedItem);

    // Sunucuya gönderilecek sıralı ID listesini çıkarın.
    final orderedPlanIds = reorderedPlans.map((p) => p.planId).toList();

    // PlanFilter enum'ını sunucunun beklediği string'e çevirin.
    String category;
    switch (filter) {
      case PlanFilter.pinned:
        category = 'pinned';
        break;
      case PlanFilter.archived:
        category = 'archived';
        break;
      case PlanFilter.trashed:
        category = 'trashed';
        break;
      case PlanFilter.all:
        category = 'default';
        break;
    }

    try {
      // DİKKAT: Fonksiyonunuzun bulunduğu bölgeyi doğru yazdığınızdan emin olun!
      final functions = FirebaseFunctions.instanceFor(region: 'europe-west1');
      final callable = functions.httpsCallable('reorderPlansInCategory');

      DevLog.info('Planlar yeniden sıralanıyor: $category', 'HomeReorderFunctions');

      // Cloud Function'ı çağırın.
      await callable.call({'orderedPlanIds': orderedPlanIds, 'category': category});

      HapticFeedback.lightImpact();
    } catch (e, s) {
      DevLog.error('Planları sıralama başarısız oldu', 'HomeReorderFunctions', error: e, stackTrace: s);
      // Pass a valid BuildContext from the widget tree when calling this method.
      showISnackBar(context, message: e.toString(), type: AlertType.error);
    }
  }
}
