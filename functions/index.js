const functions = require('firebase-functions');
const admin = require('firebase-admin');

admin.initializeApp();
const db = admin.firestore();

// Çakışma riskini ortadan kaldırmak için ofsetleri çok daha büyük sayılarla değiştiriyoruz.
const ORDER_DEFAULT = 1 * Math.pow(2, 30);
const ORDER_PINNED = 2 * Math.pow(2, 30);
const ORDER_ARCHIVED = 3 * Math.pow(2, 30);
const ORDER_TRASHED = 4 * Math.pow(2, 30);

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

      // PERFORMANS İYİLEŞTİRMESİ: planIds dizisini okumak yerine sayaç kullanıyoruz.
      const newOrder = ORDER_DEFAULT + userDoc.data()?.planCount || ORDER_DEFAULT;

      // Plan dokümanını oluştur
      const planData = {
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        id: planRef.id,
        ownerId: userId,
        title: title,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        userIds: [userId]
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

// 2. Plan durumunu ve sırasını güncelleme (GÜVENİLİRLİK VE PERFORMANS İÇİN YENİDEN YAZILDI)
exports.updatePlanOrder = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }
    const userId = context.auth.uid;
    const { planId, pinned, archived, trashed } = data;
    
    console.log(`Updating plan ${planId} for user ${userId}. New state: pinned=${!!pinned}, archived=${!!archived}, trashed=${!!trashed}`);

    let finalOrder;
    let query;
    let baseOffset = ORDER_DEFAULT;
    let upperBound;

    // ÇÖZÜM: Sorguları boolean alanlar yerine 'order' aralığına göre yapıyoruz.
    // Bu, karmaşık index ihtiyacını ortadan kaldırır ve sistemi daha güvenilir hale getirir.
    if (trashed) {
      baseOffset = ORDER_TRASHED;
      // Bu kategoride bir üst sınır yok.
      query = db.collectionGroup('userPlanSummary')
        .where('userId', '==', userId)
        .where('order', '>=', baseOffset);
    } else if (archived) {
      baseOffset = ORDER_ARCHIVED;
      upperBound = ORDER_TRASHED;
      query = db.collectionGroup('userPlanSummary')
        .where('userId', '==', userId)
        .where('order', '>=', baseOffset)
        .where('order', '<', upperBound);
    } else if (pinned) {
      baseOffset = ORDER_PINNED;
      upperBound = ORDER_ARCHIVED;
      query = db.collectionGroup('userPlanSummary')
        .where('userId', '==', userId)
        .where('order', '>=', baseOffset)
        .where('order', '<', upperBound);
    } else {
      // Normal (sabitlenmemiş, arşivlenmemiş, silinmemiş) planlar
      baseOffset = ORDER_DEFAULT;
      upperBound = ORDER_PINNED;
      query = db.collectionGroup('userPlanSummary')
        .where('userId', '==', userId)
        .where('order', '>=', baseOffset)
        .where('order', '<', upperBound);
    }

    console.log(`Querying for last plan in category. Base: ${baseOffset}, Upper: ${upperBound || 'Infinity'}`);

    // İlgili kategorideki en yüksek order'a sahip planı bul
    const lastPlanSnapshot = await query.orderBy('order', 'desc').limit(1).get();

    console.log(`Query returned ${lastPlanSnapshot.size} documents.`);

    if (lastPlanSnapshot.empty) {
      // Kategoride hiç plan yoksa, yeni order kategori başlangıç değeri olur.
      finalOrder = baseOffset;
      console.log(`Category is empty. Setting new order to base offset: ${finalOrder}`);
    } else {
      // Kategorideki son planın order değerinin üzerine 1 ekle.
      const lastOrder = lastPlanSnapshot.docs[0].data().order;
      finalOrder = lastOrder + 1;
      console.log(`Last order was ${lastOrder}. Setting new order to: ${finalOrder}`);
    }

    const userPlanSummaryRef = db.collection('plans').doc(planId).collection('userPlanSummary').doc(userId);
    const updateData = {
      order: finalOrder,
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    };

    // Durumları da güncelle
    updateData.pinned = !!pinned;
    updateData.archived = !!archived;
    updateData.trashed = !!trashed;

    // trashedAt alanını sadece trashed durumu değiştiğinde güncelle
    updateData.trashedAt = trashed ? admin.firestore.FieldValue.serverTimestamp() : null;

    console.log(`Updating document '${planId}' for user '${userId}' with:`, updateData);
    await userPlanSummaryRef.update(updateData);

    console.log(`Successfully updated plan ${planId}.`);
    return { success: true, newOrder: finalOrder };
  } catch (error) {
    // Bu hata log'u, eksik index linkini size gösterecektir.
    console.error('Order güncelleme hatası:', error);
    throw new functions.https.HttpsError('internal', 'Order güncellenemedi');
  }
});

