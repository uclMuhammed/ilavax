const getTags = require('./getTags');
const manageTag = require('./manageTag');
const updateTagsOrder = require('./updateTagsOrder');

module.exports = {
    ...getTags,
    ...manageTag,
    ...updateTagsOrder,
};