import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/views/home/home_widget/drawer.dart';
import 'package:ilavax/views/home/home_widget/home_app_bar.dart';
import 'package:ilavax/views/home/home_widget/home_body.dart';
import 'package:ilavax/views/home/home_widget/home_selection_bar.dart';
import 'package:core/core.dart';
import 'package:ilavax/views/home/home_widget/invite_member_dialog.dart';
import 'package:widget/widget.dart';

import '../../model/selection_bar_model.dart';
import '../../providers/home_provider.dart';

part 'home_mixin.dart';

final isHomeLoading = StateProvider<bool>((ref) => false);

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

    setupActionListeners();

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
          HomeProvider.filter = PlanFilter.all;
          context.push(Routes.plansDetail.value, extra: plan);
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          HomeSelectionBar(
            selectedPlans: selectedPlans,
            selectionMode: selectionMode,
            selectionBarModel: getSelectionBarItems(selectedPlans),
            selectionPopupMenuModel: getSelectionPopupMenuItems(selectedPlans),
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
