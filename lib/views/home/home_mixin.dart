part of 'home.dart';

mixin HomeMixin on ConsumerState<Home> {
  final addMemberEmail = TextEditingController(text: 'uclmuhammed1@gmail.com');
  final showInfo = StateProvider<bool>((ref) => false);

  void setupActionListeners() {
    ref.listen(
      plansRepoProvider,
      (p, n) {
        n.whenOrNull(
          managePlanUser: (loading, error, success, data) {
            ref.read(isHomeLoading.notifier).state = loading;
            if (error != null) {
              showISnackBar(context, message: error.message ?? '', type: AlertType.error);
              if (context.canPop()) context.pop();
            } else if (success == true) {
              showISnackBar(context, message: 'Davet Başarılı', type: AlertType.success);
              if (context.canPop()) context.pop();
            }
          },
          delete: (isLoading, error, isSuccess, data) {
            ref.read(isHomeLoading.notifier).state = isLoading;
            if (error != null) {
              showISnackBar(context, message: error.message ?? '', type: AlertType.error);
            } else if (isSuccess == true) {
              showISnackBar(context, message: 'Silme İşlemi Başarılı', type: AlertType.success);
            }
          },
          update: (isLoading, isError, isSuccess, data) {
            ref.read(isHomeLoading.notifier).state = isLoading;
            if (isError != null) {
              showISnackBar(context, message: isError.message ?? '', type: AlertType.error);
            }
          },
        );
      },
    );
  }

  Future<Map<String, dynamic>?> _createPlans() async {
    return await ref.read(plansRepoProvider.notifier).create();
  }

  void _togglePinnedButton(List<UserPlanSummary> plans) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null || plans.isEmpty) return;

    final planStates = plans.map((p) {
      return {
        'planId': p.planId,
        'pinned': !p.pinned,
        'archived': false,
        'trashed': false,
      };
    }).toList();

    await ref.read(plansRepoProvider.notifier).updatePlanOrder(
          planStates: planStates,
        );

    ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
  }

  void _toggleArchivedButton(List<UserPlanSummary> plans) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null || plans.isEmpty) return;

    final planStates = plans.map((p) {
      return {
        'planId': p.planId,
        'pinned': false,
        'archived': !p.archived,
        'trashed': false,
      };
    }).toList();

    await ref.read(plansRepoProvider.notifier).updatePlanOrder(
          planStates: planStates,
        );

    ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
  }

  void _toggleTrashedButton(List<UserPlanSummary> plans) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null || plans.isEmpty) return;

    final planStates = plans.map((p) {
      return {
        'planId': p.planId,
        'pinned': false,
        'archived': false,
        'trashed': !p.trashed,
      };
    }).toList();

    await ref.read(plansRepoProvider.notifier).updatePlanOrder(
          planStates: planStates,
        );

    ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
  }

  void _handleDeleteOrLeave(List<String> plans) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null) return;

    try {
      if (plans.isNotEmpty) {
        await ref.read(plansRepoProvider.notifier).deleteOrLeave(plans);
      }
    } catch (e) {
      DevLog.error(e.toString(), 'DeleteOrLeve Function');
    }

    ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
  }

  void _inviteMember() {
    showDialog(
      context: context,
      builder: (context) {
        return InviteMember(
          onInvite: (value) {
            _handlePlanMember(
              ref.read(HomeProvider.selectedPlansProvider).toList(),
              value,
              AddOrRemoveMember.add,
            );
          },
        );
      },
    );
  }

  List<SelectionBarModel> getSelectionBarItems(Set<UserPlanSummary> selectedPlans) {
    final plans = selectedPlans.toList();
    switch (HomeProvider.filter) {
      case PlanFilter.archived:
        return [
          SelectionBarModel(
            icon: Icons.unarchive,
            tooltip: 'Arşivden Çıkar',
            onTap: () => _toggleArchivedButton(plans),
          ),
          SelectionBarModel(
            icon: Icons.notification_add_rounded,
            tooltip: 'Alarm Kur',
            onTap: () {},
          ),
          SelectionBarModel(
            icon: Icons.label,
            tooltip: 'Etiketle',
            onTap: () => context.pushNamed(Routes.tags.name),
          ),
        ];
      case PlanFilter.trashed:
        return [
          SelectionBarModel(
            icon: Icons.restore_from_trash,
            tooltip: 'Geri Al',
            onTap: () => _toggleTrashedButton(plans),
          ),
        ];
      case PlanFilter.all:
      default:
        final isPinned = plans.isNotEmpty ? plans.first.pinned : false;
        return [
          SelectionBarModel(
              icon: isPinned ? Icons.push_pin : Icons.push_pin_outlined,
              tooltip: isPinned ? 'Sabitlemeyi Kaldır' : 'Sabitle',
              onTap: () => _togglePinnedButton(plans)),
          SelectionBarModel(
            icon: Icons.notification_add_rounded,
            tooltip: 'Alarm Kur',
            onTap: () {},
          ),
          SelectionBarModel(
            icon: Icons.label,
            tooltip: 'Etiketle',
            onTap: () => context.pushNamed(Routes.tags.name, extra: plans),
          ),
        ];
    }
  }

  List<SelectionPopupMenuModel> getSelectionPopupMenuItems(Set<UserPlanSummary> selectedPlans) {
    final plans = selectedPlans.toList();
    switch (HomeProvider.filter) {
      case PlanFilter.archived:
        return [
          SelectionPopupMenuModel(name: 'Davet Et', icon: Icons.person_add, onTap: _inviteMember),
          SelectionPopupMenuModel(
            name: 'Çöpe At',
            icon: Icons.delete,
            onTap: () => _toggleTrashedButton(plans),
          ),
        ];
      case PlanFilter.trashed:
        return [
          SelectionPopupMenuModel(
              name: 'Kalıcı Olarak Sil',
              icon: Icons.delete_forever,
              onTap: () => _handleDeleteOrLeave(plans.map((p) => p.planId).toList())),
        ];
      case PlanFilter.all:
      default:
        return [
          SelectionPopupMenuModel(name: 'Davet Et', icon: Icons.person_add, onTap: _inviteMember),
          SelectionPopupMenuModel(
            name: 'Arşivle',
            icon: Icons.archive,
            onTap: () => _toggleArchivedButton(plans),
          ),
          SelectionPopupMenuModel(
            name: 'Çöpe At',
            icon: Icons.delete,
            onTap: () => _toggleTrashedButton(plans),
          ),
        ];
    }
  }

  void _handlePlanMember(List<UserPlanSummary> plans, String userEmail, AddOrRemoveMember addOrRemoveMember) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;

    if (userId != null) {
      final ids = plans
          .map((p) => p.planId)
          .where((id) => id.isNotEmpty) // id'nin null veya boş olmadığını kontrol et
          .toList();
      DevLog.info('$ids', '_handlePlanMember ids');
      try {
        if (plans.isNotEmpty) {
          await ref.read(plansRepoProvider.notifier).managePlanUser(
                ids,
                userEmail,
                addOrRemoveMember.value,
              );
        }
      } catch (e) {
        DevLog.error(e.toString(), 'ManagePlanUser Function');
        showISnackBar(context, message: e.toString(), type: AlertType.error);
      }
    }
  }
}
