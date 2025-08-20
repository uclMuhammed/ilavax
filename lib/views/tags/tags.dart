import 'package:core/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ilavax/providers/tags_provider.dart';
import 'package:widget/widget.dart';

import 'widget/tags_body.dart';

part 'tags_mixin.dart';

class Tags extends ConsumerStatefulWidget {
  const Tags({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TagsState();
}

class _TagsState extends ConsumerState<Tags> with TagsMixin {
  @override
  Widget build(BuildContext context) {
    final tagsAsync = ref.watch(TagsProvider.tagsStreamProvider);
    listenTagStream();
    final extra = GoRouterState.of(context).extra;
    final plansString = <String>[];
    if (extra != null && extra is List<UserPlanSummary>) {
      extra.map((e) => plansString.add(e.planId));
    }

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          var order = tagsAsync.asData?.whenOrNull(data: (data) => data.isEmpty ? 1 : data.last.order + 1);
          DevLog.debug('order: $order', 'order');
          TagsProvider.showAddOrEditTagDialog(
            context: context,
            order: order,
          );
        },
        child: const Icon(Icons.new_label),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            pinned: false,
            floating: true,
            snap: true,
            systemOverlayStyle: Theme.of(context).brightness == Brightness.light
                ? SystemUiOverlayStyle.dark
                : SystemUiOverlayStyle.light,
            title: SubHeadingText(
              text: 'Etiketler',
              color: context.onSurfaceColor,
            ),
            actions: [
              PopupMenuButton(itemBuilder: (c) {
                return [
                  PopupMenuItem(
                    child: const BodyText(text: '🗑 Hepsini sil'),
                    onTap: () async {},
                  ),
                ];
              })
            ],
          ),
          TagsBody(
            tagsAsync: tagsAsync,
          ),
        ],
      ),
    );
  }
}
