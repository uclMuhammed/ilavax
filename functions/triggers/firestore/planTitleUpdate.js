const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

exports.onPlanTitleUpdate = functions.firestore
  .document("plans/{planId}")
  .onUpdate(async (change, context) => {
    const beforData = change.before.data();
    const afterData = change.after.data();

    if (beforData.title === afterData.title) return null;

    console.log(`Plan ${context.params.planId}: Başlık ${beforData.title} => ${afterData.title} olarak değişti.`);

    const planId = context.params.planId;
    const userIds = afterData.userIds || [];
    
    if (!userIds || userIds.length === 0) return null;

    const batch = db.batch();
    userIds.forEach(userId => {
      const summaryRef = db.collection("plans").doc(planId).collection("userPlanSummary").doc(userId);
      batch.update(summaryRef, {
        title: afterData.title,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    });

    await batch.commit();
    console.log(`${userIds.length} adet userPlanSummary başarıyla güncellendi.`);
    return null;
  });
