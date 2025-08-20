import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:core/core.dart';
import 'package:widget/index.dart';

import '../../../model/selection_bar_model.dart';
import '../../../providers/home_provider.dart';

class HomeSelectionBar extends ConsumerWidget {
  final Set<UserPlanSummary> selectedPlans;
  final bool selectionMode;
  final List<SelectionBarModel> selectionBarModel;
  final List<SelectionPopupMenuModel> selectionPopupMenuModel;
  const HomeSelectionBar({
    super.key,
    required this.selectedPlans,
    required this.selectionMode,
    required this.selectionBarModel,
    required this.selectionPopupMenuModel,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ClipRRect(
      child: AnimatedAlign(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        alignment: Alignment.topCenter,
        heightFactor: selectionMode ? 1.0 : 0.0,
        child: AnimatedContainer(
          height: MediaQuery.of(context).padding.top + kToolbarHeight,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          transform: Matrix4.translationValues(0, selectionMode ? 0 : -60, 0),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(AppConstants.smallPadding),
              bottomRight: Radius.circular(AppConstants.smallPadding),
            ),
            border: Border(
              bottom: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                spacing: AppConstants.smallPadding / 2,
                children: [
                  IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
                    },
                    tooltip: 'Seçimi temizle',
                  ).scale(
                    scale: selectionMode ? 1 : 0,
                    curve: Curves.easeInBack,
                    duration: const Duration(milliseconds: 100),
                  ),
                  BodyText(text: selectedPlans.length.toString()).scale(
                    scale: selectionMode ? 1 : 0,
                    curve: Curves.easeInBack,
                    duration: const Duration(milliseconds: 100),
                  ),
                  const Spacer(),
                  ...selectionBarModel.map(
                    (e) {
                      return IconButton(
                        visualDensity: const VisualDensity(
                          horizontal: VisualDensity.minimumDensity,
                          vertical: VisualDensity.minimumDensity,
                        ),
                        icon: Icon(e.icon),
                        onPressed: e.onTap,
                        tooltip: e.tooltip,
                      );
                    },
                  ),
                  PopupMenuButton(itemBuilder: (context) {
                    return selectionPopupMenuModel.map((e) {
                      return PopupMenuItem(
                        onTap: e.onTap,
                        child: Row(
                          children: [
                            Icon(e.icon),
                            const SizedBox(width: AppConstants.defaultPadding),
                            Text(e.name),
                          ],
                        ),
                      );
                    }).toList();
                  }),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
