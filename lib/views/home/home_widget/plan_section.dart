import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widget/widget.dart';

import '../../../providers/home_provider.dart';
import 'plans_card.dart';

class PlanSection extends ConsumerStatefulWidget {
  final Set<UserPlanSummary> selectedPlans;
  final bool selectionMode;
  final PlanFilter filter;
  final String title;
  const PlanSection(
      {super.key,
      required this.selectedPlans,
      required this.selectionMode,
      required this.filter,
      required this.title});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PlanSectionState();
}

class _PlanSectionState extends ConsumerState<PlanSection> {
  Widget loading() => const SliverToBoxAdapter(
        child: Center(
          child: CircularProgressIndicator(),
        ),
      );

  Widget error(Object error, StackTrace? stackTrace) => SliverToBoxAdapter(
        child: Center(
          child: Text(
            error.toString(),
          ),
        ),
      );

  Widget data(List<UserPlanSummary> plans) {
    // Watch the search query and selected tags from the providers.
    final searchQuery =
        ref.watch(HomeProvider.searchQueryProvider).toLowerCase();
    final selectedTags = ref.watch(HomeProvider.selectedTagsProvider);

    List<UserPlanSummary> currentPlans = plans;

    // Apply search filter first
    if (searchQuery.isNotEmpty) {
      currentPlans = currentPlans.where((plan) {
        return plan.title.toLowerCase().contains(searchQuery);
      }).toList();
    }

    // Apply tag filter if tags are selected
    if (selectedTags.isNotEmpty) {
      currentPlans = currentPlans.where((plan) {
        // A plan is included if it has at least one of the selected tags
        return plan.tags.any((planTagId) =>
            selectedTags.any((selectedTag) => selectedTag.id == planTagId));
      }).toList();
    }
    final filteredPlans = currentPlans;

    if (filteredPlans.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BodyText(text: widget.title).smallPadding,
          ReorderableStaggeredView<UserPlanSummary>(
            crossAxisCount: ref.watch(HomeProvider.gridCount),
            items: filteredPlans,
            onItemLongPress: (context, item) {
              if (!widget.selectionMode) {
                HomeReorderFunctions.toggleSelection(item, ref);
              }
            },
            itemBuilder: (context, item) {
              return PlansCard(
                data: item,
                isSelected: widget.selectedPlans.contains(item),
                onTap: () {
                  if (ref.read(HomeProvider.selectedPlansProvider).isNotEmpty) {
                    HomeReorderFunctions.toggleSelection(item, ref);
                  } else {
                    context.push(Routes.plansDetail.value, extra: item);
                  }
                },
              );
            },
            onReorder: (reorderedItems) {
              HomeReorderFunctions.handleReorder(reorderedItems, ref);
            },
          )
          /*
            AnimatedReorderableGridView<UserPlanSummary>(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(AppConstants.smallPadding),
              items: filteredPlans,
              itemBuilder: (context, index) {
                if (index >= filteredPlans.length) {
                  return SizedBox.shrink(key: UniqueKey());
                }
                final p = filteredPlans[index];
                final isSelected = widget.selectedPlans
                    .where((element) => element.planId == p.planId)
                    .isNotEmpty;
                return PlansCard(
                  key: ValueKey(p.planId),
                  data: p,
                  isSelected: isSelected,
                  onTap: () {
                    if (ref
                        .read(HomeProvider.selectedPlansProvider)
                        .isNotEmpty) {
                      HomeReorderFunctions.toggleSelection(p, ref);
                    } else {
                      context.push(Routes.plansDetail.value, extra: p);
                    }
                  },
                );
              },
              enableSwap: true,
              sliverGridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridCount,
                crossAxisSpacing: context.appWidth * 0.03,
                mainAxisSpacing: context.appWidth * 0.03,
                mainAxisExtent: context.appHeight * 0.2,
              ),
              proxyDecorator: (child, index, animation) {
                return AnimatedBuilder(
                  animation: animation,
                  builder: (context, child) {
                    return Transform.rotate(
                      angle: animation.value * math.pi / 16,
                      child: Transform.scale(
                        scale: 1.075,
                        child: Material(
                          elevation: 10,
                          borderRadius: BorderRadius.circular(
                              AppConstants.largeBorderRadius),
                          child: child,
                        ),
                      ),
                    );
                  },
                  child: child,
                );
              },
              onReorder: (oldIndex, newIndex) =>
                  HomeReorderFunctions.handleReorder(
                      filteredPlans, oldIndex, newIndex, ref),
              onReorderStart: (start) {
                if (ref.read(HomeProvider.selectedPlansProvider).isEmpty) {
                  HomeReorderFunctions.toggleSelection(
                      filteredPlans[start], ref);
                }
              },
              isSameItem: (UserPlanSummary a, UserPlanSummary b) =>
                  a.id == b.id,
            ),
            */
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var asyncPage = ref.watch(planStreamProvider(widget.filter));

    return asyncPage.when(
      data: data,
      error: error,
      loading: loading,
    );
  }
}
