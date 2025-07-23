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

// YENİ HALİ: onUserProfileUpdate
exports.onUserProfileUpdate = functions.firestore
  .document('users/{userId}')
  .onUpdate(async (change, context) => {
    const beforeData = change.before.data();
    const afterData = change.after.data();
    const userId = context.params.userId;

    // Sadece photoURL değiştiyse devam et.
    if (beforeData.photoURL === afterData.photoURL) {
      console.log(`Kullanıcı ${userId}: photoURL değişmedi, işlem atlanıyor.`);
      return null;
    }

    console.log(`Kullanıcı ${userId}: photoURL güncellendi. userPlanSummary belgeleri senkronize ediliyor...`);
    const newPhotoURL = afterData.photoURL;

    // collectionGroup kullanarak kullanıcının dahil olduğu TÜM userPlanSummary belgelerini sorgula
    // Bu, tek bir sorgu maliyeti ve daha az gecikme anlamına gelir.
    const summarySnapshot = await db.collectionGroup('userPlanSummary')
      .where('userIds', 'array-contains', userId) // Bu kullanıcının dahil olduğu tüm planları bulur
      .get();

    if (summarySnapshot.empty) {
      console.log(`Kullanıcı ${userId} herhangi bir userPlanSummary belgesine dahil değil.`);
      return null;
    }

    const batch = db.batch();
    const updatedPlanIds = new Set(); // Sadece bir kez planRef güncellemek için

    summarySnapshot.forEach(doc => {
      const planId = doc.data().planId; // summary belgesindeki planId alanından alıyoruz

      // userPlanSummary belgesini güncelle
      batch.update(doc.ref, {
        [`userPhotoURLs.${userId}`]: newPhotoURL,
        'updatedAt': admin.firestore.FieldValue.serverTimestamp()
      });

      // İlgili ana plans belgesini de güncelle (her plan için sadece bir kez)
      if (!updatedPlanIds.has(planId)) {
        const planRef = db.collection('plans').doc(planId);
        batch.update(planRef, {
          [`userPhotoURLs.${userId}`]: newPhotoURL
        });
        updatedPlanIds.add(planId);
      }
    });

    await batch.commit();
    console.log(`Kullanıcı ${userId} için ${summarySnapshot.size} userPlanSummary belgesi ve ${updatedPlanIds.size} ana plan belgesi güncellendi.`);
    return null;
  });
  
// 2. Plan durumunu ve sırasını güncelleme (GÜVENİLİRLİK VE PERFORMANS İÇİN YENİDEN YAZILDI)
exports.updatePlanOrder = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }

    const userId = context.auth.uid;
    const { planStates } = data;

    if (!Array.isArray(planStates) || planStates.length === 0) {
      throw new functions.https.HttpsError('invalid-argument', '`planStates` geçerli bir dizi olmalıdır.');
    }
    if (planStates.length > 100) {
      throw new functions.https.HttpsError('invalid-argument', 'Tek seferde en fazla 100 plan güncellenebilir.');
    }

    const batch = db.batch();

    // Planları kategorilere ayır
    const pinnedList = [];
    const archivedList = [];
    const trashedList = [];
    const defaultList = [];

    for (const item of planStates) {
      const { planId, pinned, archived, trashed } = item;
      if (!planId) continue;

      const trueCount = [pinned, archived, trashed].filter(Boolean).length;
      if (trueCount > 1) {
        throw new functions.https.HttpsError('invalid-argument', `Plan ${planId} için yalnızca bir durum true olabilir.`);
      }

      if (trashed) trashedList.push(planId);
      else if (archived) archivedList.push(planId);
      else if (pinned) pinnedList.push(planId);
      else defaultList.push(planId);
    }

    // Her grup için sırayı bul ve batch güncellemesi yap
    const processGroup = async (planIds, state, baseOffset, upperBound) => {
      if (planIds.length === 0) return;

      let query = db.collectionGroup('userPlanSummary')
        .where('userId', '==', userId)
        .where('order', '>=', baseOffset);
      if (upperBound) query = query.where('order', '<', upperBound);

      const lastSnapshot = await query.orderBy('order', 'desc').limit(1).get();
      let startOrder = lastSnapshot.empty ? baseOffset : lastSnapshot.docs[0].data().order + 1;

      for (let i = 0; i < planIds.length; i++) {
        const ref = db.collection('plans').doc(planIds[i]).collection('userPlanSummary').doc(userId);
        const order = startOrder + i;
        const updateData = {
          pinned: state.pinned || false,
          archived: state.archived || false,
          trashed: state.trashed || false,
          trashedAt: state.trashed ? admin.firestore.FieldValue.serverTimestamp() : null,
          order,
          updatedAt: admin.firestore.FieldValue.serverTimestamp()
        };
        batch.update(ref, updateData);
      }
    };

    // Grupları işle
    await processGroup(pinnedList, { pinned: true, archived: false, trashed: false }, ORDER_PINNED, ORDER_ARCHIVED);
    await processGroup(archivedList, { pinned: false, archived: true, trashed: false }, ORDER_ARCHIVED, ORDER_TRASHED);
    await processGroup(trashedList, { pinned: false, archived: false, trashed: true }, ORDER_TRASHED, undefined);
    await processGroup(defaultList, { pinned: false, archived: false, trashed: false }, ORDER_DEFAULT, ORDER_PINNED);

    await batch.commit();
    return { success: true };

  } catch (error) {
    console.error('Toplu order güncelleme hatası:', error);
    if (error instanceof functions.https.HttpsError) {
      throw error;
    }
    throw new functions.https.HttpsError('internal', 'Toplu order güncellenemedi');
  }
});

