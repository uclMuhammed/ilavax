// HANDLERS (İstemciden çağrılan fonksiyonlar)
const planHandlers = require('./handlers/plans/index'); // Artık plans/index.js'i işaret ediyor
const tagHandlers = require('./handlers/tags/index');   // Artık tags/index.js'i işaret ediyor
const blocHandlers = require('./handlers/bloc');

// TRIGGERS (Arka planda çalışan tetikleyiciler)
const firestoreTriggers = require('./triggers/firestore/index');
const storageTriggers = require('./triggers/storage');
const pubsubTriggers = require('./triggers/pubsub');

module.exports = {
  ...planHandlers,
  ...tagHandlers,
  ...blocHandlers,
  ...firestoreTriggers,
  ...storageTriggers,
  ...pubsubTriggers,
};