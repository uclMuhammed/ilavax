import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../views/tags/widget/add_or_edit_tag_dialog.dart';

part 'tags_provider.g.dart';

class TagsProvider {
  static final loading = StateProvider((ref) => false);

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

@Riverpod(keepAlive: true)
class TagStream extends _$TagStream {
  @override
  Stream<List<TagsModel>> build() {
    return ref.read(tagsRepoProvider.notifier).tagsStream();
  }
}