// Alternatif syncUserPlanIds (daha az denormalizasyon hedefliyorsa)
exports.syncUserPlanIds = functions.https.onCall(async (data, context) => {
  // ... (doğrulama kodları)
  const userId = context.auth.uid;

  // Kullanıcının tüm userPlanSummary belgelerini al
  const userSummariesSnapshot = await db.collectionGroup('userPlanSummary')
    .where('userId', '==', userId)
    .get();

  const userPlanIds = [];
  userSummariesSnapshot.forEach(doc => {
    userPlanIds.push(doc.data().planId); // summary belgesindeki planId'yi kullan
  });

  // Kullanıcının planIds listesini güncelle
  await db.collection('users').doc(userId).update({
    planIds: userPlanIds,
    // planCount zaten managePlanUser ve createEmptyPlan'de güncelleniyor.
    // Burada tekrar güncellemeye gerek yok.
  });

  return { success: true, planIds: userPlanIds };
});

// 4. Plana kullanıcı ekleme/çıkarma
exports.managePlanUser = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Kullanıcı giriş yapmalı');
    }

    // DEĞİŞİKLİK: targetUserId yerine targetUserEmail alıyoruz.
    const { planId, targetUserEmail, action } = data; // action: 'add' veya 'remove'
    const currentUserId = context.auth.uid;

    // Plan sahibi kontrolü
    const planRef = db.collection('plans').doc(planId);
    const planDoc = await planRef.get();
    if (!planDoc.exists) {
      throw new functions.https.HttpsError('not-found', 'Plan bulunamadı');
    }

    const planData = planDoc.data();
    if (planData.ownerId !== currentUserId) {
      throw new functions.https.HttpsError('permission-denied', 'Sadece plan sahibi kullanıcı ekleyebilir/çıkarabilir');
    }

    // --- YENİ LOGIC: Kullanıcıyı email ile bulma ---
    if (!targetUserEmail || typeof targetUserEmail !== 'string') {
      throw new functions.https.HttpsError('invalid-argument', 'Geçerli bir targetUserEmail sağlanmalıdır.');
    }

    const usersQuery = await db.collection('users').where('email', '==', targetUserEmail).limit(1).get();

    if (usersQuery.empty) {
      throw new functions.https.HttpsError('not-found', `Eklenmek istenen kullanıcı (${targetUserEmail}) bulunamadı.`);
    }

    const targetUserDoc = usersQuery.docs[0];
    const targetUserId = targetUserDoc.id; // Hedef kullanıcının ID'sini buradan alıyoruz.
    const targetUserRef = targetUserDoc.ref; // Döküman referansını da alıyoruz.
    // --- YENİ LOGIC SONU ---

    const batch = db.batch();

    if (action === 'add') {
      // --- YENİ GÜVENLİK KONTROLLERİ ---
      // 1. Plan sahibi kendini ekleyemez (zaten planda).
      if (targetUserId === currentUserId) {
        throw new functions.https.HttpsError(
            'invalid-argument', 'Plan sahibi zaten planın bir parçasıdır ve tekrar eklenemez.');
      }
      // 2. Kullanıcı zaten planda var mı? Varsa hata fırlat.
      // Bu kontrol, gereksiz yazma işlemlerini ve maliyetleri önler.
      if (planData.userIds && planData.userIds.includes(targetUserId)) {
        throw new functions.https.HttpsError('already-exists', 'Bu kullanıcı zaten plana eklenmiş.');
      }

      const targetUserData = targetUserDoc.data();
      const newPhotoURL = targetUserData.photoURL || null;

      // Diğer tüm kullanıcıların summary'lerini de güncelle (yeni kullanıcıyı ekle)
      const allUserIds = [...planData.userIds, targetUserId];
      const allPhotoURLs = { ...planData.userPhotoURLs, [targetUserId]: newPhotoURL };

      // Plana kullanıcı ekle
      batch.update(planRef, {
        userIds: admin.firestore.FieldValue.arrayUnion(targetUserId),
        [`userPhotoURLs.${targetUserId}`]: newPhotoURL,
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });

      // Hedef kullanıcının planIds listesine ekle
      batch.update(targetUserRef, {
        planIds: admin.firestore.FieldValue.arrayUnion(planId),
        planCount: admin.firestore.FieldValue.increment(1)
      });

      // Hedef kullanıcı için userPlanSummary oluştur
      const newSummaryRef = planRef.collection('userPlanSummary').doc(targetUserId);
      let userPlanSummaryData = {
        id: targetUserId,
        title: planData.title,
        ownerId: planData.ownerId,
        userId: targetUserId,
        planId: planId,
        userIds: allUserIds,
        userPhotoURLs: allPhotoURLs,
        owner: false,
        writer: true, // Varsayılan olarak yazma izni verilebilir
        reader: true,
        pinned: false,
        archived: false,
        trashed: false,
        order: ORDER_DEFAULT + (targetUserData.planCount || 0),
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        trashedAt: null

      };
      batch.set(newSummaryRef, userPlanSummaryData);

      // Mevcut kullanıcıların summary'lerini güncelle
      for (const existingUserId of planData.userIds) {
        const summaryToUpdateRef = planRef.collection('userPlanSummary').doc(existingUserId);
        batch.update(summaryToUpdateRef, {
          userIds: allUserIds,
          userPhotoURLs: allPhotoURLs,
          updatedAt: admin.firestore.FieldValue.serverTimestamp(),
        });
      }

    } else if (action === 'remove') {
      // --- YENİ GÜVENLİK KONTROLLERİ ---
      // 1. Plan sahibi plandan çıkarılamaz.
      if (targetUserId === planData.ownerId) {
        throw new functions.https.HttpsError('permission-denied', 'Plan sahibi plandan çıkarılamaz.');
      }
      // 2. Kullanıcı planda yoksa, gereksiz işlem yapma (idempotency).
      if (!planData.userIds || !planData.userIds.includes(targetUserId)) {
        console.log(`Kullanıcı (${targetUserId}) planda bulunamadı, çıkarma işlemi atlanıyor.`);
        return { success: true, message: 'Kullanıcı zaten planda değil.' };
      }

      // Plandan kullanıcı çıkar
      batch.update(planRef, {
        userIds: admin.firestore.FieldValue.arrayRemove(targetUserId),
        [`userPhotoURLs.${targetUserId}`]: admin.firestore.FieldValue.delete(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp()
      });

      // Hedef kullanıcının planIds listesinden çıkar
      batch.update(targetUserRef, {
        planIds: admin.firestore.FieldValue.arrayRemove(planId),
        planCount: admin.firestore.FieldValue.increment(-1)
      });

      // Hedef kullanıcının userPlanSummary'sini sil
      const summaryToDeleteRef = planRef.collection('userPlanSummary').doc(targetUserId);
      batch.delete(summaryToDeleteRef);

      // Kalan kullanıcıların summary'lerini güncelle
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

    await batch.commit();

    return { success: true, action: action, targetUser: targetUserDoc.data() };

  } catch (error) {
    console.error('Kullanıcı yönetimi hatası:', error);
    throw new functions.https.HttpsError('internal', 'Kullanıcı yönetimi başarısız');
  }
});


