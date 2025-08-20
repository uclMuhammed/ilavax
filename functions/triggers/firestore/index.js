const onPlanTitleUpdate = require('./planTitleUpdate');
const planDeleteCleanup = require('./planDeleteCleanup');
const onUserDelete = require('./onUserDelete');
const onUserProfileUpdate = require('./userProfileUpdate');

module.exports = {
  ...onPlanTitleUpdate,
  ...planDeleteCleanup,
  ...onUserDelete,
  ...onUserProfileUpdate,
};