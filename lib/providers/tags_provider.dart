import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../views/tags/widget/add_or_edit_tag_dialog.dart';

class TagsProvider {
  static final loading = StateProvider((ref) => false);

  static final tagsStreamProvider = StreamProvider<List<TagsModel>>((ref) {
    return ref.read(tagsRepoProvider.notifier).tagsStream();
  });

  static void showAddOrEditTagDialog({
    TagsModel? tag,
    required BuildContext context,
    int? order,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return AddOrEditTagDialog(
          order: order,
          tag: tag,
        );
      },
    );
  }
}
