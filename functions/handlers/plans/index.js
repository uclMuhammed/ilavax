// Bu dosya, "plans" ile ilgili tüm fonksiyonları tek bir yerden toplar ve dışa aktarır.
// Buradaki yollar, bu dosyanın bulunduğu klasöre göredir.

const createEmptyPlan = require('./createEmptyPlan');
const updatePlanOrder = require('./updatePlanOrder');
const syncUserPlanIds = require('./syncUserPlanIds');
const managePlanUser = require('./managePlanUser');
const handlePlanAction = require('./handlePlanAction');
const updatePlanTags = require('./updatePlanTags');
// onPlanTitleUpdate bir trigger olduğu için bu dosyadan kaldırıldı.
// O, triggers/firestore.js içinde doğru yerdedir.

// Tüm fonksiyonları tek bir obje altında birleştirip dışa aktaralım.
module.exports = {
  ...createEmptyPlan,
  ...updatePlanOrder,
  ...syncUserPlanIds,
  ...managePlanUser,
  ...handlePlanAction,
  ...updatePlanTags,
};