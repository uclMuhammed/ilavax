import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/views/home/home_widget/plan_section.dart';
import '../provider/home_provider.dart';

class HomeBody extends ConsumerStatefulWidget {
  final PlanFilter filter;
  final Set<UserPlanSummary> selectedPlans;
  final bool isSelected;
  const HomeBody({
    super.key,
    required this.selectedPlans,
    required this.filter,
    required this.isSelected,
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
            padding: EdgeInsets.only(
              top: widget.selectedPlans.isEmpty
                  ? MediaQuery.of(context).padding.top + AppConstants.smallPadding
                  : AppConstants.defaultPadding,
            ),
            sliver: PlanSection(
              title: ' 📌 Sabit Planlar',
              filter: PlanFilter.pinned,
              isSelected: widget.isSelected,
              selectedPlans: widget.selectedPlans,
            ),
          ),
          PlanSection(
            title: ' 📋 Tüm Planlar',
            filter: widget.filter,
            selectedPlans: widget.selectedPlans,
            isSelected: widget.isSelected,
          ),
        ],
        if (widget.filter == PlanFilter.archived) ...[
          SliverPadding(
            padding: EdgeInsets.only(
              top: widget.selectedPlans.isEmpty
                  ? MediaQuery.of(context).padding.top + AppConstants.smallPadding
                  : AppConstants.defaultPadding,
            ),
            sliver: PlanSection(
              title: ' 📦 Arşivlenmiş Planlar',
              filter: widget.filter,
              isSelected: widget.isSelected,
              selectedPlans: widget.selectedPlans,
            ),
          ),
        ],
        if (widget.filter == PlanFilter.trashed) ...[
          SliverPadding(
            padding: EdgeInsets.only(
              top: widget.selectedPlans.isEmpty
                  ? MediaQuery.of(context).padding.top + AppConstants.smallPadding
                  : AppConstants.defaultPadding,
            ),
            sliver: PlanSection(
              title: ' 🗑️ Silinmiş Planlar',
              filter: widget.filter,
              isSelected: widget.isSelected,
              selectedPlans: widget.selectedPlans,
            ),
          ),
        ],
      ],
    );
  }
}
