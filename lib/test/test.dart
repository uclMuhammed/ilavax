import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';

class PlanManagementService {
  final FirebaseFunctions _functions = FirebaseFunctions.instance;

  // 1. YENİ PLAN OLUŞTURMA
  Future<Map<String, dynamic>?> createEmptyPlan(String title) async {
    try {
      final callable = _functions.httpsCallable('createEmptyPlan');
      final result = await callable.call({
        'title': title,
      });

      debugPrint('Plan oluşturuldu: ${result.data}');
      // Sonuç: {success: true, planId: "abc123", order: 2, updatedPlanIds: ["plan1", "plan2", "abc123"]}

      return result.data;
    } catch (e) {
      debugPrint('Plan oluşturma hatası: $e');
      return null;
    }
  }

  // 2. PLAN ORDER GÜNCELLEME (Pinned/Archived/Trashed)
  Future<bool> updatePlanOrder({
    required String planId,
    bool? pinned,
    bool? archived,
    bool? trashed,
  }) async {
    try {
      final callable = _functions.httpsCallable('updatePlanOrder');
      final result = await callable.call({
        'planId': planId,
        'pinned': pinned,
        'archived': archived,
        'trashed': trashed,
      });

      debugPrint('Order güncellendi: ${result.data}');
      // Sonuç: {success: true, newOrder: 10002}

      return result.data['success'] ?? false;
    } catch (e) {
      debugPrint('Order güncelleme hatası: $e');
      return false;
    }
  }

  // 3. KULLANICI PLAN IDS SENKRONİZASYONU
  Future<List<String>?> syncUserPlanIds() async {
    try {
      final callable = _functions.httpsCallable('syncUserPlanIds');
      final result = await callable.call();

      debugPrint('PlanIds senkronize edildi: ${result.data}');
      // Sonuç: {success: true, planIds: ["plan1", "plan2", "plan3"]}

      return List<String>.from(result.data['planIds'] ?? []);
    } catch (e) {
      debugPrint('Senkronizasyon hatası: $e');
      return null;
    }
  }

  // 4. PLANA KULLANICI EKLEME/ÇIKARMA
  Future<bool> addUserToPlan(String planId, String targetUserId) async {
    try {
      final callable = _functions.httpsCallable('managePlanUser');
      final result = await callable.call({
        'planId': planId,
        'targetUserId': targetUserId,
        'action': 'add',
      });

      debugPrint('Kullanıcı eklendi: ${result.data}');
      // Sonuç: {success: true, action: "add"}

      return result.data['success'] ?? false;
    } catch (e) {
      debugPrint('Kullanıcı ekleme hatası: $e');
      return false;
    }
  }

  Future<bool> removeUserFromPlan(String planId, String targetUserId) async {
    try {
      final callable = _functions.httpsCallable('managePlanUser');
      final result = await callable.call({
        'planId': planId,
        'targetUserId': targetUserId,
        'action': 'remove',
      });

      debugPrint('Kullanıcı çıkarıldı: ${result.data}');
      // Sonuç: {success: true, action: "remove"}

      return result.data['success'] ?? false;
    } catch (e) {
      debugPrint('Kullanıcı çıkarma hatası: $e');
      return false;
    }
  }

  // 5. TOPLU ORDER GÜNCELLEME
  Future<int?> bulkUpdateOrders() async {
    try {
      final callable = _functions.httpsCallable('bulkUpdateOrders');
      final result = await callable.call();

      debugPrint('Toplu güncelleme: ${result.data}');
      // Sonuç: {success: true, updatedCount: 5}

      return result.data['updatedCount'];
    } catch (e) {
      debugPrint('Toplu güncelleme hatası: $e');
      return null;
    }
  }
}

// KULLANIM ÖRNEKLERİ
class PlanManagementExamples {
  final PlanManagementService _planService = PlanManagementService();

  // Örnek 1: Yeni plan oluşturma
  Future<void> createNewPlan() async {
    final result = await _planService.createEmptyPlan('Tatil Planım');
    if (result != null) {
      final planId = result['planId'];
      final order = result['order'];
      debugPrint('Yeni plan ID: $planId, Sıra: $order');
    }
  }

  // Örnek 2: Planı favorilere ekleme
  Future<void> pinPlan(String planId) async {
    final success = await _planService.updatePlanOrder(
      planId: planId,
      pinned: true,
      archived: false,
      trashed: false,
    );
    if (success) {
      debugPrint('Plan favorilere eklendi');
    }
  }

  // Örnek 3: Planı arşivleme
  Future<void> archivePlan(String planId) async {
    final success = await _planService.updatePlanOrder(
      planId: planId,
      pinned: false,
      archived: true,
      trashed: false,
    );
    if (success) {
      debugPrint('Plan arşivlendi');
    }
  }

  // Örnek 4: Planı çöp kutusuna taşıma
  Future<void> trashPlan(String planId) async {
    final success = await _planService.updatePlanOrder(
      planId: planId,
      pinned: false,
      archived: false,
      trashed: true,
    );
    if (success) {
      debugPrint('Plan çöp kutusuna taşındı');
    }
  }

  // Örnek 5: Planı normal duruma getirme
  Future<void> restorePlan(String planId) async {
    final success = await _planService.updatePlanOrder(
      planId: planId,
      pinned: false,
      archived: false,
      trashed: false,
    );
    if (success) {
      debugPrint('Plan normal duruma getirildi');
    }
  }