// 3. Kullanıcının planIds listesini senkronize etme
exports.syncUserPlanIds = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }

    const userId = context.auth.uid;

    // Kullanıcının dahil olduğu tüm planları bul
    const plansQuery = await db.collection('plans')
      .where('userIds', 'array-contains', userId)
      .get();

    const userPlanIds = [];
    plansQuery.forEach(doc => {
      userPlanIds.push(doc.id);
    });

    // Kullanıcının planIds listesini güncelle
    await db.collection('users').doc(userId).update({
      planIds: userPlanIds
    });

    return { success: true, planIds: userPlanIds };

  } catch (error) {
    console.error('PlanIds senkronizasyon hatası:', error);
    throw new functions.https.HttpsError('internal', 'PlanIds senkronize edilemedi');
  }
});

// 4. Plana kullanıcı ekleme/çıkarma
exports.managePlanUser = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }

    const { planId, targetUserId, action } = data; // action: 'add' veya 'remove'
    const currentUserId = context.auth.uid;

    // Plan sahibi kontrolü
    const planDoc = await db.collection('plans').doc(planId).get();
    if (!planDoc.exists) {
      throw new functions.https.HttpsError('not-found', 'Plan bulunamadı');
    }

    const planData = planDoc.data();
    if (planData.ownerId !== currentUserId) {
      throw new functions.https.HttpsError('permission-denied', 'Sadece plan sahibi kullanıcı ekleyebilir/çıkarabilir');
    }

    const batch = db.batch();

    if (action === 'add') {
      // Plana kullanıcı ekle
      batch.update(db.collection('plans').doc(planId), {
        userIds: admin.firestore.FieldValue.arrayUnion(targetUserId),
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });

      // Hedef kullanıcının planIds listesine ekle
      batch.update(db.collection('users').doc(targetUserId), {
        planIds: admin.firestore.FieldValue.arrayUnion(planId)
      });

      // Hedef kullanıcı için userPlanSummary oluştur
      const targetUserDoc = await db.collection('users').doc(targetUserId).get();
      const targetUserData = targetUserDoc.data();
      const targetUserPlanIds = targetUserData?.planIds || [];
      
      const userPlanSummaryData = {
        archived: false,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        order: targetUserPlanIds.length,
        owner: false,
        ownerId: planData.ownerId,
        pinned: false,
        planId: planId,
        reader: true,
        trashed: false,
        trashedAt: null,
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        userId: targetUserId,
        writer: false,
        userIds: [...planData.userIds, targetUserId]
      };

      batch.set(db.collection('plans').doc(planId).collection('userPlanSummary').doc(targetUserId), userPlanSummaryData);

    } else if (action === 'remove') {
      // Plandan kullanıcı çıkar
      batch.update(db.collection('plans').doc(planId), {
        userIds: admin.firestore.FieldValue.arrayRemove(targetUserId),
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });

      // Hedef kullanıcının planIds listesinden çıkar
      batch.update(db.collection('users').doc(targetUserId), {
        planIds: admin.firestore.FieldValue.arrayRemove(planId)
      });

      // Hedef kullanıcının userPlanSummary'sini sil
      batch.delete(db.collection('plans').doc(planId).collection('userPlanSummary').doc(targetUserId));
    }

    await batch.commit();

    return { success: true, action: action };

  } catch (error) {
    console.error('Kullanıcı yönetimi hatası:', error);
    throw new functions.https.HttpsError('internal', 'Kullanıcı yönetimi başarısız');
  }
});

// 5. Firestore trigger - Plan silindiğinde temizlik
exports.onPlanDelete = functions.firestore
  .document('plans/{planId}')
  .onDelete(async (snap, context) => {
    try {
      const planId = context.params.planId;
      const planData = snap.data();
      const userIds = planData.userIds || [];

      const batch = db.batch();

      // Tüm kullanıcıların planIds listesinden bu planı çıkar
      for (const userId of userIds) {
        batch.update(db.collection('users').doc(userId), {
          planIds: admin.firestore.FieldValue.arrayRemove(planId)
        });

        // userPlanSummary'yi sil
        batch.delete(db.collection('plans').doc(planId).collection('userPlanSummary').doc(userId));
      }

      await batch.commit();
      console.log(`Plan ${planId} silindi ve temizlik tamamlandı`);

    } catch (error) {
      console.error('Plan silme temizlik hatası:', error);
    }
  });

