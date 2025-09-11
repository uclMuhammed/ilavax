import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/providers/home_provider.dart';
import 'package:ilavax/providers/tags_provider.dart';
import 'package:widget/index.dart';
import 'package:core/core.dart';

class PlansCard extends ConsumerWidget {
  final UserPlanSummary data;
  final Set<TagsModel>? tag;
  final bool isSelected;
  final VoidCallback? onTap;

  const PlansCard({
    super.key,
    required this.data,
    required this.isSelected,
    required this.onTap,
    this.tag,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the stream of all tags.
    final allTagsAsync = ref.watch(tagStreamProvider);
    ref.watch(HomeProvider.gridCount);

    // When the stream has data, filter it to get only the tags relevant to this plan.
    final List<TagsModel> planTags = allTagsAsync.when(
      data: (allTags) =>
          allTags.where((tagModel) => data.tags.contains(tagModel.id)).toList(),
      loading: () => [], // Return empty list while loading
      error: (e, s) => [], // Return empty list on error
    );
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
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.smallPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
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
                    value: isSelected,
                    onChanged: (value) {
                      HomeReorderFunctions.toggleSelection(data, ref);
                    },
                  ),
                  const SizedBox(width: AppConstants.smallPadding),
                  Expanded(
                    child: SubHeadingText(
                      text: data.title,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      textAlign: TextAlign.start,
                    ),
                  ),
                ],
              ),
              if (planTags.isNotEmpty) ...[
                Wrap(
                  spacing: AppConstants.smallPadding / 2,
                  runSpacing: AppConstants.smallPadding / 2,
                  children: planTags
                      .map(
                        (e) => Chip(
                          padding: EdgeInsets.zero,
                          labelPadding: const EdgeInsets.symmetric(
                              horizontal: AppConstants.smallPadding),
                          label: DescriptionText(
                            text: e.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          backgroundColor: context.transparent,
                          side:
                              BorderSide(color: e.color.toColor(), width: 1.5),
                          labelStyle: TextStyle(
                            color: e.color.toColor(),
                          ),
                        ),
                      )
                      .take(10)
                      .toList(),
                ),
              ] else ...[
                const SizedBox(height: AppConstants.largePadding * 2),
              ],
              Row(
                children: [
                  SizedBox(
                    height: context.appHeight * 0.04,
                    width: context.appWidth * 0.3,
                    child: Stack(
                      children:
                          List.generate(data.userPhotoURLs.length, (index) {
                        final url = data.userPhotoURLs.values.take(3).toList();
                        final reversedIndex =
                            data.userPhotoURLs.length - 1 - index;
                        return Positioned(
                          left: reversedIndex *
                              (AppConstants.defaultPadding * 1.2),
                          child: CircleAvatar(
                            radius: context.appHeight * 0.02,
                            backgroundImage: NetworkImage(url[reversedIndex]),
                          ),
                        );
                      }),
                    ),
                  ).bottomSmallPadding,
                  const Spacer(),
                  Icon(
                    Icons.drag_indicator_outlined,
                    color:
                        Theme.of(context).colorScheme.onSurface.withAlpha(150),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
