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
import 'home_widget/tag_selection_dialog.dart';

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
        preferredSize:
            Size.fromHeight(kToolbarHeight + AppConstants.smallPadding),
        child: HomeAppBar(),
      ),
      drawer: const HomeDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final plan = await _createPlans();
          context.push(Routes.plansDetail.value, extra: plan);
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeSelectionBar(
            selectedPlans: selectedPlans,
            selectionMode: selectionMode,
            selectionBarModel: getSelectionBarItems(selectedPlans),
          ),
          if (ref.watch(HomeProvider.selectedTagsProvider).isNotEmpty) ...[
            if (selectedPlans.isEmpty) ...[
              const SizedBox(
                height: kToolbarHeight + AppConstants.defaultPadding * 2,
              ),
            ],
            Wrap(
              children: [
                // Display selected tags as chips
                ...ref.watch(HomeProvider.selectedTagsProvider).map((tag) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Chip(
                      label: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.label,
                              color: tag.color.toColor(), size: 16),
                          const SizedBox(width: 4),
                          DescriptionText(
                            text: tag.name,
                            color: tag.color.toColor(),
                          ),
                        ],
                      ),
                      backgroundColor: context.transparent,
                      side: BorderSide(
                        color: tag.color.toColor(),
                        width: 2,
                      ),
                      onDeleted: () {
                        // Remove the tag from the selected tags when 'X' is pressed
                        HomeReorderFunctions.toggleTagSelection(tag, ref);
                      },
                      deleteIcon: Icon(Icons.close, color: context.errorColor),
                      labelStyle: TextStyle(color: context.primaryColor),
                    ),
                  );
                }),
              ],
            ).smallPadding,
          ],
          Expanded(
            child: HomeBody(
              selectedPlans: selectedPlans,
              filter: ref.watch(HomeProvider.filter),
              selectionMode: selectionMode,
            ),
          ),
        ],
      ),
    );
  }
}
