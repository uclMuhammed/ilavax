import 'package:animated_reorderable_list/animated_reorderable_list.dart';
import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ilavax/providers/tags_provider.dart';
import 'tags_card.dart';

class TagsBody extends ConsumerStatefulWidget {
  const TagsBody({super.key, required this.tagsAsync});

  final AsyncValue<List<TagsModel>> tagsAsync;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TagsBodyState();
}

class _TagsBodyState extends ConsumerState<TagsBody> {
  Widget loading() {
    return const SliverToBoxAdapter(
      child: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }

  Widget error(Object error, StackTrace stackTrace) {
    return SliverToBoxAdapter(
      child: Center(
        child: Text('Hata: $error'),
      ),
    );
  }

  Widget data(List<TagsModel> tagsList) {
    return SliverToBoxAdapter(
      child: AnimatedReorderableListView(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        isSameItem: (a, b) => a == b,
        items: tagsList,
        itemBuilder: (context, index) {
          final tag = tagsList[index];
          return TagsCard(
            key: ValueKey(tag.id),
            color: tag.color.toColor(),
            id: tag.id,
            name: tag.name,
            delete: (c) async {
              await ref.read(tagsRepoProvider.notifier).manageTag(
                    action: 'delete',
                    tagId: tag.id,
                    tagData: null,
                  );
            },
            edit: (c) =>
                TagsProvider.showAddOrEditTagDialog(tag: tag, context: c),
          );
        },
        proxyDecorator: (Widget child, int index, Animation<double> animation) {
          final curvedAnimation =
              CurvedAnimation(parent: animation, curve: Curves.easeInOut);
          return ScaleTransition(
            scale: Tween<double>(begin: 1, end: 1.03).animate(curvedAnimation),
            child: RotationTransition(
              turns:
                  Tween<double>(begin: 0, end: 0.01).animate(curvedAnimation),
              child: Material(
                color: Colors.transparent,
                child: child,
              ),
            ),
          );
        },
        onReorder: (oldIndex, newIndex) async {
          if (oldIndex == newIndex) return;
          final firestore = ref.read(firebaseFirestoreProvider);
          final uid = ref.read(firebaseAuthProvider).currentUser?.uid;
          if (uid == null) return;

          final tagA = tagsList[oldIndex];
          final tagB = tagsList[newIndex];

          final docRefA = firestore
              .collection('users')
              .doc(uid)
              .collection('tags')
              .doc(tagA.id);
          final docRefB = firestore
              .collection('users')
              .doc(uid)
              .collection('tags')
              .doc(tagB.id);

          final batch = firestore.batch();

          batch.update(docRefA, {'order': tagB.order});
          batch.update(docRefB, {'order': tagA.order});

          await batch.commit();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return widget.tagsAsync.when(data: data, error: error, loading: loading);
  }
}
