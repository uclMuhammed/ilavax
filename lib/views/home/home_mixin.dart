part of 'home.dart';

mixin HomeMixin on ConsumerState<Home> {
  Future<Map<String, dynamic>?> _createPlans() async {
    return await ref.read(plansRepoProvider.notifier).create();
  }

  void _togglePinnedButton(List<PlanDisplayData> plans) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null) return;

    try {
      DevLog.debug('Toggling pinned state for ${plans.length} plans', 'HomeMixin');

      if (plans.isNotEmpty) {
        for (final summary in plans) {
          DevLog.debug('Toggling pinned state for plan: ${summary.plan.id}', 'HomeMixin');
          await ref.read(plansRepoProvider.notifier).updatePlanOrder(
                planId: summary.plan.id,
                pinned: !summary.summary.pinned,
                archived: false,
                trashed: false,
              );
          DevLog.debug('Pinned state for plan ${summary.plan.id} toggled to ${!summary.summary.pinned}', 'HomeMixin');
        }
      }
      DevLog.debug('Pinned state toggled successfully', 'HomeMixin');
      ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
    } catch (e, s) {
      DevLog.error('Error toggling pinned state: ', 'HomeMixin', error: e.toString(), stackTrace: s);
    }
  }

  void _toggleArchivedButton(List<PlanDisplayData> plans) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null) return;

    if (plans.isNotEmpty) {
      for (final summary in plans) {
        await ref.read(plansRepoProvider.notifier).updatePlanOrder(
              planId: summary.plan.id,
              pinned: false,
              archived: !summary.summary.archived,
              trashed: false,
            );
      }
    }

    ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
  }

  void _toggleTrashedButton(List<PlanDisplayData> plans) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null) return;

    if (plans.isNotEmpty) {
      for (final summary in plans) {
        await ref.read(plansRepoProvider.notifier).updatePlanOrder(
              planId: summary.plan.id,
              pinned: false,
              archived: false,
              trashed: !summary.summary.trashed,
            );
      }
    }

    ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
  }
}