// 5. Bir plandan ayrılma veya planı kalıcı olarak silme (YENİ ÇAĞIRILABİLİR FONKSİYON)
// Örneğin "Kalıcı Olarak Sil" veya "Plandan Ayrıl" butonuna basıldığında.
exports.handlePlanAction = functions.https.onCall(async (data, context) => {
  try {
    if (!context.auth) {
      throw new functions.https.HttpsError('unauthenticated', 'Bu işlemi yapmak için giriş yapmalısınız.');
    }
    const userId = context.auth.uid; // İşlemi yapan kullanıcı
    const { planIds } = data; // Artık bir dizi bekliyoruz: ['planId1', 'planId2', ...]

    if (!Array.isArray(planIds) || planIds.length === 0) {
      throw new functions.https.HttpsError('invalid-argument', '`planIds` geçerli bir dizi olmalıdır.');
    }
    
    // Güvenlik ve kaynak kullanımı için bir limit eklemek iyi bir pratiktir.
    if (planIds.length > 50) {
        throw new functions.https.HttpsError('invalid-argument', 'Tek seferde en fazla 50 plan işlenebilir.');
    }

    // 1. Verimli veri çekme: Tüm plan dökümanlarını tek seferde al.
    const planRefs = planIds.map(id => db.collection('plans').doc(id));
    const planDocs = await db.getAll(...planRefs);

    // 2. Tek bir toplu işlem (batch) oluştur.
    const batch = db.batch();
    const userRef = db.collection('users').doc(userId);

    let deletedCount = 0;
    let leftCount = 0;
    let notFoundCount = 0;
    const plansToLeaveIds = []; // Kullanıcının ayrılacağı planların ID'leri

    // 3. Alınan her plan dökümanı için döngüye gir.
    for (const planDoc of planDocs) {
      if (!planDoc.exists) {
        console.log(`Plan ${planDoc.id} mevcut değil. İşlem atlanıyor.`);
        notFoundCount++;
        continue;
      }

      const planData = planDoc.data();
      const planRef = planDoc.ref; // Dökümanın kendi referansını kullan

      // Senaryo 1: Çağıran kullanıcı planın SAHİBİ. Planı kalıcı olarak siler.
      if (planData.ownerId === userId) {
        console.log(`Sahip ${userId}, planı (${planDoc.id}) kalıcı olarak siliyor.`);
        
        // Alt koleksiyonları silmek için referansları al.
        // NOT: Bu kısım, her plan için ek okuma işlemi gerektirir. 
        // Çok büyük alt koleksiyonlar için farklı bir strateji (örn. zamanlanmış fonksiyon) düşünülebilir.
        const blocSnapshot = await planRef.collection('bloc').get();
        blocSnapshot.forEach(doc => batch.delete(doc.ref));
        
        const summarySnapshot = await planRef.collection('userPlanSummary').get();
        summarySnapshot.forEach(doc => batch.delete(doc.ref));

        // Ana plan dökümanını sil. Bu, 'onPlanDeleteCleanup' trigger'ını tetikleyecektir.
        batch.delete(planRef);
        deletedCount++;
      } 
      // Senaryo 2: Çağıran kullanıcı SAHİP DEĞİL. Sadece plandan ayrılır.
      else {
        // Kullanıcının planda olup olmadığını kontrol et
        if (!planData.userIds || !planData.userIds.includes(userId)) {
            console.log(`Katılımcı ${userId}, planda (${planDoc.id}) zaten yok. İşlem atlanıyor.`);
            continue;
        }

        console.log(`Katılımcı ${userId}, plandan (${planDoc.id}) ayrılıyor.`);
        
        // a. Ana plandaki 'userIds' ve 'userPhotoURLs' verilerinden kullanıcıyı kaldır.
        batch.update(planRef, {
            userIds: admin.firestore.FieldValue.arrayRemove(userId),
            [`userPhotoURLs.${userId}`]: admin.firestore.FieldValue.delete(),
            updatedAt: admin.firestore.FieldValue.serverTimestamp()
        });

        // b. Kullanıcının kendi 'users' dökümanından planId'yi kaldırmak için listeye ekle.
        plansToLeaveIds.push(planDoc.id);

        // c. Kullanıcının bu plana ait 'userPlanSummary' dökümanını sil.
        batch.delete(planRef.collection('userPlanSummary').doc(userId));

        // d. Fan-out: Diğer tüm katılımcıların userPlanSummary'lerini de güncelle (ayrılan kullanıcıyı kaldır).
        const otherUserIds = (planData.userIds || []).filter(id => id !== userId);
        for (const otherUserId of otherUserIds) {
          const otherSummaryRef = planRef.collection('userPlanSummary').doc(otherUserId);
          batch.update(otherSummaryRef, {
            userIds: admin.firestore.FieldValue.arrayRemove(userId),
            [`userPhotoURLs.${userId}`]: admin.firestore.FieldValue.delete(),
            updatedAt: admin.firestore.FieldValue.serverTimestamp()
          });
        }
        leftCount++;
      }
    }

    // 4. Kullanıcının kendi profilini tek seferde güncelle (ayrıldığı tüm planlar için).
    if (plansToLeaveIds.length > 0) {
        batch.update(userRef, {
            planIds: admin.firestore.FieldValue.arrayRemove(...plansToLeaveIds),
            planCount: admin.firestore.FieldValue.increment(-plansToLeaveIds.length)
        });
    }

    // 5. Tüm işlemleri tek seferde Firestore'a gönder.
    await batch.commit();

    console.log(`Toplu işlem tamamlandı. Silinen: ${deletedCount}, Ayrılan: ${leftCount}, Bulunamayan: ${notFoundCount}`);
    return { 
      success: true, 
      deletedCount,
      leftCount,
      notFoundCount
    };

  } catch (error) {
    console.error('Toplu plan işlem hatası:', error);
    if (error instanceof functions.https.HttpsError) {
      throw error;
    }
    throw new functions.https.HttpsError('internal', 'Plan işlemleri gerçekleştirilemedi.');
  }
});

