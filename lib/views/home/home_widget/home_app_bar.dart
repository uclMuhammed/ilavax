import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:core/core.dart';
import 'package:ilavax/providers/home_provider.dart';
import 'package:widget/index.dart';

class HomeAppBar extends ConsumerWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return appBar(context, ref);
  }

  Widget appBar(BuildContext context, WidgetRef ref) {
    return AppBar(
      systemOverlayStyle: Theme.of(context).brightness == Brightness.light
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      automaticallyImplyLeading: false,
      flexibleSpace: Container(
        height: kToolbarHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.largePadding * 2),
          border: Border.all(
            width: 1,
            color: context.tertiaryColor,
          ),
          color: context.surfaceColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(
                Icons.menu,
                color: context.onSurfaceColor,
              ),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ).horizontalSmallPadding,
            SizedBox(
              width: context.appWidth * 0.4,
              child: MyTextFomField(
                decoration: InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    vertical: context.appHeight * 0.01,
                    horizontal: context.appWidth * 0.03,
                  ),
                  border: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  hintText: 'Ara...',
                ),
                onChanged: (value) {
                  ref.read(HomeProvider.searchQueryProvider.notifier).state =
                      value;
                },
              ),
            ),
            const Spacer(),
            IconButton(
              onPressed: () {
                ref.read(HomeProvider.gridCount.notifier).state =
                    ref.read(HomeProvider.gridCount.notifier).state == 2
                        ? 1
                        : 2;
              },
              icon: Icon(
                ref.watch(HomeProvider.gridCount) == 2
                    ? Icons.view_agenda_rounded
                    : Icons.grid_view_rounded,
                color: context.onSurfaceColor,
              ),
              color: context.tertiaryColor,
            ),
            GestureDetector(
              onTap: () => context.push(Routes.profile.value),
              child: Container(
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 4.0,
                      offset: Offset(0, 2), // changes position of shadow
                    ),
                  ],
                ),
                child: const CircleAvatar(
                  radius: 20,
                  child: Icon(Icons.person),
                ),
              ),
            ).rightSmallPadding,
          ],
        ),
      ).paddingOnly(
        top: MediaQuery.of(context).padding.top + AppConstants.smallPadding,
        right: AppConstants.smallPadding,
        left: AppConstants.smallPadding,
      ),
    );
  }
}