  // Örnek 6: Plana arkadaş ekleme
  Future<void> inviteFriendToPlan(String planId, String friendUserId) async {
    final success = await _planService.addUserToPlan(planId, friendUserId);
    if (success) {
      debugPrint('Arkadaş plana eklendi');
    }
  }

  // Örnek 7: Plandan kullanıcı çıkarma
  Future<void> removeFromPlan(String planId, String userId) async {
    final success = await _planService.removeUserFromPlan(planId, userId);
    if (success) {
      debugPrint('Kullanıcı plandan çıkarıldı');
    }
  }

  // Örnek 8: Plan listesini senkronize etme
  Future<void> refreshPlanList() async {
    final planIds = await _planService.syncUserPlanIds();
    if (planIds != null) {
      debugPrint('Güncel plan listesi: $planIds');
    }
  }

  // Örnek 9: Tüm plan sıralarını yeniden düzenleme
  Future<void> reorganizePlans() async {
    final updatedCount = await _planService.bulkUpdateOrders();
    if (updatedCount != null) {
      debugPrint('$updatedCount plan yeniden düzenlendi');
    }
  }

  // Örnek 10: Tam bir plan yönetimi akışı
  Future<void> completeWorkflow() async {
    // 1. Yeni plan oluştur
    final newPlan = await _planService.createEmptyPlan('Yeni Proje');
    if (newPlan == null) return;

    final planId = newPlan['planId'];
    debugPrint('Plan oluşturuldu: $planId');

    // 2. Planı favorilere ekle
    await _planService.updatePlanOrder(
      planId: planId,
      pinned: true,
    );
    debugPrint('Plan favorilere eklendi');

    // 3. Arkadaş ekle (örnek kullanıcı ID)
    await _planService.addUserToPlan(planId, 'friend_user_id');
    debugPrint('Arkadaş eklendi');

    // 4. Plan listesini senkronize et
    await _planService.syncUserPlanIds();
    debugPrint('Liste senkronize edildi');

    // 5. Tüm sıraları güncelle
    await _planService.bulkUpdateOrders();
    debugPrint('Sıralar güncellendi');
  }
}

// WİDGET İÇİNDE KULLANIM
class PlanManagementScreen extends StatefulWidget {
  const PlanManagementScreen({super.key});

  @override
  PlanManagementScreenState createState() => PlanManagementScreenState();
}

class PlanManagementScreenState extends State<PlanManagementScreen> {
  final PlanManagementService _planService = PlanManagementService();
  bool _isLoading = false;

  // Plan oluşturma butonu
  Future<void> _createPlan() async {
    setState(() => _isLoading = true);

    final result = await _planService.createEmptyPlan('Yeni Plan');

    if (result != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Plan oluşturuldu: ${result['planId']}')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Plan oluşturulamadı')),
      );
    }

    setState(() => _isLoading = false);
  }

  // Plan durumu değiştirme
  Future<void> _togglePlanStatus(String planId, String action) async {
    setState(() => _isLoading = true);

    bool success = false;

    switch (action) {
      case 'pin':
        success = await _planService.updatePlanOrder(
          planId: planId,
          pinned: true,
        );
        break;
      case 'archive':
        success = await _planService.updatePlanOrder(
          planId: planId,
          archived: true,
        );
        break;
      case 'trash':
        success = await _planService.updatePlanOrder(
          planId: planId,
          trashed: true,
        );
        break;
    }

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Plan durumu güncellendi')),
      );
    }

    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Plan Yönetimi')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: _isLoading ? null : _createPlan,
            child: const Text('Yeni Plan Oluştur'),
          ),
          ElevatedButton(
            onPressed: _isLoading ? null : () => _togglePlanStatus('EncS2SG5m17hWE2BEhxS', 'pin'),
            child: const Text('Planı Favorilere Ekle'),
          ),
          ElevatedButton(
            onPressed: _isLoading ? null : () => _planService.syncUserPlanIds(),
            child: const Text('Planları Senkronize Et'),
          ),
          ElevatedButton(
            onPressed: _isLoading ? null : () => _planService.bulkUpdateOrders(),
            child: const Text('Tüm Planları Güncelle'),
          ),
          ElevatedButton(
            onPressed: _isLoading ? null : () => _togglePlanStatus('plan_id', 'archive'),
            child: const Text('Planı Arşivle'),
          ),
          if (_isLoading) const CircularProgressIndicator(),
        ],
      ),
    );
  }
}

// HATA YÖNETİMİ ÖRNEĞİ
class ErrorHandlingExample {
  final PlanManagementService _planService = PlanManagementService();

  Future<void> createPlanWithErrorHandling() async {
    try {
      final result = await _planService.createEmptyPlan('Test Plan');

      if (result != null && result['success'] == true) {
        // Başarılı
        debugPrint('Plan başarıyla oluşturuldu: ${result['planId']}');
      } else {
        // Başarısız
        debugPrint('Plan oluşturulamadı');
      }
    } on FirebaseFunctionsException catch (e) {
      // Firebase Functions hatası
      debugPrint('Firebase Functions hatası: ${e.code} - ${e.message}');
    } catch (e) {
      // Genel hata
      debugPrint('Genel hata: $e');
    }
  }
}
