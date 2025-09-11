const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

// Seçilen planların etiketlerini toplu olarak güncelleyen çağrılabilir fonksiyon.
exports.updatePlanTags = functions.https.onCall(async (data, context) => {
  try {
    // 1. Kimlik Doğrulama ve Girdi Kontrolü
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Bu işlemi yapmak için giriş yapmalısınız.');
    }
    const userId = context.auth.uid;
    const { planIds, tagIds } = data;

    if (!Array.isArray(planIds) || planIds.length === 0) {
      throw new functions.https.HttpsError('invalid-argument', '`planIds` geçerli bir dizi olmalıdır.');
    }
    if (!Array.isArray(tagIds)) {
      throw new functions.https.HttpsError('invalid-argument', '`tagIds` geçerli bir dizi olmalıdır.');
    }
    // Güvenlik ve performans için bir limit ekleyelim
    if (planIds.length > 50) {
        throw new functions.https.HttpsError('invalid-argument', 'Tek seferde en fazla 50 plan etiketlenebilir.');
    }

    // 2. Atomik yazma işlemleri için bir batch oluştur
    const batch = db.batch();

    // 3. planIds üzerinde döngüye gir ve güncellemeleri hazırla
    for (const planId of planIds) {
      // Kullanıcının bu plana ait olan userPlanSummary belgesine referans
      const summaryRef = db.collection('plans').doc(planId).collection('userPlanSummary').doc(userId);

      // Güncelleme operasyonunu batch'e ekle
      batch.update(summaryRef, {
        tags: tagIds, // Mevcut etiket listesini yenisiyle tamamen değiştir
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });
    }

    // 4. Batch'i veritabanına gönder
    await batch.commit();

    return { success: true, processedCount: planIds.length };

  } catch (error) {
    console.error('Plan etiketlerini güncelleme hatası:', error);
    if (error instanceof functions.https.HttpsError) throw error;
    throw new functions.https.HttpsError('internal', 'Plan etiketleri güncellenemedi.');
  }
});