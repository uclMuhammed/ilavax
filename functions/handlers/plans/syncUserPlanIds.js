const functions = require("firebase-functions");
const { db } = require("../../utils/admin");

// Alternatif syncUserPlanIds (daha az denormalizasyon hedefliyorsa)
exports.syncUserPlanIds = functions.https.onCall(async (data, context) => {
  // Güvenlik: Kullanıcı kimlik doğrulaması
  if (!context.auth) {
    throw new functions.https.HttpsError(
      "unauthenticated",
      "Bu işlemi yapmak için giriş yapmalısınız.",
    );
  }
  const userId = context.auth.uid;

  // Kullanıcının tüm userPlanSummary belgelerini al
  const userSummariesSnapshot = await db.collectionGroup('userPlanSummary')
    .where('userId', '==', userId)
    .get();

  const userPlanIds = userSummariesSnapshot.docs.map((doc) => doc.data().planId);

  // Kullanıcının planIds listesini güncelle
  await db.collection('users').doc(userId).update({
    planIds: userPlanIds,
  });

  return { success: true, planIds: userPlanIds };
});