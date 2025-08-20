const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

const {
  ORDER_DEFAULT,
} = require("../../utils/constants");

// 1. Plan oluşturma ve userPlanSummary oluşturma
exports.createEmptyPlan = functions.https.onCall(async (data, context) => {
  try {
    // Kullanıcı doğrulaması
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }

    const userId = context.auth.uid;
    const title = data.title || 'Yeni Plan';

    const userRef = db.collection('users').doc(userId);
    const planRef = db.collection('plans').doc();

    // Transaction ile atomik işlem yap
    const { planId, order } = await db.runTransaction(async (transaction) => {
      const userDoc = await transaction.get(userRef);
      if (!userDoc.exists) {
        throw new functions.https.HttpsError('not-found', 'Kullanıcı bulunamadı.');
      }

      const userPhotoURL = userDoc.data().photoURL || null;

      // PERFORMANS İYİLEŞTİRMESİ: planIds dizisini okumak yerine sayaç kullanıyoruz.
      const newOrder = ORDER_DEFAULT + userDoc.data()?.planCount || ORDER_DEFAULT;

      // Plan dokümanını oluştur
      const planData = {
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        id: planRef.id,
        ownerId: userId,
        title: title,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        userIds: [userId],
        // YENİ: Fotoğraf URL'leri haritasını ana planda da tutalım.
        userPhotoURLs: {
          [userId]: userPhotoURL
        }
      };
      transaction.set(planRef, planData);

      // userPlanSummary oluştur
      const userPlanSummaryRef = planRef.collection('userPlanSummary').doc(userId);
      const summaryData = {
        id: userPlanSummaryRef.id,
        title: title,
        ownerId: userId,
        userId: userId,
        planId: planRef.id,
        userIds: [userId],
        // YENİ: Fotoğraf URL'leri haritasını ana planda da tutalım.
        userPhotoURLs: {
          [userId]: userPhotoURL
        },
        tags: [],
        owner: true,
        writer: true,
        reader: true,
        pinned: false,
        archived: false,
        trashed: false,
        ownerId: userId,
        order: newOrder,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        trashedAt: null,
      };
      transaction.set(userPlanSummaryRef, summaryData);

      // Kullanıcının planIds listesini arrayUnion ile güvenli bir şekilde güncelle
      transaction.update(userRef, {
        planIds: admin.firestore.FieldValue.arrayUnion(planRef.id),
        planCount: admin.firestore.FieldValue.increment(1) // Sayacı atomik olarak artır
      });

      return { planId: planRef.id, order: newOrder };
    });

    return { 
      success: true, 
      planId: planId, 
      order: order,
    };

  } catch (error) {
    console.error('Plan oluşturma hatası:', error);
    if (error instanceof functions.https.HttpsError) {
      throw error;
    }
    throw new functions.https.HttpsError('internal', 'Plan oluşturulamadı');
  }
});