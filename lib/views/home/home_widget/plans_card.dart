import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget/index.dart';
import 'package:core/core.dart';

class PlansCard extends ConsumerWidget {
  final UserPlanSummary data;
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
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).colorScheme.primary
                : Theme.of(context).colorScheme.onSurface.withAlpha(150),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Theme.of(context).colorScheme.primary.withAlpha(150),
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
                SubHeadingText(
                  text: data.title,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  textAlign: TextAlign.start,
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              height: AppConstants.defaultPadding * 2,
              child: Stack(
                children: List.generate(data.userPhotoURLs.length, (index) {
                  final url = data.userPhotoURLs.values.toList();
                  final reversedIndex = data.userPhotoURLs.length - 1 - index;
                  return Positioned(
                    left: reversedIndex * (AppConstants.defaultPadding * 1.2),
                    child: CircleAvatar(
                      radius: context.appHeight * 0.02,
                      backgroundImage: NetworkImage(url[reversedIndex]),
                    ),
                  );
                }),
              ),
            ),
            Row(
              children: [
                Icon(
                  Icons.drag_indicator_outlined,
                  color: Theme.of(context).colorScheme.onSurface.withAlpha(150),
                ),
                const Spacer(),
                BodyText(
                  text: DateTime(
                    data.createdAt.year,
                    data.createdAt.month,
                    data.createdAt.day,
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
