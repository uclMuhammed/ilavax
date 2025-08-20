import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TagsCard extends ConsumerWidget {
  final Color color;
  final String id;
  final String name;
  final void Function(BuildContext) delete;
  final void Function(BuildContext) edit;

  const TagsCard({
    super.key,
    required this.color,
    required this.id,
    required this.name,
    required this.delete,
    required this.edit,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Slidable(
      startActionPane: ActionPane(
        extentRatio: 0.3,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: delete,
            icon: Icons.delete,
            label: 'Sil',
            foregroundColor: color,
            backgroundColor: context.transparent,
          ),
        ],
      ),
      endActionPane: ActionPane(
        extentRatio: 0.3,
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: edit,
            icon: Icons.edit,
            label: 'Düzenle',
            foregroundColor: color,
            backgroundColor: context.transparent,
          ),
        ],
      ),
      child: Container(
        margin: context.edgeSymmetric(
          horizontal: AppConstants.smallPadding,
          vertical: AppConstants.smallPadding,
        ),
        decoration: BoxDecoration(
          color: context.transparent,
          border: Border.all(
            color: color,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(
            AppConstants.defaultBorderRadius,
          ),
        ),
        child: ListTile(
          title: Row(
            children: [
              Text(name),
              const Spacer(),
              Icon(
                Icons.drag_indicator,
                color: color,
                size: AppConstants.largeIconSize,
              ),
            ],
          ),
          leading: Icon(
            Icons.label,
            color: color,
            size: AppConstants.largeIconSize,
          ),
        ),
      ),
    );
  }
}
