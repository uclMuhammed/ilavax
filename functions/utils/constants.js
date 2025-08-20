// Çakışma riskini ortadan kaldırmak için ofsetleri çok daha büyük sayılarla değiştiriyoruz.
const ORDER_DEFAULT = 1 * Math.pow(2, 30);
const ORDER_PINNED = 2 * Math.pow(2, 30);
const ORDER_ARCHIVED = 3 * Math.pow(2, 30);
const ORDER_TRASHED = 4 * Math.pow(2, 30);

module.exports = {
  ORDER_DEFAULT,
  ORDER_PINNED,
  ORDER_ARCHIVED,
  ORDER_TRASHED,
};

