
const functions = require("firebase-functions");
const { admin, db } = require("../utils/admin");

// 8. Kullanıcının etiketlerini getiren fonksiyon
exports.getTags = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError("unauthenticated", "Bu işlemi yapmak için giriş yapmalısınız.");
    }
    const userId = context.auth.uid;

    const tagsSnapshot = await db.collection("users").doc(userId).collection("tags").orderBy("order").get();
    
    const tags = tagsSnapshot.docs.map(doc => doc.data());

    return { success: true, tags: tags };

  } catch (error) {
    console.error("Etiketleri getirme hatası:", error);
    if (error instanceof functions.https.HttpsError) {
      throw error;
    }
    throw new functions.https.HttpsError("internal", "Etiketler getirilemedi.");
  }
});

// 9. Etiket oluşturma, güncelleme ve silme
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

// 10. Etiketlerin sırasını toplu olarak güncelleyen fonksiyon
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
