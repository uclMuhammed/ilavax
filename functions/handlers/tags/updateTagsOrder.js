const functions = require("firebase-functions");
const { db } = require("../../utils/admin");

exports.updateTagsOrder = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError("unauthenticated", "Bu işlemi yapmak için giriş yapmalısınız.");
    }
    const userId = context.auth.uid;
    const { orderedTagIds } = data;

    if (!Array.isArray(orderedTagIds)) {
      throw new functions.https.HttpsError("invalid-argument", "`orderedTagIds` geçerli bir dizi olmalıdır.");
    }

    const batch = db.batch();
    const userTagsRef = db.collection("users").doc(userId).collection("tags");

    orderedTagIds.forEach((tagId, index) => {
      batch.update(userTagsRef.doc(tagId), { order: index });
    });

    await batch.commit();
    return { success: true };
  } catch (error) {
    console.error("Etiket sırasını güncelleme hatası:", error);
    throw new functions.https.HttpsError("internal", "Etiket sırası güncellenemedi.");
  }
});
