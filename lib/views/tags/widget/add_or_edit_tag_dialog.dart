import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:widget/index.dart';

import '../../../providers/tags_provider.dart';

class AddOrEditTagDialog extends ConsumerStatefulWidget {
  const AddOrEditTagDialog({super.key, this.tag, this.order});

  final TagsModel? tag;
  final int? order;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddOrEditTagDialogState();
}

class _AddOrEditTagDialogState extends ConsumerState<AddOrEditTagDialog> {
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.tag != null;
    final nameControllerProvider =
        StateProvider.autoDispose<TextEditingController>((ref) =>
            TextEditingController(text: isEditing ? widget.tag!.name : ''));
    final selectedColorProvider = StateProvider.autoDispose<Color>(
        (ref) => isEditing ? widget.tag!.color.toColor() : Colors.blue);
    final hexControllerProvider =
        StateProvider.autoDispose<TextEditingController>((ref) {
      final color = ref.watch(selectedColorProvider);
      return TextEditingController(
        text: '#${color.value.toRadixString(16).substring(2).toUpperCase()}',
      );
    });
    return Consumer(builder: (context, ref, child) {
      // Controller'ları ve renk state'ini dinle
      final nameController = ref.watch(nameControllerProvider);
      final selectedColor = ref.watch(selectedColorProvider);
      final hexController = ref.watch(hexControllerProvider);
      final isLoading = ref.watch(TagsProvider.loading);

      // Renk seçildiğinde hex kodunu güncellemek için listener
      ref.listen(selectedColorProvider, (previous, next) {
        final currentHex =
            '#${next.value.toRadixString(16).substring(2).toUpperCase()}';
        if (hexController.text != currentHex) {
          hexController.text = currentHex;
        }
      });

      ref.listen(tagsRepoProvider, (p, n) {
        n.whenOrNull(
          update: (isLoading, isError, isSuccess) {
            if (isLoading) {
              ref.read(TagsProvider.loading.notifier).state = true;
            } else if (!isLoading) {
              ref.read(TagsProvider.loading.notifier).state = false;
            } else if (isSuccess) {
              if (mounted) context.pop();
            } else if (isError != null) {
              if (mounted) context.pop();
              showISnackBar(context,
                  message: isError.message.toString(), type: AlertType.error);
            }
          },
          create: (isLoading, isError, isSuccess) {
            if (isLoading) {
              ref.read(TagsProvider.loading.notifier).state = true;
            } else if (!isLoading) {
              ref.read(TagsProvider.loading.notifier).state = false;
            } else if (isError != null) {
              showISnackBar(context,
                  message: isError.message.toString(), type: AlertType.error);
            }
          },
          manage: (isLoading, isError, isSuccess) {
            if (isLoading) {
              ref.read(TagsProvider.loading.notifier).state = true;
            } else if (!isLoading) {
              ref.read(TagsProvider.loading.notifier).state = false;
            } else if (isSuccess) {
              if (mounted) context.pop();
            } else if (isError != null) {
              if (mounted) context.pop();
              showISnackBar(context,
                  message: isError.message.toString(), type: AlertType.error);
            }
          },
        );
      });

      return Form(
        key: formKey,
        child: AlertDialog(
          title: Text(isEditing ? 'Etiketi Düzenle' : 'Yeni Etiket Ekle'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Etiket Adı',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Etiket adı boş olamaz.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                Text('Renk Seç',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: AppConstants.smallPadding),
                Center(
                  child: Wrap(
                    direction: Axis.horizontal,
                    alignment: WrapAlignment.center,
                    spacing: AppConstants.smallPadding,
                    runSpacing: AppConstants.smallPadding,
                    children: List.generate(
                      Colors.primaries.length,
                      (index) {
                        final color = Colors.primaries[index];
                        final bool isSelected =
                            selectedColor.value == color.value;
                        return GestureDetector(
                          onTap: () {
                            ref.read(selectedColorProvider.notifier).state =
                                color;
                          },
                          child: Container(
                            width: context.appWidth * 0.1,
                            height: context.appWidth * 0.1,
                            decoration: BoxDecoration(
                              color: color,
                              borderRadius: const BorderRadius.all(
                                Radius.circular(AppConstants.smallBorderRadius),
                              ),
                              border: isSelected
                                  ? Border.all(
                                      color: context.onSurfaceColor, width: 2.5)
                                  : null,
                            ),
                            child: isSelected
                                ? Icon(Icons.check, color: context.surfaceColor)
                                : null,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: AppConstants.defaultPadding),
                TextFormField(
                  controller: hexController,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  inputFormatters: [
                    PrefixInputFormatter('#'),
                    LengthLimitingTextInputFormatter(7),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Veya Hex Kodu Gir',
                    border: const OutlineInputBorder(),
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: selectedColor,
                          borderRadius: const BorderRadius.all(
                            Radius.circular(AppConstants.smallBorderRadius),
                          ),
                        ),
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    try {
                      final color = value.toColor();
                      ref.read(selectedColorProvider.notifier).state = color;
                    } catch (_) {}
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Hex kodu boş olamaz.';
                    }
                    try {
                      value.toColor();
                      return null;
                    } catch (e) {
                      return 'Geçersiz Hex formatı.';
                    }
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(),
              child: DescriptionText(
                text: 'Vazgeç',
                color: context.errorColor,
              ),
            ),
            MyButton(
              width: context.appWidth * 0.2,
              height: context.appHeight * 0.03,
              enabled: !isLoading,
              onPressed: () async {
                if (formKey.currentState?.validate() ?? false) {
                  final repo = ref.read(tagsRepoProvider.notifier);
                  final future = isEditing
                      ? repo.manageTag(
                          action: 'update',
                          tagData: widget.tag?.copyWith(
                            name: nameController.text.trim(),
                            color: hexController.text.trim(),
                            updatedAt: DateTime.now(),
                          ),
                          tagId: widget.tag!.id,
                        )
                      : repo.manageTag(
                          action: 'create',
                          tagData: TagsModel(
                            id: '',
                            name: nameController.text.trim(),
                            color: hexController.text.trim(),
                            order: widget.order ?? 1,
                            createdAt: DateTime.now(),
                            updatedAt: DateTime.now(),
                          ),
                          tagId: '',
                        );

                  // await ile işlemin bitmesini bekle
                  await future;

                  if (mounted) context.pop();
                }
              },
              // Butonun içeriği isLoading durumuna göre güncellenmeli
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(),
                    )
                  : BodyText(
                      text: isEditing ? 'Güncelle' : 'Ekle',
                      color: context.onSurfaceColor,
                    ),
            ),
          ],
        ),
      );
    });
  }
}
