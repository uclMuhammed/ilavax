import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/views/home/provider/home_provider.dart';
import 'package:widget/index.dart';
import 'package:core/core.dart';

class PlansCard extends ConsumerWidget {
  final PlanDisplayData data;
  final bool isSelected;
  final VoidCallback? onTap;

  const PlansCard({
    super.key,
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 250,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppConstants.cardBorderRadius),
          border: Border.all(
            color: isSelected ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.primary.withAlpha(30),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          spacing: AppConstants.defaultPadding,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              spacing: AppConstants.smallPadding,
              children: [
                Checkbox(
                  visualDensity: const VisualDensity(
                    vertical: VisualDensity.minimumDensity,
                    horizontal: VisualDensity.minimumDensity,
                  ),
                  shape: OutlinedBorder.lerp(
                    const CircleBorder(),
                    const RoundedRectangleBorder(
                      side: BorderSide.none,
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                    isSelected ? 0 : 0,
                  ),
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  value: false,
                  onChanged: (value) {},
                ),
                Expanded(
                  child: SubHeadingText(
                    text: data.plan.title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    textAlign: TextAlign.start,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Row(
              children: [
                Icon(
                  Icons.drag_indicator_outlined,
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(80),
                ),
                const Spacer(),
                BodyText(
                  text: DateTime(
                    data.plan.createdAt!.year,
                    data.plan.createdAt!.month,
                    data.plan.createdAt!.day,
                  ).toString().replaceRange(10, null, ''),
                ),
              ],
            ),
          ],
        ).smallPadding,
      ),
    );
  }
}
