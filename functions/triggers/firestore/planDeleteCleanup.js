const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

exports.onPlanDeleteCleanup = functions.firestore
  .document("plans/{planId}")
  .onDelete(async (snap, context) => {
    try {
      const planId = context.params.planId;
      const deletedPlan = snap.data();
      const userIds = deletedPlan.userIds || [];

      if (userIds.length === 0) return null;

      const batch = db.batch();
      for (const userId of userIds) {
        const userRef = db.collection("users").doc(userId);
        batch.update(userRef, {
          planIds: admin.firestore.FieldValue.arrayRemove(planId),
          planCount: admin.firestore.FieldValue.increment(-1),
        });
      }
      await batch.commit();
      console.log(`Plan ${planId} silindi ve ${userIds.length} kullanıcının kaydı temizlendi.`);
      return null;
    } catch (error) {
      console.error(`Plan ${context.params.planId} silinirken temizlik hatası:`, error);
      return null;
    }
  });