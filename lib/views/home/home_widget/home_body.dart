import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/providers/home_provider.dart';
import 'package:ilavax/views/home/home_widget/plan_section.dart';

class HomeBody extends ConsumerStatefulWidget {
  final PlanFilter filter;
  final Set<UserPlanSummary> selectedPlans;
  final bool selectionMode;
  const HomeBody({
    super.key,
    required this.selectedPlans,
    required this.filter,
    required this.selectionMode,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomeBodyState();
}

class _HomeBodyState extends ConsumerState<HomeBody> {
  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        if (widget.filter == PlanFilter.all) ...[
          SliverPadding(
            padding: ref
                    .watch(HomeProvider.selectedTagsProvider.notifier)
                    .state
                    .isNotEmpty
                ? context.edgeZero
                : EdgeInsets.only(
                    top: widget.selectedPlans.isEmpty
                        ? MediaQuery.of(context).padding.top +
                            AppConstants.smallPadding
                        : AppConstants.defaultPadding,
                  ),
            sliver: PlanSection(
              title: ' 📌 Sabit Planlar',
              filter: PlanFilter
                  .pinned, // Sabitlenmiş planları göstermek için filtreyi PlanFilter.pinned olarak değiştirildi.
              selectionMode: widget.selectionMode,
              selectedPlans: widget.selectedPlans,
            ),
          ),
          PlanSection(
            title: ' 📋 Tüm Planlar',
            filter: widget.filter,
            selectedPlans: widget.selectedPlans,
            selectionMode: widget.selectionMode,
          ),
        ],
        if (widget.filter == PlanFilter.archived) ...[
          SliverPadding(
            padding: ref
                    .watch(HomeProvider.selectedTagsProvider.notifier)
                    .state
                    .isNotEmpty
                ? context.edgeZero
                : EdgeInsets.only(
                    top: widget.selectedPlans.isEmpty
                        ? MediaQuery.of(context).padding.top +
                            AppConstants.smallPadding
                        : AppConstants.defaultPadding,
                  ),
            sliver: PlanSection(
              title: ' 📦 Arşivlenmiş Planlar',
              filter: widget.filter,
              selectionMode: widget.selectionMode,
              selectedPlans: widget.selectedPlans,
            ),
          ),
        ],
        if (widget.filter == PlanFilter.trashed) ...[
          SliverPadding(
            padding: ref
                    .watch(HomeProvider.selectedTagsProvider.notifier)
                    .state
                    .isNotEmpty
                ? context.edgeZero
                : EdgeInsets.only(
                    top: widget.selectedPlans.isEmpty
                        ? MediaQuery.of(context).padding.top +
                            AppConstants.smallPadding
                        : AppConstants.defaultPadding,
                  ),
            sliver: PlanSection(
              title: ' 🗑️ Silinmiş Planlar',
              filter: widget.filter,
              selectionMode: widget.selectionMode,
              selectedPlans: widget.selectedPlans,
            ),
          ),
        ],
      ],
    );
  }
}
