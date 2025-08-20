import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/providers/tags_provider.dart';
import 'package:widget/widget.dart';

import '../../../model/drawer_model.dart';
import '../../../providers/home_provider.dart';

class HomeDrawer extends ConsumerWidget {
  const HomeDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(TagsProvider.tagsStreamProvider);
    return MyDrawer(
      bodyItems: drawerModel.map(
        (e) {
          return MenuButton(
            title: e.title,
            onTap: () {
              if (e.tag == 'home') {
                context.pop();
                ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
                HomeProvider.filter = PlanFilter.all;
              } else if (e.tag == 'archive') {
                context.pop();
                ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
                HomeProvider.filter = PlanFilter.archived;
              } else if (e.tag == 'trash') {
                context.pop();
                ref.read(HomeProvider.selectedPlansProvider.notifier).state = {};
                HomeProvider.filter = PlanFilter.trashed;
              } else if (e.tag == 'new_label') {
                context.pushNamed(Routes.tags.name);
              }
            },
            icon: e.icon,
          );
        },
      ).toList(),
      footerItems: [
        MenuButton(
          title: 'İnfo => 📱',
          onTap: () {
            context.pushNamed(Routes.testScreen.name);
          },
          icon: Icons.info_outline,
          isSelected: false,
        ),
      ],
    );
  }
}