// 6. Firestore trigger - Kullanıcı silindiğinde temizlik
exports.onUserDelete = functions.firestore
  .document('users/{userId}')
  .onDelete(async (snap, context) => {
    try {
      const userId = context.params.userId;
      const userData = snap.data();
      const planIds = userData.planIds || [];

      const batch = db.batch();

      // Kullanıcının dahil olduğu tüm planlardan çıkar
      for (const planId of planIds) {
        batch.update(db.collection('plans').doc(planId), {
          userIds: admin.firestore.FieldValue.arrayRemove(userId)
        });
      }

      // userPlanSummary'yi sil
      batch.delete(db.collection('plans').doc(planId).collection('userPlanSummary').doc(userId));

      await batch.commit();
      console.log(`Kullanıcı ${userId} silindi ve temizlik tamamlandı`);

    } catch (error) {
      console.error('Kullanıcı silme temizlik hatası:', error);
    }
  });

// 7. Toplu order güncelleme (tüm kullanıcı planları için)
exports.bulkUpdateOrders = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }

    const userId = context.auth.uid;

    // Kullanıcının tüm userPlanSummary kayıtlarını al
    const userSummariesQuery = await db.collection('userPlanSummary')
      .where('userId', '==', userId)
      .get();

    const batch = db.batch();

    userSummariesQuery.forEach(doc => {
      const summaryData = doc.data();
      let newOrder = summaryData.order;

      // Mevcut order numarasından base order'ı çıkar
      let baseOrder = summaryData.order;
      if (baseOrder >= 30000) {
        baseOrder = baseOrder - 30000;
      } else if (baseOrder >= 20000) {
        baseOrder = baseOrder - 20000;
      } else if (baseOrder >= 10000) {
        baseOrder = baseOrder - 10000;
      }

      // Yeni order'ı hesapla
      if (summaryData.trashed) {
        newOrder = 30000 + baseOrder;
      } else if (summaryData.archived) {
        newOrder = 20000 + baseOrder;
      } else if (summaryData.pinned) {
        newOrder = 10000 + baseOrder;
      } else {
        newOrder = baseOrder;
      }

      batch.update(doc.ref, {
        order: newOrder,
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });
    });

    await batch.commit();

    return { success: true, updatedCount: userSummariesQuery.size };

  } catch (error) {
    console.error('Toplu order güncelleme hatası:', error);
    throw new functions.https.HttpsError('internal', 'Toplu güncelleme başarısız');
  }
});

// 8. Kategori içinde planları yeniden sıralama (YENİ VE PERFORMANSLI FONKSİYON)
exports.reorderPlansInCategory = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }

    const userId = context.auth.uid;
    // Client'tan sıralanmış plan ID'leri ve hangi kategoriye ait oldukları alınır.
    // category: 'pinned', 'archived', 'trashed', veya 'default'
    const { orderedPlanIds, category } = data;

    if (!orderedPlanIds || !Array.isArray(orderedPlanIds)) {
      throw new functions.https.HttpsError('invalid-argument', 'orderedPlanIds geçerli bir dizi olmalıdır.');
    }

    let stateOffset = 0;
    if (category === 'pinned') stateOffset = ORDER_PINNED;
    else if (category === 'archived') stateOffset = ORDER_ARCHIVED;
    else if (category === 'trashed') stateOffset = ORDER_TRASHED;

    const batch = db.batch();

    // Gelen dizideki sıraya göre her planın order değerini yeniden hesapla.
    orderedPlanIds.forEach((planId, index) => {
      const newOrder = stateOffset + index; // Yeni sıra: Kategori ofseti + dizideki index
      const userPlanSummaryRef = db.collection('plans').doc(planId).collection('userPlanSummary').doc(userId);
      batch.update(userPlanSummaryRef, {
        order: newOrder,
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });
    });

    await batch.commit();
    return { success: true, updatedCount: orderedPlanIds.length };
  } catch (error) {
    console.error('Planları yeniden sıralama hatası:', error);
    throw new functions.https.HttpsError('internal', 'Planlar yeniden sıralanamadı.');
  }
});

exports.onPlanTitleUpdate = functions.firestore
  .document('plans/{planId}')
  .onUpdate(async (change, context) => {
    const beforData = change.before.data();
    const afterData = change.after.data();

    //Eğer başlık değişmemişse, gereksiz yazma işlemi yapmamak için fonksiyondan çık
    if (beforData.title === afterData.title) {
      console.log(`Plan ${context.params.planId}: Başlık Değişmedi`);
      return null;
    }

    console.log(`Plan ${context.params.planId}: Başlık ${beforData.title} => ${afterData.title} olarak değişti. summaryler güncelleniyor...`);

    const planId = context.params.planId;
    const userIds = afterData.userIds || [];
    
    if (!userIds || userIds.length === 0) {
      console.log("planda güncellenecek kullanıcı bulunamadı");
      return null;
    }

    const batch = db.batch();  

    userIds.forEach(userId => {
    const summaryRef = db.collection('plans').doc(planId).collection
      ('userPlanSummary').doc(userId);
      batch.update(summaryRef, {
        title: afterData.title,
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });                      
    });

    await batch.commit();
    console.log(`${userIds.length} adet userPlanSummary başarıyla güncellendi.`);
    return null;
});