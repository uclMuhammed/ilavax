const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

exports.onUserDelete = functions.firestore
  .document("users/{userId}")
  .onDelete(async (snap, context) => {
    const userId = context.params.userId;
    const userData = snap.data();
    const planIds = userData.planIds || [];

    if (planIds.length === 0) {
      console.log(`Kullanıcı ${userId} silindi, temizlenecek planı yok.`);
      return null;
    }

    console.log(`Kullanıcı ${userId} siliniyor, ${planIds.length} plan için temizlik başlıyor.`);

    const batch = db.batch();

    // Kullanıcının dahil olduğu tüm planları tek seferde çek
    const planRefs = planIds.map((id) => db.collection("plans").doc(id));
    const planDocs = await db.getAll(...planRefs);

    for (const planDoc of planDocs) {
      if (!planDoc.exists) continue;

      const planData = planDoc.data();
      const planRef = planDoc.ref;

      // Senaryo 1: Silinen kullanıcı planın sahibi.
      // Bu durumda planı tamamen silmek en mantıklısı.
      if (planData.ownerId === userId) {
        console.log(`Silinen kullanıcı ${userId}, sahip olduğu ${planDoc.id} planını ve alt koleksiyonlarını siliyor.`);

        // ÖNEMLİ DÜZELTME: Planı silmeden önce alt koleksiyonlarını (userPlanSummary, bloc) silmeliyiz.
        // Bu, veritabanında artık (orphaned) veri kalmasını önler.
        const summarySnapshot = await planRef.collection("userPlanSummary").get();
        summarySnapshot.docs.forEach((doc) => batch.delete(doc.ref));

        const blocSnapshot = await planRef.collection("bloc").get();
        blocSnapshot.docs.forEach((doc) => batch.delete(doc.ref));

        // Ana plan dökümanını sil. Bu işlem onPlanDeleteCleanup trigger'ını tetikleyerek
        // diğer üyelerin profillerini de temizleyecek.
        batch.delete(planRef);
      }
      // Senaryo 2: Silinen kullanıcı sadece bir üye.
      else {
        console.log(`Silinen kullanıcı ${userId}, üyesi olduğu ${planDoc.id} planından ayrılıyor.`);
        // a. Ana plandan kullanıcıyı kaldır
        batch.update(planRef, {
          userIds: admin.firestore.FieldValue.arrayRemove(userId),
          [`userPhotoURLs.${userId}`]: admin.firestore.FieldValue.delete(),
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        });

        // b. Kullanıcının kendi userPlanSummary'sini sil
        batch.delete(planRef.collection("userPlanSummary").doc(userId));

        // c. Diğer üyelerin userPlanSummary'lerinden bu kullanıcıyı kaldır (fan-out)
        const otherUserIds = (planData.userIds || []).filter((id) => id !== userId);
        for (const otherUserId of otherUserIds) {
          const otherSummaryRef = planRef.collection("userPlanSummary").doc(otherUserId);
          batch.update(otherSummaryRef, {
            userIds: admin.firestore.FieldValue.arrayRemove(userId),
            [`userPhotoURLs.${userId}`]: admin.firestore.FieldValue.delete(),
          });
        }
      }
    }

    await batch.commit();
    console.log(`Kullanıcı ${userId} için temizlik tamamlandı.`);
    return null;
  });
