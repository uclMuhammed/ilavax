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
    final tags = ref.watch(tagStreamProvider);
    return MyDrawer(
      bodyItems: drawerModel.map(
        (e) {
          return MenuButton(
            title: e.title,
            onTap: () {
              if (e.tag == 'home') {
                context.pop();
                ref.read(HomeProvider.selectedPlansProvider.notifier).state =
                    {};
                ref.read(HomeProvider.filter.notifier).state = PlanFilter.all;
              } else if (e.tag == 'archive') {
                context.pop();
                ref.read(HomeProvider.selectedPlansProvider.notifier).state =
                    {};
                ref.read(HomeProvider.filter.notifier).state =
                    PlanFilter.archived;
              } else if (e.tag == 'trash') {
                context.pop();
                ref.read(HomeProvider.selectedPlansProvider.notifier).state =
                    {};
                ref.read(HomeProvider.filter.notifier).state =
                    PlanFilter.trashed;
              } else if (e.tag == 'new_label') {
                context.pushNamed(Routes.tags.name);
              }
            },
            icon: e.icon,
          );
        },
      ).toList(),
      tags: tags.when(
        data: (data) {
          return data
              .map(
                (e) => MenuButton(
                  title: e.name,
                  onTap: () {
                    HomeReorderFunctions.toggleTagSelection(e, ref);
                  },
                  icon: Icons.label,
                  color: e.color.toColor(),
                ),
              )
              .toList();
        },
        error: (e, s) {
          return [];
        },
        loading: () {
          return [const Center(child: CircularProgressIndicator())];
        },
      ),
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
