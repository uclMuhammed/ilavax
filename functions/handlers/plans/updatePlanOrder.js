const functions = require("firebase-functions");
const { admin, db } = require("../../utils/admin");

const {
  ORDER_DEFAULT,
  ORDER_PINNED,
  ORDER_ARCHIVED,
  ORDER_TRASHED,
} = require("../../utils/constants");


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