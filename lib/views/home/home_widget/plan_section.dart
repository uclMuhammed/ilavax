import 'dart:math' as math;

import 'package:animated_reorderable_list/animated_reorderable_list.dart';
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
      {super.key, required this.selectedPlans, required this.selectionMode, required this.filter, required this.title});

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
    double gridHeight = HomeProvider.gridHeight(ref.watch(HomeProvider.gridCount), plans.length, context);
    int gridCount = ref.watch(HomeProvider.gridCount);

    return SliverToBoxAdapter(
      child: SizedBox(
        height: gridHeight,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BodyText(text: widget.title).smallPadding,
            Expanded(
              child: AnimatedReorderableGridView<PlansCard>(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppConstants.smallPadding),
                items: plans.map((p) {
                  return PlansCard(
                    key: ValueKey(p.planId),
                    data: p,
                    isSelected: widget.selectionMode,
                    onTap: () {},
                  );
                }).toList(),
                itemBuilder: (context, index) {
                  final p = plans[index];
                  final isSelected = widget.selectedPlans.where((element) => element.planId == p.planId).isNotEmpty;
                  return PlansCard(
                    key: ValueKey(p.planId),
                    data: p,
                    isSelected: isSelected,
                    onTap: () {
                      if (ref.watch(HomeProvider.selectedPlansProvider.notifier).state.isNotEmpty) {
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
                            borderRadius: BorderRadius.circular(AppConstants.largeBorderRadius),
                            child: child,
                          ),
                        ),
                      );
                    },
                    child: child,
                  );
                },
                onReorder: (oldIndex, newIndex) => HomeReorderFunctions.handleReorder(plans, oldIndex, newIndex, ref),
                onReorderStart: (start) {
                  if (ref.watch(HomeProvider.selectedPlansProvider.notifier).state.isEmpty == true) {
                    HomeReorderFunctions.toggleSelection(plans[start], ref);
                  }
                },
                isSameItem: (PlansCard a, PlansCard b) => a.key == b.key,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var asyncPage = ref.watch(planStreamProvider(HomeProvider.filter));

    return asyncPage.when(
      data: data,
      error: error,
      loading: loading,
    );
  }
}
