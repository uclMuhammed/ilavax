import 'package:collection/collection.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/views/home/home.dart';
import 'package:theme/index.dart';

// Yeni veri sınıfı: Plan detaylarını ve kullanıcı özetini birleştirir.
// Bu sınıf, arayüzde hem plan başlığına hem de kullanıcıya özel bilgilere
// (sıralama, arşiv durumu vb.) aynı anda erişmemizi sağlar.
class PlanDisplayData {
  final Plans plan;
  final UserPlanSummary summary;

  const PlanDisplayData({required this.plan, required this.summary});

  // Set içinde doğru çalışması ve nesnelerin karşılaştırılabilmesi için
  // `==` ve `hashCode`'ı override ediyoruz.
  // Plan ID'si ve kullanıcı ID'si kombinasyonunun benzersiz olduğunu varsayıyoruz.
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlanDisplayData &&
          runtimeType == other.runtimeType &&
          plan.id == other.plan.id &&
          summary.userId == other.summary.userId;

  @override
  int get hashCode => plan.id.hashCode ^ summary.userId.hashCode;
}

enum PlanFilter {
  all,
  pinned,
  trashed,
  archived,
}

class HomeProvider extends Home {
  const HomeProvider({super.key});

  static PlanFilter filter = PlanFilter.all; // Bu state'i yönetmek için bir StateProvider kullanmak daha iyi olabilir.

  static final selectedPlansProvider = StateProvider<Set<PlanDisplayData>>((ref) => {});

  static final plansProvider = StreamProvider.family<List<PlanDisplayData>, PlanFilter>((ref, filter) {
    final firestore = ref.watch(firebaseFirestoreProvider);
    final auth = ref.watch(firebaseAuthProvider);
    final uid = auth.currentUser?.uid;

    if (uid == null) return const Stream.empty();

    // 1. 'userPlanSummary' üzerinde bir collectionGroup sorgusu oluşturun.
    // DİKKAT: Bu sorgunun çalışması için 'userPlanSummary' dokümanlarında
    // 'userId' alanı bulunmalıdır.
    Query<Map<String, dynamic>> query = firestore.collectionGroup('userPlanSummary').where('userId', isEqualTo: uid);

    // 2. Filtreleri doğrudan sorguya uygulayın.
    // Bu, Firestore'un bileşik indeksler oluşturmanızı istemesine neden olabilir.
    // Hata mesajındaki linki takip ederek bu indeksleri kolayca oluşturabilirsiniz.
    switch (filter) {
      case PlanFilter.pinned:
        query = query.where('pinned', isEqualTo: true);
        break;
      case PlanFilter.trashed:
        query = query.where('trashed', isEqualTo: true);
        break;
      case PlanFilter.archived:
        query = query.where('archived', isEqualTo: true);
        break;
      case PlanFilter.all:
        query = query
            .where('pinned', isEqualTo: false)
            .where('trashed', isEqualTo: false)
            .where('archived', isEqualTo: false);
        break;
    }

    // 3. Özetlerin stream'ini dinleyin.
    return query.snapshots().asyncMap((summarySnapshot) async {
      if (summarySnapshot.docs.isEmpty) return <PlanDisplayData>[];

      final summaries = summarySnapshot.docs
          .map((doc) =>
              UserPlanSummary.fromJson({...doc.data(), 'userId': uid, 'planId': doc.reference.parent.parent!.id}))
          .toList();

      final planIds = summaries.map((s) => s.planId).where((id) => id.isNotEmpty).cast<String>().toList();
      if (planIds.isEmpty) return <PlanDisplayData>[];

      // 4. İlgili tüm 'plan' dokümanlarını toplu halde çekin.
      // Firestore 'whereIn' sorguları 30 öğe ile sınırlıdır, bu yüzden parçalara ayırıyoruz.
      final planDocs = <DocumentSnapshot<Map<String, dynamic>>>[];
      for (final chunk in planIds.slices(30)) {
        final plansSnapshot = await firestore.collection('plans').where(FieldPath.documentId, whereIn: chunk).get();
        planDocs.addAll(plansSnapshot.docs);
      }

      final plansMap = {
        for (var doc in planDocs) doc.id: Plans.fromJson({...doc.data()!, 'id': doc.id})
      };

      // 5. Planları özetlerle birleştirin, yeni veri modelini oluşturun ve sıralayın.
      final combinedList = summaries
          .map((summary) {
            final plan = plansMap[summary.planId];
            if (plan != null) {
              // Arayüzde kullanılacak birleştirilmiş veri modelini döndür
              return PlanDisplayData(plan: plan, summary: summary);
            }
            return null;
          })
          .whereType<PlanDisplayData>() // Sadece null olmayan ve doğru tipteki öğeleri al
          .toList();

      combinedList.sort((a, b) => a.summary.order.compareTo(b.summary.order));

      return combinedList.reversed.toList();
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

  static void toggleSelection(PlanDisplayData planData, WidgetRef ref) {
    final currentSelection = ref.read(HomeProvider.selectedPlansProvider.notifier).state;
    if (currentSelection.contains(planData)) {
      ref.read(HomeProvider.selectedPlansProvider.notifier).state =
          currentSelection.where((p) => p != planData).toSet();
    } else {
      ref.read(HomeProvider.selectedPlansProvider.notifier).state = {...currentSelection, planData};
    }
  }

  /// Planları yeniden sıralamak için optimize edilmiş fonksiyon.
  /// Firestore transaction yerine `reorderPlansInCategory` Cloud Function'ını çağırır.
  static Future<void> handleReorder(
    List<PlanDisplayData> plans,
    int oldIndex,
    int newIndex,
    PlanFilter filter, // Hangi kategorinin sıralandığını bilmek için bu parametre eklendi.
    WidgetRef ref,
    context,
  ) async {
    if (oldIndex == newIndex) return;

    // UI'da anında güncelleme için listenin yeni halini oluşturun.
    // animated_reorderable_list bu güncellemeyi zaten anında yapar,
    // biz burada sadece sunucuya göndereceğimiz ID listesini oluşturuyoruz.
    final reorderedPlans = List<PlanDisplayData>.from(plans);
    final movedItem = reorderedPlans.removeAt(oldIndex);
    reorderedPlans.insert(newIndex, movedItem);

    // Sunucuya gönderilecek sıralı ID listesini çıkarın.
    final orderedPlanIds = reorderedPlans.map((p) => p.plan.id).toList();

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
