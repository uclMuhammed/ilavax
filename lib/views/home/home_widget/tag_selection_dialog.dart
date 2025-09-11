import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/providers/tags_provider.dart';
import 'package:widget/widget.dart';

class TagSelectionDialog extends ConsumerStatefulWidget {
  final List<String> initialSelectedTagIds;
  final Function(List<String> selectedTagIds) onTagsSelected;

  const TagSelectionDialog({
    super.key,
    required this.initialSelectedTagIds,
    required this.onTagsSelected,
  });

  @override
  ConsumerState<TagSelectionDialog> createState() => _TagSelectionDialogState();
}

class _TagSelectionDialogState extends ConsumerState<TagSelectionDialog> {
  late Set<String> _selectedTagIds;

  @override
  void initState() {
    super.initState();
    _selectedTagIds = widget.initialSelectedTagIds.toSet();
  }

  @override
  Widget build(BuildContext context) {
    final allTagsAsync = ref.watch(tagStreamProvider);

    return AlertDialog(
      title: Row(
        children: [
          const BodyText(text: 'Etiket Seç'),
          const Spacer(),
          IconButton(
            visualDensity: VisualDensity.compact,
            tooltip: 'Etiket Ekle',
            icon: const Icon(Icons.add),
            onPressed: () =>
                TagsProvider.showAddOrEditTagDialog(context: context),
          ),
        ],
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: allTagsAsync.when(
          data: (allTags) {
            if (allTags.isEmpty) {
              return const Center(
                child: BodyText(text: 'Hiç etiket bulunamadı.'),
              );
            }
            return SingleChildScrollView(
              child: Wrap(
                spacing: AppConstants.smallPadding,
                runSpacing: AppConstants.smallPadding,
                children: allTags.map((tag) {
                  final isSelected = _selectedTagIds.contains(tag.id);
                  final chipBackgroundColor =
                      context.brightness == Brightness.dark
                          ? context.onSurfaceColor.withOpacity(0.12)
                          : context.transparent;
                  return ChoiceChip(
                    backgroundColor: chipBackgroundColor,
                    selectedColor: tag.color.toColor().withOpacity(0.4),
                    checkmarkColor: context.onSurfaceColor,
                    label: DescriptionText(text: tag.name),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        if (selected) {
                          _selectedTagIds.add(tag.id);
                        } else {
                          _selectedTagIds.remove(tag.id);
                        }
                      });
                    },
                    side: BorderSide(color: tag.color.toColor(), width: 1.5),
                  );
                }).toList(),
              ),
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stack) => Center(child: Text('Hata: $error')),
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('İptal')),
        FilledButton(
            onPressed: () => widget.onTagsSelected(_selectedTagIds.toList()),
            child: const Text('Kaydet')),
      ],
    );
  }
}
