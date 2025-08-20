const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

exports.onUserProfileUpdate = functions.firestore
  .document("users/{userId}")
  .onUpdate(async (change, context) => {
    const beforeData = change.before.data();
    const afterData = change.after.data();
    const userId = context.params.userId;

    if (beforeData.photoURL === afterData.photoURL) return null;

    console.log(`Kullanıcı ${userId}: photoURL güncellendi. userPlanSummary belgeleri senkronize ediliyor...`);
    const newPhotoURL = afterData.photoURL;

    const summarySnapshot = await db.collectionGroup("userPlanSummary").where("userIds", "array-contains", userId).get();

    if (summarySnapshot.empty) return null;

    const batch = db.batch();
    const updatedPlanIds = new Set();

    summarySnapshot.forEach(doc => {
      const planId = doc.data().planId;
      batch.update(doc.ref, {
        [`userPhotoURLs.${userId}`]: newPhotoURL,
        "updatedAt": admin.firestore.FieldValue.serverTimestamp(),
      });
      if (!updatedPlanIds.has(planId)) {
        const planRef = db.collection("plans").doc(planId);
        batch.update(planRef, { [`userPhotoURLs.${userId}`]: newPhotoURL });
        updatedPlanIds.add(planId);
      }
    });

    await batch.commit();
    console.log(`Kullanıcı ${userId} için ${summarySnapshot.size} userPlanSummary ve ${updatedPlanIds.size} ana plan güncellendi.`);
    return null;
  });
