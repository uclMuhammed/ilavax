const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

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

    // PERFORMANS VE GÜVENİLİRLİK İYİLEŞTİRMESİ:
    // Silme işlemleri için alt koleksiyonları okuma görevlerini bu dizide toplayıp
    // paralel olarak çalıştıracağız. Bu, fonksiyonu daha hızlı ve verimli hale getirir.
    const deletionTasks = [];

    let deletedCount = 0;
    let leftCount = 0;
    let notFoundCount = 0;
    const plansToLeaveIds = []; // Kullanıcının aktif olarak ayrılacağı planların ID'leri
    const plansNotFoundIds = []; // Bulunamayan ve kullanıcı profilden temizlenmesi gereken plan ID'4

    // 3. Alınan her plan dökümanı için döngüye gir.
    for (const planDoc of planDocs) {
      if (!planDoc.exists) {
        console.log(`Plan ${planDoc.id} mevcut değil. Kullanıcı profilinden referans temizlenecek.`);
        notFoundCount++;
        plansNotFoundIds.push(planDoc.id);
        continue;
      }

      const planData = planDoc.data();
      const planRef = planDoc.ref; // Dökümanın kendi referansını kullan

      // Senaryo 1: Çağıran kullanıcı planın SAHİBİ. Planı kalıcı olarak siler.
      if (planData.ownerId === userId) {
        console.log(`Sahip ${userId}, planı (${planDoc.id}) kalıcı olarak siliyor. Alt koleksiyonlar taranıyor...`);

        // Bir görevi (task) diziye ekliyoruz. Bu görev, alt koleksiyonları okur
        // ve bulduğu dökümanları silinmek üzere batch'e ekler.
        deletionTasks.push(async () => {
            const summarySnapshot = await planRef.collection("userPlanSummary").get();
            if (!summarySnapshot.empty) {
                console.log(`-> ${planDoc.id}: ${summarySnapshot.size} adet 'userPlanSummary' silinmek üzere batch'e eklendi.`);
                summarySnapshot.docs.forEach((doc) => batch.delete(doc.ref));
            }

            const blocSnapshot = await planRef.collection("bloc").get();
            if (!blocSnapshot.empty) {
                console.log(`-> ${planDoc.id}: ${blocSnapshot.size} adet 'bloc' silinmek üzere batch'e eklendi.`);
                blocSnapshot.docs.forEach((doc) => batch.delete(doc.ref));
            }

            // Ana plan dökümanını sil. Bu, 'onPlanDeleteCleanup' trigger'ını tetikleyerek
            // tüm kullanıcıların profillerinden bu planın referansını temizleyecektir.
            batch.delete(planRef);
            deletedCount++;
        });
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

    // Toplanan tüm silme görevlerini paralel olarak çalıştır.
    // Bu, tüm okuma işlemlerinin bitmesini ve batch'in doldurulmasını sağlar.
    await Promise.all(deletionTasks.map(task => task()));

    // 4. Kullanıcının kendi profilini tek seferde güncelle.
    const allIdsToRemove = [...plansToLeaveIds, ...plansNotFoundIds];
    if (allIdsToRemove.length > 0) {
        const userUpdateData = {
            planIds: admin.firestore.FieldValue.arrayRemove(...allIdsToRemove)
        };
        // Sadece kullanıcının aktif olarak ayrıldığı planlar için sayacı azalt.
        // Bulunamayanlar zaten silinmiş ve onPlanDeleteCleanup tarafından sayacı azaltılmış varsayılır.
        if (plansToLeaveIds.length > 0) {
            userUpdateData.planCount = admin.firestore.FieldValue.increment(-plansToLeaveIds.length);
        }
        batch.update(userRef, userUpdateData);
    }

    // 5. Tüm işlemleri tek seferde Firestore'a gönder.
    await batch.commit();

    console.log(`Toplu işlem tamamlandı. Silinen: ${deletedCount}, Ayrılan: ${leftCount}, Bulunamayan/Temizlenen: ${notFoundCount}`);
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
