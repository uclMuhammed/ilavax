import 'package:animated_reorderable_list/animated_reorderable_list.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widget/index.dart';

import 'provider/plans_provider.dart';

class PlansDetail extends ConsumerStatefulWidget {
  const PlansDetail({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PlansDetailState();
}

class _PlansDetailState extends ConsumerState<PlansDetail> {
  @override
  Widget build(BuildContext context) {
    final planDetail = GoRouterState.of(context).extra;

    Map<String, dynamic> mapData;

    if (planDetail is Future<Map<String, dynamic>?>) {
      return FutureBuilder<Map<String, dynamic>?>(
        future: planDetail,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            mapData = snapshot.data!;
            return _buildNoteDetail(context, ref, mapData['planId'].toString());
          } else if (snapshot.hasError) {
            return _buildErrorScaffold(context, ref, snapshot.error!, snapshot.stackTrace!);
          } else {
            return const Center(child: CircularProgressIndicator());
          }
        },
      );
    } else if (planDetail is UserPlanSummary) {
      return _buildNoteDetail(context, ref, planDetail.planId);
    } else {
      return const SizedBox.shrink();
    }
  }

  Widget _buildNoteDetail(BuildContext context, WidgetRef ref, String plans) {
    final blocAsync = ref.watch(blocProvider(plans));
    final planASync = ref.watch(plansProvider(plans));

    return planASync.when(
      data: (planData) {
        return blocAsync.when(
          data: (blocData) {
            return Scaffold(
              appBar: AppBar(
                systemOverlayStyle: Theme.of(context).brightness == Brightness.light
                    ? SystemUiOverlayStyle.dark
                    : SystemUiOverlayStyle.light,
                automaticallyImplyLeading: false,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  onPressed: () => _handleGoBack(context, ref, blocData, planData),
                ),
                title: TextField(
                  controller: TextEditingController(text: planData.title),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    enabled: true,
                    hintText: 'Untitled',
                    labelStyle: const TextStyle().headingTextStyle,
                    hintStyle: const TextStyle()
                        .subHeadingTextStyle
                        .copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5)),
                  ),
                  style: const TextStyle().subHeadingTextStyle,
                  keyboardType: TextInputType.text,
                  onSubmitted: (value) {
                    ref.read(plansRepoProvider.notifier).update(planData.copyWith(title: value));
                  },
                  maxLength: 48,
                ).topDefaultPadding,
                actions: [
                  const BodyText(text: '1/10'),
                  PopupMenuButton(
                    icon: const Icon(Icons.more_vert_rounded),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'search',
                        child: Text('🔍 Search'),
                      ),
                      const PopupMenuItem(
                        value: 'tag',
                        child: Text('🏷 Tag'),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('🗑 Delete'),
                      ),
                    ],
                  ),
                ],
              ),
              floatingActionButton: FloatingActionButton(
                onPressed: () {
                  ref.read(blocRepoProvider.notifier).create(planData.id, Bloc.empty());
                },
                child: const Icon(Icons.add),
              ),
              body: AnimatedReorderableListView<BlocCard>(
                items: blocData.map((bloc) {
                  return BlocCard(
                    key: ValueKey(bloc.id),
                  );
                }).toList(),
                itemBuilder: (context, index) {
                  final bloc = blocData[index];
                  return BlocCard(
                    plans: planData,
                    key: ValueKey(bloc.id),
                  );
                },
                onReorder: (oldIndex, newIndex) {},
                isSameItem: (BlocCard a, BlocCard b) => a.key == b.key,
              ),
            );
          },
          error: (e, s) => _buildErrorScaffold(context, ref, e, s),
          loading: () => const Scaffold(),
        );
      },
      error: (e, s) => _buildErrorScaffold(context, ref, e, s),
      loading: () => const Scaffold(),
    );
  }

  void _handleGoBack(BuildContext context, WidgetRef ref, List<Bloc> data, Plans plans) {
    if (data.isEmpty && plans.title.isEmpty) {
      _deleteNote(context, ref, plans.id);
    } else {
      context.pop();
    }
  }

  void _deleteNote(BuildContext context, WidgetRef ref, String noteId) {
    ref.read(plansRepoProvider.notifier).delete(noteId);
    context.pop();
  }

  Widget _buildErrorScaffold(BuildContext context, WidgetRef ref, Object error, StackTrace stackTrace) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Text('Error: $error,\n\nStack Trace: $stackTrace'),
      ),
    );
  }
}

class EditableText extends ConsumerWidget {
  final String controllerText;
  final void Function(String)? onSubmitted;
  const EditableText({
    super.key,
    this.controllerText = '',
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TextField(
      controller: TextEditingController(text: controllerText),
      decoration: InputDecoration(
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        disabledBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        enabled: true,
        hintText: 'Untitled',
        labelStyle: const TextStyle().headingTextStyle,
        hintStyle: const TextStyle()
            .subHeadingTextStyle
            .copyWith(color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.5)),
      ),
      style: const TextStyle().subHeadingTextStyle,
      keyboardType: TextInputType.text,
      onSubmitted: onSubmitted,
      maxLength: 48,
    );
  }
}

class BlocCard extends ConsumerWidget {
  final Plans? plans;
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
                borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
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
