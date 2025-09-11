const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

exports.manageTag = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError("unauthenticated", "Bu işlemi yapmak için giriş yapmalısınız.");
    }
    const userId = context.auth.uid;
    const { action, tagData, tagId } = data;

    const userTagsRef = db.collection("users").doc(userId).collection("tags");

    switch (action) {
      case "create": {
        if (!tagData || !tagData.name || !tagData.color) {
          throw new functions.https.HttpsError("invalid-argument", "Etiket oluşturmak için `name` ve `color` alanları gereklidir.");
        }
        const tagsSnapshot = await userTagsRef.get();
        const newOrder = tagsSnapshot.size;
        const newTagRef = userTagsRef.doc();
        const newTag = {
          id: newTagRef.id,
          name: tagData.name,
          color: tagData.color,
          order: newOrder,
          createdAt: admin.firestore.FieldValue.serverTimestamp(),
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        };
        await newTagRef.set(newTag);
        return { success: true, tag: newTag };
      }
      case "update": {
        if (!tagId || !tagData) {
          throw new functions.https.HttpsError("invalid-argument", "Etiket güncellemek için `tagId` ve `tagData` gereklidir.");
        }
        const tagRef = userTagsRef.doc(tagId);
        await tagRef.update({ ...tagData, updatedAt: admin.firestore.FieldValue.serverTimestamp() });
        return { success: true, tagId: tagId };
      }
      case "delete": {
        if (!tagId) {
          throw new functions.https.HttpsError("invalid-argument", "Etiket silmek için `tagId` gereklidir.");
        }
        await userTagsRef.doc(tagId).delete();
        return { success: true, tagId: tagId };
      }
      default:
        throw new functions.https.HttpsError("invalid-argument", 'Geçersiz `action` belirtildi. "create", "update", veya "delete" olmalıdır.');
    }
  } catch (error) {
    console.error("Etiket yönetimi hatası:", error);
    if (error instanceof functions.https.HttpsError) throw error;
    throw new functions.https.HttpsError("internal", "Etiket işlemi başarısız oldu.");
  }
});
