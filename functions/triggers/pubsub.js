const functions = require("firebase-functions");
const { admin, db } = require("../utils/admin");

/**
 * Belirtilen bir planı ve tüm alt koleksiyonlarını (bloc, userPlanSummary)
 * veritabanından kalıcı olarak siler.
 * @param {string} planId Silinecek planın ID'si.
 * @param {FirebaseFirestore.BulkWriter} bulkWriter Toplu yazma işlemleri için kullanılacak writer.
 */
async function deletePlanRecursively(planId, bulkWriter) {
  const planRef = db.collection("plans").doc(planId);

  // 1. 'bloc' alt koleksiyonunu sil
  const blocSnapshot = await planRef.collection("bloc").get();
  blocSnapshot.docs.forEach((doc) => bulkWriter.delete(doc.ref));

  // 2. 'userPlanSummary' alt koleksiyonunu sil
  const summarySnapshot = await planRef.collection("userPlanSummary").get();
  summarySnapshot.docs.forEach((doc) => bulkWriter.delete(doc.ref));

  // 3. Ana plan dokümanını sil (Bu işlem onPlanDeleteCleanup'ı tetikler)
  bulkWriter.delete(planRef);
}

exports.cleanupTrashedPlans = functions.pubsub
  .schedule("every 10 minutes") // 1. Zamanlama 10 dakikada bir olarak güncellendi.
  .onRun(async (context) => {
    const now = admin.firestore.Timestamp.now();
    // 2. Silme eşiği 10 dakikaya çıkarıldı.
    const tenMinutesAgo = admin.firestore.Timestamp.fromMillis(now.toMillis() - 10 * 60 * 1000);

    functions.logger.info(`Çöp kutusu temizleme görevi başladı. ${tenMinutesAgo.toDate().toISOString()}'den eski planlar silinecek.`);

    const query = db.collectionGroup("userPlanSummary")
      .where("trashed", "==", true)
      .where("trashedAt", "<=", tenMinutesAgo);

    const snapshot = await query.get();

    if (snapshot.empty) {
      functions.logger.info("Silinecek eski plan bulunamadı.");
      return null;
    }

    const planIdsToDelete = new Set();
    snapshot.docs.forEach((doc) => {
      const summary = doc.data();
      if (summary.planId) {
        planIdsToDelete.add(summary.planId);
      }
    });

    if (planIdsToDelete.size === 0) {
      functions.logger.info("Silinecek plan ID'si bulunamadı.");
      return null;
    }

    // 3. Kapsamlı temizlik: Her plan ve alt koleksiyonları için silme işlemi.
    const bulkWriter = db.bulkWriter();
    const deletionPromises = Array.from(planIdsToDelete).map((planId) => deletePlanRecursively(planId, bulkWriter));

    await Promise.all(deletionPromises);
    await bulkWriter.close();

    functions.logger.info(`${planIdsToDelete.size} adet plan ve ilişkili tüm verileri başarıyla silindi. onPlanDeleteCleanup tetiklenecek.`);
    return null;
  });
