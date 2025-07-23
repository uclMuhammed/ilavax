import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/views/home/home_widget/drawer.dart';
import 'package:ilavax/views/home/home_widget/home_app_bar.dart';
import 'package:ilavax/views/home/home_widget/home_body.dart';
import 'package:ilavax/views/home/home_widget/home_selection_bar.dart';
import 'package:core/core.dart';
import 'package:widget/widget.dart';

import '../../model/selection_bar_model.dart';
import 'provider/home_provider.dart';

part 'home_mixin.dart';

class Home extends ConsumerStatefulWidget {
  const Home({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeState();
}

class _HomeState extends ConsumerState<Home> with HomeMixin {
  @override
  Widget build(BuildContext context) {
    final selectedPlans = ref.watch(HomeProvider.selectedPlansProvider);
    final selectionMode = selectedPlans.isNotEmpty;

    final selectionBarListAll = <SelectionBarModel>[
      SelectionBarModel(
        icon: Icons.push_pin,
        tooltip: 'Sabitle',
        onTap: () => _togglePinnedButton(selectedPlans.toList()),
      ),
      SelectionBarModel(
        icon: Icons.notification_add_rounded,
        tooltip: 'Alarm Kur',
        onTap: () {},
      ),
      SelectionBarModel(
        icon: Icons.label,
        tooltip: 'Etiketle',
        onTap: () {},
      ),
    ];

    final selectionBarListArchived = <SelectionBarModel>[
      SelectionBarModel(
        icon: Icons.unarchive,
        tooltip: 'Arşivden Çıkar',
        onTap: () => _toggleArchivedButton(
          selectedPlans.toList(),
        ),
      ),
      SelectionBarModel(
        icon: Icons.notification_add_rounded,
        tooltip: 'Alarm Kur',
        onTap: () {},
      ),
      SelectionBarModel(
        icon: Icons.label,
        tooltip: 'Etiketle',
        onTap: () {},
      ),
    ];
    final selectionBarListTrashed = <SelectionBarModel>[
      SelectionBarModel(
        icon: Icons.delete_sweep,
        tooltip: 'Geri AL',
        onTap: () => _toggleTrashedButton(selectedPlans.toList()),
      ),
    ];

    final selectionPopupMenuListAll = <SelectionPopupMenuModel>[
      SelectionPopupMenuModel(
        name: 'Davet Et',
        icon: Icons.person_add,
        onTap: _inviteMember,
      ),
      SelectionPopupMenuModel(
        name: 'Arşivle',
        icon: Icons.archive,
        onTap: () => _toggleArchivedButton(selectedPlans.toList()),
      ),
      SelectionPopupMenuModel(
        name: 'Çöpe At',
        icon: Icons.delete,
        onTap: () => _toggleTrashedButton(selectedPlans.toList()),
      ),
    ];
    final selectionPopupMenuListArchived = <SelectionPopupMenuModel>[
      SelectionPopupMenuModel(
        name: 'Çalışan Ekle',
        icon: Icons.person_add,
        onTap: () {},
      ),
      SelectionPopupMenuModel(
        name: 'Çöpe At',
        icon: Icons.delete,
        onTap: () => _toggleTrashedButton(selectedPlans.toList()),
      ),
    ];
    final selectionPopupMenuListTrashed = <SelectionPopupMenuModel>[
      SelectionPopupMenuModel(
        name: 'Temizle',
        icon: Icons.delete_forever,
        onTap: () {
          DevLog.info('${selectedPlans.map((p) => p.planId).toList()}}', 'deleteOrleave');
          _handleDeleteOrLeave(selectedPlans.map((p) => p.planId).toList());
        },
      ),
    ];
    listenInvite();

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight + AppConstants.smallPadding),
        child: HomeAppBar(),
      ),
      drawer: const HomeDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          final plan = _createPlans();
          context.push(Routes.plansDetail.value, extra: plan);
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          HomeSelectionBar(
            selectedPlans: selectedPlans,
            selectionMode: selectionMode,
            selectionBarModel: [
              if (HomeProvider.filter == PlanFilter.all) ...[
                ...selectionBarListAll,
              ] else if (HomeProvider.filter == PlanFilter.archived) ...[
                ...selectionBarListArchived,
              ] else if (HomeProvider.filter == PlanFilter.trashed) ...[
                ...selectionBarListTrashed,
              ],
            ],
            selectionPopupMenuModel: [
              if (HomeProvider.filter == PlanFilter.all) ...[
                ...selectionPopupMenuListAll,
              ] else if (HomeProvider.filter == PlanFilter.archived) ...[
                ...selectionPopupMenuListArchived,
              ] else if (HomeProvider.filter == PlanFilter.trashed) ...[
                ...selectionPopupMenuListTrashed,
              ],
            ],
          ),
          Expanded(
            child: HomeBody(
              selectedPlans: selectedPlans,
              filter: HomeProvider.filter,
              selectionMode: selectionMode,
            ),
          ),
        ],
      ),
    );
  }
}