// 6. Firestore trigger - Plan SAHİBİ tarafından kalıcı olarak silindiğinde temizlik yapar (YENİ)
exports.onPlanDeleteCleanup = functions.firestore
  .document('plans/{planId}')
  .onDelete(async (snap, context) => {
    try {
      const planId = context.params.planId;
      const deletedPlan = snap.data();
      const userIds = deletedPlan.userIds || [];

      if (userIds.length === 0) {
        console.log(`Plan ${planId} silindi, temizlenecek kullanıcı yok.`);
        return null;
      }

      console.log(`Plan ${planId} silindi. ${userIds.length} katılımcı için temizlik başlıyor.`);
      const batch = db.batch();

      // Not: `userPlanSummary` alt koleksiyonu, ana döküman silindiğinde otomatik olarak silinir.
      // Bu yüzden sadece `users` koleksiyonunu güncellememiz yeterli.

      for (const userId of userIds) {
        const userRef = db.collection('users').doc(userId);
        batch.update(userRef, {
          planIds: admin.firestore.FieldValue.arrayRemove(planId),
          planCount: admin.firestore.FieldValue.increment(-1)
        });
      }

      await batch.commit();
      console.log(`Plan ${planId} silindi ve ${userIds.length} kullanıcının 'users' kaydı temizlendi.`);
      return null;
    } catch (error) {
      console.error(`Plan ${context.params.planId} silinirken temizlik hatası:`, error);
      return null;
    }
  });

// 7. Firestore trigger - Kullanıcı silindiğinde temizlik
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