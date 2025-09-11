import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget/index.dart';

class BlocCard extends ConsumerWidget {
  final PlansModel? plans;
  const BlocCard({
    super.key,
    this.plans,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RepaintBoundary(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
          color: Theme.of(context).colorScheme.tertiary,
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).colorScheme.shadow,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  visualDensity: const VisualDensity(
                    horizontal: VisualDensity.minimumDensity,
                    vertical: VisualDensity.minimumDensity,
                  ),
                  value: false,
                  onChanged: (value) {},
                ),
                const SubHeadingText(text: 'Data Card Title'),
                const Spacer(),
                const BodyText(text: '1/10'),
                PopupMenuButton(
                  style: const ButtonStyle(
                    visualDensity: VisualDensity(
                      horizontal: VisualDensity.minimumDensity,
                      vertical: VisualDensity.minimumDensity,
                    ),
                  ),
                  icon: const Icon(Icons.more_vert_rounded),
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'Tag',
                      child: Text('🏷 Tag'),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Text('🗑 Delete'),
                    ),
                  ],
                )
              ],
            ).leftDefaultPadding.topSmallPadding,
            Container(
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(AppConstants.defaultBorderRadius),
                color: Theme.of(context).colorScheme.surface,
              ),
              child: Column(
                children: [
                  dataCartListContent(),
                  dataCartListContent(),
                  dataCartListContent(),
                  dataCartListContent(),
                ],
              ),
            ).smallPadding,
          ],
        ),
      ).defaultPadding,
    );
  }

  Widget dataCartListContent() {
    return Row(
      children: [
        Checkbox(
          visualDensity: const VisualDensity(
            horizontal: VisualDensity.minimumDensity,
            vertical: VisualDensity.minimumDensity,
          ),
          splashRadius: 0,
          value: false,
          onChanged: (value) {},
        ),
        const BodyText(text: 'Data Card Item'),
        const Spacer(),
      ],
    ).smallPadding;
  }
}
