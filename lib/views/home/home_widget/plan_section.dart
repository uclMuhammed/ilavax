import 'dart:math' as math;

import 'package:animated_reorderable_list/animated_reorderable_list.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widget/widget.dart';

import '../provider/home_provider.dart';
import 'plans_card.dart';

class PlanSection extends ConsumerStatefulWidget {
  final Set<UserPlanSummary> selectedPlans;
  final bool isSelected;
  final PlanFilter filter;
  final String title;
  const PlanSection(
      {super.key, required this.selectedPlans, required this.isSelected, required this.filter, required this.title});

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
    DevLog.debug('plans: $plans', 'PlanSection => ${widget.filter}');

    return SliverToBoxAdapter(
      child: SizedBox(
        height: HomeProvider.gridHeight(plans.length, context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BodyText(text: widget.title).smallPadding,
            Expanded(
              child: AnimatedReorderableGridView<PlansCard>(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppConstants.smallPadding),
                items: plans.map((p) {
                  return PlansCard(
                    key: ValueKey(p.planId),
                    data: p,
                    isSelected: widget.isSelected,
                    onTap: () {},
                  );
                }).toList(),
                itemBuilder: (context, index) {
                  final p = plans[index];
                  final isSelected = widget.selectedPlans.contains(p);
                  return PlansCard(
                    key: ValueKey(p.planId),
                    data: p,
                    isSelected: isSelected,
                    onTap: () {
                      if (ref.watch(HomeProvider.selectedPlansProvider.notifier).state.isNotEmpty) {
                        HomeReorderFunctions.toggleSelection(p, ref);
                      } else {
                        context.push(Routes.plansDetail.name, extra: p);
                      }
                    },
                  );
                },
                enableSwap: true,
                sliverGridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                proxyDecorator: (child, index, animation) {
                  return AnimatedBuilder(
                    animation: animation,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: animation.value * math.pi / 16,
                        child: Transform.scale(
                          scale: 1.05,
                          child: Material(
                            elevation: 10,
                            borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
                            child: child,
                          ),
                        ),
                      );
                    },
                    child: child,
                  );
                },
                onReorder: (oldIndex, newIndex) =>
                    HomeReorderFunctions.handleReorder(plans, oldIndex, newIndex, widget.filter, ref, context),
                onReorderStart: (start) {
                  if (ref.watch(HomeProvider.selectedPlansProvider.notifier).state.isEmpty == true) {
                    HomeReorderFunctions.toggleSelection(plans[start], ref);
                  }
                  var deneme = 2 * math.pow(2, 30);
                  DevLog.debug('deneme sayısı: $deneme', 'deneme sayısı: $deneme');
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
    final plans = ref.watch(HomeProvider.plansProvider(widget.filter));
    return plans.when(data: data, error: error, loading: loading);
  }
}
