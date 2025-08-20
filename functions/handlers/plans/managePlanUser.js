const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

const {
  ORDER_DEFAULT,
} = require("../../utils/constants");


// 4. Plana kullanıcı ekleme/çıkarma
exports.managePlanUser = functions.https.onCall(async (data, context) => { // YENİ: Toplu işlem desteği
  try {
    // 1. KİMLİK DOĞRULAMA VE GİRDİ KONTROLÜ
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }
    const currentUserId = context.auth.uid;

    // Gelen veriyi loglayarak hata ayıklamayı kolaylaştır
    console.log('managePlanUser çağrıldı, data:', JSON.stringify(data));

    // DEĞİŞİKLİK: 'planId' yerine 'planIds' (dizi) alıyoruz.
    const { planIds, targetUserEmail, action } = data; // action: 'add' veya 'remove'

    if (!Array.isArray(planIds) || planIds.length === 0) {
      throw new functions.https.HttpsError('invalid-argument', '`planIds` geçerli bir dizi olmalıdır.');
    }
    if (planIds.length > 20) { // Güvenlik ve maliyet için limiti koru
      throw new functions.https.HttpsError('invalid-argument', 'Tek seferde en fazla 20 plan işlenebilir.');
    }
    if (!targetUserEmail || typeof targetUserEmail !== 'string') {
      throw new functions.https.HttpsError('invalid-argument', 'Geçerli bir targetUserEmail sağlanmalıdır.');
    }
    if (action !== 'add' && action !== 'remove') {
      throw new functions.https.HttpsError('invalid-argument', '`action` "add" veya "remove" olmalıdır.');
    }

    // 2. HEDEF KULLANICIYI BİR KEZ BUL
    const usersQuery = await db.collection('users').where('email', '==', targetUserEmail).limit(1).get();
    if (usersQuery.empty) {
      throw new functions.https.HttpsError('not-found', `Eklenmek istenen kullanıcı (${targetUserEmail}) bulunamadı.`);
    }
    const targetUserDoc = usersQuery.docs[0];
    const targetUserId = targetUserDoc.id;
    const targetUserRef = targetUserDoc.ref;
    const targetUserData = targetUserDoc.data();

    // GÜVENLİK ÖNLEMİ: Dizideki geçersiz (null, undefined, boş) ID'leri filtrele
    const validPlanIds = planIds.filter(id => typeof id === 'string' && id.length > 0);

    if (validPlanIds.length !== planIds.length) {
      console.warn(`Geçersiz ID'ler filtrelendi. Gelen: ${planIds.length}, Geçerli: ${validPlanIds.length}`);
    }

    if (validPlanIds.length === 0) {
      throw new functions.https.HttpsError('invalid-argument', 'Gönderilen plan listesinde geçerli bir plan ID bulunamadı.');
    }

    // 3. TÜM PLANLARI VERİMLİ BİR ŞEKİLDE ÇEK
    const planRefs = validPlanIds.map(id => db.collection('plans').doc(id));
    const planDocs = await db.getAll(...planRefs);

    // 4. PLANLARI DOĞRULA VE TOPLU İŞLEMİ HAZIRLA
    const batch = db.batch();
    const validPlans = []; // İşlem yapılacak geçerli planlar

    for (const planDoc of planDocs) {
      if (!planDoc.exists) {
        console.warn(`Plan ${planDoc.id} bulunamadı, atlanıyor.`);
        continue;
      }

      const planData = planDoc.data();
      if (planData.ownerId !== currentUserId) {
        throw new functions.https.HttpsError('permission-denied', `Planlardan birinin (${planDoc.id}) sahibi değilsiniz. İşlem iptal edildi.`);
      }

      if (action === 'add') {
        if (targetUserId === currentUserId) {
          console.warn(`Plan sahibi (${targetUserId}) plana (${planDoc.id}) eklenemez, atlanıyor.`);
          continue;
        }
        if (planData.userIds && planData.userIds.includes(targetUserId)) {
          console.warn(`Kullanıcı (${targetUserId}) zaten planda (${planDoc.id}), atlanıyor.`);
          continue;
        }
      } else { // action === 'remove'
        if (targetUserId === planData.ownerId) {
          console.warn(`Plan sahibi (${targetUserId}) plandan (${planDoc.id}) çıkarılamaz, atlanıyor.`);
          continue;
        }
        if (!planData.userIds || !planData.userIds.includes(targetUserId)) {
          console.warn(`Kullanıcı (${targetUserId}) planda (${planDoc.id}) değil, atlanıyor.`);
          continue;
        }
      }
      validPlans.push(planDoc);
    }

    if (validPlans.length === 0) {
      console.log("İşlem yapılacak geçerli plan bulunamadı.");
      return { success: true, message: 'İşlem yapılacak geçerli plan bulunamadı.', processedCount: 0, skippedCount: planIds.length };
    }

    // 5. TOPLU YAZMA İŞLEMLERİNİ GERÇEKLEŞTİR
    const newPhotoURL = targetUserData.photoURL || null;
    
    for (const [index, planDoc] of validPlans.entries()) {
      const planRef = planDoc.ref;
      const planData = planDoc.data();

      if (action === 'add') {
        const allUserIds = [...planData.userIds, targetUserId];
        const allPhotoURLs = { ...planData.userPhotoURLs, [targetUserId]: newPhotoURL };

        batch.update(planRef, {
          userIds: admin.firestore.FieldValue.arrayUnion(targetUserId),
          [`userPhotoURLs.${targetUserId}`]: newPhotoURL,
          updatedAt: admin.firestore.FieldValue.serverTimestamp()
        });

        const newSummaryRef = planRef.collection('userPlanSummary').doc(targetUserId);
        batch.set(newSummaryRef, {
          id: targetUserId,
          title: planData.title,
          ownerId: planData.ownerId,
          userId: targetUserId,
          planId: planDoc.id,
          userIds: allUserIds,
          userPhotoURLs: allPhotoURLs,
          tags: [],
          owner: false, writer: true, reader: true,
          pinned: false, archived: false, trashed: false,
          order: ORDER_DEFAULT + (targetUserData.planCount || 0) + index,
          createdAt: admin.firestore.FieldValue.serverTimestamp(),
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          trashedAt: null
        });

        for (const existingUserId of planData.userIds) {
          const summaryToUpdateRef = planRef.collection('userPlanSummary').doc(existingUserId);
          batch.update(summaryToUpdateRef, {
            userIds: allUserIds,
            userPhotoURLs: allPhotoURLs,
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
        }
      } else { // action === 'remove'
        batch.update(planRef, {
          userIds: admin.firestore.FieldValue.arrayRemove(targetUserId),
          [`userPhotoURLs.${targetUserId}`]: admin.firestore.FieldValue.delete(),
          updatedAt: admin.firestore.FieldValue.serverTimestamp()
        });

        batch.delete(planRef.collection('userPlanSummary').doc(targetUserId));

        const remainingUserIds = (planData.userIds || []).filter(id => id !== targetUserId);
        for (const remainingUserId of remainingUserIds) {
          const summaryToUpdateRef = planRef.collection('userPlanSummary').doc(remainingUserId);
          batch.update(summaryToUpdateRef, {
            userIds: admin.firestore.FieldValue.arrayRemove(targetUserId),
            [`userPhotoURLs.${targetUserId}`]: admin.firestore.FieldValue.delete(),
            updatedAt: admin.firestore.FieldValue.serverTimestamp(),
          });
        }
      }
    }

    // 6. HEDEF KULLANICININ PROFİLİNİ GÜNCELLE
    const successfulPlanIds = validPlans.map(p => p.id);
    if (action === 'add') {
      batch.update(targetUserRef, {
        planIds: admin.firestore.FieldValue.arrayUnion(...successfulPlanIds),
        planCount: admin.firestore.FieldValue.increment(successfulPlanIds.length)
      });
    } else { // action === 'remove'
      batch.update(targetUserRef, {
        planIds: admin.firestore.FieldValue.arrayRemove(...successfulPlanIds),
        planCount: admin.firestore.FieldValue.increment(-successfulPlanIds.length)
      });
    }

    // 7. TOPLU İŞLEMİ GÖNDER
    await batch.commit();

    return { 
      success: true, 
      action: action, 
      processedCount: successfulPlanIds.length,
      skippedCount: planIds.length - successfulPlanIds.length,
      targetUser: { email: targetUserEmail, uid: targetUserId }
    };

  } catch (error) {
    console.error('Kullanıcı yönetimi hatası:', error);
    if (error instanceof functions.https.HttpsError) {
      throw error;
    }
    throw new functions.https.HttpsError('internal', 'Kullanıcı yönetimi başarısız oldu.');
  }
});