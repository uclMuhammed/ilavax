import 'package:core/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget/index.dart';

class ProfileSliverAppbar extends ConsumerWidget {
  const ProfileSliverAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SliverAppBar(
      systemOverlayStyle:
          Theme.of(context).brightness == Brightness.light ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      title: SubHeadingText(
        text: 'PROFİLİM',
        color: context.onSurfaceColor,
      ),
      expandedHeight: 200,
      floating: false,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        titlePadding: context.edgeAll(AppConstants.smallPadding),
        background: const Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
          ],
        ),
      ),
      actions: const [],
    );
  }
}
