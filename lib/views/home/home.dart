import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/views/home/home_widget/drawer.dart';
import 'package:ilavax/views/home/home_widget/home_app_bar.dart';
import 'package:ilavax/views/home/home_widget/home_body.dart';
import 'package:ilavax/views/home/home_widget/home_selection_bar.dart';
import 'package:core/core.dart';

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
    final isSelected = selectedPlans.isNotEmpty;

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
          context.push(Routes.plansDetail.path, extra: plan);
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          HomeSelectionBar(
            selectedPlans: selectedPlans,
            isSelected: isSelected,
            selectionBarModel: [
              if (HomeProvider.filter == PlanFilter.all) ...[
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
              ],
            ],
            selectionPopupMenuModel: [
              SelectionPopupMenuModel(
                name: 'Çalışan Ekle',
                icon: Icons.person_add,
                onTap: () {},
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
            ],
          ),
          Expanded(
            child: HomeBody(
              filter: HomeProvider.filter,
              isSelected: isSelected,
              selectedPlans: selectedPlans,
            ),
          ),
        ],
      ),
    );
  }
}
