part of 'home.dart';

mixin HomeMixin on ConsumerState<Home> {
  final addMemberEmail = TextEditingController(text: 'uclmuhammed1@gmail.com');
  final showInfo = StateProvider<bool>((ref) => false);
  final _inviteFormKey = GlobalKey<FormState>();
  final isLoading = StateProvider<bool>((ref) => false);

  void listenInvite() {
    ref.listen(
      plansRepoProvider,
      (p, n) {
        n.whenOrNull(
          managePlanUser: (loading, error, success, data) {
            if (loading == true) {
              ref.read(isLoading.notifier).state = true;
            } else if (error != null) {
              ref.read(isLoading.notifier).state = false;
              showISnackBar(context, message: error.message ?? '', type: AlertType.error);
              context.pop();
            } else if (success == true) {
              ref.read(isLoading.notifier).state = false;
              showISnackBar(context, message: 'Davet Başarılı.', type: AlertType.success);
              context.pop();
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
        'pinned': !p.pinned, // toggle mantığı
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
        return Consumer(builder: (context, ref, child) {
          final isInfoVisible = ref.watch(showInfo);
          return Form(
            key: _inviteFormKey,
            child: AlertDialog(
              contentPadding: context.edgeZero,
              titlePadding: context.edgeZero,
              iconPadding: context.edgeZero,
              iconColor: context.transparent,
              icon: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      ref.read(showInfo.notifier).state = !ref.read(showInfo.notifier).state;
                    },
                    icon: Icon(Icons.info, color: Theme.of(context).colorScheme.secondary),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () => context.pop(),
                    icon: Icon(Icons.close, color: Theme.of(context).colorScheme.onSurface),
                  )
                ],
              ),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                spacing: AppConstants.defaultPadding,
                children: <Widget>[
                  if (isInfoVisible)
                    BodyText(
                      text: '🔵 Boş kutucuğa arkadaşınızın emailini girerek davet edebilirsiniz.',
                      color: context.secondaryColor,
                    ).horizontalSmallPadding,
                  MyTextFomField(
                    controller: addMemberEmail,
                    prefixIcon: Icons.email,
                    onFieldSubmitted: (value) => _handlePlanMember(
                      ref.watch(HomeProvider.selectedPlansProvider).toList(),
                      addMemberEmail.text,
                      AddOrRemoveMember.add,
                    ),
                    validator: (value) => value!.emailValidator(),
                  ),
                  MyButton(
                    enabled: !ref.watch(isLoading),
                    child: ref.watch(isLoading)
                        ? const CircularProgressIndicator()
                        : const BodyText(text: AppConstants.buttonInvite),
                    onPressed: () => _handlePlanMember(
                      ref.watch(HomeProvider.selectedPlansProvider).toList(),
                      addMemberEmail.text,
                      AddOrRemoveMember.add,
                    ),
                  ),
                ],
              ).smallPadding,
            ),
          );
        });
      },
    );
  }

  void _handlePlanMember(List<UserPlanSummary> plans, String userEmail, AddOrRemoveMember addOrRemoveMember) async {
    final userId = ref.watch(firebaseAuthProvider).currentUser?.uid;
    if (userId == null) return;
    if (_inviteFormKey.currentState!.validate()) {
      try {
        if (plans.isNotEmpty) {
          for (final summary in plans) {
            await ref
                .read(plansRepoProvider.notifier)
                .managePlanUser(summary.planId, userEmail, addOrRemoveMember.value);
          }
        }
      } catch (e) {
        DevLog.error(e.toString(), 'ManagePlanUser Function');
        showISnackBar(context, message: e.toString(), type: AlertType.error);
      }
    }
    ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
  }
}
